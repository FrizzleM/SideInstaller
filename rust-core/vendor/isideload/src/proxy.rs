//! The proxy that what's asked of the internet goes through, where one is set.
//!
//! For a network that blocks Apple or the anisette servers. There's one for the
//! whole process, as there's one network: `set` names it, and every client and
//! websocket made from then on uses it. The device itself is always reached
//! directly. The proxy is given the names of the servers rather than their
//! addresses: a network that blocks a server often answers for its name too.

use std::{net::IpAddr, sync::RwLock, time::Duration};

use base64::prelude::*;
use reqwest::{Certificate, ClientBuilder, NoProxy, Url};
use rootcause::prelude::*;
use serde::Deserialize;
use tokio::{
    io::{AsyncReadExt, AsyncWriteExt},
    net::TcpStream,
    time::timeout,
};
use tokio_tungstenite::{MaybeTlsStream, WebSocketStream};

static PROXY: RwLock<Option<ProxyServer>> = RwLock::new(None);

/// Reached without the proxy.
const DIRECT: &str = "localhost,127.0.0.1,::1";

#[derive(Clone, Copy, Debug, Deserialize, Eq, PartialEq)]
#[serde(rename_all = "lowercase")]
pub enum ProxyKind {
    Http,
    Socks5,
}

/// A proxy, and who to be there.
#[derive(Clone, Debug, Deserialize, Eq, PartialEq)]
pub struct ProxyServer {
    pub kind: ProxyKind,
    /// A name or an address, without brackets.
    pub host: String,
    pub port: u16,
    pub user: Option<String>,
    pub password: Option<String>,
}

/// Why nothing got through a proxy.
#[derive(Debug, thiserror::Error)]
pub enum ProxyError {
    #[error("the proxy can't be reached: {0}")]
    Unreachable(String),
    #[error("it isn't a proxy of that kind: {0}")]
    NotOne(String),
    #[error("the proxy refused the user name or password: {0}")]
    Login(String),
    #[error("the proxy doesn't get through to the server: {0}")]
    Closed(String),
    #[error("the proxy didn't answer in time")]
    Late,
}

/// What everything goes through from now on; None for no proxy.
pub fn set(proxy: Option<ProxyServer>) {
    *PROXY.write().unwrap_or_else(|e| e.into_inner()) = proxy;
}

fn current() -> Option<ProxyServer> {
    PROXY.read().unwrap_or_else(|e| e.into_inner()).clone()
}

/// A client to build on that goes through the proxy.
pub fn client() -> Result<ClientBuilder, Report> {
    client_through(current().as_ref())
}

fn client_through(proxy: Option<&ProxyServer>) -> Result<ClientBuilder, Report> {
    let builder = ClientBuilder::new();
    let Some(proxy) = proxy else { return Ok(builder) };
    let through = reqwest::Proxy::all(proxy.url()?).context("The proxy can't be used")?;
    Ok(builder.proxy(through.no_proxy(NoProxy::from_string(DIRECT))))
}

/// A websocket to `url`, a `ws` or `wss` one, through the proxy.
pub async fn websocket(url: &str) -> Result<WebSocketStream<MaybeTlsStream<TcpStream>>, Report> {
    websocket_through(current().as_ref(), url).await
}

async fn websocket_through(
    proxy: Option<&ProxyServer>,
    url: &str,
) -> Result<WebSocketStream<MaybeTlsStream<TcpStream>>, Report> {
    let to = Url::parse(url).context("That isn't an address")?;
    let host = to.host_str().unwrap_or_default().trim_matches(['[', ']']);
    let direct = host == "localhost" || host.parse::<IpAddr>().is_ok_and(|ip| ip.is_loopback());
    let socket = match proxy {
        Some(proxy) if !direct => {
            let stream = proxy.dial(host, to.port_or_known_default().unwrap_or(443)).await?;
            tokio_tungstenite::client_async_tls(url, stream).await?.0
        }
        _ => tokio_tungstenite::connect_async(url).await?.0,
    };
    Ok(socket)
}

/// Whether each of `hosts` answers through `proxy`, all asked at once. The
/// first one's failure when none does. `roots` are trusted besides the usual.
pub async fn answers<const N: usize>(
    proxy: &ProxyServer,
    hosts: [&str; N],
    roots: &[&[u8]],
    wait: Duration,
) -> Result<[bool; N], ProxyError> {
    let asked = hosts.map(|host| ask(proxy, host, roots, wait));
    let mut answers = futures_util::future::join_all(asked).await;
    if answers.iter().any(Result::is_ok) {
        return Ok(std::array::from_fn(|i| answers[i].is_ok()));
    }
    Err(answers.swap_remove(0).expect_err("none answers"))
}

/// Asks `host` for anything over TLS: a proxy that says it's connected may not be.
async fn ask(proxy: &ProxyServer, host: &str, roots: &[&[u8]], wait: Duration) -> Result<(), ProxyError> {
    timeout(wait, proxy.dial(host, 443)).await.map_err(|_| ProxyError::Late)??;
    let closed = |e: String| ProxyError::Closed(format!("{host}: {e}"));
    let mut client = client_through(Some(proxy)).map_err(|e| closed(e.to_string()))?;
    for root in roots {
        client = client.add_root_certificate(Certificate::from_der(root).map_err(|e| closed(e.to_string()))?);
    }
    let client = client.timeout(wait).build().map_err(|e| closed(e.to_string()))?;
    match client.get(format!("https://{host}/")).send().await {
        Ok(_) => Ok(()),
        Err(e) if e.is_timeout() => Err(ProxyError::Late),
        Err(e) => Err(closed(e.to_string())),
    }
}

impl ProxyServer {
    /// Its address as reqwest and curl take it, with the user name and password.
    pub fn url(&self) -> Result<Url, Report> {
        // The "h" has the proxy look up the names.
        let scheme = match self.kind {
            ProxyKind::Http => "http",
            ProxyKind::Socks5 => "socks5h",
        };
        let host = if self.host.contains(':') { format!("[{}]", self.host) } else { self.host.clone() };
        let mut url = Url::parse(&format!("{scheme}://{host}:{}", self.port)).context("The proxy's address isn't one")?;
        if let Some(user) = &self.user {
            let password = self.password.as_deref().unwrap_or_default();
            if url.set_username(user).is_err() || url.set_password(Some(password)).is_err() {
                bail!("The proxy's address takes no user name");
            }
        }
        Ok(url)
    }

    /// A connection to `host` through it.
    pub async fn dial(&self, host: &str, port: u16) -> Result<TcpStream, ProxyError> {
        let mut stream = TcpStream::connect((self.host.as_str(), self.port))
            .await
            .map_err(|e| ProxyError::Unreachable(e.to_string()))?;
        match self.kind {
            ProxyKind::Http => self.http_tunnel(&mut stream, host, port).await?,
            ProxyKind::Socks5 => self.socks_tunnel(&mut stream, host, port).await?,
        }
        Ok(stream)
    }

    async fn http_tunnel(&self, stream: &mut TcpStream, host: &str, port: u16) -> Result<(), ProxyError> {
        let to = if host.contains(':') { format!("[{host}]:{port}") } else { format!("{host}:{port}") };
        let mut head = format!("CONNECT {to} HTTP/1.1\r\nHost: {to}\r\n");
        if let Some(user) = &self.user {
            let login = format!("{user}:{}", self.password.as_deref().unwrap_or_default());
            head += &format!("Proxy-Authorization: Basic {}\r\n", BASE64_STANDARD.encode(login));
        }
        send(stream, (head + "\r\n").as_bytes()).await?;
        // A byte at a time: what follows the blank line is the server's.
        let mut reply = Vec::new();
        while !reply.ends_with(b"\r\n\r\n") {
            reply.push(read::<1>(stream, ProxyError::NotOne).await?[0]);
            if reply.len() > 64 << 10 {
                return Err(ProxyError::NotOne("its answer is too long".into()));
            }
        }
        let status = String::from_utf8_lossy(&reply).lines().next().unwrap_or_default().to_string();
        let code = status.strip_prefix("HTTP/").and_then(|s| s.split(' ').nth(1)).and_then(|c| c.parse::<u16>().ok());
        let said = format!("it said {}", status.chars().take(200).collect::<String>());
        match code {
            Some(200..=299) => Ok(()),
            Some(407) => Err(ProxyError::Login(said)),
            // A web server that's no proxy says 4xx as well, but for these.
            Some(501 | 505) => Err(ProxyError::NotOne(said)),
            Some(403 | 429 | 500..=599) => Err(ProxyError::Closed(said)),
            _ => Err(ProxyError::NotOne(said)),
        }
    }

    /// RFC 1928, and RFC 1929 for a password.
    async fn socks_tunnel(&self, stream: &mut TcpStream, host: &str, port: u16) -> Result<(), ProxyError> {
        let too_long = || ProxyError::NotOne("a name is too long for it".into());
        send(stream, if self.user.is_some() { &[5, 2, 0, 2] } else { &[5, 1, 0] }).await?;
        let [version, method] = read(stream, ProxyError::NotOne).await?;
        if version != 5 {
            return Err(ProxyError::NotOne("it doesn't speak SOCKS5".into()));
        }
        match (method, &self.user) {
            (0, _) => {}
            (2, Some(user)) => {
                let mut login = vec![1];
                for text in [user.as_str(), self.password.as_deref().unwrap_or_default()] {
                    login.push(u8::try_from(text.len()).map_err(|_| too_long())?);
                    login.extend_from_slice(text.as_bytes());
                }
                send(stream, &login).await?;
                if read::<2>(stream, ProxyError::Login).await?[1] != 0 {
                    return Err(ProxyError::Login("they're wrong".into()));
                }
            }
            _ => return Err(ProxyError::Login("it asks for them".into())),
        }
        let mut to = vec![5, 1, 0];
        match host.parse::<IpAddr>() {
            Ok(IpAddr::V4(ip)) => {
                to.push(1);
                to.extend_from_slice(&ip.octets());
            }
            Ok(IpAddr::V6(ip)) => {
                to.push(4);
                to.extend_from_slice(&ip.octets());
            }
            Err(_) => {
                to.extend_from_slice(&[3, u8::try_from(host.len()).map_err(|_| too_long())?]);
                to.extend_from_slice(host.as_bytes());
            }
        }
        to.extend_from_slice(&port.to_be_bytes());
        send(stream, &to).await?;
        let [_, code, _, kind] = read(stream, ProxyError::Closed).await?;
        if code != 0 {
            return Err(ProxyError::Closed(match code {
                2 => "it isn't allowed".into(),
                3 | 4 => "it's out of its reach".into(),
                5 => "the connection was refused".into(),
                6 => "the server didn't answer".into(),
                _ => format!("error {code}"),
            }));
        }
        // Where it connected from, which says nothing here.
        let length = match kind {
            1 => 4,
            4 => 16,
            _ => read::<1>(stream, ProxyError::Closed).await?[0].into(),
        };
        for _ in 0..length + 2 {
            read::<1>(stream, ProxyError::Closed).await?;
        }
        Ok(())
    }
}

async fn send(stream: &mut TcpStream, bytes: &[u8]) -> Result<(), ProxyError> {
    stream.write_all(bytes).await.map_err(|e| ProxyError::NotOne(e.to_string()))
}

/// Its next `N` bytes; `why` is what it means that there are none.
async fn read<const N: usize>(stream: &mut TcpStream, why: fn(String) -> ProxyError) -> Result<[u8; N], ProxyError> {
    let mut bytes = [0; N];
    match stream.read_exact(&mut bytes).await {
        Ok(_) => Ok(bytes),
        Err(e) => Err(why(e.to_string())),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use futures_util::{SinkExt, StreamExt};
    use tokio::net::TcpListener;
    use tokio_tungstenite::tungstenite::Message;

    fn run(test: impl Future<Output = ()>) {
        tokio::runtime::Runtime::new().unwrap().block_on(test);
    }

    /// A proxy that lets `login` in, or anyone, and sends every connection to
    /// `server`, whatever it's asked for. Returns its port.
    async fn stand_in(kind: ProxyKind, login: Option<(&'static str, &'static str)>, server: u16) -> u16 {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        tokio::spawn(async move {
            while let Ok((mut client, _)) = listener.accept().await {
                tokio::spawn(async move {
                    let Some(answer) = (match kind {
                        ProxyKind::Http => http_greeting(&mut client, login).await,
                        ProxyKind::Socks5 => socks_greeting(&mut client, login).await,
                    }) else {
                        return;
                    };
                    let mut far = TcpStream::connect(("127.0.0.1", server)).await.unwrap();
                    client.write_all(&answer).await.unwrap();
                    let _ = tokio::io::copy_bidirectional(&mut client, &mut far).await;
                });
            }
        });
        port
    }

    async fn http_greeting(client: &mut TcpStream, login: Option<(&str, &str)>) -> Option<Vec<u8>> {
        let mut head = Vec::new();
        while !head.ends_with(b"\r\n\r\n") {
            head.push(client.read_u8().await.ok()?);
        }
        let head = String::from_utf8(head).unwrap();
        assert!(head.starts_with("CONNECT "), "{head}");
        if let Some((user, password)) = login {
            let basic = format!("Basic {}", BASE64_STANDARD.encode(format!("{user}:{password}")));
            if !head.to_lowercase().contains(&format!("proxy-authorization: {}", basic.to_lowercase())) {
                client.write_all(b"HTTP/1.1 407 Proxy Authentication Required\r\n\r\n").await.ok()?;
                return None;
            }
        }
        Some(b"HTTP/1.1 200 Connection established\r\nVia: test\r\n\r\n".to_vec())
    }

    async fn socks_greeting(client: &mut TcpStream, login: Option<(&str, &str)>) -> Option<Vec<u8>> {
        async fn text(client: &mut TcpStream) -> Option<String> {
            let mut bytes = vec![0; client.read_u8().await.ok()?.into()];
            client.read_exact(&mut bytes).await.ok()?;
            String::from_utf8(bytes).ok()
        }
        assert_eq!(client.read_u8().await.ok()?, 5);
        let mut methods = vec![0; client.read_u8().await.ok()?.into()];
        client.read_exact(&mut methods).await.ok()?;
        if let Some((user, password)) = login {
            if !methods.contains(&2) {
                client.write_all(&[5, 0xff]).await.ok()?;
                return None;
            }
            client.write_all(&[5, 2]).await.ok()?;
            assert_eq!(client.read_u8().await.ok()?, 1);
            let said = (text(client).await?, text(client).await?);
            let right = said == (user.to_string(), password.to_string());
            client.write_all(&[1, u8::from(!right)]).await.ok()?;
            if !right {
                return None;
            }
        } else {
            client.write_all(&[5, 0]).await.ok()?;
        }
        let mut request = [0; 4];
        client.read_exact(&mut request).await.ok()?;
        // A name, never an address looked up here.
        assert_eq!(request, [5, 1, 0, 3]);
        text(client).await?;
        client.read_u16().await.ok()?;
        Some(vec![5, 0, 0, 1, 0, 0, 0, 0, 0, 0])
    }

    /// A web server that says "hello" to anything, once per connection.
    async fn web_server() -> u16 {
        let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
        let port = listener.local_addr().unwrap().port();
        tokio::spawn(async move {
            while let Ok((mut client, _)) = listener.accept().await {
                tokio::spawn(async move {
                    let mut head = Vec::new();
                    while !head.ends_with(b"\r\n\r\n") {
                        let Ok(byte) = client.read_u8().await else { return };
                        head.push(byte);
                    }
                    let _ = client.write_all(b"HTTP/1.1 200 OK\r\nContent-Length: 5\r\nConnection: close\r\n\r\nhello").await;
                });
            }
        });
        port
    }

    fn proxy(kind: ProxyKind, port: u16, login: Option<(&str, &str)>) -> ProxyServer {
        ProxyServer {
            kind,
            host: "127.0.0.1".into(),
            port,
            user: login.map(|(user, _)| user.into()),
            password: login.map(|(_, password)| password.into()),
        }
    }

    const ME: Option<(&str, &str)> = Some(("me", "p@ss:/word"));

    #[test]
    fn a_connection_goes_through_either_kind() {
        run(async {
            let web = web_server().await;
            for kind in [ProxyKind::Http, ProxyKind::Socks5] {
                for login in [None, ME] {
                    let through = proxy(kind, stand_in(kind, login, web).await, login);
                    let mut stream = through.dial("blocked.example", 443).await.unwrap();
                    stream.write_all(b"GET / HTTP/1.1\r\n\r\n").await.unwrap();
                    let mut said = String::new();
                    stream.read_to_string(&mut said).await.unwrap();
                    assert!(said.ends_with("hello"), "{kind:?} {login:?}: {said}");
                }
            }
        });
    }

    #[test]
    fn a_client_goes_through_it_and_has_it_look_up_the_name() {
        run(async {
            let web = web_server().await;
            let through = proxy(ProxyKind::Socks5, stand_in(ProxyKind::Socks5, ME, web).await, ME);
            let client = client_through(Some(&through)).unwrap().build().unwrap();
            let said = client.get("http://blocked.example/").send().await.unwrap().text().await.unwrap();
            assert_eq!(said, "hello");
            // This device is reached without it.
            let nobody = proxy(ProxyKind::Http, 1, None);
            let client = client_through(Some(&nobody)).unwrap().build().unwrap();
            let said = client.get(format!("http://127.0.0.1:{web}/")).send().await.unwrap().text().await.unwrap();
            assert_eq!(said, "hello");
        });
    }

    #[test]
    fn a_websocket_goes_through_it() {
        run(async {
            let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
            let server = listener.local_addr().unwrap().port();
            tokio::spawn(async move {
                while let Ok((client, _)) = listener.accept().await {
                    let mut socket = tokio_tungstenite::accept_async(client).await.unwrap();
                    socket.send(Message::Text("hello".into())).await.unwrap();
                }
            });
            for kind in [ProxyKind::Http, ProxyKind::Socks5] {
                let through = proxy(kind, stand_in(kind, None, server).await, None);
                let mut socket = websocket_through(Some(&through), "ws://anisette.example/v3").await.unwrap();
                assert_eq!(socket.next().await.unwrap().unwrap().into_text().unwrap().as_str(), "hello");
            }
            let nobody = proxy(ProxyKind::Http, 1, None);
            let mut socket = websocket_through(Some(&nobody), &format!("ws://127.0.0.1:{server}/v3")).await.unwrap();
            assert_eq!(socket.next().await.unwrap().unwrap().into_text().unwrap().as_str(), "hello");
        });
    }

    #[test]
    fn what_went_wrong_is_told_apart() {
        run(async {
            let web = web_server().await;
            for kind in [ProxyKind::Http, ProxyKind::Socks5] {
                let port = stand_in(kind, ME, web).await;
                for login in [None, Some(("me", "wrong"))] {
                    let said = proxy(kind, port, login).dial("blocked.example", 443).await;
                    assert!(matches!(said, Err(ProxyError::Login(_))), "{kind:?} {login:?}: {said:?}");
                }
                // A port nothing listens on, and a web server that's no proxy.
                let nobody = TcpListener::bind("127.0.0.1:0").await.unwrap().local_addr().unwrap().port();
                let said = proxy(kind, nobody, None).dial("blocked.example", 443).await;
                assert!(matches!(said, Err(ProxyError::Unreachable(_))), "{kind:?}: {said:?}");
            }
            // A proxy that doesn't get through, or isn't one, by what it says.
            for (says, closed) in [
                ("HTTP/1.1 403 Forbidden", true),
                ("HTTP/1.1 502 Bad Gateway", true),
                ("HTTP/1.1 404 Not Found", false),
                ("HTTP/1.1 501 Not Implemented", false),
                ("SSH-2.0-OpenSSH", false),
            ] {
                let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
                let port = listener.local_addr().unwrap().port();
                tokio::spawn(async move {
                    let (mut client, _) = listener.accept().await.unwrap();
                    client.write_all(format!("{says}\r\n\r\n").as_bytes()).await.unwrap();
                    let _ = client.read_to_end(&mut Vec::new()).await;
                });
                let said = proxy(ProxyKind::Http, port, None).dial("blocked.example", 443).await;
                let right = if closed { matches!(said, Err(ProxyError::Closed(_))) } else { matches!(said, Err(ProxyError::NotOne(_))) };
                assert!(right, "{says}: {said:?}");
            }
        });
    }

    #[test]
    fn one_that_says_nothing_is_late() {
        run(async {
            let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
            let port = listener.local_addr().unwrap().port();
            let silent = proxy(ProxyKind::Http, port, None);
            let said = answers(&silent, ["a.example", "b.example"], &[], Duration::from_millis(100)).await;
            assert!(matches!(said, Err(ProxyError::Late)), "{said:?}");
        });
    }

    #[test]
    fn its_address_carries_the_login() {
        let url = proxy(ProxyKind::Http, 8080, ME).url().unwrap();
        assert_eq!(url.as_str(), "http://me:p%40ss%3A%2Fword@127.0.0.1:8080/");
        let six = ProxyServer { host: "fd00::1".into(), ..proxy(ProxyKind::Socks5, 1080, None) };
        assert_eq!(six.url().unwrap().as_str(), "socks5h://[fd00::1]:1080");
        assert!(ProxyServer { host: "not a host".into(), ..six }.url().is_err());
    }

    #[test]
    fn it_reads_as_the_app_writes_it() {
        let read: ProxyServer =
            serde_json::from_str(r#"{"kind":"socks5","host":"proxy.example","port":1080}"#).unwrap();
        assert_eq!(read, ProxyServer { host: "proxy.example".into(), ..proxy(ProxyKind::Socks5, 1080, None) });
    }
}
