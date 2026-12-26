//! SideInstaller's Rust core: a C FFI shim over `idevice` and `isideload`.
//!
//! No panic crosses the boundary, and every fallible call returns an error code
//! plus a message the caller frees with `si_string_free`.

// Link idevice's C FFI crate so its `#[no_mangle]` symbols are exported to
// Swift. Aliased to `_` because only the exports are used.
extern crate idevice_ffi as _;

mod account;
mod apple_session;
mod certs;
mod client_config;
mod deb;
mod entitlements;
mod error_text;
mod ffi_util;
mod identity;
mod ipa;
mod logging;
mod p12;
#[cfg(test)]
mod pair_verify_tests;
mod pairing;
mod pairing_port;
mod portal;
mod team;
mod wireguard;

use std::ffi::{c_char, c_void};

use isideload::sideload::sideloader::MemoryLimit;

use ffi_util::cstr;

// Re-export FFI types so the generated header / Swift see them.
pub use account::{SignSession, TeamCb, TwoFactorCb};
pub use certs::CertSession;
pub use pairing::{PairCancel, PairResult, PinCb, ReadyCb};

/// Initialise the logging spine. `cb` receives every formatted log line
/// (idevice's tracing output included). `ctx` is passed back untouched.
///
/// Returns 0 on success, 1 if logging was already initialised.
#[no_mangle]
pub extern "C" fn si_log_init(cb: logging::LogCallback, ctx: *mut c_void) -> i32 {
    logging::init(cb, ctx)
}

/// Settings › Verbose logging: nonzero lets idevice's DEBUG lines (every
/// plist, XPC message and pairing step it exchanges) into the log, zero holds
/// them back, as at launch. Callable before or after `si_log_init`.
#[no_mangle]
pub extern "C" fn si_log_set_verbose(verbose: i32) {
    logging::set_verbose(verbose != 0)
}

/// Liveness probe: logs through `tracing` and returns a string to free.
#[no_mangle]
pub extern "C" fn si_ping() -> *mut c_char {
    tracing::info!("si_ping: Rust core alive (idevice {} linked)", idevice_version());
    cstr(format!(
        "pong from sideinstaller_ffi — idevice {} linked, tokio runtime available",
        idevice_version()
    ))
}

/// Best-effort idevice version string for diagnostics.
fn idevice_version() -> &'static str {
    // idevice exports no runtime version; the pin lives in Cargo.toml.
    "@7bd551c"
}

/// Free a `*mut c_char` previously returned by this library.
///
/// # Safety
/// `p` must be null or a pointer returned by one of this library's functions.
#[no_mangle]
pub unsafe extern "C" fn si_string_free(p: *mut c_char) {
    ffi_util::string_free(p);
}

// ---------------------------------------------------------------------------
// Pairing — the RPPairing host
// ---------------------------------------------------------------------------

/// Run the RPPairing host, blocking until a device pairs, so run it off the
/// main thread. `ready_cb` carries the Bonjour details and `pin_cb` the PIN;
/// `out` receives the device info and the pairing file's path. `cancel`, from
/// `si_pairing_cancel_new`, stops it from another thread; NULL for none.
///
/// # Safety
/// See `pairing::run_host`. `out` must point to a writable `PairResult`.
#[no_mangle]
#[allow(clippy::too_many_arguments)]
pub unsafe extern "C" fn si_pairing_run_host(
    bind_addr: *const c_char,
    port: u16,
    name: *const c_char,
    model: *const c_char,
    out_path: *const c_char,
    host_alt_irk_hex: *const c_char,
    host_identifier: *const c_char,
    ready_cb: ReadyCb,
    pin_cb: PinCb,
    ctx: *mut c_void,
    cancel: *const PairCancel,
    out: *mut PairResult,
) -> i32 {
    pairing::run_host(
        bind_addr,
        port,
        name,
        model,
        out_path,
        host_alt_irk_hex,
        host_identifier,
        ready_cb,
        pin_cb,
        ctx,
        cancel,
        out,
    )
}

/// A handle that stops one `si_pairing_run_host` call. Free it with
/// `si_pairing_cancel_free`.
#[no_mangle]
pub extern "C" fn si_pairing_cancel_new() -> *mut PairCancel {
    Box::into_raw(Box::default())
}

/// Stop the run `cancel` was passed to, whatever stage it's at; it returns 3.
/// Returns at once, from any thread, as often as needed: before the run starts
/// it never listens, and after it ends this does nothing.
///
/// # Safety
/// `cancel` must be null or a handle from `si_pairing_cancel_new` not yet freed.
#[no_mangle]
pub unsafe extern "C" fn si_pairing_cancel(cancel: *const PairCancel) {
    if let Some(cancel) = cancel.as_ref() {
        cancel.cancel();
    }
}

/// Free a handle from `si_pairing_cancel_new`.
///
/// # Safety
/// `cancel` must be null or a handle from `si_pairing_cancel_new` not yet
/// freed, which no `si_pairing_run_host` call still running was given and no
/// other thread can still cancel through.
#[no_mangle]
pub unsafe extern "C" fn si_pairing_cancel_free(cancel: *mut PairCancel) {
    if !cancel.is_null() {
        drop(Box::from_raw(cancel));
    }
}

/// Free the heap strings inside a `PairResult`.
///
/// # Safety
/// `r` must be null or a `PairResult` populated by `si_pairing_run_host`.
#[no_mangle]
pub unsafe extern "C" fn si_pairing_result_free(r: *mut PairResult) {
    pairing::result_free(r)
}

// ---------------------------------------------------------------------------
// Pairing port — this iPhone's RPPairing listener when it isn't on 49152
// ---------------------------------------------------------------------------

/// Knock on `device_ip`'s dynamic ports (49152–65535), except lockdownd's
/// 62078 and the `tried_count` ports in `tried`, 32 at a time, in order, until
/// one answers the RPPairing handshake (`attemptPairVerify`). For the
/// listener `tunnel_create_rppairing_multihost` dials when it isn't where it
/// was looked for (see `pairing_port`). Blocks for seconds, so run it off the
/// main thread.
///
/// Returns 0 with the port in `*out_port` when one answered, 1 when none did,
/// 2 when knocking had to stop (the route went, too many ports took the
/// connection, or the app ran out of descriptors), and -1 for an address that
/// isn't one. `*out_summary` says what happened, for the log; free it with
/// `si_string_free`.
///
/// # Safety
/// See `pairing_port::find_ffi`.
#[no_mangle]
pub unsafe extern "C" fn si_find_pairing_port(
    device_ip: *const c_char,
    tried: *const u16,
    tried_count: usize,
    out_port: *mut u16,
    out_summary: *mut *mut c_char,
) -> i32 {
    pairing_port::find_ffi(device_ip, tried, tried_count, out_port, out_summary)
}

/// Ask `device_ip:port` for the RPPairing handshake (`attemptPairVerify`), as
/// `tunnel_create_rppairing_multihost` does first, but with 8 s to connect and
/// 10 s to answer. The dial has no time limit, so a port that takes the
/// connection and never answers would hold it for ever. Blocks for up to 18 s,
/// so run it off the main thread.
///
/// Returns 0 when the port answered as the pairing service, 1 when it refused
/// the connection, 2 when something took the connection and didn't answer as
/// the service (nothing within 10 s, or something else), 3 when nothing took or
/// refused it within 8 s, 4 when the connection failed some other way, and -1
/// for an address that isn't one. `*out_summary` says what the port did, for
/// the log after "Port N"; free it with `si_string_free`.
///
/// # Safety
/// See `pairing_port::probe_ffi`.
#[no_mangle]
pub unsafe extern "C" fn si_probe_pairing_port(
    device_ip: *const c_char,
    port: u16,
    out_summary: *mut *mut c_char,
) -> i32 {
    pairing_port::probe_ffi(device_ip, port, out_summary)
}


// ---------------------------------------------------------------------------
// Loopback — the WireGuard app's server, and the loopback's test
// ---------------------------------------------------------------------------

/// Start SideInstaller's WireGuard server at 127.0.0.1:51820 on a thread of its
/// own, unless it's running (see `wireguard`). Returns at once. While another
/// app holds the port, it tries again every 3 s.
#[no_mangle]
pub extern "C" fn si_wireguard_start() {
    let _ = std::panic::catch_unwind(wireguard::start);
}

/// Stop the WireGuard server and let the port go, for SideStore's em_proxy or
/// siboot. Returns once the port is free: within a fifth of a second.
#[no_mangle]
pub extern "C" fn si_wireguard_stop() {
    let _ = std::panic::catch_unwind(wireguard::stop);
}

/// What the WireGuard server does: 0 not running, 1 answering at
/// 127.0.0.1:51820, 2 another app holds the port. `*out_seen_ms` (NULL to
/// skip) is how many milliseconds ago a WireGuard packet last came in, or -1.
///
/// # Safety
/// See `wireguard::status_ffi`.
#[no_mangle]
pub unsafe extern "C" fn si_wireguard_status(out_seen_ms: *mut i64) -> i32 {
    wireguard::status_ffi(out_seen_ms)
}

/// Loopback.conf, the tunnel the WireGuard app imports to reach the server
/// above. Free with `si_string_free`.
#[no_mangle]
pub extern "C" fn si_wireguard_config() -> *mut c_char {
    wireguard::config_ffi()
}

/// Whether a connection to `device_ip` comes back to this iPhone, as the
/// loopback VPN hands it back: listens on a free port, dials `device_ip` at it
/// and waits up to `wait_ms` for the connection to arrive from `device_ip`.
/// Blocks for up to `wait_ms`, so run it off the main thread. Returns 0 when it
/// came back, 1 when nothing did in time (or something else took it: a proxy),
/// 2 when the connection failed (refused, no route), and -1 when `device_ip`
/// isn't an IPv4 address.
///
/// # Safety
/// See `wireguard::check_ffi`.
#[no_mangle]
pub unsafe extern "C" fn si_loopback_check(device_ip: *const c_char, wait_ms: i32) -> i32 {
    wireguard::check_ffi(device_ip, wait_ms)
}

// ---------------------------------------------------------------------------
// Account — Apple ID sign-in and signing
// ---------------------------------------------------------------------------

/// Sign in, open a developer session and build a signer. Blocks; `twofa_cb` is
/// called when a 2FA code is needed. If `remember_session` is non-zero, a saved
/// developer session is reused while valid and new ones are saved (see
/// `apple_session`). `team_id` names the team that signs; `team_cb` is asked
/// which when the account isn't on it and is on more than one (see `team`).
///
/// # Safety
/// See `account::apple_signin`.
#[no_mangle]
#[allow(clippy::too_many_arguments)]
pub unsafe extern "C" fn si_apple_signin(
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
    account::apple_signin(
        apple_id, password, anisette_url, machine_name, storage_dir, remember_session, team_id,
        twofa_cb, team_cb, ctx, out_session, out_summary, out_error,
    )
}

/// Sign the IPA at `ipa_path`, returning the `.app` bundle's path. Blocks.
/// `udid` is registered with the team first; pass NULL to skip that.
/// `pairing_file_path` goes into AltStore's bundle; pass NULL for none.
/// `memory_limit` says whether the app's App IDs get the Increased Memory Limit
/// capability first, so the profile grants it (isideload's `MemoryLimit`): 0
/// no; 1 yes, failing if Apple refuses (an app that needs it); 2 yes unless the
/// app is an app store that refreshes itself, signing without it if Apple
/// refuses. A zero `app_group` leaves them without an app group, for an app
/// that renews its own profile.
///
/// # Safety
/// See `account::sign_ipa`.
#[no_mangle]
#[allow(clippy::too_many_arguments)]
pub unsafe extern "C" fn si_sign_ipa(
    session: *mut SignSession,
    ipa_path: *const c_char,
    udid: *const c_char,
    device_name: *const c_char,
    pairing_file_path: *const c_char,
    memory_limit: i32,
    app_group: i32,
    entitlements_path: *const c_char,
    out_signed_path: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    account::sign_ipa(
        session,
        ipa_path,
        udid,
        device_name,
        pairing_file_path,
        match memory_limit {
            1 => MemoryLimit::Required,
            2 => MemoryLimit::Preferred,
            _ => MemoryLimit::Off,
        },
        app_group != 0,
        entitlements_path,
        out_signed_path,
        out_error,
    )
}

/// Read a certificate archive (`p12`, opened with `password`) and a
/// provisioning profile imported to sign with in place of the Apple ID, setting
/// `*out_json` to what they hold. Returns 0; 3 when the archive won't open with
/// `password`; 4 when the pair can't sign anything iOS installs (the JSON's
/// `problem` says why); 1 when a file can't be read. Blocks briefly.
///
/// # Safety
/// See `identity::inspect`.
#[no_mangle]
pub unsafe extern "C" fn si_identity_inspect(
    p12: *const u8,
    p12_len: usize,
    password: *const c_char,
    profile: *const u8,
    profile_len: usize,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    identity::inspect(p12, p12_len, password, profile, profile_len, out_json, out_error)
}

/// Sign the IPA (or unpacked `.app`) at `ipa_path` with an imported
/// certificate archive and provisioning profile, asking Apple nothing,
/// returning the signed `.app`'s path. `udid` must be in the profile; empty
/// skips that check. Returns 0; 3 for a wrong password; 4 when the pair can't
/// sign; 5 when the profile doesn't list `udid`; 1 otherwise. Blocks.
///
/// # Safety
/// See `identity::sign_ipa`.
#[no_mangle]
#[allow(clippy::too_many_arguments)]
pub unsafe extern "C" fn si_sign_ipa_with_identity(
    ipa_path: *const c_char,
    p12_path: *const c_char,
    password: *const c_char,
    profile_path: *const c_char,
    udid: *const c_char,
    entitlements_path: *const c_char,
    out_signed_path: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    identity::sign_ipa(
        ipa_path,
        p12_path,
        password,
        profile_path,
        udid,
        entitlements_path,
        out_signed_path,
        out_error,
    )
}

/// Unpack the IPA at `ipa_path` as signing does, setting `*out_app_path` to
/// the `.app` inside, so it can be changed before `si_sign_ipa` signs that
/// path. Blocks.
///
/// # Safety
/// See `ipa::extract_ipa`.
#[no_mangle]
pub unsafe extern "C" fn si_extract_ipa(
    ipa_path: *const c_char,
    out_app_path: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    ipa::extract_ipa(ipa_path, out_app_path, out_error)
}

/// Unpack the files in the tweak package (`.deb`) at `deb_path` into
/// `out_dir`, for the Customize sheet to copy its libraries into an app.
/// Blocks.
///
/// # Safety
/// See `deb::extract_deb`.
#[no_mangle]
pub unsafe extern "C" fn si_extract_deb(
    deb_path: *const c_char,
    out_dir: *const c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    deb::extract_deb(deb_path, out_dir, out_error)
}

/// Set `*out_json` to the sign-in an app needs to renew its own provisioning
/// profile: `{team_id, adsid, token, token_expires, anisette_identifier,
/// anisette_adi_pb}`. Blocks, but asks Apple nothing.
///
/// # Safety
/// See `account::signing_account`.
#[no_mangle]
pub unsafe extern "C" fn si_signing_account(
    session: *mut SignSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    account::signing_account(session, out_json, out_error)
}

/// Build SideStore's `Account.sideconf` payload, setting `*out_json` to it.
/// Blocks.
///
/// # Safety
/// See `account::account_config`.
#[no_mangle]
pub unsafe extern "C" fn si_account_config(
    session: *mut SignSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    account::account_config(session, out_json, out_error)
}

/// Set `*out_json` to what signing an app whose main bundle ID is `bundle_id`
/// would cost in App IDs. Blocks; registers nothing.
///
/// # Safety
/// See `account::appid_quota`.
#[no_mangle]
pub unsafe extern "C" fn si_appid_quota(
    session: *mut SignSession,
    bundle_id: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    account::appid_quota(session, bundle_id, out_json, out_error)
}

/// Set `*out_profile` to a new provisioning profile, base64-encoded, for the
/// installed app whose bundle ID is `app_id`. Blocks.
///
/// # Safety
/// See `account::fetch_profile`.
#[no_mangle]
pub unsafe extern "C" fn si_fetch_profile(
    session: *mut SignSession,
    app_id: *const c_char,
    app_name: *const c_char,
    app_group: *const c_char,
    memory_limit: i32,
    out_profile: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    account::fetch_profile(session, app_id, app_name, app_group, memory_limit != 0, out_profile, out_error)
}

/// Free a sign session.
///
/// # Safety
/// `session` must be null or a pointer from `si_apple_signin`.
#[no_mangle]
pub unsafe extern "C" fn si_sign_session_free(session: *mut SignSession) {
    account::sign_session_free(session)
}

/// Set by hand what sign-in reports of the device (SideStore's "client config"),
/// for every sign-in from now on: see [`client_config::set`].
///
/// # Safety
/// `json` must be null or a valid C string; `out_error` null or writable.
#[no_mangle]
pub unsafe extern "C" fn si_set_client_config(
    json: *const c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    client_config::set(json, out_error)
}

/// What the anisette server at `url` says it is: see [`client_config::of_server`].
///
/// # Safety
/// `url` must be null or a valid C string; the out pointers must be writable.
#[no_mangle]
pub unsafe extern "C" fn si_server_client_config(
    url: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    client_config::of_server(url, out_json, out_error)
}

/// Forget the developer session saved for `apple_id`, so its next sign-in logs
/// in to Apple again. Returns 1 if one was saved, 0 otherwise.
///
/// # Safety
/// Both arguments must be null or valid C strings.
#[no_mangle]
pub unsafe extern "C" fn si_forget_apple_session(
    storage_dir: *const c_char,
    apple_id: *const c_char,
) -> i32 {
    match (ffi_util::req_str(storage_dir), ffi_util::req_str(apple_id)) {
        (Some(dir), Some(id)) => apple_session::forget(std::path::Path::new(&dir), &id) as i32,
        _ => 0,
    }
}

// ---------------------------------------------------------------------------
// Certificates — list, revoke, import and export
// ---------------------------------------------------------------------------

/// Open a developer session on the team that signs, for certificate
/// management: `team_id`, or the one `team_cb` picks, as `si_apple_signin`
/// does. Blocks, and needs no device.
///
/// # Safety
/// See `certs::cert_signin`.
#[no_mangle]
#[allow(clippy::too_many_arguments)]
pub unsafe extern "C" fn si_cert_signin(
    apple_id: *const c_char,
    password: *const c_char,
    anisette_url: *const c_char,
    machine_name: *const c_char,
    storage_dir: *const c_char,
    team_id: *const c_char,
    twofa_cb: TwoFactorCb,
    team_cb: TeamCb,
    ctx: *mut c_void,
    out_session: *mut *mut CertSession,
    out_summary: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    certs::cert_signin(
        apple_id, password, anisette_url, machine_name, storage_dir, team_id, twofa_cb, team_cb,
        ctx, out_session, out_summary, out_error,
    )
}

/// List the team's certificates as JSON in `*out_json`. Blocks.
///
/// # Safety
/// See `certs::cert_list`.
#[no_mangle]
pub unsafe extern "C" fn si_cert_list(
    session: *mut CertSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    certs::cert_list(session, out_json, out_error)
}

/// Revoke the development certificate with `serial_number`. Blocks.
///
/// # Safety
/// See `certs::cert_revoke`.
#[no_mangle]
pub unsafe extern "C" fn si_cert_revoke(
    session: *mut CertSession,
    serial_number: *const c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    certs::cert_revoke(session, serial_number, out_error)
}

/// Sign with the certificate in a PKCS#12 archive (SideStore's export) from
/// now on, once the portal lists it on the session's team; JSON in
/// `*out_json`. Returns 3 when no certificate on the team has its key. Blocks.
///
/// # Safety
/// See `certs::cert_import`.
#[no_mangle]
pub unsafe extern "C" fn si_cert_import(
    session: *mut CertSession,
    p12: *const u8,
    p12_len: usize,
    password: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    certs::cert_import(session, p12, p12_len, password, out_json, out_error)
}

/// Write the certificate with `serial_number` and its private key to
/// `out_path` as a PKCS#12 archive encrypted with `password`. Returns 3 when
/// it isn't the certificate SideInstaller signs with. Blocks.
///
/// # Safety
/// See `certs::cert_export`.
#[no_mangle]
pub unsafe extern "C" fn si_cert_export(
    session: *mut CertSession,
    serial_number: *const c_char,
    password: *const c_char,
    out_path: *const c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    certs::cert_export(session, serial_number, password, out_path, out_error)
}

/// Free a certificate session.
///
/// # Safety
/// `session` must be null or a pointer from `si_cert_signin`.
#[no_mangle]
pub unsafe extern "C" fn si_cert_session_free(session: *mut CertSession) {
    certs::cert_session_free(session)
}

/// List the team's App IDs as JSON in `*out_json`. Blocks.
///
/// # Safety
/// See `entitlements::appid_list`.
#[no_mangle]
pub unsafe extern "C" fn si_appid_list(
    session: *mut CertSession,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    entitlements::appid_list(session, out_json, out_error)
}

/// Enable the comma-separated `capabilities` on one App ID, reporting each
/// outcome as JSON in `*out_json`. Blocks.
///
/// # Safety
/// See `entitlements::appid_enable`.
#[no_mangle]
pub unsafe extern "C" fn si_appid_enable(
    session: *mut CertSession,
    app_id_id: *const c_char,
    capabilities: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    entitlements::appid_enable(session, app_id_id, capabilities, out_json, out_error)
}

/// Ask Apple's developer portal for the team's App IDs, provisioning profiles,
/// app groups or devices, or change one: `request` is JSON, and so is the
/// answer in `*out_json`. Blocks.
///
/// # Safety
/// See `portal::portal`.
#[no_mangle]
pub unsafe extern "C" fn si_portal(
    session: *mut CertSession,
    request: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    portal::portal(session, request, out_json, out_error)
}
