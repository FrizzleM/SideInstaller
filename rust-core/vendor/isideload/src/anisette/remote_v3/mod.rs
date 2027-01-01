// Public so the anisette identity can be read back out of storage and handed to
// another AltStore-family app (SideInstaller's Account.sideconf seeding).
pub mod state;

use std::collections::{BTreeMap, BTreeSet};
use std::sync::{Arc, Mutex};
use std::time::{SystemTime, UNIX_EPOCH};

use base64::prelude::*;
use plist_macro::plist;
use reqwest::header::{CONTENT_TYPE, HeaderMap, HeaderValue};
use rootcause::prelude::*;
use serde::{Deserialize, Serialize};
use tokio::time::{Duration, timeout};
use tokio_tungstenite::tungstenite::Message;
use tracing::{debug, info, warn};

use crate::SideloadError;
use crate::anisette::remote_v3::state::AnisetteState;
use crate::anisette::{
    AnisetteClientInfo, AnisetteData, AnisetteProvider, ClientConfig, is_not_provisioned,
};
use crate::auth::grandslam::{GrandSlam, GrandSlamErrorChecker};
use crate::util::plist::PlistDataExtract;
use crate::util::storage::{SideloadingStorage, new_storage};
use futures_util::{SinkExt, StreamExt};

pub const DEFAULT_ANISETTE_V3_URL: &str = "https://new.ani.sidestore.io";

/// The key of the anisette identity made before identities were kept per
/// server, and of the first one made since.
pub const LEGACY_STATE_KEY: &str = "anisette_state";

/// Which identity each anisette server takes (`Slots`).
const SLOTS_KEY: &str = "anisette_slots.json";

/// What GrandSlam is told the client is when the server's own client info
/// can't be used: a Windows PC, as iTunes reports it, with akd's user agent.
///
/// Since 2026-10-12 GrandSlam refuses a Mac with -80045 ("This action cannot be
/// completed at this time") on servers that make anisette data with Apple's
/// Android ADI library, and since 2026-10-15 it answers the Android phone used
/// in between with HTTP 503. The Windows PC gets through on those servers too
/// (only Apple's leniency allows it), and it is what the servers on the
/// Windows ADI library (ani.jkcoxson.com, win.ani.sidestore.io,
/// ani2.stikstore.app) hand out themselves.
pub const WINDOWS_CLIENT_INFO: &str =
    "<PC> <Windows;6.2(0,0);9200> <com.apple.AuthKit/1 (com.apple.iTunes/12.12.4.1)>";
const AKD_USER_AGENT: &str = "akd/1.0 CFNetwork/808.1.4";

/// What GrandSlam is told the client is on a server on Apple's macOS ADI
/// library that names a Mac Apple turns away, one older than macOS 10.13 or
/// one whose OS is spelled `macOS`: a current Mac, a MacBookPro18,3 on macOS
/// 26.6, with the user agent SideStore sends for it.
///
/// The macOS-ADI servers (new.ani.sidestore.io, mac-ani.jkcoxson.com,
/// ani.iloader.app, ani3.stikstore.app, and since about 2026-10-22
/// ani.jkcoxson.com and ani2.stikstore.app) all name
/// `<MacBookPro13,3> <Mac OS X;10.12.6;16G29>`, and Apple has answered that Mac
/// with -23782 for some accounts ("A Mac with macOS version 10.13 or later is
/// required", SideInstaller issue #89) and asked others for a code by text it
/// then wouldn't send (2026-10-16). Since Apple started answering anisette
/// from its Android library with -80046 at the token request (2026-10-21),
/// the working route is these servers with a newer Mac.
///
/// From SideInstaller 1.6.1 to 2.1.0 that Mac was SideStore's default,
/// `<MacBookPro18,3> <macOS;26.6;25F84>`, and real accounts signed in as it
/// (1.6.1 was tried with one). Since 2026-11-20 (about 02:20 UTC) Apple's edge
/// answers GsService2 with HTTP 503 for every client that names its OS
/// `macOS`, whatever the version, server or identity (SideInstaller
/// #146–#161, siboot #153; anisette.lillq.me's hourly probes show the same).
/// `Mac OS X` is the one spelling it lets through, and it's what Apple's own
/// frameworks send on every macOS version (AltStore #1875, from AltServer on
/// macOS 15.8.1), so this is the same Mac with that spelling.
///
/// SideInstaller 2.1.1 reported Catalina's Mac instead
/// (`<MacBookPro16,1> <Mac OS X;10.15.7;19H2>`), taking it for the newest to
/// say `Mac OS X`; it was never tried with a real account. iLoader 2.4.2 went
/// back to the servers' Sierra Mac, and its users then got `secondaryAuth`
/// with 403s from the trusted-number and text-message pages, or -22410 and
/// -23782, as SideInstaller's did on 2026-10-16; with a current Mac spelled
/// this way (macOS 26.6, 27.2.1 or 27.3) they got the code on their devices
/// and signed in (iLoader #1203, #1205, #1304; SideStore #1745).
pub const CURRENT_MAC_CLIENT_INFO: &str =
    "<MacBookPro18,3> <Mac OS X;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
pub const CURRENT_MAC_USER_AGENT: &str = "AuthKit/1 (Macintosh; OS X 26.6) (com.apple.akd/1.0)";

/// The serial number a new anisette identity is made with (`X-Apple-I-SRL-NO`
/// in both provisioning requests), unless one is set by hand.
///
/// Since December 2026 Apple refuses most identities made without one at the
/// first sign-in request (-29004). Measured 2026-12-28: it took 30 of 30 made
/// with `C02000000000`, and 4 of 105 made without. Since 2027-01-01 Apple
/// answers every sign-in that sends that one with -20970, whatever the address,
/// and upstream `isideload` (`be83b0a`, iLoader 2.4.9) switched to
/// `C02000010000`. Sending one at sign-in only changes nothing. An identity made with it signs in with
/// it too (`AnisetteState::serial_number`), as in iLoader and SideStore, which
/// got real accounts in that way: Apple can refuse one that signs in as another
/// device than it was made as (-22410), and one from before had none.
///
/// It's the one upstream sends, and still no real Mac's: the fourth character
/// of a 12-character one is always a letter.
pub const PROVISIONING_SERIAL: &str = "C02000010000";

/// How many identities with `PROVISIONING_SERIAL` Apple may refuse in one
/// sign-in, or refuse to make, before the next are made without it. Every
/// sideloader sends the same one, so Apple can stop taking it, and then the old
/// odds are better.
const SERIAL_TRIES: usize = 2;

/// True if Apple turned down a request in `report`: an error number, or an HTTP
/// error, as its edge has given clients it blocks (`CURRENT_MAC_CLIENT_INFO`).
fn refused_by_apple(report: &Report) -> bool {
    report.iter_reports().any(|cause| {
        matches!(
            cause.downcast_current_context::<SideloadError>(),
            Some(SideloadError::AuthWithMessage(..))
        ) || cause
            .downcast_current_context::<reqwest::Error>()
            .is_some_and(|e| e.is_status())
    })
}

/// Device and OS of the stock client info of anisette-v3-server and of
/// AltServer/omnisette. Servers hand these out whatever library they run, and
/// every public server that does runs Apple's Android ADI library, so the Mac
/// they name is one they aren't. Most still name `com.apple.dt.Xcode` too,
/// which Apple's GSA edge has answered with HTTP 503 since September 2026.
const STOCK_CLIENTS: [&str; 2] = [
    "<MacBookPro13,2> <macOS;13.1;22C65>",
    "<MacBookPro15,1> <Mac OS X;10.15.2;19C57>",
];

/// The client info to tell GrandSlam, given what the server hands out.
///
/// The server's own, unless it is a stock one or an Android phone's (which
/// Apple answers with 503): then `WINDOWS_CLIENT_INFO`; or a Mac older than
/// macOS 10.13, as most macOS-ADI servers name, or one spelled `macOS`, which
/// Apple's edge answers with 503: then `CURRENT_MAC_CLIENT_INFO`.
/// jkcoxson's servers name such a Mac since December 2026
/// (`<Mac15,7> <macOS;27.0;26A5378j>`), and every sign-in through them got
/// the 503. It isn't only respelled: the macOS-ADI servers take each other's
/// identities, and an identity only signs in as the client it was provisioned
/// as (`Slots::fits`), so they all report the same Mac.
/// A server that hands out something else made it for the library it runs,
/// as the Windows-ADI servers do, and so will anisette v4's server-chosen
/// client.
pub fn client_info_to_use(advertised: &AnisetteClientInfo) -> AnisetteClientInfo {
    let client = advertised.client_info.trim();
    if client.is_empty() || android_adi(advertised) {
        return AnisetteClientInfo {
            client_info: WINDOWS_CLIENT_INFO.to_string(),
            user_agent: AKD_USER_AGENT.to_string(),
            xcode_version: None,
        };
    }
    if client.contains("<macOS;") || mac_version(client).is_some_and(|version| version < (10, 13)) {
        return AnisetteClientInfo {
            client_info: CURRENT_MAC_CLIENT_INFO.to_string(),
            user_agent: CURRENT_MAC_USER_AGENT.to_string(),
            xcode_version: None,
        };
    }
    let user_agent = advertised.user_agent.trim();
    AnisetteClientInfo {
        client_info: client.to_string(),
        user_agent: if user_agent.is_empty() { AKD_USER_AGENT } else { user_agent }.to_string(),
        xcode_version: None,
    }
}

/// `info` with what's set by hand in its place. A client info set by hand goes
/// with the current Mac's user agent when none is.
fn with_config(info: AnisetteClientInfo, config: &ClientConfig) -> AnisetteClientInfo {
    let mut info = info;
    if !config.client_info.is_empty() {
        info.client_info = config.client_info.clone();
        info.user_agent = CURRENT_MAC_USER_AGENT.to_string();
    }
    if !config.user_agent.is_empty() {
        info.user_agent = config.user_agent.clone();
    }
    if !config.xcode_version.is_empty() {
        info.xcode_version = Some(config.xcode_version.clone());
    }
    info
}

/// Whether `device`, what an identity was provisioned as, has anything set by
/// hand in it (`ClientConfig::device`, which goes on lines of its own).
fn by_hand(device: &str) -> bool {
    device.contains('\n')
}

/// Whether a server that hands out `advertised` makes its anisette data with
/// Apple's Android ADI library: it names a stock client or an Android phone,
/// as every server that runs anisette-v3-server or omnisette on that library
/// does.
///
/// Since 2026-10-21 Apple lets a sign-in through such a server get as far as
/// the password and the second factor, then refuses the developer token with
/// -80046, "This action cannot be completed at this time", whatever device it
/// names (xtool #378, iPASide #10, SideStore #1685/#1686). SideInstaller's
/// sign-in doesn't log in through one any more.
pub fn android_adi(advertised: &AnisetteClientInfo) -> bool {
    let client = advertised.client_info.trim();
    STOCK_CLIENTS.iter().any(|s| client.starts_with(s)) || client.contains("<Android;")
}

/// The macOS version a client info names, as (major, minor), if it names a Mac.
fn mac_version(client: &str) -> Option<(u32, u32)> {
    let rest = ["<macOS;", "<Mac OS X;"]
        .iter()
        .find_map(|marker| client.split_once(marker).map(|(_, rest)| rest))?;
    let version = rest.split([';', '>']).next()?.trim();
    let mut parts = version.split('.').map(|part| part.parse::<u32>().ok());
    let major = parts.next()??;
    let minor = parts.next().flatten().unwrap_or(0);
    Some((major, minor))
}

/// Whether `client` is a Mac on macOS 10.13 or later, as `CURRENT_MAC_CLIENT_INFO`.
pub fn is_current_mac(client: &str) -> bool {
    mac_version(client).is_some_and(|version| version >= (10, 13))
}

/// Which stored anisette identity each server takes.
///
/// An identity (`AnisetteState`) is provisioned through one server and works
/// with every server on the same ADI library. Servers on another library
/// answer it with ADI error -45061, "not provisioned": Apple's Android library
/// and its Windows one each refuse the other's. Keeping one identity per
/// library, and remembering which one a server took, lets sign-in move between
/// them without provisioning again. A new identity is a new machine to Apple,
/// so it costs a second-factor prompt, and a saved developer token only works
/// with the identity it was issued to.
#[derive(Serialize, Deserialize, Default, Debug)]
struct Slots {
    /// Server URL (no trailing slash) → key of the identity it took.
    #[serde(default)]
    servers: BTreeMap<String, String>,
    /// Identity key → Unix seconds it last worked.
    #[serde(default)]
    used: BTreeMap<String, u64>,
    /// Identity key → the client info provisioning reported, then what was set
    /// by hand of the device (`ClientConfig::device`). Identities made before
    /// SideInstaller 1.6.1 have none.
    #[serde(default)]
    provisioned_as: BTreeMap<String, String>,
    /// Keys of identities Apple has refused at a full sign-in (-29004, see
    /// `RemoteV3AnisetteProvider::refuse_identity`), kept only for a developer
    /// token issued to them earlier.
    #[serde(default)]
    refused: BTreeSet<String>,
}

impl Slots {
    fn load(storage: &dyn SideloadingStorage) -> Self {
        match storage.retrieve_data(SLOTS_KEY) {
            Ok(Some(raw)) if !raw.is_empty() => serde_json::from_slice(&raw).unwrap_or_else(|e| {
                warn!("Couldn't read which anisette identity each server takes ({e}); starting over");
                Slots::default()
            }),
            _ => Slots::default(),
        }
    }

    fn save(&self, storage: &dyn SideloadingStorage) -> Result<(), Report> {
        storage.store_data(SLOTS_KEY, &serde_json::to_vec(self)?)
    }

    /// Stored identities to try with a server that has none yet: the most
    /// recently used first, then the one from before identities were kept per
    /// server.
    fn candidates(&self, skip: &[String]) -> Vec<String> {
        let mut keys: Vec<(&String, &u64)> = self.used.iter().collect();
        keys.sort_by(|a, b| b.1.cmp(a.1));
        let mut out: Vec<String> = keys.into_iter().map(|(k, _)| k.clone()).collect();
        if !out.iter().any(|k| k == LEGACY_STATE_KEY) {
            out.push(LEGACY_STATE_KEY.to_string());
        }
        out.retain(|k| !skip.contains(k));
        out
    }

    /// A key no identity is stored under.
    fn new_key(&self, taken: impl Fn(&str) -> bool) -> String {
        if !self.used.contains_key(LEGACY_STATE_KEY) && !taken(LEGACY_STATE_KEY) {
            return LEGACY_STATE_KEY.to_string();
        }
        (2..)
            .map(|n| format!("{LEGACY_STATE_KEY}_{n}"))
            .find(|k| !self.used.contains_key(k) && !taken(k))
            .expect("an unused key")
    }

    fn assign(&mut self, server: &str, key: &str) {
        self.servers.insert(server.to_string(), key.to_string());
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .map(|d| d.as_secs())
            .unwrap_or(0);
        self.used.insert(key.to_string(), now);
    }

    /// Whether the identity `key` can sign in reporting `client`. For a saved
    /// token any can. With `full` (a full sign-in, see
    /// `RemoteV3AnisetteProvider::require_current_mac_identity`), one Apple has
    /// refused can't, and with `client` a current Mac, only an identity
    /// provisioned as that same client can.
    /// Apple answers a sign-in that reports another client than the identity
    /// was provisioned as with -22410, "This action could not be completed",
    /// until it's provisioned again: iLoader's users after their client info
    /// went from 10.12.6 to 27.2.1 (iLoader #1304), SideStore's after `macOS`
    /// became `Mac OS X` (AltStore #1875). So one made as another Mac (the
    /// servers' old one before 1.6.1, macOS 26.6 spelled `macOS` until 2.1.0,
    /// 2.1.1's Catalina) is left for its saved token, and the sign-in
    /// provisions a new one, as SideStore's "Reset adi.pb" does once the
    /// client info has changed.
    /// `client` is the whole device reported: with anything set by hand in it
    /// (`by_hand`), only an identity made as that very device fits, and such an
    /// identity fits no other.
    fn fits(&self, key: &str, client: &str, full: bool) -> bool {
        if !full {
            return true;
        }
        let made_as = self.provisioned_as.get(key).map(|c| c.trim());
        !self.refused.contains(key)
            && if is_current_mac(client) || by_hand(client) {
                made_as == Some(client.trim())
            } else {
                !made_as.is_some_and(by_hand)
            }
    }

    /// Forgets `key` altogether.
    fn remove(&mut self, key: &str) {
        self.servers.retain(|_, k| k != key);
        self.used.remove(key);
        self.provisioned_as.remove(key);
        self.refused.remove(key);
    }
}

/// What the anisette server at `url` says it is (`/v3/client_info`), as it
/// says it: `client_info_to_use` tells what Apple is told instead.
pub async fn advertised_client_info(url: &str) -> Result<AnisetteClientInfo, Report> {
    let client = reqwest::ClientBuilder::new()
        .build()
        .context("Failed to build HTTP client")?;
    ask_client_info(&client, url).await
}

async fn ask_client_info(client: &reqwest::Client, url: &str) -> Result<AnisetteClientInfo, Report> {
    Ok(client
        .get(format!("{url}/v3/client_info"))
        .timeout(Duration::from_secs(30))
        .send()
        .await
        .context("Failed to ask the anisette server for its client info")?
        .error_for_status()
        .context("The anisette server answered /v3/client_info with an error")?
        .json::<AnisetteClientInfo>()
        .await
        .context("Failed to read the anisette server's client info")?)
}

fn server_key(url: &str) -> String {
    url.trim().trim_end_matches('/').to_string()
}

/// The storage key of the anisette identity the server at `url` took last, or
/// `LEGACY_STATE_KEY` if it hasn't taken one. A developer token belongs to the
/// identity it was issued to, so whatever is handed on with a token should be
/// read from here.
pub fn state_key_for(storage: &dyn SideloadingStorage, url: &str) -> String {
    Slots::load(storage)
        .servers
        .remove(&server_key(url))
        .unwrap_or_else(|| LEGACY_STATE_KEY.to_string())
}

pub struct RemoteV3AnisetteProvider {
    pub state: Option<AnisetteState>,
    /// Storage key of `state`.
    state_key: Option<String>,
    url: String,
    storage: Box<dyn SideloadingStorage>,
    serial_number: String,
    client: reqwest::Client,
    /// What's set by hand of the device reported.
    config: ClientConfig,
    /// `client_info_to_use` of what the server hands out, once asked, with
    /// `config` over it.
    client_info: Mutex<Option<AnisetteClientInfo>>,
    /// `android_adi` of what the server hands out, once asked.
    android_adi: Mutex<Option<bool>>,
    /// This is a full sign-in, not a saved token's use: set by
    /// `require_current_mac_identity`; see `Slots::fits`.
    full_sign_in: bool,
    /// The key of the identity this provider provisioned last. Nothing has
    /// signed in with it until this sign-in goes through.
    made: Option<String>,
    /// How often Apple has refused an identity with `PROVISIONING_SERIAL`, or to
    /// make one.
    serial_refusals: usize,
}

impl RemoteV3AnisetteProvider {
    /// Create a new RemoteV3AnisetteProvider with the given URL and config path
    ///
    /// # Arguments
    /// - `url`: The URL of the remote anisette service
    /// - `storage`: The storage backend for anisette data
    /// - `serial_number`: The serial number of the device
    pub fn new(
        url: &str,
        storage: Box<dyn SideloadingStorage>,
        serial_number: String,
    ) -> Result<Self, Report> {
        Ok(Self {
            state: None,
            state_key: None,
            url: url.to_string(),
            storage,
            serial_number,
            client: reqwest::ClientBuilder::new()
                .build()
                .context("Failed to build HTTP client")?,
            config: ClientConfig::default(),
            client_info: Mutex::new(None),
            android_adi: Mutex::new(None),
            full_sign_in: false,
            made: None,
            serial_refusals: 0,
        })
    }

    pub fn default() -> Result<Self, Report> {
        Self::new(
            DEFAULT_ANISETTE_V3_URL,
            Box::new(new_storage()),
            "0".to_string(),
        )
    }

    pub fn set_url(mut self, url: &str) -> RemoteV3AnisetteProvider {
        self.url = url.to_string();
        self.client_info = Mutex::new(None);
        self.android_adi = Mutex::new(None);
        self
    }

    pub fn set_storage(mut self, storage: Box<dyn SideloadingStorage>) -> RemoteV3AnisetteProvider {
        self.storage = storage;
        self
    }

    pub fn set_serial_number(mut self, serial_number: String) -> RemoteV3AnisetteProvider {
        self.serial_number = serial_number;
        self
    }

    /// Reports `config`'s fields in place of this crate's own values.
    pub fn set_client_config(mut self, config: ClientConfig) -> RemoteV3AnisetteProvider {
        self.config = config;
        self.client_info = Mutex::new(None);
        self
    }

    /// Storage key of the identity in use, once one is.
    pub fn state_key(&self) -> Option<&str> {
        self.state_key.as_deref()
    }
}

#[async_trait::async_trait]
impl AnisetteProvider for RemoteV3AnisetteProvider {
    async fn get_anisette_data(&self) -> Result<AnisetteData, Report> {
        self.fetch_headers(None).await
    }

    async fn resync(&self, sim: &str) -> Result<AnisetteData, Report> {
        self.fetch_headers(Some(sim)).await
    }

    /// The server's `/v3/client_info` through `client_info_to_use`, asked once,
    /// with what's set by hand in its place.
    async fn get_client_info(&self) -> Result<AnisetteClientInfo, Report> {
        if let Some(info) = self.cached_client_info() {
            return Ok(info);
        }
        let advertised = ask_client_info(&self.client, &self.url).await?;
        let info = with_config(client_info_to_use(&advertised), &self.config);
        if !self.config.client_info.is_empty() {
            info!("Client info: {}, set by hand", info.client_info);
        } else if info.client_info == advertised.client_info.trim() {
            info!("Client info: {}, as the anisette server suggests", info.client_info);
        } else {
            info!(
                "Client info: {} (the anisette server suggests {})",
                info.client_info, advertised.client_info
            );
        }
        *self
            .android_adi
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner()) = Some(android_adi(&advertised));
        *self
            .client_info
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner()) = Some(info.clone());
        Ok(info)
    }

    fn runs_android_adi(&self) -> bool {
        self.android_adi
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner())
            .unwrap_or(false)
    }

    fn require_current_mac_identity(&mut self) {
        if !self.full_sign_in {
            self.full_sign_in = true;
            // Whatever was picked so far went by the old rule: pick again.
            self.state = None;
            self.state_key = None;
        }
    }

    /// Since about 2026-12-20 Apple refuses many newly provisioned identities
    /// at the first sign-in request, with -29004, "possible environment
    /// mismatch": half of them on 2026-12-24, eleven in twelve the day after,
    /// unless they were made with a serial number (`PROVISIONING_SERIAL`).
    /// The answer belongs to the identity: it stays the same however often
    /// it's asked, through whichever server and whatever client is reported,
    /// while another identity has the same chance again. One made in this
    /// sign-in is deleted, as nothing was ever
    /// issued to it; one from before is only marked, for the token it may have.
    fn refuse_identity(&mut self) -> bool {
        self.full_sign_in = true;
        if self
            .state
            .take()
            .is_some_and(|state| state.serial_number.as_deref() == Some(PROVISIONING_SERIAL))
        {
            self.serial_refusals += 1;
        }
        let Some(key) = self.state_key.take() else {
            return false;
        };
        let mut slots = Slots::load(self.storage.as_ref());
        if self.made.as_ref() == Some(&key) {
            self.made = None;
            slots.remove(&key);
            if let Err(e) = self.storage.delete(&key) {
                warn!("Couldn't delete the anisette identity Apple refused: {e}");
                slots.refused.insert(key);
            }
        } else {
            slots.refused.insert(key);
        }
        if let Err(e) = slots.save(self.storage.as_ref()) {
            // Without the note the same identity would be picked again.
            warn!("Couldn't save that Apple refused this anisette identity: {e}");
            return false;
        }
        true
    }

    fn needs_provisioning(&self) -> Result<bool, Report> {
        Ok(self.state.as_ref().is_none_or(|state| !state.is_provisioned()))
    }

    /// Picks the identity for this server (see `Slots`): the one it took last
    /// time; else the first stored one it takes; else a new one, provisioned
    /// through it. With `rejected`, the identity in use is left out. Only
    /// identities that `Slots::fits` the client this server reports are
    /// picked.
    async fn provision(&mut self, gs: Arc<GrandSlam>, rejected: bool) -> Result<(), Report> {
        let client = self.get_client_info().await?.client_info + &self.config.device();
        let mut slots = Slots::load(self.storage.as_ref());
        let server = server_key(&self.url);
        let mut skip = Vec::new();
        if rejected {
            if let Some(key) = self.state_key.take() {
                if slots.servers.get(&server) == Some(&key) {
                    slots.servers.remove(&server);
                }
                skip.push(key);
            }
            self.state = None;
        }

        if let Some(key) = slots.servers.get(&server).cloned()
            && !skip.contains(&key)
        {
            if !slots.fits(&key, &client, self.full_sign_in) {
                if slots.refused.contains(&key) {
                    info!("Apple has refused anisette identity {key} before; using another");
                } else {
                    info!(
                        "Anisette identity {key} wasn't provisioned as the Mac this sign-in reports; using another"
                    );
                }
                skip.push(key);
            } else if let Some(state) = self.load_state(&key) {
                if let Some(old) = self.retired_serial(&state) {
                    info!(
                        "Anisette identity {key} was made with a retired serial number ({old}); using another"
                    );
                    skip.push(key);
                } else {
                    debug!("Anisette identity: {key}, which this server took before");
                    return self.use_state(&mut slots, &server, key, state);
                }
            } else {
                slots.servers.remove(&server);
            }
        }

        for key in slots.candidates(&skip) {
            if !slots.fits(&key, &client, self.full_sign_in) {
                continue;
            }
            let Some(state) = self.load_state(&key) else {
                continue;
            };
            if let Some(old) = self.retired_serial(&state) {
                info!(
                    "Anisette identity {key} was made with a retired serial number ({old}); using another"
                );
                continue;
            }
            match self.fetch_headers_for(&state, None).await {
                Ok(_) => {
                    info!("Anisette identity: {key}, which this server takes");
                    return self.use_state(&mut slots, &server, key, state);
                }
                Err(e) if is_not_provisioned(&e) => {
                    info!("Anisette identity {key} isn't provisioned with this server");
                }
                Err(e) => {
                    return Err(e.context("Failed to check a stored anisette identity").into());
                }
            }
        }

        let key = slots.new_key(|k| self.load_state(k).is_some());
        let mut state = self.new_state();
        info!(
            "Provisioning a new anisette identity ({key}) with this server{}",
            match self.config_for(&state).serial_number.as_str() {
                "" => ", without a serial number",
                _ => "",
            }
        );
        let mut provisioned = self.provision_state(&mut state, gs.clone()).await;
        if state.serial_number.is_some() && provisioned.as_ref().is_err_and(refused_by_apple) {
            // Counts once, as it may be a passing error: Apple refuses most
            // made without, and then the next is made with one again.
            warn!("Apple turned down a new anisette identity with a serial number; making it without");
            self.serial_refusals += 1;
            state = AnisetteState::new();
            provisioned = self.provision_state(&mut state, gs).await;
        }
        provisioned.context("Failed to provision")?;
        // Checked before it's kept, so a server that can't use what it
        // provisioned doesn't leave identities behind.
        self.fetch_headers_for(&state, None)
            .await
            .context("The anisette server refused the identity it just provisioned")?;
        self.store_state(&key, &state)?;
        slots.provisioned_as.insert(key.clone(), client);
        slots.refused.remove(&key);
        self.made = Some(key.clone());
        self.use_state(&mut slots, &server, key, state)
    }
}

impl RemoteV3AnisetteProvider {
    fn cached_client_info(&self) -> Option<AnisetteClientInfo> {
        self.client_info
            .lock()
            .unwrap_or_else(|poisoned| poisoned.into_inner())
            .clone()
    }

    /// The provisioned identity stored under `key`, if there is one.
    fn load_state(&self, key: &str) -> Option<AnisetteState> {
        let raw = self.storage.retrieve_data(key).ok().flatten()?;
        if raw.is_empty() {
            return None;
        }
        match plist::from_bytes::<AnisetteState>(&raw) {
            Ok(state) if state.is_provisioned() => Some(state),
            Ok(_) => None,
            Err(e) => {
                warn!("Couldn't read the anisette identity stored as {key}: {e}");
                None
            }
        }
    }

    fn store_state(&self, key: &str, state: &AnisetteState) -> Result<(), Report> {
        let mut writer = std::io::BufWriter::new(Vec::new());
        plist::to_writer_xml(&mut writer, state)?;
        self.storage.store_data(key, &writer.into_inner()?)?;
        Ok(())
    }

    fn use_state(
        &mut self,
        slots: &mut Slots,
        server: &str,
        key: String,
        state: AnisetteState,
    ) -> Result<(), Report> {
        slots.assign(server, &key);
        if let Err(e) = slots.save(self.storage.as_ref()) {
            warn!("Couldn't save which anisette identity this server takes: {e}");
        }
        self.state = Some(state);
        self.state_key = Some(key);
        Ok(())
    }

    /// Headers from `/v3/get_headers` for the identity in use.
    async fn fetch_headers(&self, sim: Option<&str>) -> Result<AnisetteData, Report> {
        let state = self
            .state
            .as_ref()
            .filter(|state| state.is_provisioned())
            .ok_or(SideloadError::AnisetteNotProvisioned)?;
        self.fetch_headers_for(state, sim).await
    }

    /// Headers from `/v3/get_headers` for `state`. With `sim`, the server first
    /// applies the resync data GrandSlam sent with an hsc 434 (upstream 0.4.5's
    /// request: `sim` plus the device ID and local user ID). An identity the
    /// server isn't provisioned with fails with
    /// `SideloadError::AnisetteNotProvisioned`.
    async fn fetch_headers_for(
        &self,
        state: &AnisetteState,
        sim: Option<&str>,
    ) -> Result<AnisetteData, Report> {
        let adi_pb = state
            .adi_pb
            .as_ref()
            .ok_or(SideloadError::AnisetteNotProvisioned)?;
        let client_info = self.get_client_info().await?;

        let mut body = serde_json::json!({
            "identifier": BASE64_STANDARD.encode(state.keychain_identifier),
            "adi_pb": BASE64_STANDARD.encode(adi_pb),
        });
        if let Some(sim) = sim {
            body["sim"] = serde_json::Value::String(sim.to_string());
            body["device_id"] = serde_json::Value::String(self.device_id(state));
            body["md_lu"] = serde_json::Value::String(self.local_user_id(state));
        }

        // Answered in under a second when a server is well. On 2026-10-23
        // new.ani.sidestore.io answered about one request in three with HTTP
        // 502 and left others unanswered for a minute: a 5xx is asked again
        // (a sign-in makes several of these requests, and one failing ends
        // the attempt), and a silent server is given up on sooner, so the
        // sign-in moves to a server on the same library, which takes the same
        // identity.
        let mut asked = 0;
        let headers = loop {
            asked += 1;
            let response = self
                .client
                .post(format!("{}/v3/get_headers", self.url))
                .header(CONTENT_TYPE, "application/json")
                .body(body.to_string())
                .timeout(Duration::from_secs(20))
                .send()
                .await?;
            if response.status().is_server_error() && asked < 3 {
                warn!("The anisette server answered {}; asking again", response.status());
                tokio::time::sleep(Duration::from_secs(1)).await;
                continue;
            }
            break response
                .error_for_status()?
                .json::<AnisetteHeaders>()
                .await?;
        };

        match headers {
            AnisetteHeaders::Headers {
                machine_id,
                one_time_password,
                routing_info,
            } => {
                let data = AnisetteData {
                    machine_id,
                    one_time_password,
                    routing_info: match self.config.routing_info.as_str() {
                        "" => routing_info,
                        by_hand => by_hand.to_string(),
                    },
                    _device_description: client_info.client_info.clone(),
                    device_unique_identifier: self.device_id(state),
                    _local_user_id: self.local_user_id(state),
                    config: self.config_for(state),
                    generated_at: SystemTime::now(),
                };

                Ok(data)
            }
            // "ADI Login error: -45061" from the Windows-ADI servers,
            // "provision.adi.ADIException: not provisioned (-45061)" from the
            // Android-ADI ones. "adi_pb too large" is how the macOS-ADI
            // servers answer an identity anisette.lillq.me provisioned (10 KB,
            // where theirs are under 1 KB; 2026-11-21): one made for other
            // servers, as -45061 says, which another stored one may fit.
            AnisetteHeaders::GetHeadersError { message }
                if message.contains("-45061") || message.contains("adi_pb too large") =>
            {
                Err(report!(SideloadError::AnisetteNotProvisioned)
                    .attach(message)
                    .into())
            }
            AnisetteHeaders::GetHeadersError { message } => {
                Err(report!("Failed to get anisette headers").attach(message))
            }
        }
    }

    /// The device ID `state` signs in with, unless one is set by hand.
    fn device_id(&self, state: &AnisetteState) -> String {
        match self.config.device_id.as_str() {
            "" => state.get_device_id(),
            by_hand => by_hand.to_string(),
        }
    }

    /// Its local user ID, in the same way.
    fn local_user_id(&self, state: &AnisetteState) -> String {
        match self.config.local_user_id.as_str() {
            "" => hex::encode(state.get_md_lu()),
            by_hand => by_hand.to_string(),
        }
    }

    /// A new identity, not provisioned yet: with `PROVISIONING_SERIAL`, unless a
    /// serial number is set by hand or Apple has refused `SERIAL_TRIES` with it.
    fn new_state(&self) -> AnisetteState {
        let ours = self.config.serial_number.is_empty() && self.serial_refusals < SERIAL_TRIES;
        AnisetteState {
            serial_number: ours.then(|| PROVISIONING_SERIAL.to_string()),
            ..AnisetteState::new()
        }
    }

    /// The serial number `state` was made with if a full sign-in shouldn't
    /// reuse it: one from an older `PROVISIONING_SERIAL` (such as
    /// `C02000000000`, which Apple stopped accepting on 2027-01-01). Identities
    /// made without one (`None`) or with the current `PROVISIONING_SERIAL` stay,
    /// and a saved token (`!full_sign_in`) keeps whatever identity it was issued
    /// to.
    fn retired_serial<'a>(&self, state: &'a AnisetteState) -> Option<&'a str> {
        if !self.full_sign_in || !self.config.serial_number.is_empty() {
            return None;
        }
        state
            .serial_number
            .as_deref()
            .filter(|serial| *serial != PROVISIONING_SERIAL)
    }

    /// What's set by hand, with the serial number `state` was made with where
    /// that isn't: what Apple is told both to make the identity and to sign in
    /// with it.
    fn config_for(&self, state: &AnisetteState) -> ClientConfig {
        let mut config = self.config.clone();
        if config.serial_number.is_empty() {
            config.serial_number = state.serial_number.clone().unwrap_or_default();
        }
        config
    }

    fn provisioning_headers(&self, state: &AnisetteState) -> Result<HeaderMap, Report> {
        let mut headers = HeaderMap::new();
        headers.insert("X-Apple-I-MD-LU", HeaderValue::from_str(&self.local_user_id(state))?);
        // headers.insert(
        //     "X-Apple-I-Client-Time",
        //     HeaderValue::from_str(
        //         &Utc::now()
        //             .round_subsecs(0)
        //             .format("%+")
        //             .to_string()
        //             .replace("+00:00", "Z"),
        //     )?,
        // );
        // headers.insert("X-Apple-I-TimeZone", HeaderValue::from_static("UTC"));
        // headers.insert("X-Apple-Locale", HeaderValue::from_static("en_US"));
        headers.insert("X-Mme-Device-Id", HeaderValue::from_str(&self.device_id(state))?);
        for (header, value) in self.config_for(state).extra_headers() {
            headers.insert(header, HeaderValue::from_str(value)?);
        }

        Ok(headers)
    }
    async fn provision_state(
        &self,
        state: &mut AnisetteState,
        gs: Arc<GrandSlam>,
    ) -> Result<(), Report> {
        let start_provisioning = gs.get_url("midStartProvisioning")?;
        let end_provisioning = gs.get_url("midFinishProvisioning")?;

        let websocket_url = format!("{}/v3/provisioning_session", self.url)
            .replace("https://", "wss://")
            .replace("http://", "ws://");

        debug!("Starting provisioning at {}", websocket_url);
        let (mut ws_stream, _) = timeout(
            Duration::from_secs(30),
            tokio_tungstenite::connect_async(&websocket_url),
        )
        .await
        .map_err(|_| {
            report!("Timed out connecting to provisioning socket. Try a different anisette server.")
        })
        .context("Failed to connect to provisioning socket")?
        .context("Failed to connect to provisioning socket")?;

        debug!("Connected to provisioning socket");

        loop {
            let Some(msg) = ws_stream.next().await else {
                continue;
            };
            let msg = msg.context("Failed to read anisette provisioning socket message")?;
            if msg.is_close() {
                bail!("Anisette provisioning socket closed unexpectedly");
            }
            let msg = msg
                .into_text()
                .context("Failed to parse provisioning message")?;

            debug!("Received provisioning message: {}", msg);
            let provision_msg: ProvisioningMessage =
                serde_json::from_str(&msg).context("Unknown provisioning message")?;

            match provision_msg {
                ProvisioningMessage::GiveIdentifier => {
                    ws_stream
                        .send(Message::Text(
                            serde_json::json!({
                                "identifier": BASE64_STANDARD.encode(state.keychain_identifier),
                            })
                            .to_string()
                            .into(),
                        ))
                        .await
                        .context("Failed to send identifier")?;
                }
                ProvisioningMessage::GiveStartProvisioningData => {
                    let body = plist!(dict {
                        "Header": {},
                        "Request": {}
                    });

                    let response = gs
                        .plist_request(
                            &start_provisioning,
                            &body,
                            Some(self.provisioning_headers(state)?),
                            false,
                        )
                        .await
                        .context("Failed to send start provisioning request")?
                        .check_grandslam_error()
                        .context("Apple turned down the start provisioning request")?;

                    let spim = response
                        .get_str("spim")
                        .context("Start provisioning response missing spim")?;

                    ws_stream
                        .send(Message::Text(
                            serde_json::json!({
                                "spim": spim,
                            })
                            .to_string()
                            .into(),
                        ))
                        .await
                        .context("Failed to send start provisioning data")?;
                }
                ProvisioningMessage::GiveEndProvisioningData { cpim } => {
                    let body = plist!(dict {
                        "Header": {},
                        "Request": {
                            "cpim": cpim,
                        }
                    });

                    let response = gs
                        .plist_request(
                            &end_provisioning,
                            &body,
                            Some(self.provisioning_headers(state)?),
                            false,
                        )
                        .await
                        .context("Failed to send end provisioning request")?
                        .check_grandslam_error()
                        .context("Apple turned down the end provisioning request")?;

                    ws_stream
                        .send(Message::Text(
                            serde_json::json!({
                                "ptm": response
                                    .get_str("ptm")
                                    .context("End provisioning response missing ptm")?,
                                "tk": response
                                    .get_str("tk")
                                    .context("End provisioning response missing tk")?,
                            })
                            .to_string()
                            .into(),
                        ))
                        .await
                        .context("Failed to send start provisioning data")?;
                }
                ProvisioningMessage::ProvisioningSuccess { adi_pb } => {
                    state.adi_pb = Some(BASE64_STANDARD.decode(adi_pb)?);
                    ws_stream.close(None).await?;
                    info!("Provisioning successful");
                    break;
                }
                ProvisioningMessage::Timeout => bail!("Anisette provisioning timed out"),
                ProvisioningMessage::InvalidIdentifier => {
                    bail!("Anisette provisioning failed: invalid identifier")
                }
                ProvisioningMessage::StartProvisioningError { message } => {
                    return Err(
                        report!("Anisette provisioning failed: start provisioning error")
                            .attach(message),
                    );
                }
                ProvisioningMessage::EndProvisioningError { message } => {
                    return Err(
                        report!("Anisette provisioning failed: end provisioning error")
                            .attach(message),
                    );
                }
            }
        }

        Ok(())
    }
}

#[derive(Deserialize)]
#[serde(tag = "result")]
enum ProvisioningMessage {
    GiveIdentifier,
    GiveStartProvisioningData,
    GiveEndProvisioningData { cpim: String },
    ProvisioningSuccess { adi_pb: String },
    Timeout,
    InvalidIdentifier,
    StartProvisioningError { message: String },
    EndProvisioningError { message: String },
}

#[derive(Deserialize)]
#[serde(tag = "result")]
enum AnisetteHeaders {
    GetHeadersError {
        message: String,
    },
    Headers {
        #[serde(rename = "X-Apple-I-MD-M")]
        machine_id: String,
        #[serde(rename = "X-Apple-I-MD")]
        one_time_password: String,
        #[serde(rename = "X-Apple-I-MD-RINFO")]
        routing_info: String,
    },
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::anisette::AnisetteDataGenerator;
    use crate::util::storage::InMemoryStorage;
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::sync::atomic::{AtomicUsize, Ordering};
    use tokio::sync::RwLock;

    const STOCK: &str =
        "<MacBookPro13,2> <macOS;13.1;22C65> <com.apple.AuthKit/1 (com.apple.dt.Xcode/3594.4.19)>";

    fn info(client_info: &str, user_agent: &str) -> AnisetteClientInfo {
        AnisetteClientInfo {
            client_info: client_info.into(),
            user_agent: user_agent.into(),
            xcode_version: None,
        }
    }

    #[test]
    fn stock_and_android_clients_become_the_windows_pc() {
        for advertised in [
            STOCK,
            "<MacBookPro13,2> <macOS;13.1;22C65> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
            "<MacBookPro15,1> <Mac OS X;10.15.2;19C57> <com.apple.AuthKit/1 (com.apple.dt.Xcode/3594.4.19)>",
            "<Pixel 7> <Android;14;UQ1A.240205.002> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
            "",
        ] {
            let used = client_info_to_use(&info(advertised, "whatever"));
            assert_eq!(used.client_info, WINDOWS_CLIENT_INFO, "{advertised}");
            assert_eq!(used.user_agent, AKD_USER_AGENT);
        }
    }

    /// What every macOS-ADI server hands out (2026-10-23).
    const SIERRA_MAC: &str =
        "<MacBookPro13,3> <Mac OS X;10.12.6;16G29> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";

    #[test]
    fn a_server_made_client_is_kept() {
        let used = client_info_to_use(&info(WINDOWS_CLIENT_INFO, "akd/1.0 CFNetwork/808.1.4"));
        assert_eq!(used.client_info, WINDOWS_CLIENT_INFO);
        // A Mac-ADI server that names a current Mac of its own, spelled the
        // way Apple's edge lets through.
        let mac = "<Mac14,2> <Mac OS X;14.6;23G80> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
        let used = client_info_to_use(&info(mac, ""));
        assert_eq!(used.client_info, mac);
        assert_eq!(used.user_agent, AKD_USER_AGENT);
        let used = client_info_to_use(&info(mac, "akd/1.0 CFNetwork/1568 Darwin/24.0.0"));
        assert_eq!(used.user_agent, "akd/1.0 CFNetwork/1568 Darwin/24.0.0");
    }

    #[test]
    fn the_macos_adi_servers_old_mac_becomes_a_current_one() {
        let used = client_info_to_use(&info(SIERRA_MAC, "akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0"));
        assert_eq!(used.client_info, CURRENT_MAC_CLIENT_INFO);
        assert_eq!(used.user_agent, CURRENT_MAC_USER_AGENT);
        let older = "<MacBookPro11,1> <Mac OS X;10.9.5;13F1911> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
        assert_eq!(client_info_to_use(&info(older, "")).client_info, CURRENT_MAC_CLIENT_INFO);
        // Over that floor, under the OS name Apple's edge still lets through
        // (`macOS` gets HTTP 503 since 2026-11-20).
        assert!(is_current_mac(CURRENT_MAC_CLIENT_INFO));
        assert!(CURRENT_MAC_CLIENT_INFO.contains("<Mac OS X;"));
        assert!(!CURRENT_MAC_CLIENT_INFO.contains("<macOS;"));
        // 10.13 is the floor Apple named with -23782, so it stays.
        let high_sierra = "<MacBookPro14,1> <Mac OS X;10.13.6;17G66> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
        assert_eq!(client_info_to_use(&info(high_sierra, "")).client_info, high_sierra);
    }

    /// What jkcoxson's servers hand out (2026-12-24).
    const JKCOXSON_MAC: &str =
        "<Mac15,7> <macOS;27.0;26A5378j> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";

    #[test]
    fn a_mac_spelled_macos_is_never_reported() {
        for advertised in [JKCOXSON_MAC, MACOS_26_MAC] {
            let used = client_info_to_use(&info(advertised, "akd/1.0 CFNetwork/808.1.4"));
            // The Mac every macOS-ADI server gets, so an identity made through
            // one of them signs in through the others.
            assert_eq!(used.client_info, CURRENT_MAC_CLIENT_INFO, "{advertised}");
            assert_eq!(used.user_agent, CURRENT_MAC_USER_AGENT);
            assert!(!android_adi(&info(advertised, "")), "{advertised}");
        }
    }

    #[test]
    fn android_adi_is_told_by_the_stock_and_android_clients() {
        for advertised in [
            STOCK,
            "<MacBookPro15,1> <Mac OS X;10.15.2;19C57> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
            "<Pixel 7> <Android;14;UQ1A.240205.002> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
        ] {
            assert!(android_adi(&info(advertised, "")), "{advertised}");
        }
        for advertised in [SIERRA_MAC, WINDOWS_CLIENT_INFO, CURRENT_MAC_CLIENT_INFO, ""] {
            assert!(!android_adi(&info(advertised, "")), "{advertised}");
        }
    }

    #[test]
    fn mac_versions_are_read_from_either_spelling() {
        assert_eq!(mac_version(SIERRA_MAC), Some((10, 12)));
        assert_eq!(mac_version(CURRENT_MAC_CLIENT_INFO), Some((26, 6)));
        assert_eq!(mac_version(CATALINA_MAC), Some((10, 15)));
        assert_eq!(mac_version("<Mac15,7> <macOS;27.0;26A5378j> <x>"), Some((27, 0)));
        assert_eq!(mac_version("<iMac21,1> <macOS;15;24A335> <x>"), Some((15, 0)));
        assert_eq!(mac_version(WINDOWS_CLIENT_INFO), None);
        assert_eq!(mac_version("<Pixel 7> <Android;14;UQ1A.240205.002> <x>"), None);
        assert!(is_current_mac(CURRENT_MAC_CLIENT_INFO));
        assert!(!is_current_mac(SIERRA_MAC));
        assert!(!is_current_mac(WINDOWS_CLIENT_INFO));
    }

    /// The Mac SideInstaller 2.1.1 reported.
    const CATALINA_MAC: &str =
        "<MacBookPro16,1> <Mac OS X;10.15.7;19H2> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
    /// The Mac SideInstaller 1.6.1 to 2.1.0 reported.
    const MACOS_26_MAC: &str =
        "<MacBookPro18,3> <macOS;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";

    #[test]
    fn a_full_mac_sign_in_only_fits_identities_made_as_the_same_mac() {
        let mut slots = Slots::default();
        slots.provisioned_as.insert("current".into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.provisioned_as.insert("windows".into(), WINDOWS_CLIENT_INFO.into());
        slots.provisioned_as.insert("catalina".into(), CATALINA_MAC.into());
        slots.provisioned_as.insert("macos".into(), MACOS_26_MAC.into());
        // Everything fits outside a full sign-in that reports a current Mac.
        for key in ["current", "windows", "catalina", "macos", LEGACY_STATE_KEY] {
            assert!(slots.fits(key, CURRENT_MAC_CLIENT_INFO, false), "{key}");
            assert!(slots.fits(key, WINDOWS_CLIENT_INFO, true), "{key}");
        }
        assert!(slots.fits("current", CURRENT_MAC_CLIENT_INFO, true));
        assert!(!slots.fits("windows", CURRENT_MAC_CLIENT_INFO, true));
        // Current Macs too, but other ones: Apple answers -22410 to an identity
        // signing in as another client than it was provisioned as.
        assert!(!slots.fits("catalina", CURRENT_MAC_CLIENT_INFO, true));
        assert!(!slots.fits("macos", CURRENT_MAC_CLIENT_INFO, true));
        assert!(slots.fits("catalina", CATALINA_MAC, true));
        // Made before 1.6.1, so with nothing recorded.
        assert!(!slots.fits(LEGACY_STATE_KEY, CURRENT_MAC_CLIENT_INFO, true));
    }

    #[test]
    fn an_identity_belongs_to_the_device_set_by_hand() {
        let config = ClientConfig { device_id: "MINE".into(), ..Default::default() };
        let mine = CURRENT_MAC_CLIENT_INFO.to_string() + &config.device();
        let pc = WINDOWS_CLIENT_INFO.to_string() + &config.device();
        let mut slots = Slots::default();
        slots.provisioned_as.insert("own".into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.provisioned_as.insert("mine".into(), mine.clone());
        slots.provisioned_as.insert("pc".into(), pc.clone());
        assert!(slots.fits("mine", &mine, true));
        assert!(slots.fits("pc", &pc, true));
        for key in ["own", "pc", LEGACY_STATE_KEY] {
            assert!(!slots.fits(key, &mine, true), "{key}");
        }
        // Nor does it fit this crate's own values, a Mac's or a PC's.
        assert!(!slots.fits("mine", CURRENT_MAC_CLIENT_INFO, true));
        assert!(!slots.fits("mine", WINDOWS_CLIENT_INFO, true));
        assert!(slots.fits("own", CURRENT_MAC_CLIENT_INFO, true));
        assert!(slots.fits(LEGACY_STATE_KEY, WINDOWS_CLIENT_INFO, true));
    }

    #[test]
    fn what_is_set_by_hand_is_what_apple_is_told() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        store_identity(&storage, LEGACY_STATE_KEY, MAC);
        let server = serve(MAC, SIERRA_MAC);
        let mine = "<iMac20,1> <Mac OS X;15.1;24B83> <com.apple.AuthKit/1 (com.apple.akd/1.0)>";
        let config = ClientConfig {
            client_info: mine.into(),
            device_id: "MINE".into(),
            local_user_id: "LU".into(),
            routing_info: "50660608".into(),
            locale: "it_IT".into(),
            xcode_version: "26.0 (26A242)".into(),
            ..Default::default()
        };
        run(async {
            let mut provider =
                RemoteV3AnisetteProvider::new(&server.url, Box::new(storage.clone()), "0".into())
                    .unwrap()
                    .set_client_config(config);
            let client = provider.get_client_info().await.unwrap();
            assert_eq!(client.client_info, mine);
            assert_eq!(client.user_agent, CURRENT_MAC_USER_AGENT);
            assert_eq!(client.xcode_version.as_deref(), Some("26.0 (26A242)"));

            provider.provision(no_bag(), false).await.unwrap();
            let data = provider.get_anisette_data().await.unwrap();
            assert_eq!(data.routing_info, "50660608");
            let cpd = data.get_client_provided_data();
            let said = |key: &str| cpd.get(key).and_then(|v| v.as_string()).unwrap_or("-").to_string();
            assert_eq!(said("loc"), "it_IT");
            assert_eq!(said("X-Mme-Device-Id"), "MINE");
            assert_eq!(said("X-Apple-I-MD-LU"), "LU");
            assert_eq!(said("X-Apple-I-MD-RINFO"), "50660608");
            assert_eq!(said("X-Apple-Locale"), "it_IT");
            // This identity was made without one, and none is set.
            assert_eq!(said("X-Apple-I-SRL-NO"), "-");

            let state = provider.state.clone().unwrap();
            let provisioning = provider.provisioning_headers(&state).unwrap();
            assert_eq!(provisioning["X-Mme-Device-Id"], "MINE");
            assert_eq!(provisioning["X-Apple-I-MD-LU"], "LU");
            assert_eq!(provisioning["X-Apple-Locale"], "it_IT");
        });
    }

    #[test]
    fn with_nothing_set_by_hand_the_requests_are_as_they_were() {
        let data = AnisetteData::for_tests();
        let cpd = data.get_client_provided_data();
        let mut keys: Vec<&String> = cpd.keys().collect();
        keys.sort();
        assert_eq!(
            keys,
            [
                "X-Apple-I-MD", "X-Apple-I-MD-M", "X-Mme-Device-Id", "bootstrap", "icscrec", "loc",
                "pbe", "prkgen", "svct"
            ]
        );
        assert_eq!(cpd.get("loc").and_then(|v| v.as_string()), Some("en_US"));
        let own = with_config(info(SIERRA_MAC, "akd/1.0"), &ClientConfig::default());
        assert_eq!((own.client_info.as_str(), own.user_agent.as_str()), (SIERRA_MAC, "akd/1.0"));
        // A user agent alone goes with the client info the server calls for.
        let config = ClientConfig { user_agent: "mine/1.0".into(), ..Default::default() };
        let own = with_config(info(SIERRA_MAC, "akd/1.0"), &config);
        assert_eq!((own.client_info.as_str(), own.user_agent.as_str()), (SIERRA_MAC, "mine/1.0"));
    }

    #[test]
    fn an_identity_apple_refused_only_fits_a_saved_token() {
        let mut slots = Slots::default();
        slots.provisioned_as.insert("a".into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.refused.insert("a".into());
        assert!(slots.fits("a", CURRENT_MAC_CLIENT_INFO, false));
        assert!(!slots.fits("a", CURRENT_MAC_CLIENT_INFO, true));
        // Whatever is reported: Apple's answer is about the identity.
        assert!(!slots.fits("a", WINDOWS_CLIENT_INFO, true));
        slots.remove("a");
        assert!(slots.refused.is_empty() && slots.provisioned_as.is_empty());
    }

    #[test]
    fn slots_from_before_provisioned_as_was_kept_still_load() {
        let old = r#"{"servers":{"https://a":"anisette_state"},"used":{"anisette_state":5}}"#;
        let slots: Slots = serde_json::from_str(old).unwrap();
        assert_eq!(slots.servers["https://a"], LEGACY_STATE_KEY);
        assert!(slots.provisioned_as.is_empty());
        assert!(slots.refused.is_empty());
    }

    #[test]
    fn new_identities_start_at_the_legacy_key_then_count_up() {
        let mut slots = Slots::default();
        assert_eq!(slots.new_key(|_| false), LEGACY_STATE_KEY);
        assert_eq!(slots.new_key(|k| k == LEGACY_STATE_KEY), "anisette_state_2");
        slots.assign("https://a", LEGACY_STATE_KEY);
        slots.assign("https://b", "anisette_state_2");
        assert_eq!(slots.new_key(|_| false), "anisette_state_3");
    }

    #[test]
    fn candidates_are_the_most_recent_first_then_the_legacy_one() {
        let mut slots = Slots::default();
        slots.used.insert("anisette_state_2".into(), 10);
        slots.used.insert("anisette_state_3".into(), 30);
        assert_eq!(
            slots.candidates(&[]),
            ["anisette_state_3", "anisette_state_2", LEGACY_STATE_KEY]
        );
        assert_eq!(
            slots.candidates(&["anisette_state_3".to_string()]),
            ["anisette_state_2", LEGACY_STATE_KEY]
        );
    }

    /// An anisette server whose ADI library takes identities whose `adi_pb`
    /// starts with `family`, and answers others as Apple's libraries do. The
    /// served family can be changed while it runs. Counts header requests.
    /// Provisions identities of its family (`provision_over`).
    struct FakeServer {
        url: String,
        family: Arc<Mutex<u8>>,
        header_requests: Arc<AtomicUsize>,
    }

    fn serve(family: u8, advertised: &'static str) -> FakeServer {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let url = format!("http://{}", listener.local_addr().unwrap());
        let served = Arc::new(Mutex::new(family));
        let header_requests = Arc::new(AtomicUsize::new(0));
        let (family_in, count_in) = (served.clone(), header_requests.clone());
        std::thread::spawn(move || {
            for stream in listener.incoming() {
                let mut stream = stream.unwrap();
                let mut first = [0u8; 64];
                let n = stream.peek(&mut first).unwrap();
                if String::from_utf8_lossy(&first[..n]).contains("/v3/provisioning_session") {
                    provision_over(stream, *family_in.lock().unwrap());
                    continue;
                }
                let (path, body) = read_request(&mut stream);
                let reply = if path == "/v3/client_info" {
                    serde_json::json!({ "client_info": advertised, "user_agent": AKD_USER_AGENT })
                } else {
                    count_in.fetch_add(1, Ordering::SeqCst);
                    let body: serde_json::Value = serde_json::from_str(&body).unwrap();
                    let blob = BASE64_STANDARD
                        .decode(body["adi_pb"].as_str().unwrap())
                        .unwrap();
                    if blob.first() == Some(&*family_in.lock().unwrap()) {
                        serde_json::json!({
                            "result": "Headers",
                            "X-Apple-I-MD": "otp",
                            "X-Apple-I-MD-M": "machine",
                            "X-Apple-I-MD-RINFO": "17106176",
                        })
                    } else if blob.first() == Some(&POOL) {
                        // What the macOS-ADI servers say to lillq's identities.
                        serde_json::json!({
                            "result": "GetHeadersError",
                            "message": "adi_pb too large",
                        })
                    } else {
                        serde_json::json!({
                            "result": "GetHeadersError",
                            "message": "ADI Login error: -45061",
                        })
                    }
                }
                .to_string();
                let response = format!(
                    "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{reply}",
                    reply.len()
                );
                stream.write_all(response.as_bytes()).unwrap();
            }
        });
        FakeServer {
            url,
            family: served,
            header_requests,
        }
    }

    /// Provisions an identity over a websocket, as the servers do, until the
    /// client hangs up, which it does when Apple turns a request down.
    fn provision_over(stream: std::net::TcpStream, family: u8) {
        let mut socket = tokio_tungstenite::tungstenite::accept(stream).unwrap();
        let mut say = |message: serde_json::Value| {
            socket.send(Message::Text(message.to_string().into())).is_ok() && socket.read().is_ok()
        };
        let adi_pb = BASE64_STANDARD.encode([family, 1, 2, 3]);
        let _ = say(serde_json::json!({ "result": "GiveIdentifier" }))
            && say(serde_json::json!({ "result": "GiveStartProvisioningData" }))
            && say(serde_json::json!({ "result": "GiveEndProvisioningData", "cpim": "Y3BpbQ==" }))
            && say(serde_json::json!({ "result": "ProvisioningSuccess", "adi_pb": adi_pb }));
    }

    /// Reads one request; returns its path and body.
    fn read_request(stream: &mut std::net::TcpStream) -> (String, String) {
        let mut buf = Vec::new();
        let mut chunk = [0u8; 4096];
        loop {
            let n = stream.read(&mut chunk).unwrap();
            buf.extend_from_slice(&chunk[..n]);
            let text = String::from_utf8_lossy(&buf).to_string();
            if let Some(end) = text.find("\r\n\r\n") {
                let length = text[..end]
                    .lines()
                    .find_map(|l| {
                        let (k, v) = l.split_once(':')?;
                        k.eq_ignore_ascii_case("content-length")
                            .then(|| v.trim().parse().ok())?
                    })
                    .unwrap_or(0usize);
                if buf.len() >= end + 4 + length || n == 0 {
                    let path = text.split_whitespace().nth(1).unwrap_or("").to_string();
                    return (path, text[end + 4..].to_string());
                }
            }
            if n == 0 {
                return (String::new(), String::new());
            }
        }
    }

    /// Shares one in-memory store between providers, as the app's storage
    /// directory is shared between sign-ins.
    #[derive(Clone)]
    struct Shared(Arc<InMemoryStorage>);

    impl SideloadingStorage for Shared {
        fn store(&self, key: &str, value: &str) -> Result<(), Report> {
            self.0.store(key, value)
        }
        fn retrieve(&self, key: &str) -> Result<Option<String>, Report> {
            self.0.retrieve(key)
        }
    }

    fn store_identity(storage: &Shared, key: &str, family: u8) {
        store_identity_with_serial(storage, key, family, None);
    }

    fn store_identity_with_serial(
        storage: &Shared,
        key: &str,
        family: u8,
        serial_number: Option<&str>,
    ) {
        let state = AnisetteState {
            keychain_identifier: [family; 16],
            adi_pb: Some(vec![family, 1, 2, 3]),
            serial_number: serial_number.map(str::to_string),
        };
        let mut writer = std::io::BufWriter::new(Vec::new());
        plist::to_writer_xml(&mut writer, &state).unwrap();
        storage.store_data(key, &writer.into_inner().unwrap()).unwrap();
    }

    fn no_bag() -> Arc<GrandSlam> {
        Arc::new(GrandSlam::without_url_bag(info(WINDOWS_CLIENT_INFO, AKD_USER_AGENT), false).unwrap())
    }

    fn generator(url: &str, storage: &Shared) -> AnisetteDataGenerator {
        let provider =
            RemoteV3AnisetteProvider::new(url, Box::new(storage.clone()), "0".into()).unwrap();
        AnisetteDataGenerator::new(Arc::new(RwLock::new(provider)))
    }

    fn run<T>(future: impl std::future::Future<Output = T>) -> T {
        tokio::runtime::Builder::new_current_thread()
            .enable_all()
            .build()
            .unwrap()
            .block_on(future)
    }

    const ANDROID: u8 = b'A';
    const WINDOWS: u8 = b'W';

    #[test]
    fn each_family_of_servers_keeps_its_own_identity() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        // An identity from before identities were kept per server: Android.
        store_identity(&storage, LEGACY_STATE_KEY, ANDROID);
        store_identity(&storage, "anisette_state_2", WINDOWS);
        let mut slots = Slots::default();
        slots.used.insert("anisette_state_2".into(), 1);
        slots.save(&storage).unwrap();

        let android = serve(ANDROID, STOCK);
        let windows = serve(WINDOWS, WINDOWS_CLIENT_INFO);

        run(async {
            generator(&android.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap();
            generator(&windows.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap();
        });
        assert_eq!(state_key_for(&storage, &android.url), LEGACY_STATE_KEY);
        assert_eq!(state_key_for(&storage, &format!("{}/", windows.url)), "anisette_state_2");

        // Remembered: the next sign-ins go straight to the identity each took.
        let before = android.header_requests.load(Ordering::SeqCst);
        run(async {
            generator(&android.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap();
        });
        assert_eq!(android.header_requests.load(Ordering::SeqCst), before + 1);
    }

    #[test]
    fn a_server_that_changes_library_is_matched_again() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        store_identity(&storage, LEGACY_STATE_KEY, ANDROID);
        store_identity(&storage, "anisette_state_2", WINDOWS);
        let mut slots = Slots::default();
        slots.used.insert("anisette_state_2".into(), 1);
        slots.save(&storage).unwrap();

        let server = serve(ANDROID, STOCK);
        run(async {
            generator(&server.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap()
        });
        assert_eq!(state_key_for(&storage, &server.url), LEGACY_STATE_KEY);

        // The same address now runs the Windows library: the identity it took
        // is refused, and the stored Windows one is picked without
        // provisioning (which this GrandSlam client, with no URL bag, can't).
        *server.family.lock().unwrap() = WINDOWS;
        run(async {
            generator(&server.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap()
        });
        assert_eq!(state_key_for(&storage, &server.url), "anisette_state_2");
        // And the Android identity is still there for other servers.
        assert!(storage.retrieve_data(LEGACY_STATE_KEY).unwrap().is_some());
    }

    #[test]
    fn a_server_no_identity_fits_gets_a_new_one_provisioned() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        store_identity(&storage, LEGACY_STATE_KEY, ANDROID);
        let windows = serve(WINDOWS, WINDOWS_CLIENT_INFO);

        let error = run(async {
            generator(&windows.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap_err()
        });
        // Provisioning reads the URL bag, which this client doesn't have:
        // reaching it is what this checks.
        let text = format!("{error:?}");
        assert!(text.contains("Failed to provision"), "{text}");
        // Nothing was kept or remapped for the failed attempt.
        assert_eq!(state_key_for(&storage, &windows.url), LEGACY_STATE_KEY);
        assert!(storage.retrieve_data("anisette_state_2").unwrap().is_none());
    }

    const MAC: u8 = b'M';
    /// anisette.lillq.me's, which no other server takes.
    const POOL: u8 = b'P';

    #[test]
    fn an_identity_too_large_for_a_server_is_passed_over() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        store_identity(&storage, "anisette_state_2", MAC);
        store_identity(&storage, "anisette_state_3", POOL);
        let mut slots = Slots::default();
        slots.used.insert("anisette_state_2".into(), 1);
        // lillq's signed in last, so it's the first one a new server is offered.
        slots.used.insert("anisette_state_3".into(), 2);
        slots.save(&storage).unwrap();

        let mac = serve(MAC, SIERRA_MAC);
        run(async {
            generator(&mac.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap()
        });
        assert_eq!(state_key_for(&storage, &mac.url), "anisette_state_2");
        // Offered lillq's identity, then the one it took.
        assert_eq!(mac.header_requests.load(Ordering::SeqCst), 3);
    }

    #[test]
    fn a_full_sign_in_leaves_an_old_mac_identity_to_its_saved_token() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        // A macOS-ADI identity made by 1.6.0, as the servers' old Mac.
        store_identity(&storage, LEGACY_STATE_KEY, MAC);
        let server = serve(MAC, SIERRA_MAC);

        // Reusing a saved token: the identity the server took is used.
        run(async {
            generator(&server.url, &storage)
                .get_anisette_data(no_bag())
                .await
                .unwrap()
        });
        assert_eq!(state_key_for(&storage, &server.url), LEGACY_STATE_KEY);

        // A full sign-in reports the current Mac, so it provisions a new
        // identity (which this client, with no URL bag, gets as far as trying)
        // and leaves the old one where it was.
        let error = run(async {
            let mut generator = generator(&server.url, &storage);
            generator.get_anisette_data(no_bag()).await.unwrap();
            generator.require_current_mac_identity().await;
            generator.get_anisette_data(no_bag()).await.unwrap_err()
        });
        let text = format!("{error:?}");
        assert!(text.contains("Failed to provision"), "{text}");
        assert_eq!(state_key_for(&storage, &server.url), LEGACY_STATE_KEY);
        assert!(storage.retrieve_data(LEGACY_STATE_KEY).unwrap().is_some());

        // So is one made as another current Mac, 2.1.1's Catalina, though this
        // server took it last.
        store_identity(&storage, "anisette_state_3", MAC);
        let mut slots = Slots::load(&storage);
        slots.used.insert("anisette_state_3".into(), 2);
        slots.provisioned_as.insert("anisette_state_3".into(), CATALINA_MAC.into());
        slots.servers.insert(server_key(&server.url), "anisette_state_3".into());
        slots.save(&storage).unwrap();
        let error = run(async {
            let mut generator = generator(&server.url, &storage);
            generator.require_current_mac_identity().await;
            generator.get_anisette_data(no_bag()).await.unwrap_err()
        });
        let text = format!("{error:?}");
        assert!(text.contains("Failed to provision"), "{text}");
        assert_eq!(state_key_for(&storage, &server.url), "anisette_state_3");

        // One made as the current Mac is what a full sign-in picks.
        store_identity(&storage, "anisette_state_2", MAC);
        let mut slots = Slots::load(&storage);
        slots.used.insert("anisette_state_2".into(), 1);
        slots.provisioned_as.insert("anisette_state_2".into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.save(&storage).unwrap();
        run(async {
            let mut generator = generator(&server.url, &storage);
            generator.require_current_mac_identity().await;
            generator.get_anisette_data(no_bag()).await.unwrap()
        });
        assert_eq!(state_key_for(&storage, &server.url), "anisette_state_2");
    }

    #[test]
    fn a_refused_identity_gives_way_to_another() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        let mut slots = Slots::default();
        for (n, key) in [LEGACY_STATE_KEY, "anisette_state_2", "anisette_state_3"].iter().enumerate() {
            store_identity(&storage, key, MAC);
            slots.used.insert(key.to_string(), 10 - n as u64);
            slots.provisioned_as.insert(key.to_string(), CURRENT_MAC_CLIENT_INFO.into());
        }
        slots.save(&storage).unwrap();
        let server = serve(MAC, SIERRA_MAC);
        let other = serve(MAC, JKCOXSON_MAC);

        run(async {
            let mut provider =
                RemoteV3AnisetteProvider::new(&server.url, Box::new(storage.clone()), "0".into())
                    .unwrap();
            assert!(!provider.refuse_identity(), "none in use yet");
            provider.require_current_mac_identity();
            provider.provision(no_bag(), false).await.unwrap();
            assert_eq!(provider.state_key(), Some(LEGACY_STATE_KEY));

            // One from before this sign-in stays stored, for its token.
            assert!(provider.refuse_identity());
            assert!(provider.needs_provisioning().unwrap());
            assert!(provider.load_state(LEGACY_STATE_KEY).is_some());
            provider.provision(no_bag(), false).await.unwrap();
            assert_eq!(provider.state_key(), Some("anisette_state_2"));

            // One this sign-in made is gone, from the slots too.
            provider.made = Some("anisette_state_2".into());
            assert!(provider.refuse_identity());
            assert!(provider.load_state("anisette_state_2").is_none());
            let slots = Slots::load(&storage);
            assert!(!slots.used.contains_key("anisette_state_2"));
            assert!(!slots.provisioned_as.contains_key("anisette_state_2"));
            assert!(!slots.refused.contains("anisette_state_2"));
            provider.provision(no_bag(), false).await.unwrap();
            assert_eq!(provider.state_key(), Some("anisette_state_3"));
        });
        assert_eq!(state_key_for(&storage, &server.url), "anisette_state_3");

        // A full sign-in through another server isn't offered the refused one,
        // though it was used most recently.
        let mut slots = Slots::load(&storage);
        slots.used.insert(LEGACY_STATE_KEY.into(), u64::MAX);
        slots.save(&storage).unwrap();
        run(async {
            let mut generator = generator(&other.url, &storage);
            generator.require_current_mac_identity().await;
            generator.get_anisette_data(no_bag()).await.unwrap()
        });
        assert_eq!(state_key_for(&storage, &other.url), "anisette_state_3");
    }

    /// Apple's side of provisioning. Notes the serial number each request has, or
    /// "-", and answers those with one with the HTTP status and error number in
    /// `turned_down`, if any.
    fn apple(turned_down: Option<(&'static str, i64)>) -> (Arc<GrandSlam>, Arc<Mutex<Vec<String>>>) {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let url = format!("http://{}", listener.local_addr().unwrap());
        let asked = Arc::new(Mutex::new(Vec::new()));
        let seen = asked.clone();
        std::thread::spawn(move || {
            for stream in listener.incoming() {
                let mut stream = stream.unwrap();
                let mut text = String::new();
                let mut chunk = [0u8; 4096];
                while !text.contains("</plist>") {
                    let n = stream.read(&mut chunk).unwrap();
                    assert!(n > 0, "the request ended early");
                    text.push_str(&String::from_utf8_lossy(&chunk[..n]));
                }
                let serial = text.lines().find_map(|line| {
                    let (header, value) = line.split_once(": ")?;
                    header.eq_ignore_ascii_case("X-Apple-I-SRL-NO").then(|| value.to_string())
                });
                let (http, ec) = turned_down.filter(|_| serial.is_some()).unwrap_or(("200 OK", 0));
                seen.lock().unwrap().push(serial.unwrap_or("-".into()));
                let given = if ec == 0 {
                    "<key>spim</key><string>c3BpbQ==</string>\
                     <key>ptm</key><string>cHRt</string><key>tk</key><string>dGs=</string>"
                } else {
                    ""
                };
                let body = format!(
                    "<?xml version=\"1.0\" encoding=\"UTF-8\"?><plist version=\"1.0\"><dict>\
                     <key>Response</key><dict><key>Status</key><dict>\
                     <key>ec</key><integer>{ec}</integer><key>em</key><string>no</string></dict>\
                     {given}</dict></dict></plist>"
                );
                let reply = format!(
                    "HTTP/1.1 {http}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                    body.len()
                );
                stream.write_all(reply.as_bytes()).unwrap();
            }
        });
        let client = info(CURRENT_MAC_CLIENT_INFO, CURRENT_MAC_USER_AGENT);
        (Arc::new(GrandSlam::for_tests(client, &url)), asked)
    }

    /// The serial number a sign-in with `data` reports, or "-".
    fn signs_in_with(data: &AnisetteData) -> String {
        let cpd = data.get_client_provided_data();
        let serial = cpd.get("X-Apple-I-SRL-NO").and_then(|v| v.as_string());
        // The pages for the second factor and the developer services get the same.
        assert_eq!(data.get_headers().get("X-Apple-I-SRL-NO").map(String::as_str), serial);
        serial.unwrap_or("-").to_string()
    }

    #[test]
    fn an_identity_signs_in_with_the_serial_number_it_was_made_with() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        let server = serve(MAC, SIERRA_MAC);
        let (gs, asked) = apple(None);
        let sign_in = || {
            run(async {
                let mut generator = generator(&server.url, &storage);
                generator.require_current_mac_identity().await;
                signs_in_with(&generator.get_anisette_data(gs.clone()).await.unwrap())
            })
        };
        assert_eq!(sign_in(), PROVISIONING_SERIAL);
        // The two requests that make one.
        assert_eq!(*asked.lock().unwrap(), [PROVISIONING_SERIAL; 2]);
        // The next sign-in takes the same one from storage.
        assert_eq!(sign_in(), PROVISIONING_SERIAL);
        assert_eq!(asked.lock().unwrap().len(), 2);

        // One made before this, without, goes on without: nothing about it
        // changes, so nobody is signed out.
        let mut slots = Slots::load(&storage);
        store_identity(&storage, "anisette_state_2", MAC);
        slots.provisioned_as.insert("anisette_state_2".into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.assign(&server_key(&server.url), "anisette_state_2");
        slots.save(&storage).unwrap();
        assert_eq!(sign_in(), "-");
        assert_eq!(asked.lock().unwrap().len(), 2);
    }

    #[test]
    fn a_full_sign_in_replaces_an_identity_made_with_a_retired_serial_number() {
        assert_eq!(PROVISIONING_SERIAL, "C02000010000");
        assert_eq!(PROVISIONING_SERIAL.len(), 12);
        assert_eq!(PROVISIONING_SERIAL.as_bytes()[3], b'0');

        let storage = Shared(Arc::new(InMemoryStorage::new()));
        store_identity_with_serial(&storage, LEGACY_STATE_KEY, MAC, Some("C02000000000"));
        let server = serve(MAC, SIERRA_MAC);
        let other = serve(MAC, JKCOXSON_MAC);
        let mut slots = Slots::default();
        slots.provisioned_as.insert(LEGACY_STATE_KEY.into(), CURRENT_MAC_CLIENT_INFO.into());
        slots.assign(&server_key(&server.url), LEGACY_STATE_KEY);
        slots.save(&storage).unwrap();

        // A saved token keeps using the identity it was issued to.
        let reused = run(async {
            let mut generator = generator(&server.url, &storage);
            signs_in_with(&generator.get_anisette_data(no_bag()).await.unwrap())
        });
        assert_eq!(reused, "C02000000000");
        assert_eq!(state_key_for(&storage, &server.url), LEGACY_STATE_KEY);

        // A full sign-in leaves the retired-serial identity in storage for its
        // saved token and provisions a fresh one with PROVISIONING_SERIAL.
        let (gs, asked) = apple(None);
        let signed_in = run(async {
            let mut generator = generator(&server.url, &storage);
            generator.require_current_mac_identity().await;
            signs_in_with(&generator.get_anisette_data(gs.clone()).await.unwrap())
        });
        assert_eq!(signed_in, PROVISIONING_SERIAL);
        assert_eq!(*asked.lock().unwrap(), [PROVISIONING_SERIAL; 2]);
        assert_eq!(state_key_for(&storage, &server.url), "anisette_state_2");
        assert!(storage.retrieve_data(LEGACY_STATE_KEY).unwrap().is_some());

        // Another server on the same library passes over the retired candidate
        // (even if used more recently) without querying headers for it, and
        // picks the newly provisioned identity instead.
        let mut slots = Slots::load(&storage);
        slots.used.insert(LEGACY_STATE_KEY.into(), u64::MAX);
        slots.save(&storage).unwrap();
        let before = other.header_requests.load(Ordering::SeqCst);
        let via_other = run(async {
            let mut generator = generator(&other.url, &storage);
            generator.require_current_mac_identity().await;
            signs_in_with(&generator.get_anisette_data(gs.clone()).await.unwrap())
        });
        assert_eq!(via_other, PROVISIONING_SERIAL);
        assert_eq!(state_key_for(&storage, &other.url), "anisette_state_2");
        // One header request while checking the candidate, one to fetch data.
        assert_eq!(other.header_requests.load(Ordering::SeqCst), before + 2);
        assert_eq!(asked.lock().unwrap().len(), 2);

        // Setting a serial number by hand (even the retired one) is honored.
        let manual = ClientConfig { serial_number: "C02000000000".into(), ..Default::default() };
        let via_manual = run(async {
            let mut provider =
                RemoteV3AnisetteProvider::new(&server.url, Box::new(storage.clone()), "0".into())
                    .unwrap()
                    .set_client_config(manual);
            provider.require_current_mac_identity();
            provider.provision(gs.clone(), false).await.unwrap();
            signs_in_with(&provider.get_anisette_data().await.unwrap())
        });
        assert_eq!(via_manual, "C02000000000");
        assert_eq!(&asked.lock().unwrap()[2..], ["C02000000000"; 2]);
    }

    #[test]
    fn new_identities_are_made_without_a_serial_number_once_apple_refuses_two_with() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        let mut slots = Slots::default();
        for key in [LEGACY_STATE_KEY, "anisette_state_2", "anisette_state_3"] {
            store_identity(&storage, key, MAC);
            slots.assign("elsewhere", key);
            slots.provisioned_as.insert(key.to_string(), CURRENT_MAC_CLIENT_INFO.into());
        }
        slots.save(&storage).unwrap();
        let server = serve(MAC, SIERRA_MAC);
        let offer = |config: ClientConfig, identities: usize| {
            let (gs, asked) = apple(None);
            run(async {
                let mut provider =
                    RemoteV3AnisetteProvider::new(&server.url, Box::new(storage.clone()), "0".into())
                        .unwrap()
                        .set_client_config(config);
                provider.require_current_mac_identity();
                for _ in 0..identities {
                    provider.provision(gs.clone(), false).await.unwrap();
                    assert!(provider.refuse_identity());
                }
            });
            let asked = asked.lock().unwrap().clone();
            // Two requests for each identity.
            asked.chunks(2).map(|pair| {
                assert_eq!(pair[0], pair[1]);
                pair[0].clone()
            }).collect::<Vec<_>>()
        };
        // The three stored ones, made without, say nothing about the serial
        // number: they're offered first and don't count.
        let own = PROVISIONING_SERIAL;
        assert_eq!(offer(ClientConfig::default(), 3 + 4), [own, own, "-", "-"]);
        // The next sign-in starts with it again.
        assert_eq!(offer(ClientConfig::default(), 1), [own]);
        // One set by hand is always the one.
        let by_hand = ClientConfig { serial_number: "MINE".into(), ..Default::default() };
        assert_eq!(offer(by_hand, 3), ["MINE"; 3]);
    }

    #[test]
    fn an_identity_apple_wont_set_up_with_a_serial_number_is_made_without() {
        // An error number, and what Apple's edge says to clients it blocks.
        for turned_down in [("200 OK", -20101), ("503 Service Unavailable", 0)] {
            let storage = Shared(Arc::new(InMemoryStorage::new()));
            let server = serve(MAC, SIERRA_MAC);
            let (gs, asked) = apple(Some(turned_down));
            let provider = |config: ClientConfig| {
                let mut provider =
                    RemoteV3AnisetteProvider::new(&server.url, Box::new(storage.clone()), "0".into())
                        .unwrap()
                        .set_client_config(config);
                provider.require_current_mac_identity();
                provider
            };
            run(async {
                let mut provider = provider(ClientConfig::default());
                for _ in 0..3 {
                    provider.provision(gs.clone(), false).await.unwrap();
                    assert_eq!(signs_in_with(&provider.get_anisette_data().await.unwrap()), "-");
                    assert!(provider.refuse_identity());
                }
            });
            // It may have been a passing error, so the second is tried with one
            // again; the third isn't.
            let own = PROVISIONING_SERIAL;
            assert_eq!(
                *asked.lock().unwrap(),
                [own, "-", "-", own, "-", "-", "-", "-"],
                "{turned_down:?}"
            );

            // One set by hand isn't dropped behind the user's back.
            let by_hand = ClientConfig { serial_number: "MINE".into(), ..Default::default() };
            let error = run(async { provider(by_hand).provision(gs.clone(), false).await.unwrap_err() });
            let error = format!("{error:?}");
            assert!(error.contains("Failed to provision"), "{error}");
            assert_eq!(asked.lock().unwrap()[8..], ["MINE"]);
        }
    }

    #[test]
    fn a_server_on_the_android_library_says_so_once_asked() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        let android = serve(ANDROID, STOCK);
        let mac = serve(MAC, SIERRA_MAC);
        run(async {
            let provider =
                RemoteV3AnisetteProvider::new(&android.url, Box::new(storage.clone()), "0".into())
                    .unwrap();
            assert!(!provider.runs_android_adi(), "unknown until asked");
            provider.get_client_info().await.unwrap();
            assert!(provider.runs_android_adi());

            let provider =
                RemoteV3AnisetteProvider::new(&mac.url, Box::new(storage.clone()), "0".into())
                    .unwrap();
            assert_eq!(
                provider.get_client_info().await.unwrap().client_info,
                CURRENT_MAC_CLIENT_INFO
            );
            assert!(!provider.runs_android_adi());
        });
    }

    #[test]
    fn the_server_client_info_is_asked_once() {
        let storage = Shared(Arc::new(InMemoryStorage::new()));
        let server = serve(WINDOWS, STOCK);
        let provider =
            RemoteV3AnisetteProvider::new(&server.url, Box::new(storage), "0".into()).unwrap();
        run(async {
            assert_eq!(
                provider.get_client_info().await.unwrap().client_info,
                WINDOWS_CLIENT_INFO
            );
            assert!(provider.cached_client_info().is_some());
        });
    }
}
