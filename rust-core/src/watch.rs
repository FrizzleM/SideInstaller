//! Puts an app's Apple Watch app onto the Apple Watch paired with the iPhone,
//! straight from here, after BariStore and WatchBridge (AdminZachary/WatchBridge),
//! both MIT. The copy in the iPhone's app won't do: from there watchOS refuses a
//! free Apple ID's profile (MIInstallerErrorDomain 111, "not allowed to be
//! installed from this source").
//!
//! The iPhone's companion_proxy forwards ports of the Watch: its lockdownd is
//! paired with once (Trust on the Watch), then its streaming_zip_conduit takes
//! the app, a zip that's written while it's sent.

use std::path::{Path, PathBuf};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use der::{asn1::UtcTime, Encode};
use idevice::{
    companion_proxy::CompanionProxy, pairing_file::PairingFile, provider::RsdProvider,
    rsd::RsdHandshake, Idevice, ReadWrite, RsdService,
};
use plist::{Dictionary, Value};
use rsa::{
    pkcs1::EncodeRsaPublicKey,
    pkcs8::{EncodePrivateKey, LineEnding},
    Pkcs1v15Sign, RsaPrivateKey, RsaPublicKey,
};
use sha2::{Digest, Sha256};
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::time::{sleep, timeout};

use crate::ffi_util::uuid;

const LOCKDOWN_PORT: u16 = 62078;
const LOCKDOWN: &str = "com.apple.mobile.lockdownd";
const ZIP_CONDUIT: &str = "com.apple.streaming_zip_conduit";
const LABEL: &str = "SideInstaller";

const CONNECT_TIME: Duration = Duration::from_secs(20);
const ANSWER_TIME: Duration = Duration::from_secs(60);
const TRUST_TIME: Duration = Duration::from_secs(120);
/// How long the Watch may say nothing while it takes in and installs an app.
const INSTALL_SILENCE: Duration = Duration::from_secs(180);
/// How often an install is tried again while the Watch is busy with another:
/// the iPhone may be sending it its own copy.
const BUSY_TRIES: usize = 6;

/// The first models (`Watch7,x`) that run arm64 code (Series 9, Ultra 2, SE 3),
/// and arm64_32 (Series 4).
const FIRST_ARM64: u32 = 7;
const FIRST_ARM64_32: u32 = 4;
const CPU_ARM64_32: u32 = 0x0200_000C;

#[derive(Debug, PartialEq)]
pub enum WatchError {
    /// The Watch doesn't run the code the app has.
    TooOld(String),
    /// Whoever asked for it no longer wants it.
    Stopped,
    Failed(String),
}

impl From<String> for WatchError {
    fn from(why: String) -> Self {
        WatchError::Failed(why)
    }
}

/// What the wearer is told while it goes on.
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Step {
    /// The Watch asks whether to trust: it has to be tapped there. Told again
    /// every second until it is.
    Trust = 1,
    Installing = 2,
}

/// Is told the step it has come to, and says whether to go on.
type OnStep<'a> = &'a dyn Fn(Step) -> bool;

/// The iPhone, as far as its Watch is reached through it.
trait Phone {
    /// Forwards `port` of the Watch, the service `service`, and returns the
    /// port of the iPhone it's reached at.
    async fn forward(&mut self, port: u16, service: &str, wifi: bool) -> Result<u16, String>;
    async fn stop_forwarding(&mut self, port: u16) -> Result<(), String>;
    async fn connect(&mut self, port: u16) -> Result<Box<dyn ReadWrite>, String>;
}

/// The iPhone over its tunnel. companion_proxy answers one request on a
/// connection, so each gets its own.
struct Tunnel<'a, P: RsdProvider> {
    adapter: &'a mut P,
    handshake: &'a mut RsdHandshake,
}

impl<P: RsdProvider> Tunnel<'_, P> {
    async fn proxy(&mut self) -> Result<CompanionProxy, String> {
        CompanionProxy::connect_rsd(self.adapter, self.handshake)
            .await
            .map_err(|e| format!("companion_proxy: {e}"))
    }
}

impl<P: RsdProvider> Phone for Tunnel<'_, P> {
    async fn forward(&mut self, port: u16, service: &str, wifi: bool) -> Result<u16, String> {
        let options = Dictionary::from_iter([("PreferWifi".to_string(), Value::from(wifi))]);
        self.proxy()
            .await?
            .start_forwarding_service_port(port, Some(service), Some(options))
            .await
            .map_err(|e| format!("the iPhone didn't forward {service}: {e}"))
    }

    async fn stop_forwarding(&mut self, port: u16) -> Result<(), String> {
        self.proxy().await?.stop_forwarding_service_port(port).await.map_err(|e| e.to_string())
    }

    async fn connect(&mut self, port: u16) -> Result<Box<dyn ReadWrite>, String> {
        self.adapter.connect_to_service_port(port).await.map_err(|e| e.to_string())
    }
}

/// The UDIDs of the Apple Watches paired with the iPhone.
pub async fn paired<P: RsdProvider>(
    adapter: &mut P,
    handshake: &mut RsdHandshake,
) -> Result<Vec<String>, String> {
    let listed = async {
        let mut proxy = Tunnel { adapter, handshake }.proxy().await?;
        match proxy.get_device_registry().await {
            Ok(udids) => Ok(udids.into_iter().filter(|udid| !udid.is_empty()).collect()),
            Err(e) if e.to_string().contains("NoPairedWatches") => Ok(Vec::new()),
            Err(e) => Err(format!("the iPhone didn't list its Watches: {e}")),
        }
    };
    timeout(CONNECT_TIME, listed)
        .await
        .unwrap_or_else(|_| Err("the iPhone didn't answer when asked for its Watches".to_string()))
}

/// Installs the Apple Watch apps of the signed app at `app` on the Watch paired
/// with the iPhone. The pairing with each Watch is kept in the folder `pairings`.
pub async fn install<P: RsdProvider>(
    adapter: &mut P,
    handshake: &mut RsdHandshake,
    app: &Path,
    pairings: &Path,
    step: OnStep<'_>,
) -> Result<(), WatchError> {
    install_through(&mut Tunnel { adapter, handshake }, app, pairings, step).await
}

async fn install_through(
    phone: &mut impl Phone,
    app: &Path,
    pairings: &Path,
    step: OnStep<'_>,
) -> Result<(), WatchError> {
    let apps = watch_apps(app).map_err(|e| format!("couldn't read the Apple Watch app: {e}"))?;
    let Some(oldest) = apps.iter().map(|app| app.oldest_model).max() else {
        return Err(WatchError::Failed("there's no Apple Watch app in it".into()));
    };
    let port = phone.forward(LOCKDOWN_PORT, LOCKDOWN, false).await?;
    let installed = async {
        let (mut lockdown, pairing) = open_lockdown(phone, port, pairings, oldest, step).await?;
        if !step(Step::Installing) {
            return Err(WatchError::Stopped);
        }
        for app in &apps {
            send_until_taken(phone, &mut lockdown, &pairing, app).await?;
        }
        Ok(())
    }
    .await;
    stop_forwarding(phone, LOCKDOWN_PORT).await;
    installed
}

async fn stop_forwarding(phone: &mut impl Phone, port: u16) {
    if let Err(e) = phone.stop_forwarding(port).await {
        tracing::debug!("Watch: forwarding of port {port} not stopped: {e}");
    }
}

/// The iPhone may take a moment to listen on a port it forwards.
async fn connect(phone: &mut impl Phone, port: u16) -> Result<Wire, String> {
    let started = Instant::now();
    loop {
        match phone.connect(port).await {
            Ok(socket) => return Ok(Wire(socket)),
            Err(e) if started.elapsed() > CONNECT_TIME => {
                return Err(format!("the Watch can't be reached: {e}"))
            }
            Err(_) => sleep(Duration::from_millis(200)).await,
        }
    }
}

// --- messages ----------------------------------------------------------------

/// A connection to a service of the Watch's, which talks in plists with their
/// length before them.
struct Wire(Box<dyn ReadWrite>);

fn message<const N: usize>(entries: [(&str, Value); N]) -> Dictionary {
    entries.into_iter().map(|(key, value)| (key.to_string(), value)).collect()
}

fn text<'a>(reply: &'a Dictionary, key: &str) -> Option<&'a str> {
    reply.get(key).and_then(Value::as_string)
}

impl Wire {
    async fn send(&mut self, message: Dictionary) -> Result<(), String> {
        let mut body = Vec::new();
        plist::to_writer_xml(&mut body, &message).map_err(|e| e.to_string())?;
        self.write(&(body.len() as u32).to_be_bytes()).await?;
        self.write(&body).await?;
        self.0.flush().await.map_err(|e| e.to_string())
    }

    async fn write(&mut self, data: &[u8]) -> Result<(), String> {
        let lost = |e: std::io::Error| format!("the Watch closed the connection: {e}");
        self.0.write_all(data).await.map_err(lost)
    }

    async fn receive(&mut self, limit: Duration) -> Result<Dictionary, String> {
        let read = async {
            let mut length = [0u8; 4];
            self.0.read_exact(&mut length).await.map_err(|e| e.to_string())?;
            let length = u32::from_be_bytes(length) as usize;
            if length > 16 << 20 {
                return Err(format!("a message of {length} bytes"));
            }
            let mut body = vec![0u8; length];
            self.0.read_exact(&mut body).await.map_err(|e| e.to_string())?;
            plist::from_bytes(&body).map_err(|e| e.to_string())
        };
        match timeout(limit, read).await {
            Ok(reply) => reply.map_err(|e| format!("no answer of the Watch: {e}")),
            Err(_) => Err(format!("the Watch didn't answer within {} s", limit.as_secs())),
        }
    }

    async fn ask(&mut self, message: Dictionary) -> Result<Dictionary, String> {
        self.send(message).await?;
        self.receive(ANSWER_TIME).await
    }

    async fn value(&mut self, key: &str) -> Result<Option<Value>, String> {
        let request =
            message([("Label", LABEL.into()), ("Request", "GetValue".into()), ("Key", key.into())]);
        Ok(self.ask(request).await?.remove("Value"))
    }

    /// The same connection in TLS. The Watch's certificate is the one it was
    /// given when it was paired with, and isn't checked: the bytes come through
    /// the iPhone's own tunnel.
    async fn secured(self, pairing: &PairingFile) -> Result<Wire, String> {
        let mut device = Idevice::new(self.0, LABEL);
        match timeout(ANSWER_TIME, device.start_session(pairing, false)).await {
            Ok(Ok(())) => {}
            Ok(Err(e)) => return Err(format!("no TLS with the Watch: {e}")),
            Err(_) => return Err("the Watch didn't answer to TLS".into()),
        }
        device.get_socket().map(Wire).ok_or_else(|| "no TLS with the Watch".to_string())
    }
}

// --- pairing -----------------------------------------------------------------

/// The Watch's lockdownd in a session, and the pairing with it. Pairs when it
/// wasn't yet, or no longer is, with a Watch of the model `oldest` or newer.
async fn open_lockdown(
    phone: &mut impl Phone,
    port: u16,
    pairings: &Path,
    oldest: u32,
    step: OnStep<'_>,
) -> Result<(Wire, PairingFile), WatchError> {
    let mut refused = String::new();
    for again in [false, true] {
        let mut lockdown = connect(phone, port).await?;
        let key = lockdown.value("DevicePublicKey").await?;
        let model = lockdown.value("ProductType").await?;
        if let Some(model) = model.as_ref().and_then(Value::as_string).and_then(model_number) {
            if model < oldest {
                return Err(WatchError::TooOld(format!(
                    "Watch{model} doesn't run this app: it takes Watch{oldest} or newer"
                )));
            }
        }
        let Some(key) = key.and_then(Value::into_data) else {
            return Err(WatchError::Failed("the Watch didn't say its key".into()));
        };
        let kept = pairings.join(format!("{}.plist", hex::encode(&Sha256::digest(&key)[..8])));
        let known = if again { None } else { std::fs::read(&kept).ok() };
        let record = match known {
            Some(record) => record,
            None => {
                let record = pair(&mut lockdown, &key, step).await?;
                std::fs::create_dir_all(pairings)
                    .and_then(|()| std::fs::write(&kept, &record))
                    .map_err(|e| format!("the pairing with the Watch can't be kept: {e}"))?;
                record
            }
        };
        let Ok(pairing) = PairingFile::from_bytes(&record) else {
            refused = "the pairing that was kept can't be read".into();
            continue;
        };
        let reply = lockdown
            .ask(message([
                ("Label", LABEL.into()),
                ("Request", "StartSession".into()),
                ("HostID", pairing.host_id.clone().into()),
                ("SystemBUID", pairing.system_buid.clone().into()),
            ]))
            .await?;
        if reply.get("EnableSessionSSL").and_then(Value::as_boolean) == Some(true) {
            return Ok((lockdown.secured(&pairing).await?, pairing));
        }
        refused = text(&reply, "Error").unwrap_or("no reason").to_string();
        tracing::info!("Watch: no session: {refused}");
    }
    Err(WatchError::Failed(format!("the Watch didn't start a session: {refused}")))
}

/// 7 for "Watch7,5".
fn model_number(product: &str) -> Option<u32> {
    product.strip_prefix("Watch")?.split(',').next()?.parse().ok()
}

/// Pairs with the Watch, which asks its wearer whether to trust, and returns
/// what to keep, as [`PairingFile`] reads it. The Watch isn't sent our key.
async fn pair(
    lockdown: &mut Wire,
    device_key: &[u8],
    step: OnStep<'_>,
) -> Result<Vec<u8>, WatchError> {
    let public = pem_body(device_key, "RSA PUBLIC KEY")
        .ok_or_else(|| "the Watch's key is of an unknown kind".to_string())?;
    let key = new_key()?;
    let ours = RsaPublicKey::from(&key).to_pkcs1_der().map_err(|e| e.to_string())?;
    let host = Value::Data(certificate(&key, ours.as_bytes(), true)?);
    let mut record = message([
        ("DeviceCertificate", Value::Data(certificate(&key, &public, false)?)),
        ("HostCertificate", host.clone()),
        ("RootCertificate", host),
        ("HostID", uuid()?.into()),
        ("SystemBUID", uuid()?.into()),
        ("DevicePublicKey", Value::Data(device_key.to_vec())),
    ]);
    if let Some(address) = lockdown.value("WiFiAddress").await? {
        record.insert("WiFiMACAddress".into(), address);
    }
    let options = message([("ExtendedPairingErrors", true.into())]);
    let request = message([
        ("Label", LABEL.into()),
        ("Request", "Pair".into()),
        ("HostName", LABEL.into()),
        ("PairRecord", record.clone().into()),
        ("ProtocolVersion", "2".into()),
        ("PairingOptions", options.into()),
    ]);
    tracing::info!("Watch: asking to be trusted");
    let started = Instant::now();
    loop {
        if !step(Step::Trust) {
            return Err(WatchError::Stopped);
        }
        let reply = lockdown.ask(request.clone()).await?;
        match text(&reply, "Error") {
            None if !reply.contains_key("Error") => break,
            Some("PairingDialogResponsePending") if started.elapsed() < TRUST_TIME => {
                sleep(Duration::from_secs(1)).await
            }
            error => {
                let why = error.unwrap_or("no reason");
                return Err(WatchError::Failed(format!("the Watch didn't pair: {why}")));
            }
        }
    }
    tracing::info!("Watch: paired");
    let private = key.to_pkcs8_pem(LineEnding::LF).map_err(|e| e.to_string())?;
    for owner in ["HostPrivateKey", "RootPrivateKey"] {
        record.insert(owner.into(), Value::Data(private.as_bytes().to_vec()));
    }
    // `PairingFile` wants one; the Watch may not say it.
    if !matches!(record.get("WiFiMACAddress"), Some(Value::String(_))) {
        record.insert("WiFiMACAddress".into(), "".into());
    }
    let mut kept = Vec::new();
    plist::to_writer_xml(&mut kept, &record).map_err(|e| e.to_string())?;
    Ok(kept)
}

#[cfg(not(test))]
fn new_key() -> Result<RsaPrivateKey, String> {
    RsaPrivateKey::new(&mut rsa::rand_core::OsRng, 2048).map_err(|e| e.to_string())
}

/// Making one takes many seconds in a debug build.
#[cfg(test)]
fn new_key() -> Result<RsaPrivateKey, String> {
    Ok(tests::HOST_KEY.clone())
}

fn pem(label: &str, body: &[u8]) -> Vec<u8> {
    use base64::{engine::general_purpose::STANDARD, Engine};
    let encoded = STANDARD.encode(body);
    let mut out = format!("-----BEGIN {label}-----\n");
    for line in encoded.as_bytes().chunks(64) {
        out.push_str(std::str::from_utf8(line).unwrap_or_default());
        out.push('\n');
    }
    out.push_str(&format!("-----END {label}-----\n"));
    out.into_bytes()
}

fn pem_body(pem: &[u8], label: &str) -> Option<Vec<u8>> {
    use base64::{engine::general_purpose::STANDARD, Engine};
    let text = std::str::from_utf8(pem).ok()?;
    let (_, rest) = text.split_once(&format!("-----BEGIN {label}-----"))?;
    let (body, _) = rest.split_once(&format!("-----END {label}-----"))?;
    let body: String = body.chars().filter(|c| !c.is_whitespace()).collect();
    STANDARD.decode(body).ok()
}

fn tlv(tag: u8, parts: &[&[u8]]) -> Vec<u8> {
    let body = parts.concat();
    let mut out = vec![tag];
    match body.len() {
        n @ 0..=0x7F => out.push(n as u8),
        n => {
            let length: Vec<u8> = n.to_be_bytes().into_iter().skip_while(|b| *b == 0).collect();
            out.push(0x80 | length.len() as u8);
            out.extend(length);
        }
    }
    out.extend(body);
    out
}

/// A certificate, as PEM, for the PKCS#1 key `public`, signed by `key`, with
/// empty names, for ten years: what lockdownd is paired with.
fn certificate(key: &RsaPrivateKey, public: &[u8], authority: bool) -> Result<Vec<u8>, String> {
    const SEQUENCE: u8 = 0x30;
    const NULL: &[u8] = &[0x05, 0x00];
    const TRUE: &[u8] = &[0x01, 0x01, 0xFF];
    let sha256_with_rsa = [6, 9, 0x2A, 0x86, 0x48, 0x86, 0xF7, 0x0D, 1, 1, 11];
    let rsa_encryption = [6, 9, 0x2A, 0x86, 0x48, 0x86, 0xF7, 0x0D, 1, 1, 1];
    let basic_constraints = [6, 3, 0x55, 0x1D, 0x13];

    let now = SystemTime::now().duration_since(UNIX_EPOCH).map_err(|e| e.to_string())?;
    let day = Duration::from_secs(86_400);
    let time = |at: Duration| UtcTime::from_unix_duration(at).and_then(|t| t.to_der());
    let from = time(now.saturating_sub(day)).map_err(|e| e.to_string())?;
    let until = time(now + day * 3650).map_err(|e| e.to_string())?;

    let algorithm = tlv(SEQUENCE, &[&sha256_with_rsa, NULL]);
    let nobody = tlv(SEQUENCE, &[]);
    let key_kind = tlv(SEQUENCE, &[&rsa_encryption, NULL]);
    let is_authority = tlv(SEQUENCE, &[if authority { TRUE } else { &[] }]);
    let extension = tlv(SEQUENCE, &[&basic_constraints, TRUE, &tlv(0x04, &[&is_authority])]);
    let body = tlv(
        SEQUENCE,
        &[
            &tlv(0xA0, &[&[0x02, 0x01, 0x02]]), // version 3
            &[0x02, 0x01, 0x01],                // serial number 1
            &algorithm,
            &nobody,
            &tlv(SEQUENCE, &[&from, &until]),
            &nobody,
            &tlv(SEQUENCE, &[&key_kind, &tlv(0x03, &[&[0], public])]),
            &tlv(0xA3, &[&tlv(SEQUENCE, &[&extension])]),
        ],
    );
    // The DigestInfo of SHA-256, which goes before the hash.
    let prefix = [
        0x30, 0x31, 0x30, 0x0D, 0x06, 0x09, 0x60, 0x86, 0x48, 0x01, 0x65, 0x03, 0x04, 0x02, 0x01,
        0x05, 0x00, 0x04, 0x20,
    ];
    let padding = Pkcs1v15Sign { hash_len: Some(32), prefix: prefix.into() };
    let signature = key.sign(padding, &Sha256::digest(&body)).map_err(|e| e.to_string())?;
    let signed = tlv(SEQUENCE, &[&body, &algorithm, &tlv(0x03, &[&[0], &signature])]);
    Ok(pem("CERTIFICATE", &signed))
}

// --- the app -----------------------------------------------------------------

/// A Watch app in the signed app's folder.
struct WatchApp {
    /// "Watch App.app"
    name: String,
    /// Its files, by their paths in it, with "/" between the folders.
    files: Vec<(String, PathBuf)>,
    size: u64,
    /// The first Watch model that runs its program.
    oldest_model: u32,
}

fn watch_apps(app: &Path) -> std::io::Result<Vec<WatchApp>> {
    let folder = app.join("Watch");
    if !folder.is_dir() {
        return Ok(Vec::new());
    }
    let mut apps = Vec::new();
    for entry in std::fs::read_dir(folder)? {
        let path = entry?.path();
        if !path.is_dir() || path.extension().is_none_or(|e| e != "app") {
            continue;
        }
        let mut files = Vec::new();
        collect_files(&path, "", &mut files)?;
        files.sort();
        let mut size = 0;
        let mut oldest_model = FIRST_ARM64;
        for (name, file) in &files {
            size += file.metadata()?.len();
            if !name.contains('/') && runs_arm64_32(file)? {
                oldest_model = FIRST_ARM64_32;
            }
        }
        let name = path.file_name().map(|n| n.to_string_lossy().to_string()).unwrap_or_default();
        apps.push(WatchApp { name, files, size, oldest_model });
    }
    apps.sort_by(|a, b| a.name.cmp(&b.name));
    Ok(apps)
}

fn collect_files(folder: &Path, inside: &str, out: &mut Vec<(String, PathBuf)>) -> std::io::Result<()> {
    for entry in std::fs::read_dir(folder)? {
        let entry = entry?;
        let name = format!("{inside}{}", entry.file_name().to_string_lossy());
        if entry.path().is_dir() {
            collect_files(&entry.path(), &format!("{name}/"), out)?;
        } else {
            out.push((name, entry.path()));
        }
    }
    Ok(())
}

/// Whether the file is a program with arm64_32 code, the Series 4's to 8's.
fn runs_arm64_32(file: &Path) -> std::io::Result<bool> {
    let mut head = Vec::new();
    std::io::Read::read_to_end(&mut std::io::Read::take(std::fs::File::open(file)?, 4096), &mut head)?;
    Ok(has_arm64_32(&head))
}

fn has_arm64_32(head: &[u8]) -> bool {
    let big = |at: usize| head.get(at..at + 4).map(|b| u32::from_be_bytes([b[0], b[1], b[2], b[3]]));
    match big(0) {
        // Thin, 32-bit and little-endian.
        Some(0xCEFA_EDFE) => big(4).map(u32::swap_bytes) == Some(CPU_ARM64_32),
        Some(magic @ (0xCAFE_BABE | 0xCAFE_BABF)) => {
            let entry = if magic == 0xCAFE_BABE { 20 } else { 32 };
            let count = big(4).unwrap_or(0).min(32) as usize;
            (0..count).any(|index| big(8 + index * entry) == Some(CPU_ARM64_32))
        }
        _ => false,
    }
}

/// Sends one Watch app, again while the Watch is busy with another install.
async fn send_until_taken(
    phone: &mut impl Phone,
    lockdown: &mut Wire,
    pairing: &PairingFile,
    app: &WatchApp,
) -> Result<(), String> {
    tracing::info!("Watch: sending an app of {} files, {} bytes", app.files.len(), app.size);
    for left in (0..=BUSY_TRIES).rev() {
        match send_once(phone, lockdown, pairing, app).await {
            Ok(()) => break,
            Err(e) if left > 0 && is_busy(&e) => {
                tracing::info!("Watch: busy with another install; trying again");
                sleep(Duration::from_secs(2)).await;
            }
            Err(e) => return Err(e),
        }
    }
    tracing::info!("Watch: installed");
    Ok(())
}

fn is_busy(error: &str) -> bool {
    error.contains("IXErrorDomain Code=48") || error.contains("coordinated install")
}

async fn send_once(
    phone: &mut impl Phone,
    lockdown: &mut Wire,
    pairing: &PairingFile,
    app: &WatchApp,
) -> Result<(), String> {
    let request = message([("Request", "StartService".into()), ("Service", ZIP_CONDUIT.into())]);
    let service = lockdown.ask(request).await?;
    let port = service.get("Port").and_then(Value::as_unsigned_integer);
    let Some(port) = port.and_then(|port| u16::try_from(port).ok()) else {
        let why = text(&service, "Error").unwrap_or("no reason");
        return Err(format!("the Watch didn't start its installer: {why}"));
    };
    let secure = service.get("EnableServiceSSL").and_then(Value::as_boolean) == Some(true);
    let local = phone.forward(port, ZIP_CONDUIT, true).await?;
    let sent = async {
        let mut wire = connect(phone, local).await?;
        if secure {
            wire = wire.secured(pairing).await?;
        }
        send_app(&mut wire, app).await
    }
    .await;
    stop_forwarding(phone, port).await;
    sent
}

/// Every entry's extra field (times and owner), as Xcode's tools send it.
const ZIP_EXTRA: [u8; 32] = [
    0x55, 0x54, 0x0D, 0x00, 0x07, 0xF3, 0xA2, 0xEC, 0x60, 0xF6, 0xA2, 0xEC, 0x60, 0xF3, 0xA2, 0xEC,
    0x60, 0x75, 0x78, 0x0B, 0x00, 0x01, 0x04, 0xF5, 0x01, 0x00, 0x00, 0x04, 0x14, 0x00, 0x00, 0x00,
];

fn entry_header(name: &str, data: &[u8]) -> Vec<u8> {
    let mut crc = flate2::Crc::new();
    crc.update(data);
    let mut out = 0x0403_4B50u32.to_le_bytes().to_vec();
    for short in [20u16, 0, 0, 0xBDEF, 0x52EC] {
        out.extend(short.to_le_bytes());
    }
    for long in [crc.sum(), data.len() as u32, data.len() as u32] {
        out.extend(long.to_le_bytes());
    }
    for length in [name.len() as u16, ZIP_EXTRA.len() as u16] {
        out.extend(length.to_le_bytes());
    }
    out.extend(name.as_bytes());
    out.extend(ZIP_EXTRA);
    out
}

/// Streams the app and waits until watchOS has installed it.
async fn send_app(wire: &mut Wire, app: &WatchApp) -> Result<(), String> {
    if let Err(lost) = stream_app(wire, app).await {
        // It may have said why before it hung up.
        return match wire.receive(Duration::from_secs(5)).await.map(|reply| finished(&reply)) {
            Ok(Err(why)) => Err(why),
            _ => Err(lost),
        };
    }
    let mut last = String::new();
    loop {
        let reply = wire.receive(INSTALL_SILENCE).await?;
        if finished(&reply)? {
            return Ok(());
        }
        let progress = reply.get("InstallProgressDict").and_then(Value::as_dictionary);
        if let Some(status) = progress.and_then(|p| text(p, "Status")).filter(|s| *s != last) {
            tracing::info!("Watch: {status}");
            last = status.to_string();
        }
    }
}

/// Whether the installer's answer says it's done; Err for what went wrong.
fn finished(reply: &Dictionary) -> Result<bool, String> {
    if text(reply, "Status") == Some("DataComplete") {
        return Ok(true);
    }
    let Some(progress) = reply.get("InstallProgressDict").and_then(Value::as_dictionary) else {
        return Err(format!("unexpected answer of the Watch: {reply:?}"));
    };
    match progress.get("Error") {
        None => Ok(false),
        Some(error) => Err(format!(
            "{}: {}",
            error.as_string().unwrap_or("error"),
            text(progress, "ErrorDescription").unwrap_or("no description")
        )),
    }
}

async fn stream_app(wire: &mut Wire, app: &WatchApp) -> Result<(), String> {
    let options = message([
        ("DisableDeltaTransfer", 1.into()),
        ("IsUserInitiated", 1.into()),
        ("PreferWifi", 1.into()),
        ("InstallDeltaTypeKey", "InstallDeltaTypeSparseIPAFiles".into()),
        ("PackageType", "Customer".into()),
    ]);
    wire.send(message([
        ("InstallOptionsDictionary", options.into()),
        ("InstallTransferredDirectory", 1.into()),
        ("MediaSubdir", format!("PublicStaging/{}.ipa", app.name).into()),
        ("UserInitiatedTransfer", 0.into()),
    ]))
    .await?;
    let about = message([
        ("StandardDirectoryPerms", 0o40755.into()),
        // 0100644 as a signed 16-bit number.
        ("StandardFilePerms", (0o100644 - 65536).into()),
        ("RecordCount", (app.files.len() as u64 + 2).into()),
        ("TotalUncompressedBytes", app.size.into()),
        ("Version", 2.into()),
    ]);
    let mut metadata = Vec::new();
    plist::to_writer_xml(&mut metadata, &about).map_err(|e| e.to_string())?;
    wire.write(&entry_header("META-INF/", &[])).await?;
    wire.write(&entry_header("META-INF/com.apple.ZipMetadata.plist", &metadata)).await?;
    wire.write(&metadata).await?;
    for (path, file) in &app.files {
        let data = tokio::fs::read(file).await.map_err(|e| format!("{path}: {e}"))?;
        wire.write(&entry_header(&format!("Payload/{}/{path}", app.name), &data)).await?;
        wire.write(&data).await?;
    }
    // The start of the central directory: that's all of it.
    wire.write(b"PK\x01\x02").await?;
    wire.0.flush().await.map_err(|e| e.to_string())
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;
    use rsa::pkcs8::DecodePrivateKey;
    use std::sync::{Arc, LazyLock, Mutex};
    use tokio_rustls::rustls::{
        self,
        pki_types::{pem::PemObject, CertificateDer, PrivateKeyDer, PrivatePkcs8KeyDer, UnixTime},
        server::danger::{ClientCertVerified, ClientCertVerifier},
    };
    use tokio_rustls::TlsAcceptor;

    pub static HOST_KEY: LazyLock<RsaPrivateKey> = LazyLock::new(|| {
        RsaPrivateKey::from_pkcs8_der(include_bytes!("../testdata/p12/key.pk8")).unwrap()
    });
    const WATCH_KEY: &[u8] = include_bytes!("../testdata/p12/other-key.pk8");
    const LOCKDOWN_AT: u16 = 40001;
    const INSTALLER: u16 = 555;
    const INSTALLER_AT: u16 = 40002;

    /// A Watch, and the iPhone in front of it.
    #[derive(Default)]
    struct State {
        model: &'static str,
        /// How often it says that it's still asking its wearer.
        asks: usize,
        denies: bool,
        /// How many installs it refuses as busy, and what it says of the rest.
        busy: usize,
        refuses: Option<&'static str>,
        paired: Option<Dictionary>,
        pairings: usize,
        forwarded: Vec<(u16, String, bool)>,
        stopped: Vec<u16>,
        request: Dictionary,
        received: Vec<(String, Vec<u8>)>,
    }

    #[derive(Clone)]
    struct Watch(Arc<Mutex<State>>);

    impl Phone for Watch {
        async fn forward(&mut self, port: u16, service: &str, wifi: bool) -> Result<u16, String> {
            self.0.lock().unwrap().forwarded.push((port, service.into(), wifi));
            Ok(if port == LOCKDOWN_PORT { LOCKDOWN_AT } else { INSTALLER_AT })
        }

        async fn stop_forwarding(&mut self, port: u16) -> Result<(), String> {
            self.0.lock().unwrap().stopped.push(port);
            Ok(())
        }

        async fn connect(&mut self, port: u16) -> Result<Box<dyn ReadWrite>, String> {
            let (ours, theirs) = tokio::io::duplex(1 << 16);
            let (watch, wire) = (self.clone(), Wire(Box::new(theirs)));
            tokio::spawn(async move {
                match port {
                    LOCKDOWN_AT => watch.lockdown(wire).await,
                    _ => watch.installer(wire).await,
                }
            });
            Ok(Box::new(ours))
        }
    }

    /// Takes the client's certificate only when it's the one it paired with.
    #[derive(Debug)]
    struct OnlyHost(Vec<u8>);

    impl ClientCertVerifier for OnlyHost {
        fn root_hint_subjects(&self) -> &[rustls::DistinguishedName] {
            &[]
        }
        fn verify_client_cert(
            &self,
            end_entity: &CertificateDer<'_>,
            _: &[CertificateDer<'_>],
            _: UnixTime,
        ) -> Result<ClientCertVerified, rustls::Error> {
            if end_entity.as_ref() == self.0 {
                Ok(ClientCertVerified::assertion())
            } else {
                Err(rustls::Error::General("another host".into()))
            }
        }
        fn verify_tls12_signature(
            &self,
            message: &[u8],
            cert: &CertificateDer<'_>,
            dss: &rustls::DigitallySignedStruct,
        ) -> Result<rustls::client::danger::HandshakeSignatureValid, rustls::Error> {
            let algorithms = &provider().signature_verification_algorithms;
            rustls::crypto::verify_tls12_signature(message, cert, dss, algorithms)
        }
        fn verify_tls13_signature(
            &self,
            message: &[u8],
            cert: &CertificateDer<'_>,
            dss: &rustls::DigitallySignedStruct,
        ) -> Result<rustls::client::danger::HandshakeSignatureValid, rustls::Error> {
            let algorithms = &provider().signature_verification_algorithms;
            rustls::crypto::verify_tls13_signature(message, cert, dss, algorithms)
        }
        fn supported_verify_schemes(&self) -> Vec<rustls::SignatureScheme> {
            provider().signature_verification_algorithms.supported_schemes()
        }
    }

    fn provider() -> rustls::crypto::CryptoProvider {
        rustls::crypto::aws_lc_rs::default_provider()
    }

    impl Watch {
        fn new(model: &'static str) -> Self {
            Watch(Arc::new(Mutex::new(State { model, ..State::default() })))
        }

        /// TLS with the certificate the pairing gave the Watch, which has to fit
        /// the key it has.
        async fn secured(&self, wire: Wire) -> Wire {
            let record = self.0.lock().unwrap().paired.clone().unwrap();
            let cert = |key: &str| {
                CertificateDer::from_pem_slice(record[key].as_data().unwrap()).unwrap()
            };
            let key = PrivateKeyDer::Pkcs8(PrivatePkcs8KeyDer::from(WATCH_KEY.to_vec()));
            let config = rustls::ServerConfig::builder_with_provider(Arc::new(provider()))
                .with_safe_default_protocol_versions()
                .unwrap()
                .with_client_cert_verifier(Arc::new(OnlyHost(cert("HostCertificate").to_vec())))
                .with_single_cert(vec![cert("DeviceCertificate")], key)
                .unwrap();
            let tls = TlsAcceptor::from(Arc::new(config)).accept(wire.0).await.unwrap();
            Wire(Box::new(tls))
        }

        async fn lockdown(self, mut wire: Wire) {
            while let Ok(request) = wire.receive(Duration::from_secs(30)).await {
                let answer = self.answer(&request);
                let secure = answer.contains_key("EnableSessionSSL");
                if wire.send(answer).await.is_err() {
                    return;
                }
                if secure {
                    wire = self.secured(wire).await;
                }
            }
        }

        fn answer(&self, request: &Dictionary) -> Dictionary {
            let mut watch = self.0.lock().unwrap();
            let error = |why: &str| message([("Error", why.into())]);
            match text(request, "Request").unwrap() {
                "GetValue" => {
                    let key = RsaPrivateKey::from_pkcs8_der(WATCH_KEY).unwrap();
                    let public = RsaPublicKey::from(&key).to_pkcs1_der().unwrap();
                    match text(request, "Key").unwrap() {
                        "DevicePublicKey" => {
                            message([("Value", Value::Data(pem("RSA PUBLIC KEY", public.as_bytes())))])
                        }
                        "ProductType" => message([("Value", watch.model.into())]),
                        _ => error("MissingValue"),
                    }
                }
                "Pair" if watch.denies => error("UserDeniedPairing"),
                "Pair" if watch.asks > 0 => {
                    watch.asks -= 1;
                    error("PairingDialogResponsePending")
                }
                "Pair" => {
                    let record = request["PairRecord"].as_dictionary().unwrap().clone();
                    assert!(!record.keys().any(|key| key.contains("Private")), "our key was sent");
                    watch.paired = Some(record);
                    watch.pairings += 1;
                    Dictionary::new()
                }
                "StartSession" => match &watch.paired {
                    Some(record) if record["HostID"] == request["HostID"] => {
                        message([("EnableSessionSSL", true.into())])
                    }
                    _ => error("InvalidHostID"),
                },
                "StartService" => {
                    assert_eq!(text(request, "Service"), Some(ZIP_CONDUIT));
                    message([("Port", INSTALLER.into()), ("EnableServiceSSL", true.into())])
                }
                other => panic!("{other}"),
            }
        }

        async fn installer(self, wire: Wire) {
            let mut wire = self.secured(wire).await;
            let request = wire.receive(ANSWER_TIME).await.unwrap();
            let mut received = Vec::new();
            loop {
                let mut start = [0u8; 4];
                wire.0.read_exact(&mut start).await.unwrap();
                if &start == b"PK\x01\x02" {
                    break;
                }
                assert_eq!(&start, b"PK\x03\x04");
                let mut head = [0u8; 26];
                wire.0.read_exact(&mut head).await.unwrap();
                let long = |at: usize| u32::from_le_bytes(head[at..at + 4].try_into().unwrap());
                let short = |at: usize| u16::from_le_bytes(head[at..at + 2].try_into().unwrap());
                let mut rest = vec![0u8; short(22) as usize + short(24) as usize + long(18) as usize];
                wire.0.read_exact(&mut rest).await.unwrap();
                let name = String::from_utf8(rest[..short(22) as usize].to_vec()).unwrap();
                let data = rest[short(22) as usize + short(24) as usize..].to_vec();
                let mut crc = flate2::Crc::new();
                crc.update(&data);
                assert_eq!((long(10), long(14)), (crc.sum(), data.len() as u32), "{name}");
                received.push((name, data));
            }
            let progress = |entries: Dictionary| message([("InstallProgressDict", entries.into())]);
            let installing = progress(message([("Status", "InstallingApplication".into())]));
            wire.send(installing).await.unwrap();
            let error = {
                let mut watch = self.0.lock().unwrap();
                let busy = watch.busy > 0;
                watch.busy = watch.busy.saturating_sub(1);
                watch.request = request;
                watch.received = received;
                if busy { Some("IXErrorDomain Code=48") } else { watch.refuses }
            };
            let _ = match error {
                Some(why) => {
                    let failed =
                        [("Error", "Failed".into()), ("ErrorDescription", Value::from(why))];
                    wire.send(progress(message(failed))).await
                }
                None => wire.send(message([("Status", "DataComplete".into())])).await,
            };
            let _ = wire.receive(Duration::from_secs(1)).await;
        }
    }

    struct Folder(PathBuf);

    impl Drop for Folder {
        fn drop(&mut self) {
            let _ = std::fs::remove_dir_all(&self.0);
        }
    }

    const ARM64: [u8; 8] = [0xCF, 0xFA, 0xED, 0xFE, 0x0C, 0, 0, 1];
    const ARM64_32: [u8; 8] = [0xCE, 0xFA, 0xED, 0xFE, 0x0C, 0, 0, 2];

    /// A signed app with a Watch app whose program starts with `program`.
    fn signed_app(program: &[u8]) -> Folder {
        let root = std::env::temp_dir().join(format!("si-watch-{}", uuid().unwrap()));
        let watch = root.join("X.app/Watch/W.app");
        std::fs::create_dir_all(watch.join("PlugIns/E.appex")).unwrap();
        std::fs::write(watch.join("W"), program).unwrap();
        std::fs::write(watch.join("Info.plist"), b"info").unwrap();
        std::fs::write(watch.join("PlugIns/E.appex/E"), vec![7u8; 300_000]).unwrap();
        std::fs::write(root.join("X.app/Info.plist"), b"the iPhone's").unwrap();
        Folder(root)
    }

    async fn install_on(watch: &Watch, folder: &Folder) -> (Result<(), WatchError>, Vec<Step>) {
        install_unless(watch, folder, |_| false).await
    }

    /// As `install_on`, stopped once `stops` says so of the steps so far.
    async fn install_unless(
        watch: &Watch,
        folder: &Folder,
        stops: impl Fn(&[Step]) -> bool,
    ) -> (Result<(), WatchError>, Vec<Step>) {
        let steps = Mutex::new(Vec::new());
        let mut phone = watch.clone();
        let app = folder.0.join("X.app");
        let kept = folder.0.join("Watches");
        let step = |step| {
            let mut steps = steps.lock().unwrap();
            // Told again and again while it waits.
            if steps.last() != Some(&step) {
                steps.push(step);
            }
            !stops(&steps)
        };
        let result = install_through(&mut phone, &app, &kept, &step).await;
        (result, steps.into_inner().unwrap())
    }

    #[tokio::test]
    async fn pairs_once_and_installs_the_watch_app() {
        let (watch, folder) = (Watch::new("Watch7,5"), signed_app(&ARM64));
        watch.0.lock().unwrap().asks = 1;
        let (result, steps) = install_on(&watch, &folder).await;
        assert_eq!((result, steps), (Ok(()), vec![Step::Trust, Step::Installing]));
        {
            let state = watch.0.lock().unwrap();
            assert_eq!(
                state.forwarded,
                [(LOCKDOWN_PORT, LOCKDOWN.into(), false), (INSTALLER, ZIP_CONDUIT.into(), true)]
            );
            assert_eq!(state.stopped, [INSTALLER, LOCKDOWN_PORT]);
            assert_eq!(text(&state.request, "MediaSubdir"), Some("PublicStaging/W.app.ipa"));
            let names: Vec<_> = state.received.iter().map(|(name, _)| name.as_str()).collect();
            assert_eq!(
                names,
                [
                    "META-INF/",
                    "META-INF/com.apple.ZipMetadata.plist",
                    "Payload/W.app/Info.plist",
                    "Payload/W.app/PlugIns/E.appex/E",
                    "Payload/W.app/W",
                ]
            );
            assert_eq!(state.received[3].1, vec![7u8; 300_000]);
            let about: Dictionary = plist::from_bytes(&state.received[1].1).unwrap();
            assert_eq!(about["RecordCount"], Value::from(5));
            assert_eq!(about["StandardFilePerms"], Value::from(-32348));
            assert_eq!(about["TotalUncompressedBytes"], Value::from(4 + 8 + 300_000));
        }
        // The second time it's known.
        let (result, steps) = install_on(&watch, &folder).await;
        assert_eq!((result, steps), (Ok(()), vec![Step::Installing]));
        assert_eq!(watch.0.lock().unwrap().pairings, 1);

        // One that was erased since is paired with again.
        watch.0.lock().unwrap().paired = None;
        let (result, steps) = install_on(&watch, &folder).await;
        assert_eq!((result, steps), (Ok(()), vec![Step::Trust, Step::Installing]));
    }

    #[tokio::test]
    async fn stops_waiting_when_it_is_told_to() {
        let (watch, folder) = (Watch::new("Watch7,5"), signed_app(&ARM64));
        watch.0.lock().unwrap().asks = u32::MAX as _;
        let (result, steps) = install_unless(&watch, &folder, |_| true).await;
        assert_eq!((result, steps), (Err(WatchError::Stopped), vec![Step::Trust]));
        assert_eq!(watch.0.lock().unwrap().stopped, [LOCKDOWN_PORT]);
        // Trusted, and then stopped before the app is sent.
        watch.0.lock().unwrap().asks = 0;
        let installing = |steps: &[Step]| steps.contains(&Step::Installing);
        let (result, _) = install_unless(&watch, &folder, installing).await;
        assert_eq!(result, Err(WatchError::Stopped));
        assert!(watch.0.lock().unwrap().received.is_empty());
    }

    #[tokio::test]
    async fn a_watch_that_does_not_run_the_app_is_not_paired_with() {
        let watch = Watch::new("Watch6,1");
        let (result, steps) = install_on(&watch, &signed_app(&ARM64)).await;
        assert!(matches!(result, Err(WatchError::TooOld(_))), "{result:?}");
        assert!(steps.is_empty());
        assert_eq!(watch.0.lock().unwrap().stopped, [LOCKDOWN_PORT]);
        // The same Watch runs one with arm64_32 code.
        assert_eq!(install_on(&watch, &signed_app(&ARM64_32)).await.0, Ok(()));
    }

    #[tokio::test]
    async fn waits_for_another_install_and_says_why_one_failed() {
        let (watch, folder) = (Watch::new("Watch7,5"), signed_app(&ARM64));
        watch.0.lock().unwrap().busy = 1;
        assert_eq!(install_on(&watch, &folder).await.0, Ok(()));

        watch.0.lock().unwrap().refuses = Some("not allowed");
        let why = Err(WatchError::Failed("Failed: not allowed".into()));
        assert_eq!(install_on(&watch, &folder).await.0, why);
    }

    #[tokio::test]
    async fn a_wearer_who_does_not_trust_ends_it() {
        let (watch, folder) = (Watch::new("Watch7,5"), signed_app(&ARM64));
        watch.0.lock().unwrap().denies = true;
        let (result, _) = install_on(&watch, &folder).await;
        assert_eq!(
            result,
            Err(WatchError::Failed("the Watch didn't pair: UserDeniedPairing".into()))
        );
        assert!(!folder.0.join("Watches").exists());
    }

    #[tokio::test]
    async fn an_app_without_a_watch_app_reaches_for_nothing() {
        let (watch, folder) = (Watch::new("Watch7,5"), signed_app(&ARM64));
        std::fs::remove_dir_all(folder.0.join("X.app/Watch")).unwrap();
        assert!(install_on(&watch, &folder).await.0.is_err());
        assert!(watch.0.lock().unwrap().forwarded.is_empty());
    }

    #[test]
    fn tells_which_watches_run_a_program() {
        assert!(has_arm64_32(&ARM64_32));
        assert!(!has_arm64_32(&ARM64));
        assert!(!has_arm64_32(b"text"));
        let mut universal = 0xCAFE_BABEu32.to_be_bytes().to_vec();
        universal.extend(2u32.to_be_bytes());
        universal.extend(0x0100_000Cu32.to_be_bytes());
        universal.extend([0; 16]);
        assert!(!has_arm64_32(&universal));
        universal.extend(CPU_ARM64_32.to_be_bytes());
        universal.extend([0; 16]);
        assert!(has_arm64_32(&universal));
        assert_eq!(model_number("Watch7,5"), Some(7));
        assert_eq!(model_number("Watch10,1"), Some(10));
        assert_eq!(model_number("iPhone17,3"), None);
    }
}
