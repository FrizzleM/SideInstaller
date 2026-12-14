//! The WireGuard app as the loopback VPN. SideInstaller answers it at
//! 127.0.0.1:51820 and hands every IPv4 packet for 10.7.0.1 back to this
//! iPhone with its source and destination addresses swapped, ports unchanged.
//! That's what LocalDevVPN did inside its own tunnel. WireGuard can't do it
//! alone, so SideInstaller plays the WireGuard server, as SideStore's em_proxy
//! does.
//!
//! The tunnel is SideStore's own (SideStore.conf: Address 10.7.0.10/24,
//! AllowedIPs 10.7.0.1/32, Endpoint 127.0.0.1:51820), with em_proxy's keys, so
//! the tunnel a SideStore user already has works too. [`CONFIG`], what
//! SideInstaller hands WireGuard, leaves out SideStore's PersistentKeepalive:
//! with nothing answering while SideInstaller is closed, WireGuard would keep
//! trying every few seconds.
//!
//! The protocol is the WireGuard paper's (Noise_IKpsk2_25519_ChaChaPoly_BLAKE2s,
//! no preshared key). SideInstaller answers handshakes as the responder. It
//! also starts one itself when a packet comes under keys it doesn't have
//! (SideInstaller ran again while WireGuard kept its session): WireGuard would
//! otherwise wait seconds before shaking hands again. Swapping two addresses
//! changes neither the IPv4 checksum nor TCP's or UDP's, so a packet goes back
//! as it came.
//!
//! The port is SideInstaller's only while it's in use (`Loopback.swift` stops
//! the server in the background), so SideStore's em_proxy and siboot can have
//! it. While another app holds it, the server tries again every 3 s and says so
//! ([`status`]).
//!
//! [`check`] is the loopback's test, whichever app carries it: a connection to
//! the device's address on a port this app listens on has to come back to that
//! listener from the device's address.
//!
//! A port of siboot's server (`ashell/siboot/device/wireguard.py` in
//! FrizzleM/siboot), tested against boringtun as siboot's is.

use std::collections::HashMap;
use std::ffi::c_char;
use std::io::ErrorKind;
use std::net::{Ipv4Addr, SocketAddr, SocketAddrV4, TcpListener, TcpStream, UdpSocket};
use std::os::fd::AsRawFd;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex};
use std::thread::{self, JoinHandle};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use blake2::digest::consts::U16;
use blake2::digest::{Digest, Mac};
use blake2::{Blake2s256, Blake2sMac};
use chacha20poly1305::aead::{Aead, Payload};
use chacha20poly1305::{ChaCha20Poly1305, Key, KeyInit, Nonce};
use hmac::SimpleHmac;
use x25519_dalek::{PublicKey, StaticSecret};

use crate::ffi_util::req_str;

/// Where WireGuard sends: the Endpoint in [`CONFIG`] and SideStore.conf.
pub const ADDRESS: SocketAddrV4 = SocketAddrV4::new(Ipv4Addr::LOCALHOST, 51820);

/// em_proxy's keys (SideStore/em_proxy, keys/): SideInstaller is the server,
/// the WireGuard app the client. Public on purpose: the tunnel only ever
/// carries this iPhone's own packets, from and to 127.0.0.1.
const SERVER_PRIVATE: &str = "UI+sCDEketXDq6vOAidLe0mYiHogMh1TA2zg3CqlxEA=";
const CLIENT_PUBLIC: &str = "ow01dGyrgRSrjln9bGb6fx0FwY5XKSVMTaoKQ2GDSkM=";

/// What the WireGuard app imports, as `Loopback.conf`. The keys are
/// SideStore.conf's.
pub const CONFIG: &str = "[Interface]
PrivateKey = AIIeeUDvk3NeAFJ9BWCQvPJize/9WZibMnGJ/0rt5k4=
Address = 10.7.0.10/24

[Peer]
PublicKey = kHDoekeYhBvfW9a9UQ+UCmpbG423eejTjcjW+DT+JF0=
AllowedIPs = 10.7.0.1/32
Endpoint = 127.0.0.1:51820
";

const CONSTRUCTION: &[u8] = b"Noise_IKpsk2_25519_ChaChaPoly_BLAKE2s";
const IDENTIFIER: &[u8] = b"WireGuard v1 zx2c4 Jason@zx2c4.com";
const LABEL_MAC1: &[u8] = b"mac1----";
const PSK: [u8; 32] = [0; 32];
const INITIATION: u8 = 1;
const RESPONSE: u8 = 2;
const DATA: u8 = 4;
const TAI64_BASE: u64 = 0x4000_0000_0000_000a;

/// WireGuard makes new keys every 2 minutes; older ones are let go.
const SESSION_LIFE: Duration = Duration::from_secs(300);
const SESSIONS_KEPT: usize = 16;
/// Between handshakes SideInstaller starts itself.
const INITIATE_EVERY: Duration = Duration::from_secs(2);
/// Between tries while another app holds the port.
const BIND_RETRY: Duration = Duration::from_secs(3);
/// How long a read waits, so a stop is seen within it.
const READ_WAIT: Duration = Duration::from_millis(200);

// ---------------------------------------------------------------------------
// The protocol's primitives
// ---------------------------------------------------------------------------

type Hmac = SimpleHmac<Blake2s256>;

/// A key as WireGuard writes it.
fn key(base64: &str) -> [u8; 32] {
    use base64::Engine as _;
    let bytes = base64::engine::general_purpose::STANDARD.decode(base64).unwrap_or_default();
    bytes.try_into().unwrap_or([0; 32])
}

fn hash(parts: &[&[u8]]) -> [u8; 32] {
    let mut h = Blake2s256::new();
    for part in parts {
        Digest::update(&mut h, part);
    }
    h.finalize().into()
}

/// Keyed BLAKE2s, 16 bytes: mac1.
fn mac(key: &[u8; 32], data: &[u8]) -> [u8; 16] {
    let mut m = <Blake2sMac<U16> as KeyInit>::new_from_slice(key).expect("a 32-byte key");
    Mac::update(&mut m, data);
    m.finalize().into_bytes().into()
}

fn hmac(key: &[u8], parts: &[&[u8]]) -> [u8; 32] {
    let mut m = <Hmac as KeyInit>::new_from_slice(key).expect("HMAC takes any key");
    for part in parts {
        Mac::update(&mut m, part);
    }
    m.finalize().into_bytes().into()
}

fn kdf<const N: usize>(key: &[u8; 32], data: &[u8]) -> [[u8; 32]; N] {
    let t0 = hmac(key, &[data]);
    let mut out = [[0u8; 32]; N];
    let mut last = [0u8; 32];
    // T1 = HMAC(t0, 0x01), then Ti = HMAC(t0, Ti-1 || i). Without indexing
    // `out` in the loop, which clippy's needless_range_loop refuses (as
    // iLoader X wrote it, iamgasgass/iLoaderX 853093e).
    for (i, slot) in out.iter_mut().enumerate() {
        let prev: &[u8] = if i == 0 { &[] } else { &last };
        *slot = hmac(&t0, &[prev, &[i as u8 + 1]]);
        last = *slot;
    }
    out
}

fn nonce(counter: u64) -> Nonce {
    let mut n = [0u8; 12];
    n[4..].copy_from_slice(&counter.to_le_bytes());
    Nonce::from(n)
}

fn cipher(key: &[u8; 32]) -> ChaCha20Poly1305 {
    ChaCha20Poly1305::new(Key::from_slice(key))
}

fn seal(key: &[u8; 32], plain: &[u8], ad: &[u8]) -> Vec<u8> {
    cipher(key)
        .encrypt(&nonce(0), Payload { msg: plain, aad: ad })
        .expect("sealing in memory doesn't fail")
}

fn open(key: &[u8; 32], sealed: &[u8], ad: &[u8]) -> Option<Vec<u8>> {
    cipher(key).decrypt(&nonce(0), Payload { msg: sealed, aad: ad }).ok()
}

fn dh(private: &StaticSecret, public: &[u8]) -> [u8; 32] {
    let public: [u8; 32] = public.try_into().unwrap_or([0; 32]);
    private.diffie_hellman(&PublicKey::from(public)).to_bytes()
}

fn random<const N: usize>() -> [u8; N] {
    let mut out = [0u8; N];
    getrandom::getrandom(&mut out).expect("the system's random numbers");
    out
}

/// A new key pair: the private key and its public key.
fn ephemeral() -> (StaticSecret, [u8; 32]) {
    let private = StaticSecret::from(random::<32>());
    let public = PublicKey::from(&private).to_bytes();
    (private, public)
}

fn tai64n() -> [u8; 12] {
    let now = SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default();
    let mut stamp = [0u8; 12];
    stamp[..8].copy_from_slice(&(TAI64_BASE + now.as_secs()).to_be_bytes());
    stamp[8..].copy_from_slice(&now.subsec_nanos().to_be_bytes());
    stamp
}

fn c0() -> [u8; 32] {
    hash(&[CONSTRUCTION])
}

fn h0() -> [u8; 32] {
    hash(&[&c0(), IDENTIFIER])
}

// ---------------------------------------------------------------------------
// Sessions and handshakes
// ---------------------------------------------------------------------------

/// One set of transport keys, under the index SideInstaller gave it.
struct Session {
    /// The index WireGuard gave it: what goes on every message to it.
    peer: [u8; 4],
    send: ChaCha20Poly1305,
    recv: ChaCha20Poly1305,
    counter: u64,
    created: Instant,
}

impl Session {
    fn new(peer: [u8; 4], send: &[u8; 32], recv: &[u8; 32]) -> Self {
        Session { peer, send: cipher(send), recv: cipher(recv), counter: 0, created: Instant::now() }
    }

    /// A transport message for `plain` (empty: a keepalive).
    fn seal(&mut self, plain: &[u8]) -> Vec<u8> {
        let n = self.counter;
        self.counter += 1;
        let mut out = Vec::with_capacity(32 + plain.len());
        out.extend_from_slice(&[DATA, 0, 0, 0]);
        out.extend_from_slice(&self.peer);
        out.extend_from_slice(&n.to_le_bytes());
        out.extend(self.send.encrypt(&nonce(n), plain).expect("sealing in memory doesn't fail"));
        out
    }
}

/// SideInstaller's own handshake, waiting for WireGuard's answer.
struct Pending {
    index: [u8; 4],
    ck: [u8; 32],
    h: [u8; 32],
    ephemeral: StaticSecret,
    sent: Instant,
}

/// The server's side of the protocol, without the socket: a message in, at
/// most one message back to where it came from.
struct Noise {
    private: StaticSecret,
    public: [u8; 32],
    peer: [u8; 32],
    static_dh: [u8; 32],
    /// mac1's key on what comes to SideInstaller, and on what it sends.
    mac1_in: [u8; 32],
    mac1_out: [u8; 32],
    h_as_responder: [u8; 32],
    h_as_initiator: [u8; 32],
    sessions: HashMap<[u8; 4], Session>,
    pending: Option<Pending>,
    last_timestamp: [u8; 12],
    /// When a packet last decrypted.
    seen: Option<Instant>,
    reflected: u64,
}

impl Noise {
    fn new(private: [u8; 32], peer: [u8; 32]) -> Self {
        let private = StaticSecret::from(private);
        let public = PublicKey::from(&private).to_bytes();
        let static_dh = dh(&private, &peer);
        let h0 = h0();
        Noise {
            mac1_in: hash(&[LABEL_MAC1, &public]),
            mac1_out: hash(&[LABEL_MAC1, &peer]),
            h_as_responder: hash(&[&h0, &public]),
            h_as_initiator: hash(&[&h0, &peer]),
            private,
            public,
            peer,
            static_dh,
            sessions: HashMap::new(),
            pending: None,
            last_timestamp: [0; 12],
            seen: None,
            reflected: 0,
        }
    }

    fn handle(&mut self, m: &[u8]) -> Option<Vec<u8>> {
        if m.len() < 4 || m[1..4] != [0, 0, 0] {
            return None;
        }
        match (m[0], m.len()) {
            (DATA, _) => self.on_data(m),
            (INITIATION, 148) => self.on_initiation(m),
            (RESPONSE, 92) => self.on_response(m),
            // A cookie reply (WireGuard under load) is passed over: the next
            // try comes soon enough.
            _ => None,
        }
    }

    fn index(&self) -> [u8; 4] {
        loop {
            let i = random::<4>();
            let pending = self.pending.as_ref().is_some_and(|p| p.index == i);
            if !self.sessions.contains_key(&i) && !pending {
                return i;
            }
        }
    }

    fn keep(&mut self, index: [u8; 4], session: Session) {
        self.sessions.retain(|_, s| s.created.elapsed() <= SESSION_LIFE);
        while self.sessions.len() >= SESSIONS_KEPT {
            let oldest = self.sessions.iter().min_by_key(|(_, s)| s.created).map(|(k, _)| *k);
            match oldest {
                Some(k) => self.sessions.remove(&k),
                None => break,
            };
        }
        self.sessions.insert(index, session);
    }

    fn signed(&self, mut msg: Vec<u8>) -> Vec<u8> {
        let mac1 = mac(&self.mac1_out, &msg);
        msg.extend_from_slice(&mac1);
        msg.extend_from_slice(&[0; 16]);
        msg
    }

    /// WireGuard's handshake: answered, and the keys kept.
    fn on_initiation(&mut self, m: &[u8]) -> Option<Vec<u8>> {
        if mac(&self.mac1_in, &m[..116])[..] != m[116..132] {
            return None;
        }
        let (sender, e_i) = (&m[4..8], &m[8..40]);
        let [ck] = kdf::<1>(&c0(), e_i);
        let h = hash(&[&self.h_as_responder, e_i]);
        let [ck, k] = kdf::<2>(&ck, &dh(&self.private, e_i));
        let s_i = open(&k, &m[40..88], &h)?;
        if s_i[..] != self.peer[..] {
            return None;
        }
        let h = hash(&[&h, &m[40..88]]);
        let [ck, k] = kdf::<2>(&ck, &self.static_dh);
        let stamp = open(&k, &m[88..116], &h)?;
        let h = hash(&[&h, &m[88..116]]);
        if stamp[..] <= self.last_timestamp[..] {
            return None; // replayed
        }
        self.last_timestamp.copy_from_slice(&stamp);

        let (ephemeral, e_r) = ephemeral();
        let [ck] = kdf::<1>(&ck, &e_r);
        let h = hash(&[&h, &e_r]);
        let [ck] = kdf::<1>(&ck, &dh(&ephemeral, e_i));
        let [ck] = kdf::<1>(&ck, &dh(&ephemeral, &s_i));
        let [ck, tau, k] = kdf::<3>(&ck, &PSK);
        let h = hash(&[&h, &tau]);
        let empty = seal(&k, &[], &h);
        let index = self.index();
        let mut msg = vec![RESPONSE, 0, 0, 0];
        msg.extend_from_slice(&index);
        msg.extend_from_slice(sender);
        msg.extend_from_slice(&e_r);
        msg.extend_from_slice(&empty);
        let [t_recv, t_send] = kdf::<2>(&ck, &[]);
        let peer: [u8; 4] = sender.try_into().ok()?;
        self.keep(index, Session::new(peer, &t_send, &t_recv));
        Some(self.signed(msg))
    }

    /// SideInstaller's own handshake, for a packet under keys it doesn't have.
    fn initiate(&mut self) -> Option<Vec<u8>> {
        if self.pending.as_ref().is_some_and(|p| p.sent.elapsed() < INITIATE_EVERY) {
            return None;
        }
        let (ephemeral, e_i) = ephemeral();
        let [ck] = kdf::<1>(&c0(), &e_i);
        let h = hash(&[&self.h_as_initiator, &e_i]);
        let [ck, k] = kdf::<2>(&ck, &dh(&ephemeral, &self.peer));
        let sealed_static = seal(&k, &self.public, &h);
        let h = hash(&[&h, &sealed_static]);
        let [ck, k] = kdf::<2>(&ck, &self.static_dh);
        let stamp = seal(&k, &tai64n(), &h);
        let h = hash(&[&h, &stamp]);
        let index = self.index();
        let mut msg = vec![INITIATION, 0, 0, 0];
        msg.extend_from_slice(&index);
        msg.extend_from_slice(&e_i);
        msg.extend_from_slice(&sealed_static);
        msg.extend_from_slice(&stamp);
        self.pending = Some(Pending { index, ck, h, ephemeral, sent: Instant::now() });
        tracing::info!("WireGuard: a packet under keys SideInstaller doesn't have; shaking hands again");
        Some(self.signed(msg))
    }

    /// The answer to SideInstaller's own handshake: a keepalive confirms the
    /// keys.
    fn on_response(&mut self, m: &[u8]) -> Option<Vec<u8>> {
        let pending = self.pending.as_ref()?;
        if m[8..12] != pending.index || mac(&self.mac1_in, &m[..60])[..] != m[60..76] {
            return None;
        }
        let e_r = &m[12..44];
        let [ck] = kdf::<1>(&pending.ck, e_r);
        let h = hash(&[&pending.h, e_r]);
        let [ck] = kdf::<1>(&ck, &dh(&pending.ephemeral, e_r));
        let [ck] = kdf::<1>(&ck, &dh(&self.private, e_r));
        let [ck, tau, k] = kdf::<3>(&ck, &PSK);
        let h = hash(&[&h, &tau]);
        open(&k, &m[44..60], &h)?;
        let index = pending.index;
        self.pending = None;
        let [t_send, t_recv] = kdf::<2>(&ck, &[]);
        let peer: [u8; 4] = m[4..8].try_into().ok()?;
        let mut session = Session::new(peer, &t_send, &t_recv);
        let keepalive = session.seal(&[]);
        self.keep(index, session);
        Some(keepalive)
    }

    fn on_data(&mut self, m: &[u8]) -> Option<Vec<u8>> {
        if m.len() < 32 {
            return None;
        }
        let index: [u8; 4] = m[4..8].try_into().ok()?;
        let Some(session) = self.sessions.get_mut(&index) else {
            return self.initiate();
        };
        let counter = u64::from_le_bytes(m[8..16].try_into().ok()?);
        let plain = session.recv.decrypt(&nonce(counter), &m[16..]).ok()?;
        self.seen = Some(Instant::now());
        if plain.len() < 20 || plain[0] >> 4 != 4 {
            return None; // a keepalive, or not IPv4
        }
        let mut p = plain;
        let (source, rest) = p[12..20].split_at_mut(4);
        source.swap_with_slice(rest);
        self.reflected += 1;
        Some(session.seal(&p))
    }
}

// ---------------------------------------------------------------------------
// The server
// ---------------------------------------------------------------------------

/// What `status` reports.
#[derive(Default)]
struct State {
    bound: bool,
    /// Why the port isn't SideInstaller's, while it isn't.
    error: Option<String>,
    seen: Option<Instant>,
}

struct Shared {
    stop: AtomicBool,
    state: Mutex<State>,
}

/// A server on a thread of its own, until `stop`.
pub struct Server {
    shared: Arc<Shared>,
    thread: Option<JoinHandle<()>>,
}

/// `status`'s answer: not running, answering, or another app holds the port.
pub const STATUS_STOPPED: i32 = 0;
pub const STATUS_ANSWERING: i32 = 1;
pub const STATUS_TAKEN: i32 = 2;

impl Server {
    pub fn start(address: SocketAddrV4) -> Server {
        let shared = Arc::new(Shared { stop: AtomicBool::new(false), state: Mutex::new(State::default()) });
        let running = shared.clone();
        let thread = thread::Builder::new()
            .name("wireguard".into())
            .spawn(move || run(&running, address))
            .ok();
        Server { shared, thread }
    }

    /// Lets the port go, once the thread has.
    pub fn stop(&mut self) {
        self.shared.stop.store(true, Ordering::SeqCst);
        if let Some(thread) = self.thread.take() {
            let _ = thread.join();
        }
    }

    /// `STATUS_*`, and how long ago a WireGuard packet last decrypted.
    pub fn status(&self) -> (i32, Option<Duration>) {
        if self.thread.as_ref().is_none_or(|t| t.is_finished()) {
            return (STATUS_STOPPED, None);
        }
        let state = self.shared.state.lock().unwrap_or_else(|e| e.into_inner());
        let code = if state.bound {
            STATUS_ANSWERING
        } else if state.error.is_some() {
            STATUS_TAKEN
        } else {
            STATUS_STOPPED
        };
        (code, state.seen.map(|t| t.elapsed()))
    }
}

impl Drop for Server {
    fn drop(&mut self) {
        self.stop();
    }
}

fn bind(address: SocketAddrV4, shared: &Shared) -> Option<UdpSocket> {
    let socket = match UdpSocket::bind(address) {
        Ok(socket) => socket,
        Err(e) => {
            let why = format!("{address} is taken: {e}");
            let mut state = shared.state.lock().unwrap_or_else(|e| e.into_inner());
            if state.error.as_deref() != Some(why.as_str()) {
                tracing::info!("WireGuard: {why}. Another app answers WireGuard there (SideStore or siboot); trying again every {} s.", BIND_RETRY.as_secs());
            }
            state.bound = false;
            state.error = Some(why);
            return None;
        }
    };
    let size: libc::c_int = 4 << 20;
    for option in [libc::SO_RCVBUF, libc::SO_SNDBUF] {
        // A smaller buffer only slows a burst down.
        unsafe {
            libc::setsockopt(
                socket.as_raw_fd(),
                libc::SOL_SOCKET,
                option,
                &size as *const libc::c_int as *const libc::c_void,
                std::mem::size_of::<libc::c_int>() as libc::socklen_t,
            );
        }
    }
    if socket.set_read_timeout(Some(READ_WAIT)).is_err() {
        return None;
    }
    let mut state = shared.state.lock().unwrap_or_else(|e| e.into_inner());
    // Said once, and after a wait for the port: not at every return to the app.
    if state.error.is_some() || !ANNOUNCED.swap(true, Ordering::SeqCst) {
        tracing::info!("WireGuard: answering at {address}");
    }
    state.bound = true;
    state.error = None;
    Some(socket)
}

/// Waits `wait`, or less when a stop comes first.
fn pause(shared: &Shared, wait: Duration) {
    let until = Instant::now() + wait;
    while !shared.stop.load(Ordering::SeqCst) && Instant::now() < until {
        thread::sleep(Duration::from_millis(100));
    }
}

fn run(shared: &Shared, address: SocketAddrV4) {
    let mut noise = Noise::new(key(SERVER_PRIVATE), key(CLIENT_PUBLIC));
    let mut socket: Option<UdpSocket> = None;
    let mut buffer = vec![0u8; 65536];
    while !shared.stop.load(Ordering::SeqCst) {
        let Some(sock) = socket.as_ref() else {
            socket = bind(address, shared);
            if socket.is_none() {
                pause(shared, BIND_RETRY);
            }
            continue;
        };
        match sock.recv_from(&mut buffer) {
            Ok((n, from)) => {
                let handled = catch_unwind(AssertUnwindSafe(|| noise.handle(&buffer[..n])));
                let reply = match handled {
                    Ok(reply) => reply,
                    Err(_) => {
                        tracing::warn!("WireGuard: a message from {from} stopped its handler");
                        None
                    }
                };
                if let Some(reply) = reply {
                    if let Err(e) = sock.send_to(&reply, from) {
                        tracing::info!("WireGuard: couldn't answer {from}: {e}");
                    }
                }
                if let Some(seen) = noise.seen {
                    shared.state.lock().unwrap_or_else(|e| e.into_inner()).seen = Some(seen);
                }
            }
            Err(e) if matches!(e.kind(), ErrorKind::WouldBlock | ErrorKind::TimedOut | ErrorKind::Interrupted) => {}
            Err(e) => {
                if shared.stop.load(Ordering::SeqCst) {
                    break;
                }
                // Back from the background, iOS may have taken the socket.
                tracing::info!("WireGuard: the socket failed ({e}); making it again");
                socket = None;
                shared.state.lock().unwrap_or_else(|e| e.into_inner()).bound = false;
                pause(shared, Duration::from_millis(200));
            }
        }
    }
    drop(socket);
    let mut state = shared.state.lock().unwrap_or_else(|e| e.into_inner());
    state.bound = false;
    state.error = None;
}

/// The app's one server, at [`ADDRESS`].
static SERVER: Mutex<Option<Server>> = Mutex::new(None);
/// Set once a server has said where it answers.
static ANNOUNCED: AtomicBool = AtomicBool::new(false);

/// Starts the server at [`ADDRESS`] if it isn't running. Returns at once.
pub fn start() {
    let mut server = SERVER.lock().unwrap_or_else(|e| e.into_inner());
    let running = server.as_ref().is_some_and(|s| s.thread.as_ref().is_some_and(|t| !t.is_finished()));
    if !running {
        *server = Some(Server::start(ADDRESS));
    }
}

/// Stops the server and lets the port go. Returns once it has (a read's wait
/// at most).
pub fn stop() {
    let server = SERVER.lock().unwrap_or_else(|e| e.into_inner()).take();
    if let Some(mut server) = server {
        server.stop();
    }
}

/// The server's `status`, or stopped.
pub fn status() -> (i32, Option<Duration>) {
    let server = SERVER.lock().unwrap_or_else(|e| e.into_inner());
    server.as_ref().map_or((STATUS_STOPPED, None), Server::status)
}

/// [`CONFIG`], for `si_string_free`.
pub fn config_ffi() -> *mut c_char {
    crate::ffi_util::cstr(CONFIG)
}

/// # Safety
/// `out_seen_ms` must be null or point to writable memory for an `i64`.
pub unsafe fn status_ffi(out_seen_ms: *mut i64) -> i32 {
    let (code, seen) = catch_unwind(status).unwrap_or((STATUS_STOPPED, None));
    if !out_seen_ms.is_null() {
        *out_seen_ms = seen.map_or(-1, |d| i64::try_from(d.as_millis()).unwrap_or(i64::MAX));
    }
    code
}

// ---------------------------------------------------------------------------
// The loopback's test
// ---------------------------------------------------------------------------

/// `check`'s answer: the connection came back, nothing came back in time (or
/// something else answered it), the connection failed (refused, no route), or
/// the address isn't an IPv4 one.
pub const CHECK_LOOPS_BACK: i32 = 0;
pub const CHECK_NOTHING_BACK: i32 = 1;
pub const CHECK_FAILED: i32 = 2;
pub const CHECK_INVALID: i32 = -1;

/// Whether a connection to `device` comes back to this iPhone, as the loopback
/// VPN hands it back: listens on a free port, dials `device` at that port, and
/// waits up to `wait` for the connection to arrive from `device`. A VPN that
/// takes every connection itself (a proxy) connects but never arrives.
pub fn check(device: Ipv4Addr, wait: Duration) -> i32 {
    let Ok(listener) = TcpListener::bind((Ipv4Addr::UNSPECIFIED, 0)) else {
        return CHECK_FAILED;
    };
    let Ok(port) = listener.local_addr().map(|a| a.port()) else {
        return CHECK_FAILED;
    };
    if listener.set_nonblocking(true).is_err() {
        return CHECK_FAILED;
    }
    let until = Instant::now() + wait;
    let _dialled = match TcpStream::connect_timeout(&SocketAddr::from((device, port)), wait) {
        Ok(stream) => stream,
        Err(e) if e.kind() == ErrorKind::TimedOut => return CHECK_NOTHING_BACK,
        Err(_) => return CHECK_FAILED,
    };
    loop {
        match listener.accept() {
            Ok((_, peer)) if peer.ip() == device => return CHECK_LOOPS_BACK,
            Ok(_) => {} // something else: what was dialled may still come
            Err(e) if e.kind() == ErrorKind::WouldBlock => {}
            Err(_) => return CHECK_FAILED,
        }
        if Instant::now() >= until {
            return CHECK_NOTHING_BACK;
        }
        thread::sleep(Duration::from_millis(10));
    }
}

/// # Safety
/// `device_ip` must be null or a NUL-terminated C string.
pub unsafe fn check_ffi(device_ip: *const c_char, wait_ms: i32) -> i32 {
    let Some(device) = req_str(device_ip).and_then(|s| s.trim().parse::<Ipv4Addr>().ok()) else {
        return CHECK_INVALID;
    };
    let wait = Duration::from_millis(u64::try_from(wait_ms.max(1)).unwrap_or(1));
    catch_unwind(|| check(device, wait)).unwrap_or(CHECK_FAILED)
}

#[cfg(test)]
mod tests {
    use super::*;
    use base64::Engine as _;

    fn b64(s: &str) -> [u8; 32] {
        base64::engine::general_purpose::STANDARD.decode(s).unwrap().try_into().unwrap()
    }

    fn server() -> Noise {
        Noise::new(key(SERVER_PRIVATE), key(CLIENT_PUBLIC))
    }

    fn config_value(key: &str) -> &'static str {
        CONFIG
            .lines()
            .find_map(|l| l.strip_prefix(key).map(|v| v.trim_start_matches([' ', '=']).trim()))
            .unwrap()
    }

    #[test]
    fn the_config_pairs_with_the_server() {
        let client = StaticSecret::from(b64(config_value("PrivateKey")));
        assert_eq!(PublicKey::from(&client).to_bytes(), b64(CLIENT_PUBLIC));
        let server = StaticSecret::from(b64(SERVER_PRIVATE));
        assert_eq!(PublicKey::from(&server).to_bytes(), b64(config_value("PublicKey")));
        assert_eq!(config_value("Endpoint"), ADDRESS.to_string());
        assert_eq!(config_value("AllowedIPs"), "10.7.0.1/32");
        assert!(!CONFIG.contains("PersistentKeepalive"));
    }

    #[test]
    fn the_noise_constants_are_wireguards() {
        let hex = |b: [u8; 32]| b.iter().map(|x| format!("{x:02x}")).collect::<String>();
        assert_eq!(hex(c0()), "60e26daef327efc02ec335e2a025d2d016eb4206f87277f52d38d1988b78cd36");
        assert_eq!(hex(h0()), "2211b361081ac566691243db458ad5322d9c6c662293e8b70ee19c65ba079ef3");
    }

    /// The WireGuard app's side, in this file's own terms: what it sends and
    /// how it reads what comes back. The server's own handshake (`initiate`)
    /// is the same code from the other end, so a second `Noise` with the
    /// client's keys plays the app.
    fn app() -> Noise {
        Noise::new(b64(config_value("PrivateKey")), b64(config_value("PublicKey")))
    }

    fn udp4(src: [u8; 4], dst: [u8; 4]) -> Vec<u8> {
        let mut p = vec![0u8; 28];
        p[0] = 0x45;
        p[2..4].copy_from_slice(&28u16.to_be_bytes());
        p[9] = 17;
        p[12..16].copy_from_slice(&src);
        p[16..20].copy_from_slice(&dst);
        p[20..22].copy_from_slice(&40000u16.to_be_bytes());
        p[22..24].copy_from_slice(&40001u16.to_be_bytes());
        p
    }

    #[test]
    fn a_packet_goes_back_with_its_addresses_swapped() {
        let mut server = server();
        let mut client = app();
        // The app's first packet has no session: the server shakes hands.
        let unknown = [DATA, 0, 0, 0, 9, 9, 9, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
        let initiation = server.handle(&unknown).expect("a handshake");
        assert_eq!(initiation.len(), 148);
        // Too soon for another.
        assert!(server.handle(&unknown).is_none());
        let response = client.handle(&initiation).expect("an answer");
        assert_eq!(response.len(), 92);
        let keepalive = server.handle(&response).expect("a keepalive");
        assert!(client.handle(&keepalive).is_none());
        assert!(client.seen.is_some());

        // The app sends under the keys it has now.
        let (index, session) = client.sessions.iter_mut().next().unwrap();
        let index = *index;
        let packet = udp4([10, 7, 0, 10], [10, 7, 0, 1]);
        let sealed = session.seal(&packet);
        let back = server.handle(&sealed).expect("the packet back");
        let session = client.sessions.get_mut(&index).unwrap();
        let counter = u64::from_le_bytes(back[8..16].try_into().unwrap());
        let plain = session.recv.decrypt(&nonce(counter), &back[16..]).unwrap();
        assert_eq!(plain[12..16], [10, 7, 0, 1]);
        assert_eq!(plain[16..20], [10, 7, 0, 10]);
        assert_eq!(plain[20..], packet[20..]);
        assert_eq!(server.reflected, 1);

        // IPv6 is dropped.
        let mut v6 = vec![0u8; 40];
        v6[0] = 0x60;
        let sealed = client.sessions.get_mut(&index).unwrap().seal(&v6);
        assert!(server.handle(&sealed).is_none());
    }

    #[test]
    fn the_apps_handshake_is_answered_once() {
        let mut server = server();
        let mut client = app();
        let initiation = client.initiate().unwrap();
        let response = server.handle(&initiation).expect("an answer");
        assert_eq!(response.len(), 92);
        // The same handshake again is a replay.
        assert!(server.handle(&initiation).is_none());
        assert!(client.handle(&response).is_some());
        // A handshake under another key isn't answered.
        let mut stranger = Noise::new(random::<32>(), b64(config_value("PublicKey")));
        assert!(server.handle(&stranger.initiate().unwrap()).is_none());
    }

    #[test]
    fn the_check_sees_a_connection_come_back() {
        assert_eq!(check(Ipv4Addr::LOCALHOST, Duration::from_millis(500)), CHECK_LOOPS_BACK);
        // TEST-NET-1: nothing there loops back.
        assert_ne!(check(Ipv4Addr::new(192, 0, 2, 1), Duration::from_millis(300)), CHECK_LOOPS_BACK);
    }

    fn free_port() -> u16 {
        UdpSocket::bind("127.0.0.1:0").unwrap().local_addr().unwrap().port()
    }

    #[test]
    fn a_taken_port_is_tried_again_and_let_go() {
        let port = free_port();
        let address = SocketAddrV4::new(Ipv4Addr::LOCALHOST, port);
        let other = UdpSocket::bind(address).unwrap();
        let mut server = Server::start(address);
        let wait = |code: i32, server: &Server| {
            let until = Instant::now() + Duration::from_secs(5);
            while server.status().0 != code && Instant::now() < until {
                thread::sleep(Duration::from_millis(20));
            }
            server.status().0
        };
        assert_eq!(wait(STATUS_TAKEN, &server), STATUS_TAKEN);
        drop(other);
        assert_eq!(wait(STATUS_ANSWERING, &server), STATUS_ANSWERING);
        server.stop();
        assert_eq!(server.status().0, STATUS_STOPPED);
        // The port is free again.
        UdpSocket::bind(address).unwrap();
    }

    /// Against boringtun, what SideStore's em_proxy runs on, as the WireGuard
    /// app: siboot's peer (`ashell/tests/peers/wgpeer` in FrizzleM/siboot), at
    /// `WGPEER`. Skipped without it.
    #[test]
    fn boringtun_gets_its_packets_back() {
        let Ok(peer) = std::env::var("WGPEER") else {
            eprintln!("skipped: set WGPEER to siboot's wgpeer");
            return;
        };
        use std::io::{BufRead, BufReader, Write};
        let port = free_port();
        let mut server = Server::start(SocketAddrV4::new(Ipv4Addr::LOCALHOST, port));
        let mut child = std::process::Command::new(peer)
            .arg(port.to_string())
            .stdin(std::process::Stdio::piped())
            .stdout(std::process::Stdio::piped())
            .spawn()
            .unwrap();
        let mut input = child.stdin.take().unwrap();
        let mut output = BufReader::new(child.stdout.take().unwrap());
        let mut ask = |command: &str| {
            writeln!(input, "{command}").unwrap();
            let mut line = String::new();
            output.read_line(&mut line).unwrap();
            line.trim().to_string()
        };
        assert!(ask("ping 3000").starts_with("ok"));
        assert!(ask("bulk 2000 1420").starts_with("ok 2000"));
        assert_eq!(ask("v6"), "dropped");
        // The app turned off and on: a new handshake from scratch.
        assert_eq!(ask("restart"), "ok");
        assert!(ask("ping 3000").starts_with("ok"));
        // SideInstaller ran again while the app kept its session.
        server.stop();
        let mut server = Server::start(SocketAddrV4::new(Ipv4Addr::LOCALHOST, port));
        let answer = ask("ping 4000");
        assert!(answer.starts_with("ok"), "{answer}");
        assert!(server.status().1.is_some());
        let _ = ask("quit");
        let _ = child.wait();
        server.stop();
    }
}
