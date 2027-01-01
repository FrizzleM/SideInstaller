//! Apple ID sign-in and IPA signing via `isideload`. Only its signing path is
//! used; installing happens over the app's own RSD tunnel.
//!
//! `si_apple_signin` logs in, opens a developer session on the team the caller
//! names or picks (`team.rs`), and returns an opaque `SignSession`.
//! `si_sign_ipa` then signs an IPA with it, registering the App ID, profile and
//! certificate along the way.

use std::ffi::{c_char, c_void, CStr, CString};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::path::{Path, PathBuf};
use std::time::{SystemTime, UNIX_EPOCH};

use base64::{prelude::BASE64_STANDARD, Engine as _};
use idevice::remote_pairing::RpPairingFile;
use isideload::{
    anisette::remote_v3::{state::AnisetteState, state_key_for},
    auth::apple_account::{TwoFactorCallbackParams, TwoFactorCallbackResponse},
    dev::{
        app_groups::AppGroupsApi,
        app_ids::{AppId, AppIdsApi, ListAppIdsResponse},
        device_type::DeveloperDeviceType,
    },
    sideload::{
        builder::MaxCertsBehavior,
        cert_identity::CertificateIdentity,
        sideloader::{MemoryLimit, Sideloader},
        sign_as::{SignAs, SignedApp},
        SideloaderBuilder, TeamSelection,
    },
    util::{fs_storage::FsStorage, storage::SideloadingStorage},
};

use rootcause::Report;
use serde::{Deserialize, Serialize};
use tracing::subscriber::NoSubscriber;

use crate::apple_session;
use crate::error_text::report_text;
use crate::ffi_util::cstr;
use crate::team;

/// `int (*)(void *ctx, const char *teams_json, char *out_buf, size_t buf_len)`.
///
/// Asked when the account is on more than one developer team and the caller
/// named none of them. `teams_json` lists them in Apple's order, each a
/// [`team::Choice`]. Swift writes the picked team's ID, NUL-terminated, into
/// `out_buf` and returns 1, or returns 0 to stop the sign-in.
pub type TeamCb = Option<
    extern "C" fn(
        ctx: *mut c_void,
        teams_json: *const c_char,
        out_buf: *mut c_char,
        buf_len: usize,
    ) -> i32,
>;

/// `int (*)(void *ctx, const char *request_json, char *out_buf, size_t buf_len)`.
///
/// `request_json` is a [`TwoFactorRequest`]: what Apple is waiting for. Swift
/// writes a NUL-terminated [`TwoFactorAnswer`] as JSON into `out_buf` and
/// returns 1, or returns 0 if the user cancelled.
pub type TwoFactorCb = Option<
    extern "C" fn(
        ctx: *mut c_void,
        request_json: *const c_char,
        out_buf: *mut c_char,
        buf_len: usize,
    ) -> i32,
>;

/// What the 2FA prompt is being asked for.
#[derive(Serialize, Debug, PartialEq)]
#[serde(rename_all = "camelCase")]
pub(crate) struct TwoFactorRequest {
    /// Where the pending code went: `device`, `sms` or `voice`. `choose` when
    /// the last method failed and nothing is pending.
    method: &'static str,
    selected_number_id: Option<u32>,
    last_error: Option<String>,
    numbers: Vec<TwoFactorNumber>,
}

#[derive(Serialize, Debug, PartialEq)]
#[serde(rename_all = "camelCase")]
pub(crate) struct TwoFactorNumber {
    id: u32,
    /// Masked by Apple, as in `+39 ••• ••• ••89`.
    number: String,
    /// `sms` or `voice`, or empty when Apple doesn't say. A `voice` number
    /// can't take a text.
    push_mode: String,
}

impl From<&TwoFactorCallbackParams> for TwoFactorRequest {
    fn from(params: &TwoFactorCallbackParams) -> Self {
        let method = if params.unknown {
            "choose"
        } else if params.voice {
            "voice"
        } else if params.sms {
            "sms"
        } else {
            "device"
        };
        TwoFactorRequest {
            method,
            selected_number_id: params.selected_number_id,
            last_error: params.last_error.clone(),
            numbers: params
                .numbers
                .iter()
                .map(|n| TwoFactorNumber {
                    id: n.id,
                    number: n.number_with_dial_code.clone(),
                    push_mode: n.push_mode.clone(),
                })
                .collect(),
        }
    }
}

/// The user's reply, as Swift sends it.
#[derive(Deserialize, Debug, PartialEq)]
#[serde(tag = "action", rename_all = "lowercase")]
pub(crate) enum TwoFactorAnswer {
    Code { code: String },
    Sms { id: u32 },
    Voice { id: u32 },
    Devices,
    Resend,
}

impl From<TwoFactorAnswer> for TwoFactorCallbackResponse {
    fn from(answer: TwoFactorAnswer) -> Self {
        match answer {
            TwoFactorAnswer::Code { code } => Self::SubmitCode(code.trim().to_string()),
            TwoFactorAnswer::Sms { id } => Self::SendSms(id),
            TwoFactorAnswer::Voice { id } => Self::CallNumber(id),
            TwoFactorAnswer::Devices => Self::SendToDevices,
            TwoFactorAnswer::Resend => Self::ResendCode,
        }
    }
}

/// Opaque handle owning the tokio runtime and the built Sideloader.
pub struct SignSession {
    rt: tokio::runtime::Runtime,
    sideloader: Sideloader,
    /// Stored because `Sideloader` doesn't expose it; `account_config` needs it
    /// to look up the signing identity the same way `sign_app` does.
    storage_dir: PathBuf,
    /// The anisette server signed in through. Each server family keeps its
    /// own identity, and the hand-offs carry the one this session's token
    /// was issued to (`state_key_for`).
    anisette_url: String,
}

impl SignSession {
    /// The provisioned anisette identity this session signed in with.
    fn anisette_state(&self, storage: &FsStorage) -> Result<(AnisetteState, Vec<u8>), String> {
        let key = state_key_for(storage, &self.anisette_url);
        let raw = storage
            .retrieve_data(&key)
            .map_err(|e| format!("could not read the anisette state: {e}"))?
            .ok_or("no anisette state stored yet — sign in first")?;
        let state: AnisetteState = plist::from_bytes(&raw)
            .map_err(|e| format!("could not parse the anisette state: {e}"))?;
        let adi_pb = state
            .adi_pb
            .clone()
            .ok_or("this device hasn't been provisioned with the anisette server yet")?;
        Ok((state, adi_pb))
    }
}

// Used only through its own runtime, serialized by Swift on one queue.
unsafe impl Send for SignSession {}

/// Wraps the 2FA callback context so it can cross thread boundaries.
pub(crate) struct TwoFaCtx(pub(crate) *mut c_void);
unsafe impl Send for TwoFaCtx {}
unsafe impl Sync for TwoFaCtx {}

unsafe fn opt(p: *const c_char, default: &str) -> String {
    if p.is_null() {
        return default.to_string();
    }
    CStr::from_ptr(p).to_str().unwrap_or(default).to_string()
}

/// Build the 2FA closure that bridges to Swift, shared with `certs.rs`. The
/// callback blocks until the user answers, so the future is already resolved.
pub(crate) fn make_2fa(
    cb: TwoFactorCb,
    ctx: TwoFaCtx,
) -> impl Fn(TwoFactorCallbackParams) -> std::future::Ready<Result<TwoFactorCallbackResponse, Report>>
       + Send
       + Sync {
    move |params| std::future::ready(Ok(ask_swift(cb, &ctx, &params)))
}

fn ask_swift(
    cb: TwoFactorCb,
    ctx: &TwoFaCtx,
    params: &TwoFactorCallbackParams,
) -> TwoFactorCallbackResponse {
    let Some(cb) = cb else {
        return TwoFactorCallbackResponse::Abort;
    };
    let request = serde_json::to_string(&TwoFactorRequest::from(params))
        .ok()
        .and_then(|json| CString::new(json).ok());
    let Some(request) = request else {
        tracing::error!("2FA: couldn't encode the prompt for Swift; aborting");
        return TwoFactorCallbackResponse::Abort;
    };
    let mut buf = vec![0u8; 512];
    let rc = cb(ctx.0, request.as_ptr(), buf.as_mut_ptr() as *mut c_char, buf.len());
    if rc == 0 {
        return TwoFactorCallbackResponse::Abort;
    }
    // Read the NUL-terminated answer Swift wrote into the buffer.
    let end = buf.iter().position(|&b| b == 0).unwrap_or(buf.len());
    parse_answer(&buf[..end])
}

fn parse_answer(bytes: &[u8]) -> TwoFactorCallbackResponse {
    match serde_json::from_slice::<TwoFactorAnswer>(bytes) {
        Ok(answer) => answer.into(),
        Err(e) => {
            tracing::error!("2FA: unreadable answer from Swift ({e}); aborting");
            TwoFactorCallbackResponse::Abort
        }
    }
}

/// Asks Swift which of `choices` signs, through `cb`, shared with `certs.rs`.
/// The callback blocks until the user answers. Returns the picked team's ID,
/// or None when they picked none. Without a callback, the first team signs,
/// as before teams could be picked.
pub(crate) fn ask_team(cb: TeamCb, ctx: &TwoFaCtx, choices: &[team::Choice]) -> Option<String> {
    let Some(cb) = cb else {
        return choices.first().map(|c| c.team_id.clone());
    };
    let request = serde_json::to_string(choices)
        .ok()
        .and_then(|json| CString::new(json).ok());
    let Some(request) = request else {
        tracing::error!("Teams: couldn't encode the question for Swift; stopping");
        return None;
    };
    let mut buf = vec![0u8; 64];
    let rc = cb(ctx.0, request.as_ptr(), buf.as_mut_ptr() as *mut c_char, buf.len());
    if rc == 0 {
        return None;
    }
    // Read the NUL-terminated team ID Swift wrote into the buffer.
    let end = buf.iter().position(|&b| b == 0).unwrap_or(buf.len());
    let answer = String::from_utf8_lossy(&buf[..end]).trim().to_string();
    (!answer.is_empty()).then_some(answer)
}

/// Log in, open a developer session, and build a Sideloader. Returns 0 on
/// success; free the session with `si_sign_session_free`.
///
/// `team_id` is the team to sign with, the one the caller remembers for this
/// Apple ID; NULL or empty for none. When the account isn't on it and is on
/// more than one team, `team_cb` is asked which (see [`team::pick`]).
///
/// # Safety
/// All `*const c_char` args must be null or valid C strings; the out pointers
/// must be valid and writable.
#[allow(clippy::too_many_arguments)]
pub unsafe fn apple_signin(
    apple_id: *const c_char,
    password: *const c_char,
    anisette_url: *const c_char,
    machine_name: *const c_char,
    storage_dir: *const c_char,
    remember_session: i32,
    team_id: *const c_char,
    twofa_cb: TwoFactorCb,
    team_cb: TeamCb,
    ctx: *mut c_void,
    out_session: *mut *mut SignSession,
    out_summary: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    let password = opt(password, "");
    let anisette_url = opt(anisette_url, "https://ani.sidestore.io");
    let machine_name = opt(machine_name, "SideInstaller");
    let storage_dir = opt(storage_dir, ".");
    let apple_id = apple_session::normalized(Path::new(&storage_dir), &opt(apple_id, ""));
    let wanted = opt(team_id, "").trim().to_string();
    let twofa = make_2fa(twofa_cb, TwoFaCtx(ctx));
    let team_ctx = TwoFaCtx(ctx);

    let result = catch_unwind(AssertUnwindSafe(|| {
        let rt = tokio::runtime::Builder::new_multi_thread()
            .enable_all()
            .build()
            .map_err(|e| format!("failed to start runtime: {e}"))?;

        let sideloader = rt.block_on(async {
            let (mut dev_session, teams) = apple_session::open(
                &apple_id,
                &password,
                &anisette_url,
                Path::new(&storage_dir),
                remember_session != 0,
                twofa,
                "Apple ID",
            )
            .await?;
            // `open` has just listed the teams, so the one that signs is
            // handed over rather than listed again.
            let team = team::pick(
                &mut dev_session,
                teams,
                Some(wanted.as_str()).filter(|id| !id.is_empty()),
                |choices| ask_team(team_cb, &team_ctx, choices),
                "Apple ID",
            )
            .await?;
            let summary = team::summary(&team);
            tracing::info!("Developer session OK; building sideloader ({summary})");

            let mut sideloader = SideloaderBuilder::new(dev_session, apple_id.clone())
                .team_selection(TeamSelection::First)
                .max_certs_behavior(MaxCertsBehavior::Error)
                .storage(Box::new(FsStorage::new(PathBuf::from(&storage_dir))))
                .machine_name(machine_name.clone())
                .build();
            sideloader.set_team(team);
            Ok::<_, String>((sideloader, summary))
        })?;

        Ok::<_, String>((rt, sideloader))
    }));

    match result {
        Ok(Ok((rt, (sideloader, summary)))) => {
            let session = Box::new(SignSession {
                rt,
                sideloader,
                storage_dir: PathBuf::from(&storage_dir),
                anisette_url,
            });
            *out_session = Box::into_raw(session);
            *out_summary = cstr(summary);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic during Apple ID sign-in");
            2
        }
    }
}

/// The error text for a `sign_app` that failed. A failed device registration
/// is left without the `sign_app failed: ` prefix, since nothing was signed
/// and the app shows its own guide for it. The report prints each error after
/// a bullet, so the first line is read without it.
fn sign_failure_text(report: &Report) -> String {
    let message = report_text(report);
    if apple_session::first_line(&message).starts_with("device registration failed") {
        message
    } else {
        format!("sign_app failed: {message}")
    }
}

/// What `sign_ipa` answers with: where the signed app is, and what it was
/// signed as, which a refresh has to sign it as again.
#[derive(Serialize)]
struct Signed {
    /// The `.app` bundle, the caller's to delete.
    path: String,
    bundle_id: String,
    /// The identifiers of its extensions and Watch apps with an App ID of
    /// their own, by their folders in the app.
    own_ids: std::collections::BTreeMap<String, String>,
    /// How many extensions were signed with the app's profile: iOS may refuse
    /// those, and take them with an App ID each.
    sharing: usize,
    app_groups: Vec<String>,
    /// Unix seconds when the first of its profiles runs out.
    expires: Option<u64>,
}

impl From<SignedApp> for Signed {
    fn from(app: SignedApp) -> Self {
        Signed {
            path: app.bundle_dir.to_string_lossy().to_string(),
            bundle_id: app.bundle_id,
            own_ids: app.own_ids,
            sharing: app.sharing,
            app_groups: app.app_groups,
            expires: app.expires.and_then(unix_seconds),
        }
    }
}

fn unix_seconds(time: SystemTime) -> Option<u64> {
    time.duration_since(UNIX_EPOCH).ok().map(|d| d.as_secs())
}

/// What the JSON at `options` says an app is signed as; the usual for none.
fn sign_as(options: &str) -> Result<SignAs, String> {
    if options.trim().is_empty() {
        return Ok(SignAs::default());
    }
    let mut chosen: SignAs = serde_json::from_str(options)
        .map_err(|e| format!("couldn't read how the app is signed: {e}"))?;
    chosen.app_id = chosen.app_id.filter(|id| !id.trim().is_empty());
    chosen.app_groups.retain(|group| !group.trim().is_empty());
    Ok(chosen)
}

/// Sign the IPA at `ipa_path`, setting `*out_json` to where the `.app` bundle is
/// and what it was signed as ([`Signed`]).
///
/// `udid` is registered with the team before the profile is requested, or Apple
/// rejects it with error 8220. A failure there contains `device registration
/// failed for UDID <udid>:`, which the app looks for anywhere in the text (the
/// line starts with the report's bullet). Empty `udid` skips this.
///
/// `pairing_file_path` is the pairing file used to reach that device. When the
/// IPA is AltStore, its RPPairing record goes into the bundle, as AltServer
/// does (see [`altstore_pairing_file`]). Empty or NULL bundles none.
///
/// `entitlements_path` is a plist of entitlements the user picked, signed in
/// on top of the profile's (isideload change 18). Empty or NULL adds none.
///
/// `options` is what the app is signed as where that isn't the usual, a
/// [`SignAs`] in JSON (isideload change 24). Empty or NULL for the usual.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; out pointers valid.
#[allow(clippy::too_many_arguments)]
pub unsafe fn sign_ipa(
    session: *mut SignSession,
    ipa_path: *const c_char,
    udid: *const c_char,
    device_name: *const c_char,
    pairing_file_path: *const c_char,
    memory_limit: MemoryLimit,
    app_group: bool,
    entitlements_path: *const c_char,
    options: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let ipa_path = opt(ipa_path, "");
    let udid = opt(udid, "");
    let device_name = opt(device_name, "");
    let pairing_file = altstore_pairing_file(&opt(pairing_file_path, ""));
    let entitlements_path = opt(entitlements_path, "");
    let extra_entitlements = if entitlements_path.is_empty() {
        None
    } else {
        match plist::Value::from_file(&entitlements_path).map(plist::Value::into_dictionary) {
            Ok(Some(dict)) => Some(dict),
            Ok(None) => {
                *out_error = cstr("the entitlements file isn't a dictionary of entitlements");
                return 1;
            }
            Err(e) => {
                *out_error = cstr(format!("couldn't read the entitlements file: {e}"));
                return 1;
            }
        }
    };

    let sign_as = match sign_as(&opt(options, "")) {
        Ok(chosen) => chosen,
        Err(e) => {
            *out_error = cstr(e);
            return 1;
        }
    };

    let result = catch_unwind(AssertUnwindSafe(|| {
        session.rt.block_on(async {
            // The provisioning profile needs a registered device; `sign_app`
            // registers it alongside its other requests to Apple.
            let name = if device_name.is_empty() {
                if sign_as.tv { "Apple TV" } else { "iPhone" }
            } else {
                device_name.as_str()
            };
            let device = if udid.is_empty() {
                tracing::warn!(
                    "No device UDID provided; skipping registration — provisioning \
                     profile download may fail with developer error 8220."
                );
                None
            } else {
                tracing::info!("Registering device {udid} with the team while signing");
                Some((name, udid.as_str()))
            };

            tracing::info!("Signing IPA at {ipa_path}");
            let signed = session
                .sideloader
                .sign_app(
                    PathBuf::from(&ipa_path),
                    None,
                    memory_limit,
                    app_group,
                    device,
                    pairing_file.as_deref(),
                    extra_entitlements.as_ref(),
                    &sign_as,
                )
                .await
                .map_err(|e| sign_failure_text(&e))?;
            let signed = Signed::from(signed);
            tracing::info!("Signed bundle at {}", signed.path);
            serde_json::to_string(&signed).map_err(|e| format!("serialize the signed app: {e}"))
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic during signing");
            2
        }
    }
}

/// The RPPairing record in the pairing file at `path`, re-serialized by idevice
/// as AltServer's `rp_pairing_file_to_bytes` writes it, for AltStore's bundle.
///
/// AltStore Classic 2.3 only connects with an RPPairing record (`OnDeviceClient`
/// refuses one without `private_key`) and takes a bundled file without checking
/// it, so a lockdown-only file, or a merged one as is, must not go in. None
/// when there is no usable record; AltStore then pairs on its own.
fn altstore_pairing_file(path: &str) -> Option<Vec<u8>> {
    if path.is_empty() {
        return None;
    }
    let data = match std::fs::read(path) {
        Ok(data) => data,
        Err(e) => {
            tracing::warn!("Couldn't read the pairing file for AltStore: {e}");
            return None;
        }
    };
    // idevice logs the parsed record, private key included, at debug level.
    let parsed = tracing::subscriber::with_default(NoSubscriber::default(), || {
        RpPairingFile::from_bytes(&data)
    });
    match parsed {
        Ok(record) => Some(record.to_bytes()),
        Err(_) => {
            tracing::debug!("The pairing file has no RPPairing record, which AltStore needs");
            None
        }
    }
}

/// Build the `Account.sideconf` JSON that SideStore imports on launch, setting
/// `*out_json` to it.
///
/// SideStore can only sign with a certificate whose private key it has; without
/// this file it revokes our certificate and re-signs itself on first sign-in.
/// `LaunchViewController.detectAndImportAccountFile` reads the file from
/// SideStore's Documents, imports the certificate and deletes the file. Swift
/// writes it there over the tunnel.
///
/// The Apple ID password is **not** included: SideStore asks for it anyway, and
/// the file sits as plaintext in a Files-visible folder until it's imported.
///
/// Only looks up an existing certificate (never creates or revokes one), so an
/// IPA must have been signed first.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; out pointers valid.
pub unsafe fn account_config(
    session: *mut SignSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;

    let result = catch_unwind(AssertUnwindSafe(|| {
        let storage = FsStorage::new(session.storage_dir.clone());

        // SideStore wants the same two values isideload hands the anisette
        // server, encoded the same way: base64 of the 16 identifier bytes, and
        // base64 of the provisioned adi.pb. They're the identity this session
        // signed in with, which Apple has just seen pass its second factor.
        let (anisette_identifier, anisette_adi_blob, anisette_serial) = {
            let (state, adi_pb) = session.anisette_state(&storage)?;
            (
                BASE64_STANDARD.encode(state.keychain_identifier),
                BASE64_STANDARD.encode(adi_pb),
                state.serial_number,
            )
        };

        session.rt.block_on(async {
            let team = session
                .sideloader
                .get_team()
                .await
                .map_err(|e| format!("get_team: {}", report_text(&e)))?;
            let email = session.sideloader.get_email().to_string();

            tracing::info!("Looking up the signing certificate to hand over");
            let identity = CertificateIdentity::retrieve_existing(
                &email,
                session.sideloader.get_dev_session(),
                &team,
                &storage,
            )
            .await
            .map_err(|e| format!("certificate lookup failed: {}", report_text(&e)))?
            .ok_or_else(|| {
                "no certificate for SideInstaller's signing key on this Apple ID yet — \
                 install an app first, which is what creates it"
                    .to_string()
            })?;

            // The machine id is the password AltStore-family apps expect a
            // handed-over p12 to carry.
            let cert_password = identity.machine_id.clone();
            let p12 = identity
                .as_p12(&cert_password)
                .await
                .map_err(|e| format!("failed to build the PKCS#12 archive: {e}"))?;

            let payload = serde_json::json!({
                "version": "2.0",
                "email": email,
                "certificateData": BASE64_STANDARD.encode(&p12),
                "certType": "encrypted",
                "certificatePassword": cert_password,
                "anisetteIdentifier": anisette_identifier,
                "anisetteAdiBlob": anisette_adi_blob,
                // Not a key SideStore reads: Swift does, and sets SideStore to
                // sign in with the serial number the identity was made with.
                "anisetteSerialNumber": anisette_serial,
            });

            tracing::info!(
                "Built account config for certificate {} ({} byte p12)",
                identity.get_serial_number(),
                p12.len()
            );
            Ok::<_, String>(payload.to_string())
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while building the account config");
            2
        }
    }
}

/// The sign-in an app needs to renew its own provisioning profile, as Swift
/// decodes it: the developer-portal token, the account it belongs to and the
/// anisette identity it was issued to. No password.
#[derive(Serialize)]
struct SigningAccount {
    team_id: String,
    adsid: String,
    token: String,
    /// Unix seconds of the token's expiry as Apple stated it; 0 if it gave none.
    token_expires: u64,
    /// The identity's 16 bytes and its provisioning (`adi.pb`), base64-encoded.
    anisette_identifier: String,
    anisette_adi_pb: String,
}

/// Set `*out_json` to the [`SigningAccount`] this session is signed in with,
/// for Madeira, which then asks Apple for its own profiles (the way SideStore
/// refreshes from a stored token). Reads what the session and the anisette
/// state already hold: nothing is asked of Apple.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; out pointers valid.
pub unsafe fn signing_account(
    session: *mut SignSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;

    let result = catch_unwind(AssertUnwindSafe(|| {
        let storage = FsStorage::new(session.storage_dir.clone());
        let (state, adi_pb) = session.anisette_state(&storage)?;

        session.rt.block_on(async {
            let team = session
                .sideloader
                .get_team()
                .await
                .map_err(|e| format!("get_team: {}", report_text(&e)))?;
            let dev = session.sideloader.get_dev_session();
            let token = dev.token();
            serde_json::to_string(&SigningAccount {
                team_id: team.team_id,
                adsid: dev.adsid().to_string(),
                token: token.token.clone(),
                token_expires: apple_session::stated_expiry(token.expiry).unwrap_or(0),
                anisette_identifier: BASE64_STANDARD.encode(state.keychain_identifier),
                anisette_adi_pb: BASE64_STANDARD.encode(adi_pb),
            })
            .map_err(|e| format!("serialize the signing account: {e}"))
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while reading the signing account");
            2
        }
    }
}

/// What signing an app would cost in App IDs, for the confirmation before it,
/// and the App IDs the team has, for one to be used again.
#[derive(Serialize, Debug, PartialEq)]
struct AppIdQuota {
    /// The identifiers `sign_app` would register: the main app's, and those of
    /// the extensions that get their own, without the ones the team has already.
    new_ids: Vec<String>,
    /// How many more Apple says the team can register now. None when Apple
    /// doesn't say or reports a negative number (`register_app_ids` skips its
    /// own check then too).
    available: Option<u64>,
    /// The team's limit, 10 for a free Apple ID; None when Apple doesn't say.
    max: Option<u64>,
    /// Unix seconds when the soonest of the team's App IDs expires, freeing
    /// its slot.
    next_expiry: Option<u64>,
    team_id: String,
    /// The team's App IDs, as Apple lists them.
    app_ids: Vec<ListedAppId>,
}

/// One of the team's App IDs.
#[derive(Serialize, Debug, PartialEq)]
struct ListedAppId {
    identifier: String,
    name: String,
    /// Unix seconds; None when Apple gives no date, as for a paid team.
    expires: Option<u64>,
}

impl From<&AppId> for ListedAppId {
    fn from(app_id: &AppId) -> Self {
        ListedAppId {
            identifier: app_id.identifier.clone(),
            name: app_id.name.clone(),
            expires: app_id.expiration_date.and_then(|d| unix_seconds(d.into())),
        }
    }
}

/// The quota for signing an app against the team's App IDs as listed.
/// `bundle_ids` are the IPA's own: the app's, then those of the extensions that
/// get an App ID each. `sign_app` registers the app's suffixed by the team ID
/// (`Application::update_bundle_id`), or uses `app_id`, one of another app's,
/// when it's told to; the extensions' go under it.
fn app_id_quota(
    bundle_ids: &[&str],
    app_id: Option<&str>,
    team_id: &str,
    listing: &ListAppIdsResponse,
) -> AppIdQuota {
    let main = bundle_ids.first().copied().unwrap_or_default();
    let main_id = app_id.map(str::to_string).unwrap_or_else(|| format!("{main}.{team_id}"));
    let extensions = bundle_ids.iter().skip(1).map(|id| {
        let rest = id.strip_prefix(main).filter(|rest| rest.starts_with('.'));
        match rest {
            Some(rest) => format!("{main_id}{rest}"),
            None => format!("{main_id}.{}", id.rsplit('.').next().unwrap_or_default()),
        }
    });
    let new_ids = std::iter::once(main_id.clone())
        .chain(extensions)
        .filter(|id| !listing.app_ids.iter().any(|a| &a.identifier == id))
        .collect();
    let app_ids: Vec<_> = listing.app_ids.iter().map(ListedAppId::from).collect();
    AppIdQuota {
        new_ids,
        available: listing.available_quantity.and_then(|n| u64::try_from(n).ok()),
        max: listing.max_quantity,
        next_expiry: app_ids.iter().filter_map(|a| a.expires).min(),
        team_id: team_id.to_string(),
        app_ids,
    }
}

/// Set `*out_json` to the [`AppIdQuota`] for signing an app whose bundle ID is
/// the first of `bundle_ids`, separated by commas, under the App ID `app_id`
/// or, when that's empty, its own. Lists the team's App IDs, as signing does
/// first; registers nothing.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; out pointers valid.
pub unsafe fn appid_quota(
    session: *mut SignSession,
    bundle_ids: *const c_char,
    app_id: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let bundle_ids = opt(bundle_ids, "");
    let bundle_ids: Vec<&str> = comma_separated(&bundle_ids);
    if bundle_ids.is_empty() {
        *out_error = cstr("no bundle ID");
        return 2;
    }
    let app_id = opt(app_id, "").trim().to_string();
    let app_id = Some(app_id.as_str()).filter(|id| !id.is_empty());

    let result = catch_unwind(AssertUnwindSafe(|| {
        session.rt.block_on(async {
            let team = session
                .sideloader
                .get_team()
                .await
                .map_err(|e| format!("get_team: {}", report_text(&e)))?;
            let listing = session
                .sideloader
                .get_dev_session()
                .list_app_ids(&team, None)
                .await
                .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
            let quota = app_id_quota(&bundle_ids, app_id, &team.team_id, &listing);
            tracing::info!(
                "App IDs: {} new for this app, {:?} of {:?} available",
                quota.new_ids.len(),
                quota.available,
                quota.max
            );
            serde_json::to_string(&quota).map_err(|e| format!("serialize the App ID quota: {e}"))
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while checking App IDs");
            2
        }
    }
}

/// The items of a list Swift sends with commas between them.
fn comma_separated(list: &str) -> Vec<&str> {
    list.split(',').map(str::trim).filter(|item| !item.is_empty()).collect()
}

/// Whether `app_id`, the bundle ID of an installed app or of one of its
/// extensions, is one `sign_app` registers for the team `team_id`: the app's
/// own bundle ID suffixed by the team ID, or one under that.
fn is_team_app_id(app_id: &str, team_id: &str) -> bool {
    !team_id.is_empty()
        && !app_id.starts_with('.')
        && app_id.split('.').skip(1).any(|part| part == team_id)
        && !app_id.ends_with('.')
}

/// The team's App ID whose identifier is `app_id`, if it's listed still.
fn listed_app_id(listing: &ListAppIdsResponse, app_id: &str) -> Option<AppId> {
    listing.app_ids.iter().find(|a| a.identifier == app_id).cloned()
}

/// Set `*out_profile` to a new provisioning profile, base64-encoded, for the
/// installed app whose bundle ID is `app_id` (team suffix included), or for an
/// extension of one with an App ID of its own, so that it can be refreshed
/// without being signed again. `tv` asks for one of tvOS's.
///
/// An App ID the team still has is used as it is, which leaves what the
/// profile grants as it was. One Apple has expired is registered again and
/// given what the app's profile granted before: the app groups `app_groups`,
/// separated by commas, and Increased Memory Limit when `memory_limit` is set.
/// The caller compares the two profiles, so what Apple refuses here ends in
/// the app being signed again. Never asks for a certificate, so it can't
/// revoke one.
///
/// # Safety
/// `session` must be a valid pointer from `apple_signin`; string pointers null
/// or valid C strings; out pointers valid.
#[allow(clippy::too_many_arguments)]
pub unsafe fn fetch_profile(
    session: *mut SignSession,
    app_id: *const c_char,
    app_name: *const c_char,
    app_groups: *const c_char,
    memory_limit: bool,
    tv: bool,
    out_profile: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let app_id = opt(app_id, "").trim().to_string();
    if app_id.is_empty() {
        *out_error = cstr("no App ID");
        return 2;
    }
    let app_name = opt(app_name, "");
    let app_groups = opt(app_groups, "");
    let app_groups: Vec<String> = comma_separated(&app_groups).into_iter().map(str::to_string).collect();

    let result = catch_unwind(AssertUnwindSafe(|| {
        session.rt.block_on(async {
            let team = session
                .sideloader
                .get_team()
                .await
                .map_err(|e| format!("get_team: {}", report_text(&e)))?;
            if !is_team_app_id(&app_id, &team.team_id) {
                return Err(format!(
                    "{app_id} isn't an App ID of the team {}",
                    team.team_id
                ));
            }
            let dev = session.sideloader.get_dev_session();

            let listing = dev
                .list_app_ids(&team, None)
                .await
                .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
            let target = match listed_app_id(&listing, &app_id) {
                Some(found) => found,
                None => {
                    tracing::info!("App ID {app_id} has expired, registering it again");
                    dev.add_app_id(&team, &app_name, &app_id, None)
                        .await
                        .map_err(|e| format!("add app ID failed: {}", report_text(&e)))?;
                    let listing = dev
                        .list_app_ids(&team, None)
                        .await
                        .map_err(|e| format!("list app IDs failed: {}", report_text(&e)))?;
                    let mut added = listed_app_id(&listing, &app_id)
                        .ok_or_else(|| format!("App ID {app_id} not found after registering it"))?;
                    if !app_groups.is_empty() {
                        let groups = dev
                            .ensure_app_groups(&team, &app_name, &app_groups, None)
                            .await
                            .map_err(|e| format!("app groups failed: {}", report_text(&e)))?;
                        added
                            .ensure_group_feature(dev, &team)
                            .await
                            .map_err(|e| format!("app group feature failed: {}", report_text(&e)))?;
                        dev.assign_app_groups(&team, &groups, &added, None)
                            .await
                            .map_err(|e| format!("assign app groups failed: {}", report_text(&e)))?;
                    }
                    if memory_limit {
                        dev.add_increased_memory_limit(&team, &added)
                            .await
                            .map_err(|e| {
                                format!("Increased Memory Limit failed: {}", report_text(&e))
                            })?;
                    }
                    added
                }
            };

            let platform = tv.then_some(DeveloperDeviceType::Tvos);
            let profile = dev
                .download_team_provisioning_profile(&team, &target, platform)
                .await
                .map_err(|e| format!("download profile failed: {}", report_text(&e)))?;
            tracing::info!("Acquired provisioning profile for {app_id}");
            let bytes: &[u8] = profile.encoded_profile.as_ref();
            Ok::<_, String>(BASE64_STANDARD.encode(bytes))
        })
    }));

    match result {
        Ok(Ok(profile)) => {
            *out_profile = cstr(profile);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while fetching a provisioning profile");
            2
        }
    }
}

/// Free a `SignSession`.
///
/// # Safety
/// `session` must be null or a pointer from `apple_signin`.
pub unsafe fn sign_session_free(session: *mut SignSession) {
    if !session.is_null() {
        drop(Box::from_raw(session));
    }
}

#[cfg(test)]
mod two_factor_bridge_tests {
    use super::*;
    use isideload::auth::apple_account::TrustedNumber;

    fn numbers() -> Vec<TrustedNumber> {
        serde_json::from_str(
            r#"[{"numberWithDialCode":"+39 ••• ••• ••89","lastTwoDigits":"89","pushMode":"sms","id":1},
                {"numberWithDialCode":"+39 ••• ••• ••12","lastTwoDigits":"12","pushMode":"voice","id":4}]"#,
        )
        .unwrap()
    }

    fn params(unknown: bool, sms: bool, voice: bool, selected: Option<u32>) -> TwoFactorCallbackParams {
        TwoFactorCallbackParams {
            last_error: None,
            unknown,
            sms,
            voice,
            numbers: numbers(),
            selected_number_id: selected,
        }
    }

    fn request_json(p: &TwoFactorCallbackParams) -> serde_json::Value {
        serde_json::to_value(TwoFactorRequest::from(p)).unwrap()
    }

    #[test]
    fn device_prompt_lists_the_numbers_without_selecting_one() {
        let json = request_json(&params(false, false, false, None));
        assert_eq!(json["method"], "device");
        assert_eq!(json["selectedNumberId"], serde_json::Value::Null);
        assert_eq!(json["numbers"][1]["number"], "+39 ••• ••• ••12");
        assert_eq!(json["numbers"][1]["pushMode"], "voice");
    }

    #[test]
    fn phone_prompts_name_the_method_and_the_number() {
        let sms = request_json(&params(false, true, false, Some(1)));
        assert_eq!(sms["method"], "sms");
        assert_eq!(sms["selectedNumberId"], 1);
        let call = request_json(&params(false, true, true, Some(4)));
        assert_eq!(call["method"], "voice");
    }

    #[test]
    fn a_failed_method_asks_the_user_to_choose() {
        let mut p = params(true, false, false, None);
        p.last_error = Some("Unknown 2FA method - try another".into());
        let json = request_json(&p);
        assert_eq!(json["method"], "choose");
        assert_eq!(json["lastError"], "Unknown 2FA method - try another");
    }

    #[test]
    fn answers_map_onto_isideload_responses() {
        use TwoFactorCallbackResponse as R;
        assert!(matches!(parse_answer(br#"{"action":"code","code":" 123456 "}"#), R::SubmitCode(c) if c == "123456"));
        assert!(matches!(parse_answer(br#"{"action":"sms","id":1}"#), R::SendSms(1)));
        assert!(matches!(parse_answer(br#"{"action":"voice","id":4}"#), R::CallNumber(4)));
        assert!(matches!(parse_answer(br#"{"action":"devices"}"#), R::SendToDevices));
        assert!(matches!(parse_answer(br#"{"action":"resend"}"#), R::ResendCode));
        // Swift's JSONEncoder puts the tag last, byte for byte like this.
        assert!(matches!(parse_answer(br#"{"id":4,"action":"voice"}"#), R::CallNumber(4)));
        assert!(matches!(parse_answer(br#"{"code":"123456","action":"code"}"#), R::SubmitCode(c) if c == "123456"));
    }

    #[test]
    fn an_unreadable_answer_aborts() {
        use TwoFactorCallbackResponse as R;
        assert!(matches!(parse_answer(b"123456"), R::Abort));
        assert!(matches!(parse_answer(br#"{"action":"sms"}"#), R::Abort));
        assert!(matches!(parse_answer(b""), R::Abort));
    }

    extern "C" fn texting_callback(
        _ctx: *mut c_void,
        request_json: *const c_char,
        out_buf: *mut c_char,
        buf_len: usize,
    ) -> i32 {
        let request = unsafe { CStr::from_ptr(request_json) }.to_str().unwrap();
        let json: serde_json::Value = serde_json::from_str(request).unwrap();
        assert_eq!(json["method"], "device");
        let answer = b"{\"action\":\"sms\",\"id\":1}\0";
        assert!(answer.len() <= buf_len);
        unsafe { std::ptr::copy_nonoverlapping(answer.as_ptr(), out_buf as *mut u8, answer.len()) };
        1
    }

    extern "C" fn cancelling_callback(
        _ctx: *mut c_void,
        _request_json: *const c_char,
        _out_buf: *mut c_char,
        _buf_len: usize,
    ) -> i32 {
        0
    }

    #[test]
    fn round_trips_through_a_c_callback() {
        use TwoFactorCallbackResponse as R;
        let p = params(false, false, false, None);
        let ctx = TwoFaCtx(std::ptr::null_mut());
        assert!(matches!(ask_swift(Some(texting_callback), &ctx, &p), R::SendSms(1)));
        assert!(matches!(ask_swift(Some(cancelling_callback), &ctx, &p), R::Abort));
        assert!(matches!(ask_swift(None, &ctx, &p), R::Abort));
    }
}

#[cfg(test)]
mod team_question_tests {
    use super::*;
    use isideload::dev::teams::DeveloperTeam;
    use std::collections::HashMap;

    fn choices() -> Vec<team::Choice> {
        let team = |id: &str| DeveloperTeam {
            name: Some("Frizzle".into()),
            team_id: id.into(),
            r#type: Some("Individual".into()),
            status: None,
        };
        let kinds = HashMap::from([
            ("ABCDE12345".to_string(), team::Kind::Free),
            ("FGHIJ67890".to_string(), team::Kind::Paid),
        ]);
        team::choices(&[team("ABCDE12345"), team("FGHIJ67890")], &kinds)
    }

    fn answer(out_buf: *mut c_char, buf_len: usize, answer: &[u8]) {
        assert!(answer.len() <= buf_len);
        unsafe { std::ptr::copy_nonoverlapping(answer.as_ptr(), out_buf as *mut u8, answer.len()) };
    }

    extern "C" fn picking_the_paid_team(
        _ctx: *mut c_void,
        teams_json: *const c_char,
        out_buf: *mut c_char,
        buf_len: usize,
    ) -> i32 {
        let request = unsafe { CStr::from_ptr(teams_json) }.to_str().unwrap();
        let json: serde_json::Value = serde_json::from_str(request).unwrap();
        assert_eq!(json[0]["kind"], "free");
        assert_eq!(json[1]["kind"], "paid");
        let paid = json[1]["teamId"].as_str().unwrap();
        answer(out_buf, buf_len, format!("{paid}\0").as_bytes());
        1
    }

    extern "C" fn declining(
        _ctx: *mut c_void,
        _teams_json: *const c_char,
        _out_buf: *mut c_char,
        _buf_len: usize,
    ) -> i32 {
        0
    }

    extern "C" fn answering_nothing(
        _ctx: *mut c_void,
        _teams_json: *const c_char,
        out_buf: *mut c_char,
        buf_len: usize,
    ) -> i32 {
        answer(out_buf, buf_len, b"\0");
        1
    }

    #[test]
    fn the_question_round_trips_through_a_c_callback() {
        let ctx = TwoFaCtx(std::ptr::null_mut());
        assert_eq!(
            ask_team(Some(picking_the_paid_team), &ctx, &choices()).as_deref(),
            Some("FGHIJ67890")
        );
        assert_eq!(ask_team(Some(declining), &ctx, &choices()), None);
        assert_eq!(ask_team(Some(answering_nothing), &ctx, &choices()), None);
    }

    #[test]
    fn without_a_callback_the_first_team_signs_as_before() {
        let ctx = TwoFaCtx(std::ptr::null_mut());
        assert_eq!(ask_team(None, &ctx, &choices()).as_deref(), Some("ABCDE12345"));
        assert_eq!(ask_team(None, &ctx, &[]), None);
    }
}

#[cfg(test)]
mod altstore_pairing_file_tests {
    use super::*;

    /// Writes `dict` as an XML plist to a temp file that is removed on drop.
    struct TempPlist(PathBuf);

    impl TempPlist {
        fn new(dict: &plist::Dictionary) -> Self {
            use std::sync::atomic::{AtomicUsize, Ordering};
            static NEXT: AtomicUsize = AtomicUsize::new(0);
            let name = format!(
                "sideinstaller-pairing-{}-{}.plist",
                std::process::id(),
                NEXT.fetch_add(1, Ordering::Relaxed)
            );
            let path = std::env::temp_dir().join(name);
            plist::to_file_xml(&path, dict).unwrap();
            TempPlist(path)
        }

        fn path(&self) -> &str {
            self.0.to_str().unwrap()
        }
    }

    impl Drop for TempPlist {
        fn drop(&mut self) {
            let _ = std::fs::remove_file(&self.0);
        }
    }

    fn rp_record() -> plist::Dictionary {
        plist::from_bytes(&RpPairingFile::generate("test-host").to_bytes()).unwrap()
    }

    fn lockdown_record() -> plist::Dictionary {
        let mut dict = plist::Dictionary::new();
        for key in ["HostCertificate", "HostPrivateKey", "DeviceCertificate", "RootCertificate"] {
            dict.insert(key.to_string(), plist::Value::Data(b"-----BEGIN-----".to_vec()));
        }
        dict.insert("HostID".to_string(), "HOST".into());
        dict.insert("UDID".to_string(), "00008140-TEST".into());
        dict
    }

    fn keys(bytes: &[u8]) -> Vec<String> {
        let dict: plist::Dictionary = plist::from_bytes(bytes).unwrap();
        let mut keys: Vec<String> = dict.keys().cloned().collect();
        keys.sort();
        keys
    }

    #[test]
    fn keeps_an_rppairing_record_as_idevice_writes_it() {
        let record = rp_record();
        let file = TempPlist::new(&record);

        let bundled = altstore_pairing_file(file.path()).unwrap();
        assert_eq!(keys(&bundled), ["identifier", "private_key", "public_key"]);
        let parsed: plist::Dictionary = plist::from_bytes(&bundled).unwrap();
        assert_eq!(parsed, record);
    }

    #[test]
    fn leaves_the_lockdown_record_of_a_merged_file_out() {
        let mut merged = lockdown_record();
        merged.extend(rp_record());
        let file = TempPlist::new(&merged);

        let bundled = altstore_pairing_file(file.path()).unwrap();
        assert_eq!(keys(&bundled), ["identifier", "private_key", "public_key"]);
    }

    #[test]
    fn bundles_nothing_without_an_rppairing_record() {
        let file = TempPlist::new(&lockdown_record());

        assert_eq!(altstore_pairing_file(file.path()), None);
        assert_eq!(altstore_pairing_file(""), None);
        assert_eq!(altstore_pairing_file("/nonexistent/pairing.plist"), None);
    }
}

#[cfg(test)]
mod sign_failure_tests {
    use super::*;
    use rootcause::prelude::*;

    /// As isideload's `sign_app` raises it when the device can't be registered.
    fn registration_failure() -> Result<(), Report> {
        bail!("device registration failed for UDID 00008030-000A: Developer error 35");
    }

    #[test]
    fn a_failed_registration_is_not_called_a_signing_failure() {
        let text = sign_failure_text(&registration_failure().unwrap_err());
        assert!(!text.contains("sign_app failed"), "{text}");
        assert!(
            text.contains("device registration failed for UDID 00008030-000A: Developer error 35"),
            "{text}"
        );
    }

    #[test]
    fn other_failures_are_signing_failures() {
        let other = || -> Result<(), Report> {
            let listed: Result<(), Report> =
                Err(report!("device registration failed for UDID X: refused"));
            listed.context("Failed to register app ID")?;
            Ok(())
        };
        let text = sign_failure_text(&other().unwrap_err());
        assert!(text.starts_with("sign_app failed: "), "{text}");
        assert!(text.contains("Failed to register app ID"), "{text}");
    }
}

#[cfg(test)]
mod signing_account_tests {
    use super::*;

    /// The shape `MadeiraSigningHandoff.plist(from:)` reads in the app.
    #[test]
    fn serializes_as_the_json_swift_reads() {
        let account = SigningAccount {
            team_id: "TEAM123456".into(),
            adsid: "000123-08-abcdef".into(),
            token: "AAAABLwIAAAAAGW".into(),
            token_expires: 1_800_000_000,
            anisette_identifier: BASE64_STANDARD.encode([7u8; 16]),
            anisette_adi_pb: BASE64_STANDARD.encode([9u8; 3]),
        };
        let json: serde_json::Value =
            serde_json::from_str(&serde_json::to_string(&account).unwrap()).unwrap();
        assert_eq!(
            json,
            serde_json::json!({
                "team_id": "TEAM123456",
                "adsid": "000123-08-abcdef",
                "token": "AAAABLwIAAAAAGW",
                "token_expires": 1_800_000_000u64,
                "anisette_identifier": "BwcHBwcHBwcHBwcHBwcHBw==",
                "anisette_adi_pb": "CQkJ",
            })
        );
    }
}

#[cfg(test)]
mod app_id_quota_tests {
    use super::*;
    use isideload::dev::app_ids::AppId;
    use std::time::Duration;

    fn ids(list: &[&str]) -> Vec<String> {
        list.iter().map(|s| s.to_string()).collect()
    }

    fn app_id(identifier: &str, expires: Option<u64>) -> AppId {
        AppId {
            app_id_id: format!("ID-{identifier}"),
            identifier: identifier.into(),
            name: identifier.into(),
            features: plist::Dictionary::new(),
            expiration_date: expires
                .map(|secs| plist::Date::from(UNIX_EPOCH + Duration::from_secs(secs))),
        }
    }

    fn listing(app_ids: Vec<AppId>, available: Option<i64>) -> ListAppIdsResponse {
        ListAppIdsResponse { app_ids, max_quantity: Some(10), available_quantity: available }
    }

    #[test]
    fn only_the_main_app_needs_an_app_id() {
        let quota = app_id_quota(
            &["com.example.App"],
            None,
            "TEAM123456",
            &listing(vec![app_id("com.other.Thing.TEAM123456", Some(1_800_000_100))], Some(8)),
        );
        assert_eq!(
            quota,
            AppIdQuota {
                new_ids: ids(&["com.example.App.TEAM123456"]),
                available: Some(8),
                max: Some(10),
                next_expiry: Some(1_800_000_100),
                team_id: "TEAM123456".into(),
                app_ids: vec![ListedAppId {
                    identifier: "com.other.Thing.TEAM123456".into(),
                    name: "com.other.Thing.TEAM123456".into(),
                    expires: Some(1_800_000_100),
                }],
            }
        );
    }

    #[test]
    fn extensions_with_app_ids_of_their_own_cost_one_each() {
        let quota = app_id_quota(
            &["com.example.App", "com.example.App.widget", "com.example.App.share", "org.else.ext"],
            None,
            "T",
            &listing(vec![app_id("com.example.App.T.share", None)], Some(8)),
        );
        assert_eq!(
            quota.new_ids,
            ids(&["com.example.App.T", "com.example.App.T.widget", "com.example.App.T.ext"])
        );
    }

    /// One that takes another app's App ID registers nothing for itself.
    #[test]
    fn an_app_id_used_again_costs_nothing() {
        let taken = Some("com.gone.App.T");
        let listed = listing(vec![app_id("com.gone.App.T", Some(1_800_000_100))], Some(0));
        let quota = app_id_quota(&["com.example.App"], taken, "T", &listed);
        assert!(quota.new_ids.is_empty());
        let quota = app_id_quota(&["com.example.App", "com.example.App.widget"], taken, "T", &listed);
        assert_eq!(quota.new_ids, ids(&["com.gone.App.T.widget"]));
        // One that has expired since is registered again, under the same name.
        let quota = app_id_quota(&["com.example.App"], taken, "T", &listing(vec![], Some(9)));
        assert_eq!(quota.new_ids, ids(&["com.gone.App.T"]));
    }

    #[test]
    fn an_app_id_the_team_has_costs_nothing() {
        let quota = app_id_quota(
            &["com.example.App"],
            None,
            "TEAM123456",
            &listing(
                vec![
                    app_id("com.example.App.TEAM123456", Some(1_800_000_500)),
                    app_id("com.other.Thing.TEAM123456", Some(1_800_000_100)),
                ],
                Some(8),
            ),
        );
        assert!(quota.new_ids.is_empty());
        assert_eq!(quota.available, Some(8));
        assert_eq!(quota.next_expiry, Some(1_800_000_100));
    }

    #[test]
    fn a_negative_quota_is_unknown() {
        let quota = app_id_quota(&["a.b"], None, "T", &listing(vec![], Some(-2)));
        assert_eq!(quota.available, None);
        assert_eq!(quota.new_ids, ids(&["a.b.T"]));
        assert_eq!(quota.next_expiry, None);
    }
}

#[cfg(test)]
mod fetch_profile_tests {
    use super::*;
    use isideload::dev::app_ids::AppId;

    fn app_id(identifier: &str) -> AppId {
        AppId {
            app_id_id: format!("ID-{identifier}"),
            identifier: identifier.into(),
            name: identifier.into(),
            features: plist::Dictionary::new(),
            expiration_date: None,
        }
    }

    fn listing(app_ids: Vec<AppId>) -> ListAppIdsResponse {
        ListAppIdsResponse { app_ids, max_quantity: Some(10), available_quantity: Some(5) }
    }

    #[test]
    fn an_app_id_carries_its_teams_suffix() {
        assert!(is_team_app_id("com.example.App.TEAM123456", "TEAM123456"));
        // An extension's, or a Watch app's, is under the app's.
        assert!(is_team_app_id("com.example.App.TEAM123456.widget", "TEAM123456"));
        assert!(!is_team_app_id("com.example.App.TEAM1234567.widget", "TEAM123456"));
        assert!(!is_team_app_id("com.example.App.OTHER00000", "TEAM123456"));
        assert!(!is_team_app_id("com.example.App", "TEAM123456"));
        assert!(!is_team_app_id("com.example.AppTEAM123456", "TEAM123456"));
        assert!(!is_team_app_id(".TEAM123456", "TEAM123456"));
        assert!(!is_team_app_id("TEAM123456", "TEAM123456"));
        assert!(!is_team_app_id("com.example.App.", ""));
    }

    #[test]
    fn the_listed_app_id_is_matched_whole() {
        let listing = listing(vec![
            app_id("com.example.App.TEAM123456.Widget"),
            app_id("com.example.App.TEAM123456"),
        ]);
        let found = listed_app_id(&listing, "com.example.App.TEAM123456");
        assert_eq!(
            found.map(|a| a.app_id_id),
            Some("ID-com.example.App.TEAM123456".to_string())
        );
        assert!(listed_app_id(&listing, "com.example.App").is_none());
        assert!(listed_app_id(&listing, "com.example.app.TEAM123456").is_none());
    }
}

#[cfg(test)]
mod sign_as_tests {
    use super::*;

    #[test]
    fn nothing_said_is_the_usual() {
        for options in ["", "  ", "{}"] {
            let usual = sign_as(options).unwrap();
            assert_eq!(usual.app_id, None);
            assert!(!usual.extension_ids && !usual.tv && usual.watches.is_empty());
        }
        assert!(sign_as("not JSON").is_err());
    }

    /// As Swift's `SigningOptions` writes it.
    #[test]
    fn reads_what_swift_sends() {
        let chosen = sign_as(
            r#"{"app_id":"com.gone.App.T","extension_ids":true,"known_ids":{"PlugIns/W.appex":"com.gone.App.T.w"},
                "app_groups":["group.com.kdt.livecontainer.T"],"watches":["00008310-AA"],"tv":false}"#,
        )
        .unwrap();
        assert_eq!(chosen.app_id.as_deref(), Some("com.gone.App.T"));
        assert!(chosen.extension_ids);
        assert_eq!(chosen.known_ids["PlugIns/W.appex"], "com.gone.App.T.w");
        assert_eq!(chosen.app_groups, ["group.com.kdt.livecontainer.T"]);
        assert_eq!(chosen.watches, ["00008310-AA"]);
    }

    /// As Swift's `SignedApp` reads it.
    #[test]
    fn answers_with_what_the_app_was_signed_as() {
        let signed = Signed::from(SignedApp {
            bundle_dir: PathBuf::from("/tmp/X.app"),
            special: None,
            bundle_id: "com.example.App.T".into(),
            own_ids: [("PlugIns/W.appex".to_string(), "com.example.App.T.w".to_string())].into(),
            sharing: 2,
            app_groups: vec!["group.com.example.App.T".into()],
            expires: Some(UNIX_EPOCH + std::time::Duration::from_secs(1_800_000_000)),
        });
        assert_eq!(
            serde_json::to_value(&signed).unwrap(),
            serde_json::json!({
                "path": "/tmp/X.app",
                "bundle_id": "com.example.App.T",
                "own_ids": {"PlugIns/W.appex": "com.example.App.T.w"},
                "sharing": 2,
                "app_groups": ["group.com.example.App.T"],
                "expires": 1_800_000_000u64,
            })
        );
    }
}
