// SideInstaller Rust core — C FFI surface.
//
// Defensive contract: no Rust panics cross this boundary. Fallible calls
// return an int32 code (0 == OK) and may hand back heap strings that the
// caller MUST release with si_string_free().
#ifndef SIDEINSTALLER_H
#define SIDEINSTALLER_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// ---------------------------------------------------------------------------
// Logging spine (STEP 1)
// ---------------------------------------------------------------------------

// Receives every formatted log line (Rust/idevice tracing output). `msg` is
// only valid for the duration of the call — copy it. May be invoked from
// arbitrary Rust threads, so the Swift side must marshal to the main queue.
typedef void (*SILogCallback)(void *ctx, const char *msg);

// Install the global tracing subscriber. Returns 0 on success, 1 if logging
// was already initialised. Call once at launch.
int32_t si_log_init(SILogCallback cb, void *ctx);

// Settings › Verbose logging: nonzero lets idevice's DEBUG lines (every plist,
// XPC message and pairing step it exchanges) into the log; zero, the launch
// default, holds them back at INFO. Callable before or after si_log_init.
void si_log_set_verbose(int32_t verbose);

// Liveness probe. Logs through tracing and returns a heap string describing
// the linked core. Free with si_string_free().
char *si_ping(void);

// Free any char* returned by this library.
void si_string_free(char *p);

// ---------------------------------------------------------------------------
// Pairing — RPPairing host (STEP 2)
// ---------------------------------------------------------------------------

// Fires once the host is bound and ready to advertise. The Swift side
// publishes `service_id` + the TXT records over Bonjour (NetService). All
// pointers are only valid for the duration of the call.
typedef void (*SIPairReadyCb)(void *ctx,
                              const char *service_id,
                              uint16_t port,
                              const char *const *txt_keys,
                              const char *const *txt_vals,
                              size_t txt_count);

// Fires with the PIN the user must confirm in Developer Mode settings, and with
// "" when the one typed there was wrong: the host goes on waiting, and fires
// again with a new PIN once the device asks for one.
typedef void (*SIPairPinCb)(const char *pin, void *ctx);

// Result of a pairing run. All char* fields are heap-allocated; release the
// whole struct with si_pairing_result_free().
typedef struct {
    char *error;
    char *device_name;
    char *device_model;
    char *device_udid;
    char *pairing_file_path;
    char *host_alt_irk_hex;
    // The address the device connected from: its IP on this network.
    char *device_address;
} SIPairResult;

// Stops one si_pairing_run_host call from another thread.
typedef struct SIPairCancel SIPairCancel;

// Run the RPPairing host. BLOCKS until a device pairs, the run fails or it's
// cancelled — run it off the main thread. `port` 0 lets the OS pick a port.
// Returns 0 once paired; 1 if pairing failed; 2 if `out` is NULL or the host
// panicked; 3 if it was cancelled through `cancel`. For 1–3, `out->error`
// says why.
// Waiting for a device to connect has no time limit (cancel ends it). Once
// one has, it has 30 s to ask for a code, and from then on 5 minutes to finish
// pairing (the user types the code into Settings); past either, it returns 1.
// The fifth wrong code in a row returns 1 too.
// `cancel` comes from si_pairing_cancel_new, or is NULL for a run nothing can
// stop.
// `host_alt_irk_hex` is the `host_alt_irk_hex` a previous successful run
// returned, or NULL/"" the first time. Passing it back keeps this host's
// identity stable, so a device that has paired before recognises it instead of
// being offered a brand-new pairing.
// `host_identifier` is the identifier a new pairing file gets, or NULL/"" to
// derive it from `name`, which gives every SideInstaller the same one. The
// device keeps one record per identifier, so pairing it under an identifier
// another host already used replaces that host's record. An existing file at
// `out_path` keeps its own identifier either way.
int32_t si_pairing_run_host(const char *bind_addr,
                            uint16_t port,
                            const char *name,
                            const char *model,
                            const char *out_path,
                            const char *host_alt_irk_hex,
                            const char *host_identifier,
                            SIPairReadyCb ready_cb,
                            SIPairPinCb pin_cb,
                            void *ctx,
                            const SIPairCancel *cancel,
                            SIPairResult *out);

// Free the heap strings inside a SIPairResult.
void si_pairing_result_free(SIPairResult *r);

// A handle that stops one si_pairing_run_host call. Free it with
// si_pairing_cancel_free.
SIPairCancel *si_pairing_cancel_new(void);

// Stop the run `cancel` was passed to, whatever stage it's at — waiting for a
// device, mid-handshake or waiting for the code — closing the device's
// connection; si_pairing_run_host then returns 3. Returns at once. Callable
// from any thread and more than once: before the run starts, it never
// listens; after it ends, this does nothing. NULL is ignored.
void si_pairing_cancel(const SIPairCancel *cancel);

// Free a handle from si_pairing_cancel_new once no si_pairing_run_host call
// that was given it is still running and nothing will cancel through it
// again. NULL is ignored.
void si_pairing_cancel_free(SIPairCancel *cancel);

// ---------------------------------------------------------------------------
// Pairing port — this iPhone's RPPairing listener when it isn't on 49152
// ---------------------------------------------------------------------------

// Knock on `device_ip`'s dynamic ports (49152–65535), except lockdownd's 62078
// and the `tried_count` ports in `tried`, 32 at a time, in order, until one
// answers the RPPairing handshake: the listener tunnel_create_rppairing_multihost
// dials, which takes whatever port is free when it starts. BLOCKS for seconds
// (a closed port refuses at once) — run it off the main thread. Stops early
// after 64 connections in a row that neither refuse nor connect (the VPN went),
// once more than 48 ports take the connection without answering (another VPN
// or a proxy answers there), and after running out of descriptors 256 times.
// Returns 0 with the port in `*out_port` when one answered, 1 when none did,
// 2 when knocking had to stop, and -1 when `device_ip` isn't an IP address.
// `*out_summary` (NULL to skip) says what happened, for the log; free it with
// si_string_free(). `tried` may be NULL.
int32_t si_find_pairing_port(const char *device_ip,
                             const uint16_t *tried,
                             size_t tried_count,
                             uint16_t *out_port,
                             char **out_summary);

// Ask device_ip:port for the RPPairing handshake (attemptPairVerify), as
// tunnel_create_rppairing_multihost does first, but with 8 s to connect and
// 10 s to answer: the dial has no time limit, so a port that takes the
// connection and never answers would hold it for ever. BLOCKS for up to 18 s —
// run it off the main thread. Returns 0 when the port answered as the pairing
// service, 1 when it refused the connection, 2 when something took the
// connection and didn't answer as the service (nothing within 10 s, or
// something else), 3 when nothing took or refused it within 8 s, 4 when the
// connection failed some other way, and -1 when `device_ip` isn't an IP
// address. `*out_summary` (NULL to skip) says what the port did, for the log
// after "Port N"; free it with si_string_free().
int32_t si_probe_pairing_port(const char *device_ip,
                              uint16_t port,
                              char **out_summary);

// ---------------------------------------------------------------------------
// Loopback — the WireGuard app's server, and the loopback's test
// ---------------------------------------------------------------------------

// The WireGuard app as the loopback VPN: SideInstaller answers it at
// 127.0.0.1:51820 with em_proxy's keys (SideStore.conf's tunnel) and hands
// every IPv4 packet for 10.7.0.1 back with its addresses swapped, as
// LocalDevVPN did. Starts the server on a thread of its own unless it's
// running, and returns at once. While another app holds the port (SideStore's
// em_proxy, siboot), it tries again every 3 s.
void si_wireguard_start(void);

// Stops the server and lets the port go, for SideStore's em_proxy or siboot.
// Returns once the port is free: within a fifth of a second.
void si_wireguard_stop(void);

// 0 not running, 1 answering at 127.0.0.1:51820, 2 another app holds the port.
// `*out_seen_ms` (NULL to skip): milliseconds since a WireGuard packet last
// came in, or -1 when none has.
int32_t si_wireguard_status(int64_t *out_seen_ms);

// Loopback.conf: the tunnel the WireGuard app imports (SideStore.conf's, less
// its PersistentKeepalive). Free with si_string_free().
char *si_wireguard_config(void);

// Whether a connection to `device_ip` comes back to this iPhone, as the
// loopback VPN (WireGuard with the server above, or LocalDevVPN) hands
// it back: listens on a free port, dials device_ip at it, and waits up to
// `wait_ms` for the connection to arrive from device_ip. BLOCKS for up to
// wait_ms — run it off the main thread. Returns 0 when it came back, 1 when
// nothing did in time (or something else took it: a proxy VPN), 2 when the
// connection failed (refused, no route), -1 when device_ip isn't IPv4.
int32_t si_loopback_check(const char *device_ip, int32_t wait_ms);

// ---------------------------------------------------------------------------
// Proxy — what the internet is asked through
// ---------------------------------------------------------------------------

// Settings › Proxy: from now on what this library asks of the internet (Apple,
// the anisette servers) goes through `proxy`, or directly when it's NULL. JSON:
//   {"kind": "http" | "socks5", "host": "…", "port": 8080,
//    "user": "…" | null, "password": "…" | null}
// A session that's signed in goes on as it was. Returns 0, or 1 when `proxy`
// isn't one, which changes nothing.
int32_t si_proxy_set(const char *proxy);

// Whether GitHub and Apple answer through `proxy`, JSON as above, which this
// doesn't set. BLOCKS, for 16 s at most — run it off the main thread. Returns 0
// when at least one answers, with nonzero in *out_github and *out_apple for
// each that does. Otherwise, with why in *out_error (free with
// si_string_free()): 1 the proxy can't be reached, 2 it isn't one of that kind,
// 3 it wants another user name or password, 4 it doesn't get through to them,
// 5 it didn't answer in time.
int32_t si_proxy_try(const char *proxy, int32_t *out_github, int32_t *out_apple,
                     char **out_error);

// ---------------------------------------------------------------------------
// Account — Apple ID sign-in + on-device signing (STEP 3)
// ---------------------------------------------------------------------------

// Opaque sign-session handle.
typedef struct SignSession SignSession;

// Invoked whenever Apple is waiting on the user during sign-in. `request_json`
// says for what:
//   {"method": "device" | "sms" | "voice" | "choose",
//    "selectedNumberId": 3 | null, "lastError": "…" | null,
//    "numbers": [{"id": 3, "number": "+39 ••• ••• ••89", "pushMode": "sms"}]}
// "device"/"sms"/"voice" name where the pending code went (the number is
// selectedNumberId); "choose" means the last method failed and nothing is
// pending. Write a NUL-terminated JSON answer into `out_buf` (capacity
// `buf_len`) and return 1:
//   {"action": "code", "code": "123456"} | {"action": "sms", "id": 3} |
//   {"action": "voice", "id": 3} | {"action": "devices"} | {"action": "resend"}
// or return 0 to cancel the sign-in.
typedef int32_t (*SITwoFactorCb)(void *ctx, const char *request_json,
                                 char *out_buf, size_t buf_len);

// Invoked when a sign-in has to ask which developer team signs: the account is
// on more than one (the free team every Apple Account has, and a paid Apple
// Developer Program membership or a company's team) and the `team_id` passed
// in isn't one of them. Called on the same thread and with the same `ctx` as
// the 2FA callback, after any 2FA. `teams_json` lists the teams in Apple's
// order:
//   [{"teamId": "ABCDE12345", "name": "…", "kind": "free" | "paid" | "unknown"}]
// "name" is "" when Apple gave none. "kind" goes by listTeams' membership names
// as AltSign reads them; "unknown" when they don't tell, or couldn't be read.
// Write the picked team's ID, NUL-terminated, into `out_buf` (capacity
// `buf_len`) and return 1, or return 0 to stop the sign-in, which then fails
// with "No developer team picked.". An ID that isn't listed fails it too.
typedef int32_t (*SITeamCb)(void *ctx, const char *teams_json,
                            char *out_buf, size_t buf_len);

// Open a developer session + build the signer. BLOCKS — call off the main
// thread. With `remember_session` non-zero, the developer session an earlier
// sign-in of this Apple ID saved in `storage_dir` is reused while Apple still
// accepts it — no password, no 2FA, no GrandSlam sign-in — and a fresh
// sign-in's session is saved. Pass 0 for an Apple ID that isn't this iPhone
// owner's (Side by Side): nothing is read or kept. `team_id` is the team that
// signs, as remembered for this Apple ID, or NULL/"" for none: when the account
// isn't on it, its only team signs, or with more than one, `team_cb` is asked
// which (a NULL `team_cb` takes Apple's first). Returns 0 on success
// (*out_session + *out_summary set, the summary naming the team as
// "team: <name> (<team ID>)"), non-zero on error (*out_error set). Free strings
// with si_string_free, the session with si_sign_session_free.
int32_t si_apple_signin(const char *apple_id,
                        const char *password,
                        const char *anisette_url,
                        const char *machine_name,
                        const char *storage_dir,
                        int32_t remember_session,
                        const char *team_id,
                        SITwoFactorCb twofa_cb,
                        SITeamCb team_cb,
                        void *ctx,
                        SignSession **out_session,
                        char **out_summary,
                        char **out_error);

// Sign the IPA at ipa_path, or the .app directory si_extract_ipa unpacked
// (signed where it is). BLOCKS. On success *out_json is a heap JSON object:
// {path: <the signed .app bundle, in a temp dir>, bundle_id, own_ids: {<folder
// in the app>: <identifier>} (its extensions and Watch apps with an App ID of
// their own), sharing: <how many extensions were signed with the app's
// profile>, app_groups: [String], expires: <unix seconds the first of its
// profiles runs out, or null>}. Registers App ID + provisioning profile and
// retrieves/creates the dev certificate internally. `udid` (with the friendly
// `device_name`) is registered with the developer team BEFORE the provisioning
// profile is requested — without it a fresh/free team fails with developer
// error 8220 ("Your team has no devices …"). A registration failure is reported
// with a "device registration failed for UDID <udid>:" prefix. Pass NULL/empty
// `udid` to skip registration. `pairing_file_path` is the pairing file used to
// reach that device: when the IPA is AltStore, its RPPairing record is bundled
// encrypted as ALTPairingFile.dat for Remote AltServer, as AltServer does. Pass
// NULL/empty to bundle none. `memory_limit` says whether the Increased Memory
// Limit capability is enabled on the app's App IDs before the profile is
// requested, so the signed app carries that entitlement: 0 no; 1 yes, and
// signing fails if Apple refuses (Madeira needs it); 2 yes, except for the app
// stores that refresh themselves (SideStore, LiveContainer+SideStore, AltStore,
// StikStore), and the app is signed without it if Apple refuses.
// `app_group` is non-zero for every app but one that renews its own profile
// (Madeira): zero leaves its App IDs without an app group, which an App ID it
// registers again later wouldn't have either.
// `entitlements_path` is a plist of entitlements the user picked for the app
// (the Customize sheet's Entitlements page): its keys are signed in on top of
// the provisioning profile's, all but the App ID and team, with team prefixes
// moved to the signing team. An entitlement the profile doesn't grant stops the
// app installing. Pass NULL/empty to sign with the profile's alone.
// `options` is a JSON object that says what the app is signed as where that
// isn't the usual, every key optional: {app_id: <an App ID the team has already,
// which the app takes in place of its own>, extension_ids: <true for an App ID
// and profile for each app extension, which share the app's otherwise>,
// known_ids: <own_ids from when it was signed before, to keep them>, app_groups:
// [<the app groups it gets in place of its own>], watches: [<UDIDs of the Apple
// Watches its Watch app is for; it's left out when there are none>], tv: <true
// for an Apple TV, whose UDID `udid` then is>}. Pass NULL/empty for the usual:
// one App ID, the app's bundle ID with the team after it, and every app group
// the app came signed with besides its own (LiveContainer gets its own alone,
// since it would keep what its apps share in SideStore's if it had that too).
int32_t si_sign_ipa(SignSession *session,
                    const char *ipa_path,
                    const char *udid,
                    const char *device_name,
                    const char *pairing_file_path,
                    int32_t memory_limit,
                    int32_t app_group,
                    const char *entitlements_path,
                    const char *options,
                    char **out_json,
                    char **out_error);

// Unpack the IPA at ipa_path the way si_sign_ipa does, to
// <temp>/<uuid>_extracted/Payload/<name>.app, and set *out_app_path to that
// .app. BLOCKS. si_sign_ipa takes a .app directory as well as an .ipa and signs
// a directory where it is, so the caller can change the bundle (name, bundle
// ID, icon, files) in between. The <uuid>_extracted folder is the caller's to
// delete, here and after si_sign_ipa; a call that fails to unpack or sign an
// IPA leaves none behind. The app's Apple Watch app is left out unless
// `keep_watch` is non-zero, for one signed with `watches` in its options. Returns
// 0 on success, non-zero on error (*out_error set). Free strings with
// si_string_free.
int32_t si_extract_ipa(const char *ipa_path,
                       int32_t keep_watch,
                       char **out_app_path,
                       char **out_error);

// Read a certificate archive (.p12/.pfx, p12_len bytes at p12, opened with
// `password`, NULL meaning empty) and a provisioning profile (.mobileprovision,
// profile_len bytes at profile) imported to sign with in place of the Apple ID:
// a paid developer account's development or distribution certificate, or an
// enterprise one. BLOCKS briefly, asks Apple nothing. *out_json is set unless a
// file can't be read: {certificate: {name, team_id, team_name, serial,
// not_before, not_after (unix seconds), sha256}, profile: {name, uuid, team_id,
// team_name, app_id, bundle_id ("*", "com.example.*" or one ID), kind
// ("development" | "adhoc" | "enterprise" | "appstore"), created, expires
// (unix seconds or null), devices: [UDID], all_devices, platforms: [String],
// entitlements: [key]}, problem: null | "certificate_not_in_profile" |
// "app_store_profile" | "other_platform" | "profile_expired" |
// "certificate_expired" | "unknown_issuer"}. Returns 0; 3 when the archive
// won't open with `password`; 4 when the pair can't sign anything iOS installs
// (*out_json's problem says why, *out_error in words); 1 when a file can't be
// read (*out_error set). Free strings with si_string_free.
int32_t si_identity_inspect(const uint8_t *p12,
                            size_t p12_len,
                            const char *password,
                            const uint8_t *profile,
                            size_t profile_len,
                            char **out_json,
                            char **out_error);

// Sign the IPA at ipa_path, or a .app directory (signed where it is), with the
// certificate in the archive at p12_path and the provisioning profile at
// profile_path, as si_identity_inspect reads them. BLOCKS, asks Apple nothing:
// no sign-in, App ID or device registration. Every app extension is signed
// with the same profile. The app keeps its bundle ID, except under a wildcard
// App ID narrower than the team's (com.example.*) when it is outside it: then
// it goes under it whole (com.example.<its bundle ID>). Under an explicit App
// ID it keeps it too and is signed with the profile's application-identifier
// as it is, so apps signed with a single-App-ID certificate install side by
// side. `udid` is the device the app
// is for and must be in the profile (any is, for an enterprise one); NULL/empty
// skips the check. `entitlements_path` is a plist of entitlements to sign with
// on top of the profile's, as for si_sign_ipa, or NULL/empty. On success
// *out_signed_path is the signed .app. Returns 0; 3 when the archive won't
// open with `password`; 4 when the pair can't sign; 5 when the profile doesn't
// list `udid`; 1 otherwise (*out_error set). Free strings with si_string_free.
int32_t si_sign_ipa_with_identity(const char *ipa_path,
                                  const char *p12_path,
                                  const char *password,
                                  const char *profile_path,
                                  const char *udid,
                                  const char *entitlements_path,
                                  char **out_signed_path,
                                  char **out_error);

// Unpack the files of the tweak package (.deb) at deb_path into out_dir, which
// is created: the regular files and folders in its data.tar, whichever of
// gzip, xz, lzma, bzip2 or zstd compresses it. Links are skipped, and nothing is
// written outside out_dir. BLOCKS. Returns 0 on success, non-zero on error
// (*out_error set, worded to follow "Couldn't unpack <name>: "). Free strings
// with si_string_free.
int32_t si_extract_deb(const char *deb_path,
                       const char *out_dir,
                       char **out_error);

// The sign-in an app needs to renew its own provisioning profile, for handing
// to Madeira. BLOCKS, but asks Apple nothing. On success *out_json is a heap
// JSON object: {team_id, adsid, token, token_expires: <unix seconds, 0 if Apple
// stated none>, anisette_identifier: <base64>, anisette_adi_pb: <base64>}. The
// token is the session's developer-portal token: it is a credential, and there
// is no password in here. Returns 0 on success, non-zero on error (*out_error
// set). Free strings with si_string_free.
int32_t si_signing_account(SignSession *session,
                           char **out_json,
                           char **out_error);

// Build the Account.sideconf payload SideStore imports on launch (Apple ID,
// signing certificate as an encrypted p12, and the anisette identity). BLOCKS.
// On success *out_json is that JSON, to be written into SideStore's Documents.
// Its anisetteSerialNumber is for the caller: the serial number the identity was
// made with, to set in SideStore's own settings, or null for none.
// The Apple ID password is deliberately omitted. Never mints a certificate (so
// it can never revoke one): fails if this Apple ID has no SideInstaller
// certificate yet, or if anisette hasn't been provisioned. Returns 0 on
// success, non-zero on error (*out_error set). Free strings with si_string_free.
int32_t si_account_config(SignSession *session,
                          char **out_json,
                          char **out_error);

// What signing an app would cost in App IDs, asked before si_sign_ipa so the
// user can decide, and the App IDs the team has, for one to be used again.
// `bundle_ids` are the main app's bundle id as the IPA has it and, separated by
// commas, those of the extensions that get an App ID of their own (the others are
// signed with the main app's profile and need none). `app_id` is the App ID the
// app is to take in place of its own, or NULL. BLOCKS; lists the team's App IDs
// and registers nothing. On success *out_json is a heap JSON object: {new_ids:
// [the App IDs si_sign_ipa would register, team suffix included; empty if the
// team has them], available: <how many more Apple allows now, or null>, max: <the
// limit, or null>, next_expiry: <unix seconds the soonest App ID expires, or
// null>, team_id, app_ids: [{identifier, name, expires: <unix seconds or null>}]}.
// Returns 0 on success, non-zero on error (*out_error set). Free strings with
// si_string_free.
int32_t si_appid_quota(SignSession *session,
                       const char *bundle_ids,
                       const char *app_id,
                       char **out_json,
                       char **out_error);

// A new provisioning profile for an app that is installed already, so that it
// can be refreshed without being signed again. `app_id` is the installed app's
// bundle id, team suffix included, or that of an extension of it which has an
// App ID of its own. BLOCKS. An App ID the team still has is used
// as it is. One Apple has expired is registered again, named `app_name`, with
// the app groups `app_groups` (separated by commas, null for none) and, when
// `memory_limit` isn't 0, Increased Memory Limit: pass what the app's current
// profile grants. A non-zero `tv` asks for a profile of tvOS's. Compare
// the new profile with that one before installing it. Never asks for a
// certificate, so it can't revoke one. On success *out_profile is the profile,
// base64-encoded.
// Returns 0 on success, non-zero on error (*out_error set). Free strings with
// si_string_free.
int32_t si_fetch_profile(SignSession *session,
                         const char *app_id,
                         const char *app_name,
                         const char *app_groups,
                         int32_t memory_limit,
                         int32_t tv,
                         char **out_profile,
                         char **out_error);

// Free a sign session.
void si_sign_session_free(SignSession *session);

// Forget the developer session saved for `apple_id` in `storage_dir`, so its
// next sign-in logs in to Apple again. Call when the account is removed or its
// password changes. Returns 1 if one was saved, 0 otherwise.
int32_t si_forget_apple_session(const char *storage_dir, const char *apple_id);

// What sign-in reports to Apple of the device, set by hand (Settings › Anisette
// Server › Client config), for every sign-in from now on. `json` is an object
// with any of SideStore's fields: clientInfo, userAgent, customDeviceID,
// customLocalUserID, customSerialNumber, customRoutingInfo, customLocale,
// customTimeZone, customXcodeVersion. One left out or empty is SideInstaller's
// own value. A saved developer session is only reused as the device it was
// issued to, so changing the client info, device ID, local user ID or serial
// number takes a new sign-in. Returns 0, 1 when a value fits no header (its
// header's name in `out_error`; the config stays as it was), or 2 when `json`
// isn't that.
int32_t si_set_client_config(const char *json, char **out_error);

// What the anisette server at `url` says it is: {"clientInfo", "userAgent"} in
// `out_json`. Blocks for up to 30 s. Returns 0, 1 when it didn't say (why in
// `out_error`), or 2 on a panic or a null argument.
int32_t si_server_client_config(const char *url, char **out_json, char **out_error);

// ---------------------------------------------------------------------------
// Certificate management — list + revoke iOS development certificates
// ---------------------------------------------------------------------------

// Opaque certificate-session handle.
typedef struct CertSession CertSession;

// Log in + open developer session + select the team that signs, for
// certificate management: `team_id` and `team_cb` pick it as they do for
// si_apple_signin. BLOCKS — call off the main thread. Independent of the
// install pipeline (no device/pairing/VPN needed). Returns 0 on success
// (*out_session + *out_summary set), non-zero on error (*out_error set). Free
// strings with si_string_free, the session with si_cert_session_free.
int32_t si_cert_signin(const char *apple_id,
                       const char *password,
                       const char *anisette_url,
                       const char *machine_name,
                       const char *storage_dir,
                       const char *team_id,
                       SITwoFactorCb twofa_cb,
                       SITeamCb team_cb,
                       void *ctx,
                       CertSession **out_session,
                       char **out_summary,
                       char **out_error);

// List the team's iOS development certificates. BLOCKS. On success *out_json is
// a heap JSON array of objects: {name, serial_number, machine_name, machine_id,
// certificate_id, platform, status, expiration, signing}, where signing is true
// for the one SideInstaller signs with. Free with si_string_free.
int32_t si_cert_list(CertSession *session,
                     char **out_json,
                     char **out_error);

// Revoke the development certificate with the given serial number. BLOCKS.
// Returns 0 on success, non-zero on error (*out_error set).
int32_t si_cert_revoke(CertSession *session,
                       const char *serial_number,
                       char **out_error);

// Sign with the certificate in a PKCS#12 archive (SideStore's export, from
// sidestore://certificate) from now on: its private key becomes the Apple ID's
// signing key, once the portal lists a certificate for it on the session's team.
// BLOCKS. Returns 0 on success (*out_json = {"certificate": <cert>,
// "replaced_key": bool}), 3 when no certificate on the team has the archive's
// key (nothing written), other non-zero on error (*out_error set).
int32_t si_cert_import(CertSession *session,
                       const uint8_t *p12,
                       size_t p12_len,
                       const char *password,
                       char **out_json,
                       char **out_error);

// Write the certificate with the given serial number and its private key to
// out_path as a PKCS#12 archive encrypted with password (triple-DES, SHA-1 MAC),
// for another app or computer to sign with. Only the certificate SideInstaller
// signs with has its key here. BLOCKS. Returns 0 on success, 3 when the
// certificate isn't that one (nothing written), other non-zero on error
// (*out_error set).
int32_t si_cert_export(CertSession *session,
                       const char *serial_number,
                       const char *password,
                       const char *out_path,
                       char **out_error);

// Free a certificate session.
void si_cert_session_free(CertSession *session);

// ---------------------------------------------------------------------------
// Entitlements — enable developer-portal capabilities on an App ID
// ---------------------------------------------------------------------------
//
// Reuses the certificate session: same Apple ID, same developer session, same
// team, so signing in once covers both. Enabling a capability only changes what
// Apple will put in the NEXT provisioning profile — the app must be signed and
// installed again for it to take effect.

// List the team's App IDs. BLOCKS. On success *out_json is a heap JSON array of
// objects: {app_id_id, identifier, name}. Free with si_string_free.
int32_t si_appid_list(CertSession *session,
                      char **out_json,
                      char **out_error);

// Enable each capability id in the comma-separated `capabilities` list on the
// App ID `app_id_id` (the opaque id from si_appid_list, not the bundle id).
// BLOCKS. Each id is one request, so a refusal costs only itself; on success
// *out_json is a heap JSON array of {capability, ok, error}, one per requested
// id. Returns non-zero only when nothing could be attempted (*out_error set).
int32_t si_appid_enable(CertSession *session,
                        const char *app_id_id,
                        const char *capabilities,
                        char **out_json,
                        char **out_error);

// ---------------------------------------------------------------------------
// Developer portal — App IDs, provisioning profiles, app groups and devices
// ---------------------------------------------------------------------------
//
// Reuses the certificate session, as the entitlements calls do.

// Ask Apple for one of the team's lists, for a profile's file, or to change
// something. BLOCKS. `request` is a JSON object: "op" names what (app_ids,
// profiles, groups, devices, add_app_id, delete_app_id, app_groups_of,
// set_groups, app_profile, profile, delete_profile, add_group, rename_group,
// delete_group, add_device, rename_device, delete_device), and the rest is what
// it takes (rust-core/src/portal.rs, `Request`). On success *out_json is a heap
// JSON object: {"app_ids": [...], "left": n|null}, {"profiles": [...]},
// {"groups": [...]}, {"devices": [...]}, {"file": base64}, or {} for a change.
// Free with si_string_free. Returns non-zero on error (*out_error set, in
// Apple's own words when it's Apple that refused).
int32_t si_portal(CertSession *session,
                  const char *request,
                  char **out_json,
                  char **out_error);

// ---------------------------------------------------------------------------
// Apple Watch: an app's Watch app, put straight onto the paired Watch
// ---------------------------------------------------------------------------

// idevice.h's handles: the tunnel to the iPhone, and its services. Neither may
// be in use by another thread during a call.
struct AdapterHandle;
struct RsdHandshakeHandle;

// `step` is 1 while the Watch asks its wearer whether to trust, which happens
// the first time only and is told again every second, and 2 once the app is on
// its way there. Returns 1 to go on, or 0 to stop.
typedef int32_t (*SIWatchStepCb)(void *ctx, int32_t step);

// The UDIDs of the Apple Watches paired with the iPhone, for the `watches` of
// si_sign_ipa's options. BLOCKS. On success *out_json is a heap JSON array of
// strings, empty without a Watch. Returns 0 on success, non-zero on error
// (*out_error set). Free strings with si_string_free.
int32_t si_watch_list(struct AdapterHandle *adapter,
                      struct RsdHandshakeHandle *handshake,
                      char **out_json,
                      char **out_error);

// Install the Apple Watch app of the signed app at app_path, a .app bundle from
// si_sign_ipa, on the Watch paired with the iPhone. BLOCKS, for minutes with a
// big app, and up to two while the wearer hasn't tapped Trust. The pairing with
// each Watch is kept in the folder pairings_dir. Returns 0 on success, 2 when
// the Watch is too old for the app, 3 when step_cb stopped it, 1 on any other
// error (*out_error set, for the log). Free strings with si_string_free.
int32_t si_watch_install(struct AdapterHandle *adapter,
                         struct RsdHandshakeHandle *handshake,
                         const char *app_path,
                         const char *pairings_dir,
                         SIWatchStepCb step_cb,
                         void *ctx,
                         char **out_error);

// ---------------------------------------------------------------------------
// Apple TV: pairing with the code it shows, and the tunnel to it
// ---------------------------------------------------------------------------

// The Apple TV called `name` shows a code. Write what was typed, NUL-terminated,
// into out_buf (UTF-8, at most buf_len bytes) and return 1, or return 0 to stop.
// Called on the thread si_tv_pair runs on, which waits for the answer.
typedef int32_t (*SITvCodeCb)(void *ctx, const char *name, char *out_buf, size_t buf_len);

// Pair with the Apple TV that offers `_remotepairing-manual-pairing._tcp` at
// `host` (an address, not a name) and `port`: it does on its Settings > Remotes
// and Devices > Remote App and Devices page. BLOCKS, for as long as the code
// takes. The pairing is written to pairing_path, and *out_json is a heap JSON
// object of what the TV is: {name, udid, model}, where one it doesn't say is "".
// Returns 0 on success; 4 for another code than the one shown (call again: the TV
// shows a new one, and a pause it wants first is waited for); 5 when it takes no
// pairing for the number of seconds in *out_error; 6 when code_cb stopped it; 1
// on any other error (*out_error set). Free strings with si_string_free.
int32_t si_tv_pair(const char *host,
                   uint16_t port,
                   const char *host_name,
                   const char *pairing_path,
                   SITvCodeCb code_cb,
                   void *ctx,
                   char **out_json,
                   char **out_error);

// Open the tunnel to the paired Apple TV that offers `_remotepairing._tcp` at
// `host` and `port`. BLOCKS. On success *out_adapter and *out_handshake are
// handles for idevice.h's *_connect_rsd functions, freed as those of
// tunnel_create_rppairing. *out_proven is 1 when it signed with the key it was
// paired with. Any device on the network can take the address a TV had: with a
// non-zero must_prove, one that doesn't sign is told nothing. Returns 0 on
// success; 2 when it no longer accepts the pairing; 3 when another device
// answered; 1 on any other error (*out_error set). Free strings with
// si_string_free.
int32_t si_tv_connect(const char *host,
                      uint16_t port,
                      const char *host_name,
                      const char *pairing_path,
                      int32_t must_prove,
                      struct AdapterHandle **out_adapter,
                      struct RsdHandshakeHandle **out_handshake,
                      int32_t *out_proven,
                      char **out_error);

#ifdef __cplusplus
}
#endif

#endif // SIDEINSTALLER_H
