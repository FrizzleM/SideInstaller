//! An Apple TV on this iPhone's network: pairing with the code it shows, and the
//! tunnel to it afterwards, after BariStore's devices.py (MIT).
//!
//! On its Settings › Remotes and Devices › Remote App and Devices page an Apple
//! TV offers `_remotepairing-manual-pairing._tcp`, and `_remotepairing._tcp` to
//! whoever it's paired with. Swift finds both with Bonjour. The iPhone's own
//! tunnel (`tunnel_create_rppairing_multihost`) isn't used for it: that one
//! tries this iPhone's addresses, and remembers the one that worked.
//!
//! Never run with an Apple TV yet. The pairing was, with the code Apple's own
//! devices pair with (CoreUtils, on a Mac).

use std::net::{IpAddr, SocketAddr};
use std::time::Duration;

use idevice::{
    remote_pairing::{
        connect_tls_psk_tunnel_native, errors::RemotePairingError, RemotePairingClient,
        RpPairingFile, RpPairingSocket,
    },
    rsd::RsdHandshake,
    tcp::{adapter::Adapter, handle::AdapterHandle},
    IdeviceError,
};
use plist::{Dictionary, Value};
use serde::Serialize;
use tokio::{
    net::TcpStream,
    time::{sleep, timeout},
};

const DIAL_TIME: Duration = Duration::from_secs(8);
const ANSWER_TIME: Duration = Duration::from_secs(30);
/// A person reads the code off the TV and types it.
const CODE_TIME: Duration = Duration::from_secs(600);
/// How many seconds of pauses the TV may ask for before it takes a pairing.
const LONGEST_PAUSE: u64 = 30;
/// How long the tunnel's port, which the TV has just opened, may refuse.
const TUNNEL_TRIES: u32 = 6;
const TUNNEL_PAUSE: Duration = Duration::from_millis(500);
/// Where the key the TV proves itself with is kept in a pairing's plist, which
/// `RpPairingFile` reads the rest of.
const PEER_KEY: &str = "peer_public_key";

#[derive(Debug, PartialEq)]
pub enum TvError {
    Failed(String),
    /// The TV doesn't know this pairing any more.
    NotPaired,
    /// What answered isn't the TV that was paired.
    AnotherDevice,
    /// Another code than the one shown: seconds until it takes a new one.
    WrongCode(u64),
    /// It takes no pairing for that many seconds.
    TryLater(u64),
    Cancelled,
}

impl std::fmt::Display for TvError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            TvError::Failed(why) => f.write_str(why),
            TvError::NotPaired => f.write_str("the Apple TV no longer accepts this pairing"),
            TvError::AnotherDevice => f.write_str("another device answered"),
            TvError::WrongCode(_) => f.write_str("wrong code"),
            TvError::TryLater(wait) => write!(f, "the Apple TV takes no pairing for {wait} s"),
            TvError::Cancelled => f.write_str("cancelled"),
        }
    }
}

impl From<IdeviceError> for TvError {
    fn from(error: IdeviceError) -> Self {
        match error {
            IdeviceError::RemotePairing(RemotePairingError::PairVerifyFailed) => TvError::NotPaired,
            IdeviceError::RemotePairing(RemotePairingError::WrongDevice) => TvError::AnotherDevice,
            IdeviceError::RemotePairing(RemotePairingError::WrongCode { retry_after }) => {
                TvError::WrongCode(retry_after)
            }
            IdeviceError::RemotePairing(RemotePairingError::TryLater { retry_after }) => {
                TvError::TryLater(retry_after)
            }
            other => TvError::Failed(other.to_string()),
        }
    }
}

/// What a pairing with an Apple TV gives.
#[derive(Serialize, Debug, PartialEq)]
pub struct Paired {
    pub name: String,
    /// The one its apps are signed for, where it says so already.
    pub udid: String,
    pub model: String,
}

type Client = RemotePairingClient<RpPairingSocket<TcpStream>>;

async fn within<T>(
    limit: Duration,
    work: impl std::future::Future<Output = Result<T, IdeviceError>>,
) -> Result<T, TvError> {
    match timeout(limit, work).await {
        Ok(done) => Ok(done?),
        Err(_) => Err(TvError::Failed(format!("no answer within {} s", limit.as_secs()))),
    }
}

/// A connection greeted, and what the TV says it is.
async fn greet(address: SocketAddr, host_name: &str) -> Result<(Client, Dictionary), TvError> {
    let stream = match timeout(DIAL_TIME, TcpStream::connect(address)).await {
        Ok(Ok(stream)) => stream,
        Ok(Err(e)) => return Err(TvError::Failed(format!("{address}: {e}"))),
        Err(_) => return Err(TvError::Failed(format!("{address} doesn't answer"))),
    };
    let _ = stream.set_nodelay(true);
    let mut client = RemotePairingClient::new(RpPairingSocket::new(stream), host_name);
    let hello = within(ANSWER_TIME, client.attempt_pair_verify()).await?;
    let about = hello
        .as_dictionary()
        .and_then(|hello| hello.get("peerDeviceInfo"))
        .and_then(Value::as_dictionary);
    Ok((client, about.cloned().unwrap_or_default()))
}

/// Pairs with the Apple TV at `address`, and returns what it is and what to keep
/// for [`connect`]. `code` is called with its name and blocks until the code it
/// shows was typed; None stops.
///
/// After each pairing that came to nothing a TV wants a longer pause: 1 s, 2,
/// 4 and so on. It's waited for here.
pub async fn pair(
    address: SocketAddr,
    host_name: &str,
    code: &dyn Fn(&str) -> Option<String>,
) -> Result<(Paired, Vec<u8>), TvError> {
    let mut left = LONGEST_PAUSE;
    loop {
        match pair_once(address, host_name, code).await {
            Err(TvError::TryLater(wait)) if wait.max(1) <= left => {
                tracing::info!("Apple TV: it wants a pause of {wait} s before a pairing");
                left -= wait.max(1);
                sleep(Duration::from_secs(wait.max(1))).await;
            }
            done => return done,
        }
    }
}

/// The hello says that pair-verify comes first, and the TV waits for that: only
/// once it has refused an identity it doesn't know does it take pair-setup, on
/// the same connection. The identity is made for this TV alone.
async fn pair_once(
    address: SocketAddr,
    host_name: &str,
    code: &dyn Fn(&str) -> Option<String>,
) -> Result<(Paired, Vec<u8>), TvError> {
    let (mut client, about) = greet(address, host_name).await?;
    let mut identity = RpPairingFile::generate(host_name);
    identity.identifier = crate::ffi_util::uuid().map_err(TvError::Failed)?;
    match within(ANSWER_TIME, client.validate_pairing(&mut identity)).await {
        Err(TvError::NotPaired) => {}
        Err(e) => return Err(e),
        Ok(()) => return Err(TvError::Failed("the Apple TV knew a new identity".into())),
    }

    let said = |key: &str| about.get(key).and_then(Value::as_string).unwrap_or("").to_string();
    let name = said("name");
    let stopped = tokio::sync::Notify::new();
    let typed = || async {
        match code(&name) {
            Some(code) => code.split_whitespace().collect(),
            None => {
                stopped.notify_one();
                std::future::pending().await
            }
        }
    };
    tokio::select! {
        paired = within(CODE_TIME, client.pair(&mut identity, typed)) => paired?,
        () = stopped.notified() => return Err(TvError::Cancelled),
    }

    let peer = client.paired_peer_device().ok();
    let or = |said: String, peer: Option<&String>| {
        if said.is_empty() { peer.cloned().unwrap_or_default() } else { said }
    };
    let paired = Paired {
        udid: or(said("udid"), peer.map(|p| &p.remotepairing_udid)),
        model: or(said("model"), peer.map(|p| &p.model)),
        name: or(name.clone(), peer.map(|p| &p.name)),
    };
    let mut kept: Dictionary =
        plist::from_bytes(&identity.to_bytes()).map_err(|e| TvError::Failed(e.to_string()))?;
    if let Some(key) = client.paired_peer_key() {
        kept.insert(PEER_KEY.into(), Value::Data(key.to_vec()));
    }
    let mut file = Vec::new();
    plist::to_writer_xml(&mut file, &kept).map_err(|e| TvError::Failed(e.to_string()))?;
    Ok((paired, file))
}

/// A connection to the paired Apple TV at `address`, which has taken `pairing`.
/// With `must_prove`, one that doesn't prove to be that TV is told nothing.
async fn verified(
    address: SocketAddr,
    host_name: &str,
    pairing: &[u8],
    must_prove: bool,
) -> Result<Client, TvError> {
    let mut identity = RpPairingFile::from_bytes(pairing)?;
    let kept: Dictionary = plist::from_bytes(pairing).unwrap_or_default();
    let peer_key = kept.get(PEER_KEY).and_then(Value::as_data).unwrap_or_default();

    let (mut client, _) = greet(address, host_name).await?;
    client.expect_peer(peer_key, must_prove);
    within(ANSWER_TIME, client.validate_pairing(&mut identity)).await?;
    Ok(client)
}

/// The tunnel to a paired Apple TV at `address`, and whether it proved that it's
/// the one of `pairing`.
pub async fn connect(
    address: SocketAddr,
    host_name: &str,
    pairing: &[u8],
    must_prove: bool,
) -> Result<(AdapterHandle, RsdHandshake, bool), TvError> {
    let mut client = verified(address, host_name, pairing, must_prove).await?;
    let proven = client.peer_proven();

    let mut last = TvError::Failed("the Apple TV opened no tunnel".into());
    for attempt in 0..TUNNEL_TRIES {
        if attempt > 0 {
            sleep(TUNNEL_PAUSE).await;
        }
        let port = within(ANSWER_TIME, client.create_tcp_listener()).await?;
        match open_tunnel(SocketAddr::new(address.ip(), port), client.encryption_key()).await {
            Ok((adapter, handshake)) => return Ok((adapter, handshake, proven)),
            Err(e) => {
                tracing::info!("Apple TV: tunnel on port {port}: {e}");
                last = e;
            }
        }
    }
    Err(last)
}

/// As idevice-ffi opens the iPhone's (`adapter_over_tunnel`).
async fn open_tunnel(
    address: SocketAddr,
    key: &[u8],
) -> Result<(AdapterHandle, RsdHandshake), TvError> {
    let failed = |e: &dyn std::fmt::Display| TvError::Failed(format!("{address}: {e}"));
    let stream = match timeout(DIAL_TIME, TcpStream::connect(address)).await {
        Ok(stream) => stream.map_err(|e| failed(&e))?,
        Err(_) => return Err(failed(&"no answer")),
    };
    let _ = stream.set_nodelay(true);
    let tunnel = within(ANSWER_TIME, connect_tls_psk_tunnel_native(stream, key)).await?;
    let ip = |text: &str| text.parse::<IpAddr>().map_err(|e| failed(&e));
    let (ours, theirs) = (ip(&tunnel.info.client_address)?, ip(&tunnel.info.server_address)?);
    let (mtu, rsd_port) = (tunnel.info.mtu as usize, tunnel.info.server_rsd_port);
    let mut adapter = Adapter::new(Box::new(tunnel.into_inner()), ours, theirs);
    adapter.set_mss(mtu.min(8192).saturating_sub(60));
    let mut adapter = adapter.to_async_handle();
    let rsd = match timeout(ANSWER_TIME, adapter.connect(rsd_port)).await {
        Ok(rsd) => rsd.map_err(|e| failed(&e))?,
        Err(_) => return Err(failed(&"no services")),
    };
    let handshake = within(ANSWER_TIME, RsdHandshake::new(rsd)).await?;
    Ok((adapter, handshake))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::cell::RefCell;

    #[test]
    fn says_what_the_tv_said() {
        let said = |e: RemotePairingError| TvError::from(IdeviceError::RemotePairing(e));
        assert_eq!(said(RemotePairingError::PairVerifyFailed), TvError::NotPaired);
        assert_eq!(said(RemotePairingError::WrongDevice), TvError::AnotherDevice);
        assert_eq!(said(RemotePairingError::WrongCode { retry_after: 2 }), TvError::WrongCode(2));
        assert_eq!(said(RemotePairingError::TryLater { retry_after: 4 }), TvError::TryLater(4));
        assert!(matches!(said(RemotePairingError::MalformedTlv), TvError::Failed(_)));
    }

    #[tokio::test]
    async fn nothing_listening_is_a_failure_at_once() {
        // A port that was free a moment ago.
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let address = listener.local_addr().unwrap();
        drop(listener);
        let result = pair(address, "SideInstaller", &|_| panic!("asked for a code")).await;
        assert!(matches!(result, Err(TvError::Failed(_))), "{result:?}");
        let kept = RpPairingFile::generate("SideInstaller").to_bytes();
        assert!(matches!(verified(address, "x", &kept, true).await, Err(TvError::Failed(_))));
    }

    /// With an Apple TV on its Remote App and Devices page, or a stand-in:
    /// `SI_TEST_TV=<address>:<port>/<its code> cargo test -- --ignored`. One that
    /// shows a new code for each pairing fails it at the second.
    #[tokio::test]
    #[ignore = "needs an Apple TV: SI_TEST_TV=<address>:<port>/<code>"]
    async fn pairs_with_a_tv() {
        let given = std::env::var("SI_TEST_TV").expect("SI_TEST_TV");
        let (address, code) = given.split_once('/').unwrap();
        let address: SocketAddr = address.parse().unwrap();

        let asked = RefCell::new(Vec::new());
        let wrong = |name: &str| {
            asked.borrow_mut().push(name.to_string());
            Some("000001".to_string())
        };
        let refused = pair(address, "SideInstaller", &wrong).await;
        assert!(matches!(refused, Err(TvError::WrongCode(_))), "{refused:?}");
        // At once it's too early, which is told apart, and waited for.
        let early = pair_once(address, "SideInstaller", &|_| None).await;
        assert!(matches!(early, Err(TvError::TryLater(_))), "{early:?}");
        assert_eq!(pair(address, "SideInstaller", &|_| None).await.err(), Some(TvError::Cancelled));

        let spaced = format!(" {code} ");
        let right = |_: &str| Some(spaced.clone());
        let (paired, file) = pair(address, "SideInstaller", &right).await.unwrap();
        println!("asked for {asked:?}; paired with {paired:?}");
        assert!(!paired.name.is_empty());

        let client = verified(address, "SideInstaller", &file, true).await.unwrap();
        assert!(client.peer_proven());
        drop(client); // a stand-in takes one connection at a time

        // The pairing of another TV: nothing more is said to this one.
        let mut other: Dictionary = plist::from_bytes(&file).unwrap();
        let stranger = RpPairingFile::generate("other").public_key_bytes();
        other.insert(PEER_KEY.into(), Value::Data(stranger));
        let mut kept = Vec::new();
        plist::to_writer_xml(&mut kept, &other).unwrap();
        let refused = verified(address, "SideInstaller", &kept, true).await;
        assert_eq!(refused.err(), Some(TvError::AnotherDevice));
        assert!(!verified(address, "SideInstaller", &kept, false).await.unwrap().peer_proven());

        // One it never met.
        let unknown = RpPairingFile::generate("other").to_bytes();
        let refused = verified(address, "SideInstaller", &unknown, false).await;
        assert_eq!(refused.err(), Some(TvError::NotPaired));
    }
}
