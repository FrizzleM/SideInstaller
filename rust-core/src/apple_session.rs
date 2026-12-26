//! Saves and reuses the developer-portal session between sign-ins, like
//! SideStore's `AuthManager`.
//!
//! A full sign-in (GrandSlam SRP requests, 2FA, `apptokens`) is rate-limited by
//! Apple (HTTP 429). The portal only needs the account's `adsid` and its
//! `com.apple.gs.xcode.auth` token, which has an expiry. Both are saved next to
//! the account's signing key and reused across features and launches; a full
//! sign-in happens only when the token expires or is rejected.

use std::future::Future;
use std::path::{Path, PathBuf};
use std::sync::Arc;
use std::time::{SystemTime, UNIX_EPOCH};

use isideload::{
    anisette::{remote_v3::RemoteV3AnisetteProvider, AnisetteDataGenerator, AnisetteProvider},
    auth::{
        apple_account::{AppToken, AppleAccount, TwoFactorCallbackParams, TwoFactorCallbackResponse},
        grandslam::GrandSlam,
    },
    dev::{
        developer_session::DeveloperSession,
        teams::{DeveloperTeam, TeamsApi},
    },
    util::fs_storage::FsStorage,
};
use rootcause::Report;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};

use crate::client_config;
use crate::error_text::report_text;
use tokio::sync::RwLock;

/// Sign in again this long before Apple's stated expiry rather than race it.
const EXPIRY_MARGIN_SECS: u64 = 10 * 60;

#[derive(Serialize, Deserialize, Debug, Clone, PartialEq)]
struct SavedSession {
    apple_id: String,
    adsid: String,
    token: String,
    /// Both as Apple sent them in the app-token response.
    duration: u64,
    expiry: u64,
    /// Unix seconds.
    saved_at: u64,
    /// What was set by hand of the device it signed in as
    /// (`ClientConfig::device`); "" for SideInstaller's own.
    #[serde(default)]
    device: String,
}

impl SavedSession {
    fn new(apple_id: &str, adsid: &str, token: &AppToken, now: u64, device: String) -> Self {
        SavedSession {
            apple_id: apple_id.to_string(),
            adsid: adsid.to_string(),
            token: token.token.clone(),
            duration: token.duration,
            expiry: token.expiry,
            saved_at: now,
            device,
        }
    }

    /// Unix time (seconds) when the token expires, if known: Apple's stated
    /// expiry, else its duration from when the token was saved. A token
    /// without either is tried anyway.
    fn expires_at(&self) -> Option<u64> {
        stated_expiry(self.expiry).or_else(|| {
            (self.duration > 0).then(|| self.saved_at.saturating_add(self.duration))
        })
    }

    /// `device` is the one reported now: a token belongs to the device it was
    /// issued to, so with another set by hand it takes a new sign-in.
    fn usable_for(&self, apple_id: &str, now: u64, device: &str) -> bool {
        normalize_id(&self.apple_id) == normalize_id(apple_id)
            && self.device == device
            && self
                .expires_at()
                .is_none_or(|expires| now.saturating_add(EXPIRY_MARGIN_SECS) < expires)
    }

    fn app_token(&self) -> AppToken {
        AppToken {
            token: self.token.clone(),
            duration: self.duration,
            expiry: self.expiry,
        }
    }

    /// For the console: how long Apple said the token lasts from `now`.
    fn describe_lifetime(&self, now: u64) -> String {
        match self.expires_at() {
            Some(expires) if expires > now => {
                let left = expires - now;
                format!(
                    " (Apple's token lasts {}d {}h more; expiry={}, duration={})",
                    left / 86_400,
                    left % 86_400 / 3_600,
                    self.expiry,
                    self.duration
                )
            }
            Some(_) => format!(" (expiry={}, duration={})", self.expiry, self.duration),
            None => " (Apple gave no expiry)".to_string(),
        }
    }
}

/// An app token's `expiry` as Unix seconds, or None when Apple sent none.
/// Apple doesn't document the unit, so both milliseconds and seconds are read.
pub(crate) fn stated_expiry(expiry: u64) -> Option<u64> {
    match expiry {
        e if e >= 100_000_000_000 => Some(e / 1000),
        e if e >= 1_000_000_000 => Some(e),
        _ => None,
    }
}

/// The Apple ID as Apple takes it: trimmed and in lower case. Apple's SRP proof
/// (M1) hashes the email, and Apple has it in lower case: one typed with a
/// capital, as iOS's keyboard starts it, was turned down as a wrong password, as
/// a stray space was.
pub(crate) fn normalize_id(apple_id: &str) -> String {
    apple_id.trim().to_lowercase()
}

/// `apple_id` normalized, for a sign-in that keeps its account in `storage_dir`.
/// The account's folder is named after the email (`account_dir`): one an
/// earlier SideInstaller made for it as typed, capitals and all, takes the
/// normalized name, so its session and signing key are kept.
pub(crate) fn normalized(storage_dir: &Path, apple_id: &str) -> String {
    let id = normalize_id(apple_id);
    let typed = apple_id.trim();
    if typed != id {
        let (old, new) = (account_dir(storage_dir, typed), account_dir(storage_dir, &id));
        if old.is_dir() && !new.exists() {
            match std::fs::rename(&old, &new) {
                Ok(()) => tracing::info!("Apple ID: its folder goes by the email in lower case now"),
                Err(e) => tracing::warn!("Apple ID: couldn't give its folder the email in lower case: {e}"),
            }
        }
    }
    id
}

/// An account's folder in isideload's storage, `<sha256(email)>/`, where
/// isideload keeps its signing key as `key`.
pub(crate) fn account_dir(storage_dir: &Path, apple_id: &str) -> PathBuf {
    storage_dir.join(hex::encode(Sha256::digest(apple_id.as_bytes())))
}

/// Path of an account's saved session: `<sha256(email)>/developer_session.json`,
/// next to isideload's `<sha256(email)>/key`.
fn session_path(storage_dir: &Path, apple_id: &str) -> PathBuf {
    account_dir(storage_dir, apple_id).join("developer_session.json")
}

fn load(storage_dir: &Path, apple_id: &str) -> Option<SavedSession> {
    let bytes = std::fs::read(session_path(storage_dir, apple_id)).ok()?;
    serde_json::from_slice(&bytes).ok()
}

/// Writes to a temp file and renames it, so a concurrent reader never sees a
/// partial file.
fn store(storage_dir: &Path, session: &SavedSession) -> std::io::Result<()> {
    let path = session_path(storage_dir, &session.apple_id);
    if let Some(parent) = path.parent() {
        std::fs::create_dir_all(parent)?;
    }
    let tmp = path.with_extension("json.tmp");
    std::fs::write(&tmp, serde_json::to_vec(session).map_err(std::io::Error::other)?)?;
    std::fs::rename(tmp, path)
}

/// Drop an account's saved session, under the email in lower case and as typed
/// (one not signed in to since it was lower-cased). Returns whether there was
/// one.
pub(crate) fn forget(storage_dir: &Path, apple_id: &str) -> bool {
    let id = normalize_id(apple_id);
    let typed = apple_id.trim();
    let lower = std::fs::remove_file(session_path(storage_dir, &id)).is_ok();
    let as_typed = typed != id && std::fs::remove_file(session_path(storage_dir, typed)).is_ok();
    lower || as_typed
}

/// What a full sign-in through an anisette server on Apple's Android ADI
/// library returns instead of logging in (see `open`). The app goes by the
/// "-80046" in it.
pub(crate) const ANDROID_ADI_SKIP: &str = "login skipped: this anisette server makes its data with Apple's Android ADI library, and Apple refuses the developer token for that (-80046) after the password and the verification code have gone through, so they weren't sent";

/// True for errors unrelated to the token (network, anisette server, Apple
/// busy); these are returned to the caller as-is. Other errors (portal error,
/// 401) mean the token was rejected, so a full sign-in follows.
fn is_transient(error: &str) -> bool {
    let e = error.to_lowercase();
    e.contains("anisette")
        || e.contains("error sending request")
        || e.contains("timed out")
        || e.contains("(429 ")
        || e.contains("server error (5")
}

/// True for portal errors about the Apple Account itself, which a new token
/// doesn't change: 1102 (its owner's age) and 2160 (its email address isn't
/// verified). They're returned to the caller as-is and the saved session is
/// kept, since signing in again only meets the same refusal.
fn is_account_refusal(error: &str) -> bool {
    let e = error.to_lowercase();
    e.contains("developer error 1102") || e.contains("developer error 2160")
}

pub(crate) fn first_line(text: &str) -> &str {
    text.lines()
        .map(|line| line.trim_start_matches([' ', '●']).trim())
        .find(|line| !line.is_empty())
        .unwrap_or(text)
}

fn unix_now() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_secs())
        .unwrap_or(0)
}

/// Opens a developer session for `apple_id` and lists its teams. With
/// `remember`, the saved token is tried first and a new one is saved; without
/// it (Side by Side, which uses someone else's account) nothing is read or saved.
pub(crate) async fn open<C, Fut>(
    apple_id: &str,
    password: &str,
    anisette_url: &str,
    storage_dir: &Path,
    remember: bool,
    two_factor: C,
    label: &str,
) -> Result<(DeveloperSession, Vec<DeveloperTeam>), String>
where
    C: Fn(TwoFactorCallbackParams) -> Fut + Send + Sync,
    Fut: Future<Output = Result<TwoFactorCallbackResponse, Report>> + Send,
{
    let now = unix_now();
    let device = client_config::current().device();
    let saved = if remember { load(storage_dir, apple_id) } else { None };

    // Reusing a saved session only talks to the developer portal, which needs no
    // GrandSlam URL bag, so that's tried first without fetching one. If anything
    // goes wrong there, the path below checks the session again as it always has.
    if let Some(saved) = saved.as_ref().filter(|s| s.usable_for(apple_id, now, &device)) {
        match reuse_without_url_bag(saved, anisette_url, storage_dir).await {
            Ok(opened) => {
                tracing::info!(
                    "{label}: reused the saved developer session, so no Apple ID sign-in{}",
                    saved.describe_lifetime(now)
                );
                return Ok(opened);
            }
            Err(e) if is_account_refusal(&e) => return Err(format!("list teams: {e}")),
            Err(e) => tracing::info!(
                "{label}: couldn't reuse the saved session straight away ({}); checking it with a full sign-in client",
                first_line(&e)
            ),
        }
    }

    tracing::info!("{label}: building anisette provider ({anisette_url})");
    let anisette = RemoteV3AnisetteProvider::new(
        anisette_url,
        Box::new(FsStorage::new(storage_dir.to_path_buf())),
        "0".to_string(),
    )
    .map_err(|e| format!("anisette provider: {}", report_text(&e)))?
    .set_client_config(client_config::current());

    // Only fetches client info and the URL bag; doesn't sign in.
    let mut account = AppleAccount::builder(apple_id)
        .anisette_provider(anisette)
        .build()
        .await
        .map_err(|e| format!("login failed: {}", report_text(&e)))?;

    if let Some(saved) = saved {
        if saved.usable_for(apple_id, now, &device) {
            let mut dev = DeveloperSession::new(
                saved.app_token(),
                saved.adsid.clone(),
                account.grandslam_client.clone(),
                account.anisette_generator.clone(),
            );
            match dev.list_teams().await {
                Ok(teams) => {
                    tracing::info!(
                        "{label}: reused the saved developer session, so no Apple ID sign-in{}",
                        saved.describe_lifetime(now)
                    );
                    return Ok((dev, teams));
                }
                Err(e) => {
                    let text = report_text(&e);
                    if is_transient(&text) || is_account_refusal(&text) {
                        return Err(format!("developer session: {text}"));
                    }
                    tracing::info!(
                        "{label}: Apple no longer accepts the saved session ({}); signing in again",
                        first_line(&text)
                    );
                    forget(storage_dir, apple_id);
                }
            }
        } else {
            tracing::info!(
                "{label}: the saved developer session {}; signing in again",
                if saved.device == device { "has expired" } else { "is another device's (client config)" }
            );
            forget(storage_dir, apple_id);
        }
    }

    // Apple refuses the developer token for anisette from its Android library
    // (-80046), but only once the password and the second factor have gone
    // through, so a full sign-in through such a server isn't started. A saved
    // token, tried above, may still work there.
    if account.anisette_generator.runs_android_adi().await {
        tracing::info!("{label}: {ANDROID_ADI_SKIP}");
        return Err(ANDROID_ADI_SKIP.to_string());
    }
    // A sign-in that reports a current Mac does it with an identity
    // provisioned as that same Mac (Apple answers another with -22410), as
    // SideStore's "Reset adi.pb" after its client info has changed; an
    // identity from before is left for its saved token.
    account.anisette_generator.require_current_mac_identity().await;

    tracing::info!("{label}: logging in");
    account
        .login(password, two_factor)
        .await
        .map_err(|e| format!("login failed: {}", report_text(&e)))?;
    tracing::info!("{label}: login OK; opening developer session");

    let token = account
        .get_app_token("xcode.auth")
        .await
        .map_err(|e| format!("developer session: {}", report_text(&e)))?;
    let adsid = account
        .spd
        .as_ref()
        .and_then(|spd| spd.get("adsid"))
        .and_then(|value| value.as_string())
        .ok_or("developer session: the sign-in response carried no adsid")?
        .to_string();

    if remember {
        let saved = SavedSession::new(apple_id, &adsid, &token, now, device);
        match store(storage_dir, &saved) {
            Ok(()) => tracing::info!(
                "{label}: saved the developer session for later sign-ins{}",
                saved.describe_lifetime(now)
            ),
            Err(e) => tracing::warn!(
                "{label}: couldn't save the developer session ({e}); the next sign-in logs in again"
            ),
        }
    }

    let mut dev = DeveloperSession::new(
        token,
        adsid,
        account.grandslam_client.clone(),
        account.anisette_generator.clone(),
    );
    let teams = dev
        .list_teams()
        .await
        .map_err(|e| format!("list teams: {}", report_text(&e)))?;
    Ok((dev, teams))
}

/// Opens a saved session on a GrandSlam client that skipped the URL bag, and
/// lists its teams. Anisette state already on disk is used as it is; state that
/// still needs provisioning (which reads the bag) makes this fail, and the
/// caller then takes the full path.
async fn reuse_without_url_bag(
    saved: &SavedSession,
    anisette_url: &str,
    storage_dir: &Path,
) -> Result<(DeveloperSession, Vec<DeveloperTeam>), String> {
    let anisette = RemoteV3AnisetteProvider::new(
        anisette_url,
        Box::new(FsStorage::new(storage_dir.to_path_buf())),
        "0".to_string(),
    )
    .map_err(|e| format!("anisette provider: {}", report_text(&e)))?
    .set_client_config(client_config::current());
    let client_info = anisette
        .get_client_info()
        .await
        .map_err(|e| format!("anisette client info: {}", report_text(&e)))?;
    let client = GrandSlam::without_url_bag(client_info, false)
        .map_err(|e| format!("GrandSlam client: {}", report_text(&e)))?;
    let mut dev = DeveloperSession::new(
        saved.app_token(),
        saved.adsid.clone(),
        Arc::new(client),
        AnisetteDataGenerator::new(Arc::new(RwLock::new(anisette))),
    );
    let teams = dev.list_teams().await.map_err(|e| report_text(&e))?;
    Ok((dev, teams))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn saved(expiry: u64, duration: u64, saved_at: u64) -> SavedSession {
        SavedSession {
            apple_id: "someone@example.com".into(),
            adsid: "001234-05-abcdef".into(),
            token: "AAAABLwIAAAAAGW".into(),
            duration,
            expiry,
            saved_at,
            device: String::new(),
        }
    }

    const NOW: u64 = 1_789_300_000;

    #[test]
    fn reads_expiry_in_milliseconds_or_seconds() {
        assert_eq!(saved(1_789_400_000_000, 0, NOW).expires_at(), Some(1_789_400_000));
        assert_eq!(saved(1_789_400_000, 0, NOW).expires_at(), Some(1_789_400_000));
    }

    #[test]
    fn a_stated_expiry_is_read_and_a_missing_one_is_none() {
        assert_eq!(stated_expiry(1_789_400_000_000), Some(1_789_400_000));
        assert_eq!(stated_expiry(1_789_400_000), Some(1_789_400_000));
        assert_eq!(stated_expiry(0), None);
        assert_eq!(stated_expiry(3_600), None);
    }

    #[test]
    fn falls_back_to_duration_then_to_trying_the_token() {
        assert_eq!(saved(0, 3_600, NOW).expires_at(), Some(NOW + 3_600));
        assert_eq!(saved(0, 0, NOW).expires_at(), None);
        assert!(saved(0, 0, NOW).usable_for("someone@example.com", NOW, ""));
    }

    #[test]
    fn a_token_is_only_used_as_the_device_it_was_issued_to() {
        let own = saved(NOW + 86_400, 0, NOW);
        let mine = SavedSession { device: "\nX-Mme-Device-Id: MINE".into(), ..own.clone() };
        assert!(own.usable_for("someone@example.com", NOW, ""));
        assert!(!own.usable_for("someone@example.com", NOW, &mine.device));
        assert!(mine.usable_for("someone@example.com", NOW, &mine.device));
        assert!(!mine.usable_for("someone@example.com", NOW, ""));
        // One saved before the device was kept is SideInstaller's own.
        let mut json = serde_json::to_value(&own).unwrap();
        json.as_object_mut().unwrap().remove("device");
        assert_eq!(serde_json::from_value::<SavedSession>(json).unwrap(), own);
    }

    #[test]
    fn signs_in_again_ahead_of_expiry_and_only_for_the_same_apple_id() {
        let session = saved(NOW + EXPIRY_MARGIN_SECS + 60, 0, NOW);
        assert!(session.usable_for("someone@example.com", NOW, ""));
        assert!(!session.usable_for("someone@example.com", NOW + 120, ""));
        assert!(!session.usable_for("someone.else@example.com", NOW, ""));
        assert!(!saved(NOW - 1, 0, NOW - 100).usable_for("someone@example.com", NOW, ""));
    }

    #[test]
    fn lives_beside_the_signing_key() {
        // isideload keys `<sha256(email)>/key`; SHA-256("abc") is the FIPS vector.
        assert_eq!(
            session_path(Path::new("/store"), "abc"),
            PathBuf::from(
                "/store/ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad/developer_session.json"
            )
        );
    }

    #[test]
    fn round_trips_and_forgets() {
        let dir = std::env::temp_dir().join(format!("si-session-test-{}", std::process::id()));
        let session = saved(1_789_400_000_000, 31_536_000, NOW);
        assert!(load(&dir, &session.apple_id).is_none());
        store(&dir, &session).unwrap();
        assert_eq!(load(&dir, &session.apple_id), Some(session.clone()));
        assert!(forget(&dir, &session.apple_id));
        assert!(load(&dir, &session.apple_id).is_none());
        assert!(!forget(&dir, &session.apple_id));
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn the_apple_id_goes_in_lower_case_and_its_folder_with_it() {
        assert_eq!(normalize_id("  Someone@Example.COM \n"), "someone@example.com");
        let dir = std::env::temp_dir().join(format!("si-session-case-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        // Saved by an earlier SideInstaller under the email as typed.
        let mut session = saved(0, 0, NOW);
        session.apple_id = "Someone@Example.com".into();
        store(&dir, &session).unwrap();
        std::fs::write(account_dir(&dir, "Someone@Example.com").join("key"), b"KEY").unwrap();
        assert_eq!(normalized(&dir, " Someone@Example.com "), "someone@example.com");
        assert!(!account_dir(&dir, "Someone@Example.com").exists());
        assert_eq!(std::fs::read(account_dir(&dir, "someone@example.com").join("key")).unwrap(), b"KEY");
        let moved = load(&dir, "someone@example.com").unwrap();
        assert!(moved.usable_for("someone@example.com", NOW, ""));
        // Already lower case: nothing moves, and a folder there is never overwritten.
        assert_eq!(normalized(&dir, "someone@example.com"), "someone@example.com");
        std::fs::create_dir_all(account_dir(&dir, "Someone@Example.com")).unwrap();
        assert_eq!(normalized(&dir, "Someone@Example.com"), "someone@example.com");
        assert!(account_dir(&dir, "Someone@Example.com").is_dir());
        // Forgotten under either name.
        assert!(forget(&dir, "Someone@Example.com"));
        assert!(load(&dir, "someone@example.com").is_none());
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn a_corrupt_file_reads_as_no_session() {
        let dir = std::env::temp_dir().join(format!("si-session-corrupt-{}", std::process::id()));
        let path = session_path(&dir, "someone@example.com");
        std::fs::create_dir_all(path.parent().unwrap()).unwrap();
        std::fs::write(&path, b"{not json").unwrap();
        assert!(load(&dir, "someone@example.com").is_none());
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn only_network_anisette_and_busy_errors_keep_the_token() {
        for transient in [
            " ● Failed to get anisette headers\n ● HTTP status server error (522 <unknown status code>)",
            " ● error sending request for url (https://developerservices2.apple.com/services/QH65B2/listTeams.action)",
            " ● HTTP status client error (429 Too Many Requests) for url (https://developerservices2.apple.com/)",
            " ● Developer request failed\n ● HTTP status server error (503 Service Unavailable)",
        ] {
            assert!(is_transient(transient), "{transient}");
        }
        for rejected in [
            " ● Developer error 1100: Your session has expired. Please log in.",
            " ● Developer request failed\n ● HTTP status client error (401 Unauthorized) for url (https://developerservices2.apple.com/)",
            " ● Failed to extract developer request result",
        ] {
            assert!(!is_transient(rejected), "{rejected}");
        }
    }

    #[test]
    fn account_refusals_keep_the_token() {
        for refusal in [
            " ● Failed to list developer teams\n ├ vendor/isideload/src/dev/teams.rs:26\n │\n ● Developer error 2160: Please verify the email address associated with your Apple Account. Please visit \n │ https://account.apple.com.",
            " ● Failed to list developer teams\n ● Developer error 1102: (Apple's age refusal)",
        ] {
            assert!(is_account_refusal(refusal), "{refusal}");
        }
        for other in [
            " ● Developer error 1100: Your session has expired. Please log in.",
            " ● Developer request failed\n ● HTTP status client error (401 Unauthorized) for url (https://developerservices2.apple.com/)",
        ] {
            assert!(!is_account_refusal(other), "{other}");
        }
    }

    #[test]
    fn logs_the_first_meaningful_line() {
        assert_eq!(
            first_line("\n ● Developer error 1100: expired\n ├ src/dev.rs:1"),
            "Developer error 1100: expired"
        );
    }
}
