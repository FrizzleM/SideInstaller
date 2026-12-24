//! Signing with a certificate and provisioning profile the user imported
//! (Settings › Signing) in place of the Apple ID's: a paid developer account's
//! development or distribution certificate, which lasts a year, or an
//! enterprise one. Apple isn't asked anything. The profile already names the
//! team, the App ID, the devices and the entitlements, so there is no sign-in,
//! no App ID or device to register, and the app runs until the profile or the
//! certificate expires, or Apple revokes the certificate.
//!
//! `inspect` reads a pair before Swift keeps it and says what's in it;
//! `sign_ipa` signs an app with a kept one. Both refuse a pair iOS wouldn't
//! install anything signed with: a certificate the profile doesn't list, an App
//! Store profile, one for another platform, either one expired, or a
//! certificate from an authority whose chain SideInstaller can't send.
//!
//! The app is signed the way `Sideloader::sign_app` signs it (isideload, README
//! change 1): every app extension gets the app's profile, so one profile covers
//! the whole app. Under a wildcard App ID (`TEAMID.*`) its bundle ID stays as it
//! is, as the signing apps that take these certificates leave it, and each
//! bundle gets its own `application-identifier`. Under a narrower wildcard
//! (`TEAMID.com.example.*`) an app outside it goes under it whole, as
//! `com.example.<its bundle ID>`: the one case where the bundle ID changes.
//! Under an explicit App ID the app keeps its bundle ID too: it and its
//! extensions are signed with the profile's `application-identifier` as it is,
//! as Feather, ESign and KSign do through zsign, so a certificate for a single
//! App ID installs several apps side by side instead of each replacing the
//! last. Either way they all carry the profile's entitlements, as with an
//! Apple ID.

use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::path::PathBuf;
use std::time::{SystemTime, UNIX_EPOCH};

use apple_codesign_quick::{sign_bundle, BundleSigningSettings, ProvisioningProfile, RustCryptoCmsSigner};
use der::Decode;
use isideload::sideload::application::{Application, SpecialApp};
use isideload::sideload::sign::merge_extra_entitlements;
use plist::{Dictionary, Value};
use rsa::pkcs8::EncodePrivateKey;
use serde::Serialize;
use sha2::{Digest, Sha256};

use crate::error_text::report_text;
use crate::ffi_util::{cstr, opt_str};
use crate::p12::{self, ArchiveIdentity, IdentityError};

/// Return codes, as sideinstaller.h lists them.
const RC_FAILED: i32 = 1;
const RC_ARGUMENT: i32 = 2;
/// The archive won't open with the password given.
const RC_PASSWORD: i32 = 3;
/// The pair can't sign anything iOS installs (`Problem`).
const RC_UNUSABLE: i32 = 4;
/// The profile doesn't list the device the app is for.
const RC_DEVICE: i32 = 5;

/// What a provisioning profile lets apps signed with it be installed through.
#[derive(Serialize, Clone, Copy, Debug, PartialEq, Eq)]
#[serde(rename_all = "lowercase")]
enum ProfileKind {
    /// The devices it lists, and debuggable (`get-task-allow`).
    Development,
    /// The devices it lists.
    AdHoc,
    /// Any device: in-house distribution.
    Enterprise,
    /// Only the App Store and TestFlight, never a sideload.
    AppStore,
}

/// Why a pair can't sign anything iOS installs.
#[derive(Serialize, Clone, Copy, Debug, PartialEq, Eq)]
#[serde(rename_all = "snake_case")]
enum Problem {
    CertificateNotInProfile,
    AppStoreProfile,
    OtherPlatform,
    ProfileExpired,
    CertificateExpired,
    UnknownIssuer,
}

/// A provisioning profile, as far as signing with it goes.
struct Profile {
    der: Vec<u8>,
    name: String,
    uuid: String,
    team_id: String,
    team_name: String,
    /// `application-identifier`'s first part: the team, or an old account's
    /// App ID prefix.
    app_id_prefix: String,
    /// The rest of it: `*`, `com.example.*` or one bundle ID.
    app_id_pattern: String,
    kind: ProfileKind,
    created: Option<SystemTime>,
    expires: Option<SystemTime>,
    devices: Vec<String>,
    all_devices: bool,
    platforms: Vec<String>,
    /// The certificates it lets sign, DER.
    certificates: Vec<Vec<u8>>,
    entitlements: Dictionary,
}

/// What the archive's certificate says about itself.
struct CertificateFacts {
    name: String,
    team_id: String,
    team_name: String,
    serial: String,
    not_before: SystemTime,
    not_after: SystemTime,
    sha256: String,
}

#[derive(Serialize)]
struct CertificateInfo<'a> {
    name: &'a str,
    team_id: &'a str,
    team_name: &'a str,
    serial: &'a str,
    not_before: u64,
    not_after: u64,
    sha256: &'a str,
}

#[derive(Serialize)]
struct ProfileInfo<'a> {
    name: &'a str,
    uuid: &'a str,
    team_id: &'a str,
    team_name: &'a str,
    app_id: String,
    bundle_id: &'a str,
    kind: ProfileKind,
    created: Option<u64>,
    expires: Option<u64>,
    devices: &'a [String],
    all_devices: bool,
    platforms: &'a [String],
    entitlements: Vec<&'a str>,
    app_groups: Option<Vec<&'a str>>,
}

/// What `si_identity_inspect` reports, as Swift decodes it.
#[derive(Serialize)]
struct IdentityInfo<'a> {
    certificate: CertificateInfo<'a>,
    profile: ProfileInfo<'a>,
    problem: Option<Problem>,
}

fn unix(time: SystemTime) -> u64 {
    time.duration_since(UNIX_EPOCH).map(|d| d.as_secs()).unwrap_or(0)
}

/// `time` as a date, YYYY-MM-DD in UTC, for the log.
fn day(time: SystemTime) -> String {
    let days = (unix(time) / 86_400) as i64;
    // Howard Hinnant's civil_from_days.
    let z = days + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z.rem_euclid(146_097);
    let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = doy - (153 * mp + 2) / 5 + 1;
    let m = if mp < 10 { mp + 3 } else { mp - 9 };
    let y = yoe + era * 400 + i64::from(m <= 2);
    format!("{y:04}-{m:02}-{d:02}")
}

fn string(dict: &Dictionary, key: &str) -> String {
    dict.get(key).and_then(Value::as_string).unwrap_or_default().to_string()
}

fn strings(dict: &Dictionary, key: &str) -> Vec<String> {
    dict.get(key)
        .and_then(Value::as_array)
        .map(|values| values.iter().filter_map(Value::as_string).map(str::to_string).collect())
        .unwrap_or_default()
}

fn date(dict: &Dictionary, key: &str) -> Option<SystemTime> {
    dict.get(key).and_then(Value::as_date).map(SystemTime::from)
}

impl Profile {
    /// Reads a `.mobileprovision`: a CMS message around the profile's plist.
    fn parse(der: Vec<u8>) -> Result<Self, String> {
        let parsed = ProvisioningProfile::parse(&der)
            .map_err(|e| format!("not a provisioning profile: {e}"))?;
        let plist = parsed.plist().clone();
        Self::from_plist(&plist, der)
    }

    fn from_plist(plist: &Dictionary, der: Vec<u8>) -> Result<Self, String> {
        let entitlements = plist
            .get("Entitlements")
            .and_then(Value::as_dictionary)
            .cloned()
            .ok_or("the profile has no entitlements")?;
        let team_id = strings(plist, "TeamIdentifier")
            .into_iter()
            .next()
            .or_else(|| strings(plist, "ApplicationIdentifierPrefix").into_iter().next())
            .ok_or("the profile names no team")?;
        let app_id = entitlements
            .get("application-identifier")
            .and_then(Value::as_string)
            .ok_or("the profile names no App ID")?;
        let (prefix, pattern) = app_id
            .split_once('.')
            .ok_or_else(|| format!("the profile's App ID {app_id} has no team in it"))?;

        let all_devices = plist.get("ProvisionsAllDevices").and_then(Value::as_boolean).unwrap_or(false);
        let devices = strings(plist, "ProvisionedDevices");
        let debuggable = entitlements.get("get-task-allow").and_then(Value::as_boolean).unwrap_or(false);
        let kind = if all_devices {
            ProfileKind::Enterprise
        } else if devices.is_empty() {
            ProfileKind::AppStore
        } else if debuggable {
            ProfileKind::Development
        } else {
            ProfileKind::AdHoc
        };
        let certificates = plist
            .get("DeveloperCertificates")
            .and_then(Value::as_array)
            .map(|values| values.iter().filter_map(Value::as_data).map(<[u8]>::to_vec).collect())
            .unwrap_or_default();

        Ok(Profile {
            name: string(plist, "Name"),
            uuid: string(plist, "UUID"),
            team_name: string(plist, "TeamName"),
            app_id_prefix: prefix.to_string(),
            app_id_pattern: pattern.to_string(),
            kind,
            created: date(plist, "CreationDate"),
            expires: date(plist, "ExpirationDate"),
            devices,
            all_devices,
            platforms: strings(plist, "Platform"),
            certificates,
            team_id,
            entitlements,
            der,
        })
    }

    fn app_id(&self) -> String {
        format!("{}.{}", self.app_id_prefix, self.app_id_pattern)
    }

    /// True for a wildcard App ID, which covers more than one bundle ID.
    fn is_wildcard(&self) -> bool {
        self.app_id_pattern.ends_with('*')
    }

    /// The bundle ID an app first identified as `original` is signed as. Its
    /// own, except under `com.example.*` for an app outside it, which goes
    /// under it whole. An explicit App ID keeps it too: the app is signed with
    /// the profile's `application-identifier` as it is, as Feather, ESign and
    /// KSign (zsign) sign, so the store's single-App-ID certificates install
    /// any number of apps side by side instead of each replacing the last.
    fn bundle_id_for(&self, original: &str) -> String {
        match self.app_id_pattern.strip_suffix('*') {
            Some(prefix) if !prefix.is_empty() && !(original.starts_with(prefix) && original.len() > prefix.len()) => {
                format!("{prefix}{original}")
            }
            _ => original.to_string(),
        }
    }

    /// True when the profile lets apps be installed on the device `udid`.
    fn covers(&self, udid: &str) -> bool {
        self.all_devices || self.devices.iter().any(|d| d.eq_ignore_ascii_case(udid))
    }

    /// True when the profile allows any keychain group of its team.
    fn grants_every_keychain_group(&self) -> bool {
        let wildcard = format!("{}.*", self.app_id_prefix);
        self.entitlements
            .get("keychain-access-groups")
            .and_then(Value::as_array)
            .is_some_and(|groups| groups.iter().any(|g| g.as_string() == Some(wildcard.as_str())))
    }

    /// The app groups the profile grants, which an app signed with it gets as
    /// they are: empty when it names none, and `None` when the entitlement
    /// isn't the list of names it should be.
    fn app_groups(&self) -> Option<Vec<&str>> {
        match self.entitlements.get("com.apple.security.application-groups") {
            None => Some(Vec::new()),
            Some(groups) => groups.as_array()?.iter().map(Value::as_string).collect(),
        }
    }

    /// The entitlements the app is signed with as `bundle_id`: the profile's,
    /// with a wildcard `application-identifier` made the app's, LiveContainer's
    /// keychain groups as isideload's `sign` gives them, and the user's own
    /// on top (`extra`, the Customize sheet's file).
    fn entitlements_for(
        &self,
        bundle_id: &str,
        special: Option<&SpecialApp>,
        extra: Option<&Dictionary>,
    ) -> Dictionary {
        let mut entitlements = self.entitlements.clone();
        if self.is_wildcard() {
            entitlements.insert(
                "application-identifier".into(),
                Value::String(format!("{}.{bundle_id}", self.app_id_prefix)),
            );
        }
        if matches!(special, Some(SpecialApp::SideStoreLc) | Some(SpecialApp::LiveContainer)) {
            if self.grants_every_keychain_group() {
                let shared = format!("{}.com.kdt.livecontainer.shared", self.app_id_prefix);
                let groups = std::iter::once(shared.clone())
                    .chain((1..128).map(|n| format!("{shared}.{n}")))
                    .map(Value::String)
                    .collect();
                entitlements.insert("keychain-access-groups".into(), Value::Array(groups));
            } else {
                tracing::warn!(
                    "The profile doesn't allow LiveContainer's keychain groups, so it can't keep apps' keychains apart"
                );
            }
        }
        if let Some(extra) = extra {
            let written = merge_extra_entitlements(&mut entitlements, extra, &self.app_id_prefix);
            tracing::info!(
                "Signing with {} entitlement(s) from the user's file: {}",
                written.len(),
                written.join(", ")
            );
        }
        entitlements
    }

    /// An app extension's entitlements: the app's, under its own App ID when
    /// the profile's is a wildcard.
    fn extension_entitlements(&self, main: &Dictionary, bundle_id: &str) -> Dictionary {
        let mut entitlements = main.clone();
        if self.is_wildcard() {
            entitlements.insert(
                "application-identifier".into(),
                Value::String(format!("{}.{bundle_id}", self.app_id_prefix)),
            );
        }
        entitlements
    }
}

fn certificate_facts(der: &[u8]) -> Result<CertificateFacts, String> {
    let cert = x509_cert::Certificate::from_der(der).map_err(|e| format!("unreadable certificate: {e}"))?;
    let tbs = cert.tbs_certificate();
    let subject = tbs.subject();
    let text = |value: der::Result<Option<_>>| value.ok().flatten().map(String::from).unwrap_or_default();
    let serial = hex::encode_upper(tbs.serial_number().as_bytes());
    Ok(CertificateFacts {
        name: text(subject.common_name()),
        team_id: text(subject.organization_unit()),
        team_name: text(subject.organization()),
        serial: serial.trim_start_matches('0').to_string(),
        not_before: UNIX_EPOCH + tbs.validity().not_before.to_unix_duration(),
        not_after: UNIX_EPOCH + tbs.validity().not_after.to_unix_duration(),
        sha256: hex::encode_upper(&Sha256::digest(der)[..]),
    })
}

/// The signer for `identity`, with the chain up to Apple's root: the issuer
/// from the archive if it holds one, or Apple's WWDR G3, which issues every
/// development and distribution certificate made since 2021.
fn cms_signer(identity: &ArchiveIdentity) -> Result<RustCryptoCmsSigner, String> {
    let key = identity.key.to_pkcs8_der().map_err(|e| format!("couldn't encode the key: {e}"))?;
    RustCryptoCmsSigner::from_der(key.as_bytes(), &identity.certificate, identity.others.iter())
        .map_err(|e| e.to_string())
}

/// Why the pair can't sign anything iOS installs, if it can't; with the
/// reason in words, for the log.
fn problem(
    identity: &ArchiveIdentity,
    cert: &CertificateFacts,
    profile: &Profile,
    now: SystemTime,
) -> Option<(Problem, String)> {
    if !profile.certificates.iter().any(|c| c == &identity.certificate) {
        return Some((
            Problem::CertificateNotInProfile,
            format!("the profile “{}” doesn't list the certificate {} ({})", profile.name, cert.name, cert.serial),
        ));
    }
    if profile.kind == ProfileKind::AppStore {
        return Some((
            Problem::AppStoreProfile,
            format!("“{}” is an App Store profile, which iOS takes only from the App Store or TestFlight", profile.name),
        ));
    }
    if !profile.platforms.is_empty() && !profile.platforms.iter().any(|p| p == "iOS") {
        return Some((
            Problem::OtherPlatform,
            format!("“{}” is a profile for {}, not iOS", profile.name, profile.platforms.join(", ")),
        ));
    }
    if let Some(expires) = profile.expires.filter(|e| *e <= now) {
        return Some((Problem::ProfileExpired, format!("the profile “{}” expired on {}", profile.name, day(expires))));
    }
    if cert.not_after <= now {
        return Some((Problem::CertificateExpired, format!("the certificate {} expired on {}", cert.name, day(cert.not_after))));
    }
    if let Err(e) = cms_signer(identity) {
        return Some((
            Problem::UnknownIssuer,
            format!("SideInstaller can't build the certificate's chain up to Apple's root: {e}"),
        ));
    }
    None
}

/// The pair `p12` + `profile_der` makes, read with `password`.
struct Pair {
    identity: ArchiveIdentity,
    cert: CertificateFacts,
    profile: Profile,
}

/// Reads a pair; the error carries its return code.
fn read_pair(p12: &[u8], password: &str, profile_der: Vec<u8>) -> Result<Pair, (i32, String)> {
    let identity = p12::signing_identity(p12, password).map_err(|e| match e {
        IdentityError::Password(e) => (RC_PASSWORD, format!("the .p12 file: {e}")),
        IdentityError::Unreadable(e) => (RC_FAILED, format!("the .p12 file: {e}")),
    })?;
    let profile = Profile::parse(profile_der).map_err(|e| (RC_FAILED, format!("the provisioning profile: {e}")))?;
    let cert = certificate_facts(&identity.certificate).map_err(|e| (RC_FAILED, format!("the .p12 file: {e}")))?;
    Ok(Pair { identity, cert, profile })
}

fn info_json(pair: &Pair, problem: Option<Problem>) -> Result<String, String> {
    let (cert, profile) = (&pair.cert, &pair.profile);
    let info = IdentityInfo {
        certificate: CertificateInfo {
            name: &cert.name,
            team_id: &cert.team_id,
            team_name: &cert.team_name,
            serial: &cert.serial,
            not_before: unix(cert.not_before),
            not_after: unix(cert.not_after),
            sha256: &cert.sha256,
        },
        profile: ProfileInfo {
            name: &profile.name,
            uuid: &profile.uuid,
            team_id: &profile.team_id,
            team_name: &profile.team_name,
            app_id: profile.app_id(),
            bundle_id: &profile.app_id_pattern,
            kind: profile.kind,
            created: profile.created.map(unix),
            expires: profile.expires.map(unix),
            devices: &profile.devices,
            all_devices: profile.all_devices,
            platforms: &profile.platforms,
            entitlements: profile.entitlements.keys().map(String::as_str).collect(),
            app_groups: profile.app_groups(),
        },
        problem,
    };
    serde_json::to_string(&info).map_err(|e| format!("serialize: {e}"))
}

/// Reads the archive `p12` (opened with `password`) and the profile `profile`,
/// setting `*out_json` to what they hold (`IdentityInfo`) unless one can't be
/// read. Returns 0; 3 when the archive won't open with `password`; 4 when the
/// pair can't sign (its `problem` says why, `*out_error` in words); 1 when a
/// file can't be read.
///
/// # Safety
/// `p12` and `profile` must point to that many readable bytes; `password` null
/// or a valid C string; out pointers valid.
pub unsafe fn inspect(
    p12: *const u8,
    p12_len: usize,
    password: *const c_char,
    profile: *const u8,
    profile_len: usize,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if p12.is_null() || profile.is_null() {
        *out_error = cstr("no certificate or profile");
        return RC_ARGUMENT;
    }
    let p12 = std::slice::from_raw_parts(p12, p12_len).to_vec();
    let profile = std::slice::from_raw_parts(profile, profile_len).to_vec();
    let password = opt_str(password, "");

    let result = catch_unwind(AssertUnwindSafe(|| {
        let pair = read_pair(&p12, &password, profile)?;
        let found = problem(&pair.identity, &pair.cert, &pair.profile, SystemTime::now());
        let json = info_json(&pair, found.as_ref().map(|(p, _)| *p)).map_err(|e| (RC_FAILED, e))?;
        Ok::<_, (i32, String)>((json, found.map(|(_, text)| text)))
    }));
    match result {
        Ok(Ok((json, None))) => {
            *out_json = cstr(json);
            0
        }
        Ok(Ok((json, Some(text)))) => {
            *out_json = cstr(json);
            *out_error = cstr(text);
            RC_UNUSABLE
        }
        Ok(Err((rc, e))) => {
            *out_error = cstr(e);
            rc
        }
        Err(_) => {
            *out_error = cstr("panic while reading the certificate");
            RC_ARGUMENT
        }
    }
}

/// Signs the IPA, or unpacked `.app`, at `ipa_path` with the certificate in
/// the archive at `p12_path` and the profile at `profile_path`, setting
/// `*out_signed_path` to the signed `.app`. `udid` is the device it's for,
/// which the profile has to list; empty skips that check. `entitlements_path`
/// is a plist of entitlements to sign with on top of the profile's, or empty.
/// Returns 0; 3 when the archive won't open with `password`; 4 when the pair
/// can't sign; 5 when the profile doesn't list `udid`; 1 otherwise.
///
/// # Safety
/// The string arguments must be null or valid C strings; out pointers valid.
#[allow(clippy::too_many_arguments)]
pub unsafe fn sign_ipa(
    ipa_path: *const c_char,
    p12_path: *const c_char,
    password: *const c_char,
    profile_path: *const c_char,
    udid: *const c_char,
    entitlements_path: *const c_char,
    out_signed_path: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    let (ipa_path, p12_path, profile_path) =
        (opt_str(ipa_path, ""), opt_str(p12_path, ""), opt_str(profile_path, ""));
    if ipa_path.is_empty() || p12_path.is_empty() || profile_path.is_empty() {
        *out_error = cstr("no app, certificate or profile to sign with");
        return RC_ARGUMENT;
    }
    let password = opt_str(password, "");
    let udid = opt_str(udid, "");
    let entitlements_path = opt_str(entitlements_path, "");

    let result = catch_unwind(AssertUnwindSafe(|| {
        let read = |path: &str, what: &str| {
            std::fs::read(path).map_err(|e| (RC_FAILED, format!("couldn't read the {what}: {e}")))
        };
        let pair = read_pair(&read(&p12_path, ".p12 file")?, &password, read(&profile_path, "provisioning profile")?)?;
        if let Some((_, text)) = problem(&pair.identity, &pair.cert, &pair.profile, SystemTime::now()) {
            return Err((RC_UNUSABLE, text));
        }
        if !udid.is_empty() && !pair.profile.covers(&udid) {
            return Err((
                RC_DEVICE,
                format!("the profile “{}” doesn't list this device ({udid})", pair.profile.name),
            ));
        }
        if udid.is_empty() {
            tracing::warn!("No device UDID to check the profile against; signing anyway");
        }
        let extra = if entitlements_path.is_empty() {
            None
        } else {
            match plist::Value::from_file(&entitlements_path).map(plist::Value::into_dictionary) {
                Ok(Some(dict)) => Some(dict),
                Ok(None) => return Err((RC_FAILED, "the entitlements file isn't a dictionary of entitlements".into())),
                Err(e) => return Err((RC_FAILED, format!("couldn't read the entitlements file: {e}"))),
            }
        };
        sign_app(&pair, PathBuf::from(&ipa_path), &udid, extra.as_ref())
            .map(|path| path.to_string_lossy().to_string())
            .map_err(|e| (RC_FAILED, e))
    }));

    match result {
        Ok(Ok(path)) => {
            tracing::info!("Signed bundle at {path}");
            *out_signed_path = cstr(path);
            0
        }
        Ok(Err((rc, e))) => {
            *out_error = cstr(e);
            rc
        }
        Err(_) => {
            *out_error = cstr("panic during signing");
            RC_ARGUMENT
        }
    }
}

fn sign_app(pair: &Pair, app_path: PathBuf, udid: &str, extra: Option<&Dictionary>) -> Result<PathBuf, String> {
    let (cert, profile) = (&pair.cert, &pair.profile);
    tracing::info!(
        "Signing {} with the imported certificate {} and the profile “{}” ({:?}, App ID {}, {})",
        app_path.display(),
        cert.name,
        profile.name,
        profile.kind,
        profile.app_id(),
        profile.expires.map(|e| format!("expires {}", day(e))).unwrap_or_else(|| "no expiry date".into()),
    );
    let mut app = Application::new(app_path).map_err(|e| format!("couldn't open the app: {}", report_text(&e)))?;
    let special = app.get_special_app();
    let original = app.main_bundle_id().map_err(|e| report_text(&e))?;
    let bundle_id = profile.bundle_id_for(&original);
    if bundle_id == original && !profile.is_wildcard() {
        tracing::info!(
            "Keeping the bundle ID {bundle_id}, signed as the profile's App ID {} (its application-identifier as it is)",
            profile.app_id()
        );
    } else if bundle_id == original {
        tracing::info!("Keeping the bundle ID {bundle_id}: the profile's App ID covers it");
    } else {
        tracing::info!("Signing the app as {bundle_id} (it was {original}): the profile's App ID is {}", profile.app_id());
        app.update_bundle_id(&original, &bundle_id).map_err(|e| report_text(&e))?;
    }

    let entitlements = profile.entitlements_for(&bundle_id, special.as_ref(), extra);
    set_alt_info(&mut app, special.as_ref(), &entitlements, udid);
    app.bundle.write_info().map_err(|e| report_text(&e))?;
    for ext in app.bundle.app_extensions_mut() {
        ext.write_info().map_err(|e| report_text(&e))?;
    }
    clear_old_signatures(&app)?;

    let signer = cms_signer(&pair.identity)?;
    // The team in the signature is the certificate's.
    let team_id = if cert.team_id.is_empty() { &profile.team_id } else { &cert.team_id };
    let mut settings = BundleSigningSettings::new(team_id, entitlements.clone(), Some(&signer));
    settings.embedded_mobileprovision = Some(profile.der.as_slice());
    for id in app_extension_ids(&app) {
        settings.embedded_mobileprovisions_by_bundle_id.insert(id.clone(), profile.der.as_slice());
        let own = profile.extension_entitlements(&entitlements, &id);
        settings.entitlements_by_bundle_id.insert(id, own);
    }
    tracing::info!(
        "Signing {} and {} app extension(s)",
        app.bundle.bundle_dir.file_name().unwrap_or_default().to_string_lossy(),
        settings.entitlements_by_bundle_id.len()
    );
    sign_bundle(&app.bundle.bundle_dir, &settings).map_err(|e| format!("couldn't sign the app: {e}"))?;
    Ok(app.into_bundle_dir())
}

/// The Info.plist values AltStore-family apps read about their install, as
/// isideload's `set_alt_info` writes them: the app groups they share their
/// data through, here the ones the profile grants, and AltStore's device.
/// The certificate isn't put in the app as isideload does for these apps: they
/// can only use one of their Apple ID's own.
fn set_alt_info(app: &mut Application, special: Option<&SpecialApp>, entitlements: &Dictionary, udid: &str) {
    let Some(special) = special else { return };
    if matches!(special, SpecialApp::SideStore | SpecialApp::SideStoreLc | SpecialApp::AltStore) {
        let groups = entitlements
            .get("com.apple.security.application-groups")
            .and_then(Value::as_array)
            .filter(|groups| !groups.is_empty())
            .cloned();
        match groups {
            Some(groups) => {
                let groups = Value::Array(groups);
                app.bundle.app_info.insert("ALTAppGroups".into(), groups.clone());
                for ext in app.bundle.app_extensions_mut() {
                    ext.app_info.insert("ALTAppGroups".into(), groups.clone());
                }
            }
            None => tracing::warn!(
                "The profile grants {special} no app group, which it keeps its data in; it may not start"
            ),
        }
    }
    if matches!(special, SpecialApp::AltStore) && !udid.is_empty() {
        app.bundle.app_info.insert("ALTDeviceID".into(), Value::String(udid.to_string()));
    }
}

/// Deletes each bundle's `_CodeSignature` before it's signed again, as
/// isideload's `sign` does: anything left in there would be sealed as a
/// resource and fail verification.
fn clear_old_signatures(app: &Application) -> Result<(), String> {
    let nested = app.bundle.collect_nested_bundles();
    for dir in std::iter::once(&app.bundle.bundle_dir).chain(nested.iter().map(|b| &b.bundle_dir)) {
        let signature = dir.join("_CodeSignature");
        if signature.is_dir() {
            std::fs::remove_dir_all(&signature)
                .map_err(|e| format!("couldn't remove the old signature in {}: {e}", dir.display()))?;
        }
    }
    Ok(())
}

/// The bundle ID of every app extension, nested ones too, in `PlugIns` or
/// `Extensions`.
fn app_extension_ids(app: &Application) -> Vec<String> {
    app.bundle
        .collect_nested_bundles()
        .iter()
        .filter(|b| b.bundle_dir.extension().and_then(|e| e.to_str()) == Some("appex"))
        .filter_map(|b| b.bundle_identifier().map(str::to_string))
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use rsa::pkcs8::DecodePrivateKey;
    use std::time::Duration;

    /// `days` from now, back when negative.
    fn days_from_now(days: i64) -> SystemTime {
        let offset = Duration::from_secs(days.unsigned_abs() * 86_400);
        if days >= 0 {
            SystemTime::now() + offset
        } else {
            SystemTime::now() - offset
        }
    }

    const PROFILE: &[u8] = include_bytes!("../testdata/identity/adhoc.mobileprovision");
    const CERT: &[u8] = include_bytes!("../testdata/p12/cert.der");
    const KEY: &[u8] = include_bytes!("../testdata/p12/key.pk8");
    /// LibreSSL's `pkcs12 -export` (RC2-40 certificate, 3DES key), whose
    /// password is the certificate's serial.
    const OPENSSL: &[u8] = include_bytes!("../testdata/p12/openssl.p12");
    const OPENSSL_PASSWORD: &str = "5A3C9F01D2E4B6A8";
    const SIDESIGN: &[u8] = include_bytes!("../testdata/p12/sidesign.p12");

    fn identity() -> ArchiveIdentity {
        p12::signing_identity(OPENSSL, OPENSSL_PASSWORD).ok().unwrap()
    }

    /// The fixture's plist, to change for one test.
    fn fixture_plist() -> Dictionary {
        ProvisioningProfile::parse(PROFILE).unwrap().plist().clone()
    }

    fn profile_from(plist: Dictionary) -> Profile {
        Profile::from_plist(&plist, Vec::new()).unwrap()
    }

    fn entitlements_of(plist: &mut Dictionary) -> &mut Dictionary {
        plist.get_mut("Entitlements").and_then(Value::as_dictionary_mut).unwrap()
    }

    #[test]
    fn reads_the_fixture_profile() {
        let profile = Profile::parse(PROFILE.to_vec()).unwrap();
        assert_eq!(profile.name, "Test Ad Hoc");
        assert_eq!(profile.uuid, "8D1C1F0E-1234-4ABC-9DEF-0123456789AB");
        assert_eq!(profile.team_id, "TEAM123456");
        assert_eq!(profile.team_name, "Test");
        assert_eq!(profile.app_id(), "TEAM123456.*");
        assert_eq!(profile.kind, ProfileKind::AdHoc);
        assert_eq!(profile.devices.len(), 2);
        assert_eq!(profile.certificates, vec![CERT.to_vec()]);
        assert_eq!(day(profile.expires.unwrap()), "2036-10-01");
        assert_eq!(day(profile.created.unwrap()), "2026-10-17");
    }

    #[test]
    fn opens_an_archive_whatever_its_shape() {
        let key = rsa::RsaPrivateKey::from_pkcs8_der(KEY).unwrap();
        // LibreSSL's (RC2 and 3DES), SideSign's (unencrypted) and one as
        // OpenSSL 3 and recent Keychain Access write it (PBES2/AES-256).
        let mut store = p12_keystore::KeyStore::new();
        store.add_entry(
            "test",
            p12_keystore::KeyStoreEntry::PrivateKeyChain(p12_keystore::PrivateKeyChain::new(
                vec![7u8; 20],
                p12_keystore::PrivateKey::from_der(KEY).unwrap(),
                vec![p12_keystore::Certificate::from_der(CERT).unwrap()],
            )),
        );
        let aes = store.writer("pässword").write().unwrap();
        for (archive, password) in [(OPENSSL, OPENSSL_PASSWORD), (SIDESIGN, "anything"), (&aes[..], "pässword")] {
            let identity = p12::signing_identity(archive, password).ok().unwrap();
            assert_eq!(identity.certificate, CERT);
            assert_eq!(identity.key.to_public_key(), key.to_public_key());
            assert!(identity.others.is_empty());
        }
        assert!(matches!(p12::signing_identity(OPENSSL, "wrong"), Err(IdentityError::Password(_))));
        assert!(matches!(p12::signing_identity(&aes, ""), Err(IdentityError::Password(_))));
        assert!(matches!(p12::signing_identity(b"nope", ""), Err(IdentityError::Unreadable(_))));
    }

    #[test]
    fn a_pair_that_goes_together_can_sign() {
        let pair = read_pair(OPENSSL, OPENSSL_PASSWORD, PROFILE.to_vec()).ok().unwrap();
        assert_eq!(pair.cert.name, "Apple Development: Test (TEST000000)");
        assert_eq!(pair.cert.team_id, "TEAM123456");
        assert_eq!(pair.cert.serial, OPENSSL_PASSWORD);
        assert!(problem(&pair.identity, &pair.cert, &pair.profile, SystemTime::now()).is_none());

        let json: serde_json::Value = serde_json::from_str(&info_json(&pair, None).unwrap()).unwrap();
        assert_eq!(json["certificate"]["team_name"], "Test");
        assert_eq!(json["profile"]["kind"], "adhoc");
        assert_eq!(json["profile"]["bundle_id"], "*");
        assert_eq!(json["profile"]["app_id"], "TEAM123456.*");
        assert_eq!(json["profile"]["expires"], 2_106_496_800u64);
        assert_eq!(json["problem"], serde_json::Value::Null);
    }

    #[test]
    fn the_profiles_app_groups_are_reported() {
        let mut pair = read_pair(OPENSSL, OPENSSL_PASSWORD, PROFILE.to_vec()).ok().unwrap();
        let mut reported = |groups: Option<Value>| {
            let mut plist = fixture_plist();
            if let Some(groups) = groups {
                entitlements_of(&mut plist).insert("com.apple.security.application-groups".into(), groups);
            }
            pair.profile = profile_from(plist);
            let json: serde_json::Value = serde_json::from_str(&info_json(&pair, None).unwrap()).unwrap();
            json["profile"]["app_groups"].clone()
        };

        // The fixture grants none.
        assert_eq!(reported(None), serde_json::json!([]));
        assert_eq!(reported(Some(Value::Array(Vec::new()))), serde_json::json!([]));
        let names = ["group.com.SideStore.SideStore.TEAM123456", "group.com.example"];
        let groups = names.iter().map(|g| Value::String((*g).into())).collect();
        assert_eq!(reported(Some(Value::Array(groups))), serde_json::json!(names));
        // Anything but a list of names isn't guessed at.
        assert_eq!(reported(Some(Value::String("group.com.example".into()))), serde_json::Value::Null);
        assert_eq!(reported(Some(Value::Array(vec![Value::Boolean(true)]))), serde_json::Value::Null);
    }

    #[test]
    fn a_wrong_password_is_told_apart() {
        assert_eq!(read_pair(OPENSSL, "wrong", PROFILE.to_vec()).err().unwrap().0, RC_PASSWORD);
        assert_eq!(read_pair(OPENSSL, OPENSSL_PASSWORD, b"nope".to_vec()).err().unwrap().0, RC_FAILED);
    }

    #[test]
    fn the_kind_follows_the_devices_and_debugging() {
        let mut plist = fixture_plist();
        assert_eq!(profile_from(plist.clone()).kind, ProfileKind::AdHoc);
        entitlements_of(&mut plist).insert("get-task-allow".into(), Value::Boolean(true));
        assert_eq!(profile_from(plist.clone()).kind, ProfileKind::Development);
        plist.remove("ProvisionedDevices");
        assert_eq!(profile_from(plist.clone()).kind, ProfileKind::AppStore);
        plist.insert("ProvisionsAllDevices".into(), Value::Boolean(true));
        assert_eq!(profile_from(plist).kind, ProfileKind::Enterprise);
    }

    #[test]
    fn refuses_what_ios_wouldnt_install() {
        let identity = identity();
        let cert = certificate_facts(CERT).unwrap();
        let now = SystemTime::now();
        let found = |plist: Dictionary| problem(&identity, &cert, &profile_from(plist), now).map(|(p, _)| p);

        assert_eq!(found(fixture_plist()), None);

        let mut other_certificate = fixture_plist();
        other_certificate.insert("DeveloperCertificates".into(), Value::Array(vec![Value::Data(vec![0x30, 0])]));
        assert_eq!(found(other_certificate), Some(Problem::CertificateNotInProfile));

        let mut app_store = fixture_plist();
        app_store.remove("ProvisionedDevices");
        assert_eq!(found(app_store), Some(Problem::AppStoreProfile));

        let mut mac = fixture_plist();
        mac.insert("Platform".into(), Value::Array(vec![Value::String("OSX".into())]));
        assert_eq!(found(mac), Some(Problem::OtherPlatform));

        let mut expired = fixture_plist();
        expired.insert("ExpirationDate".into(), Value::Date(days_from_now(-1).into()));
        assert_eq!(found(expired), Some(Problem::ProfileExpired));

        // The certificate is good until 2036.
        let later = UNIX_EPOCH + Duration::from_secs(2_200_000_000);
        let mut far = fixture_plist();
        far.remove("ExpirationDate");
        assert_eq!(
            problem(&identity, &cert, &profile_from(far), later).map(|(p, _)| p),
            Some(Problem::CertificateExpired)
        );
    }

    #[test]
    fn bundle_ids_follow_the_app_id() {
        let mut plist = fixture_plist();
        let with_app_id = |plist: &mut Dictionary, app_id: &str| {
            entitlements_of(plist).insert("application-identifier".into(), Value::String(app_id.into()));
            profile_from(plist.clone())
        };
        let any = with_app_id(&mut plist, "TEAM123456.*");
        assert!(any.is_wildcard());
        assert_eq!(any.bundle_id_for("com.example.app"), "com.example.app");

        let under = with_app_id(&mut plist, "TEAM123456.com.example.*");
        assert_eq!(under.bundle_id_for("com.example.app"), "com.example.app");
        assert_eq!(under.bundle_id_for("org.other.app"), "com.example.org.other.app");
        assert_eq!(under.bundle_id_for("com.example"), "com.example.com.example");

        let one = with_app_id(&mut plist, "OLDPREFIX1.com.example.one");
        assert!(!one.is_wildcard());
        assert_eq!(one.app_id_prefix, "OLDPREFIX1");
        assert_eq!(one.bundle_id_for("org.other.app"), "org.other.app");
        // Signed with the profile's own application-identifier, as zsign does.
        let entitlements = one.entitlements_for("org.other.app", None, None);
        assert_eq!(
            entitlements.get("application-identifier").and_then(Value::as_string),
            Some("OLDPREFIX1.com.example.one")
        );
    }

    #[test]
    fn devices_are_matched_whatever_their_case() {
        let profile = profile_from(fixture_plist());
        assert!(profile.covers("00008101-000a1b2c3d4e5f60"));
        assert!(profile.covers("0123456789ABCDEF0123456789ABCDEF01234567"));
        assert!(!profile.covers("00008140-000000000000001E"));
        let mut everyone = fixture_plist();
        everyone.insert("ProvisionsAllDevices".into(), Value::Boolean(true));
        assert!(profile_from(everyone).covers("00008140-000000000000001E"));
    }

    #[test]
    fn entitlements_name_each_bundle_under_a_wildcard() {
        let profile = profile_from(fixture_plist());
        let main = profile.entitlements_for("com.example.app", None, None);
        assert_eq!(main["application-identifier"], Value::String("TEAM123456.com.example.app".into()));
        assert_eq!(main["keychain-access-groups"], Value::Array(vec![Value::String("TEAM123456.*".into())]));
        let widget = profile.extension_entitlements(&main, "com.example.app.widget");
        assert_eq!(widget["application-identifier"], Value::String("TEAM123456.com.example.app.widget".into()));
        assert_eq!(widget["get-task-allow"], Value::Boolean(false));

        let mut explicit = fixture_plist();
        entitlements_of(&mut explicit)
            .insert("application-identifier".into(), Value::String("TEAM123456.com.example.one".into()));
        let explicit = profile_from(explicit);
        let main = explicit.entitlements_for("com.example.one", None, None);
        let widget = explicit.extension_entitlements(&main, "com.example.one.widget");
        assert_eq!(widget["application-identifier"], Value::String("TEAM123456.com.example.one".into()));
    }

    #[test]
    fn livecontainer_gets_its_keychain_groups_where_the_profile_allows_them() {
        let profile = profile_from(fixture_plist());
        let lc = profile.entitlements_for("com.kdt.livecontainer", Some(&SpecialApp::LiveContainer), None);
        let groups = lc["keychain-access-groups"].as_array().unwrap();
        assert_eq!(groups.len(), 128);
        assert_eq!(groups[0], Value::String("TEAM123456.com.kdt.livecontainer.shared".into()));

        let mut narrow = fixture_plist();
        entitlements_of(&mut narrow).insert(
            "keychain-access-groups".into(),
            Value::Array(vec![Value::String("TEAM123456.com.example.shared".into())]),
        );
        let lc = profile_from(narrow).entitlements_for("com.kdt.livecontainer", Some(&SpecialApp::LiveContainer), None);
        assert_eq!(lc["keychain-access-groups"].as_array().unwrap().len(), 1);
    }

    #[test]
    fn the_users_entitlements_go_on_top_but_never_the_app_id() {
        let profile = profile_from(fixture_plist());
        let mut extra = Dictionary::new();
        extra.insert("application-identifier".into(), Value::String("OTHER12345.com.other".into()));
        extra.insert("com.apple.developer.kernel.increased-memory-limit".into(), Value::Boolean(true));
        let signed = profile.entitlements_for("com.example.app", None, Some(&extra));
        assert_eq!(signed["application-identifier"], Value::String("TEAM123456.com.example.app".into()));
        assert_eq!(signed["com.apple.developer.kernel.increased-memory-limit"], Value::Boolean(true));
    }

    #[test]
    fn dates_read_as_days() {
        assert_eq!(day(UNIX_EPOCH), "1970-01-01");
        assert_eq!(day(UNIX_EPOCH + Duration::from_secs(951_782_400)), "2000-02-29");
        assert_eq!(day(UNIX_EPOCH + Duration::from_secs(2_106_496_800)), "2036-10-01");
    }
}
