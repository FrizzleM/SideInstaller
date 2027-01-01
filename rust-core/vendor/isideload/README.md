# isideload (vendored)

Copy of the `isideload/` crate from
[nab138/isideload](https://github.com/nab138/isideload) @
`e319d931aa3f9d97fbd132149a3916dcd5c71f09` — the same revision `Cargo.lock`
pinned for the git dependency in `rust-core/Cargo.toml`, so nothing about the
auth / App ID / certificate behaviour described there changes. Change 7 swaps
the signing backend for the one upstream moved to after that revision.

Vendored so `[patch."https://github.com/nab138/isideload.git"]` can redirect the
dependency here.

This folder is generated. It is the `isideload/` folder of the `sideinstaller`
branch of [FrizzleM/isideload](https://github.com/FrizzleM/isideload): the
pinned revision, a commit that points `readme` in `Cargo.toml` at this file,
then one commit per change below (`isideload change N: …`).
`rust-core/vendor/forks.txt` records the fork commit, `scripts/vendor-forks.sh
check isideload` confirms this copy matches it, and `scripts/vendor-forks.sh
sync isideload` copies the branch here (NOTES.md, "Vendored crates"). This
README is the only file the folder keeps of its own.

The commits follow the order the code was written in, so each applies on the
one before it: 1, 17, 3, 16, 4, 5, 6, 7, 8, 9, 10, 2, 11, 12, 13, 14, 15.
Change 2 sits after 10 because most of it came in October, on top of 6 and 8;
its first piece (the September akd identity and `pool_max_idle_per_host(0)`)
moved there to join it. Change 7 rewrites where change 1 writes the profile,
which is why 1 comes first. Every commit builds with `install` on (`cargo
check` and the test build; before change 15 the crate needs `install`), and the
last one with it off as well, where all its tests pass (checked 2026-11-09).

## Local changes

**1. `src/sideload/sign.rs` — give each app extension `embedded.mobileprovision`.**

`sign_app` downloaded a single provisioning profile (for `main_app_id`) and wrote
it only to the main `.app`. App extensions got nothing, even though
`register_app_ids` registered an App ID for each of them (it no longer does,
change 12) and `sign::sign` signs every nested bundle with the *main* app's entitlements
(`SettingsScope::Main`) — AltStore's "use main profile" arrangement. So the
signature was fine and only the file was missing.

That is enough to brick SideStore. `DatabaseManager.prepareDatabase()` walks
`appExtensions` on every launch and `InstalledExtension.init` throws when a
`.appex` has no profile:

```
Error Domain=AltSign.Error Code=1 "The app extension is missing a valid
provisioning profile."
```

SideStore has shipped `PlugIns/AltWidgetExtension.appex` for a long time; the
throwing guard landed upstream in `b34d9970` (2026-06-29) and started firing for
on-device installers with the 2026-07-25 nightlies. Users don't see that error,
though — `AppDelegate` only logs it, `LaunchViewController` then calls
`DatabaseManager.start` a second time, and because `start` re-runs
`loadPersistentStores` on a container whose store already loaded, the alert that
actually appears is `NSCocoaErrorDomain 134081 "Can't add the same store twice"`,
on a Retry loop that never recovers. See SideStore issues #1394 and #1400 —
closed upstream as an installer bug, and iLoader (same crate) has it too.

The profile has to be in place before the bundle is sealed:
`embedded.mobileprovision` is sealed into `_CodeSignature/CodeResources` (`files`
and `files2`), so adding it to an already-signed bundle breaks the resource
envelope. Since change 7, `sign` hands it to apple-codesign-quick for every
`.appex` (nested ones too) through `embedded_mobileprovisions_by_bundle_id`,
with the main entitlements through `entitlements_by_bundle_id`; before, it was
written by hand in `sign_app`. Upstream `baca89d` fixes the same bug differently:
it downloads each extension's own profile and signs the extension with that
profile's entitlements, at one more request per extension.

**2. `src/anisette/`, `src/auth/grandslam.rs`, `apple_account.rs` — report the
client as akd on an Android phone, now iTunes on a Windows PC or what the
server's library calls for, keep one anisette identity per ADI library, take
the 2FA code Apple sends unasked, resync anisette when Apple asks, and don't
reuse GrandSlam connections.**

Since early September 2026 Apple's GSA edge answers HTTP 503 to any request
whose `X-Mme-Client-Info` names `com.apple.dt.Xcode`, before it looks at
credentials or anisette data. The pinned revision took that header from the
anisette server's `/v3/client_info`, and the public servers all return an Xcode
string, so sign-in failed identically on every server:

```
HTTP status server error (503 Service Temporarily Unavailable) for url
(https://gsa.apple.com/grandslam/GsService2)
```

The URL-bag `lookup` GET still answers 200 with the Xcode header, which is why
the failure only shows up at the first POST.

`RemoteV3AnisetteProvider::get_client_info` now returns a fixed akd identity and
never requests `/v3/client_info` — upstream `232c7f3` (hardcode) plus `a19f5f0`
(akd), the same value AltStore #1790 and SideSign ship. The trait method takes
`&self`, as upstream's does. The GrandSlam client also sets
`pool_max_idle_per_host(0)` (upstream `f6a4d5d`; SideSign `35993d7` sends
`Connection: close` after finding reused GSA connections draw 5xx).

Measured 2026-09-13 with curl against `GsService2`: both Xcode strings got 503
on every try, the akd string got past the edge. `X-Xcode-Version` `14.2 (14C18)`
and upstream's `27.0 (27A5218g)` behaved the same, so it is left unchanged.

From 2026-10-12 that identity's Mac device and OS stopped working too. The
first sign-in request (SRP `init`) came back HTTP 200 with

```
Auth error -80045: This action cannot be completed at this time.
```

for every account, real or made up, on every server, in every tool that uses
them. The public servers run Dadoum's anisette-v3-server, which makes anisette
data with the ADI library from Apple Music for Android, and GrandSlam now
refuses a client whose OS isn't the one the machine ID was made on (Dadoum,
anisette-v3-server #61). So `get_client_info` reports an Android phone, and
keeps akd and the user agent:

```
<Pixel 7> <Android;14;UQ1A.240205.002> <com.apple.AuthKit/1 (com.apple.akd/1.0)>
```

Measured 2026-10-13 against `GsService2` with a made-up account, through
ani.npeg.us, ani.stikstore.app, ani.sidestore.io and ani.jaydenha.uk:

| `X-Mme-Client-Info` device and OS | `init` answer |
|---|---|
| `<Mac15,7> <macOS;27.0;26A5378j>` | -80045 |
| `<PC> <Windows;6.2(0,0);9200>` (iCloud for Windows) | -80045 |
| `<iPhone15,2> <iPhone OS;17.4;21E219>` | -80045 |
| `<PC> <Linux;6.1;0>` | HTTP 404 |
| `<Pixel 7> <Android;14;UQ1A.240205.002>` | -20101, "Your account information was entered incorrectly" |

-20101 is the answer for an account that doesn't exist (#61 reports the same
from a Mac's own anisette), so the request reaches the account check. With the
Android device and OS, naming akd or Apple Music for Android as the app, with
either's user agent, got -20101 alike. Anisette state provisioned under the Mac
identity keeps working, so nobody has to provision again. A server that moves
to the Windows or macOS library will need that OS here instead, and will answer
-80045 until then.

Reporting an Android phone changes three more of Apple's answers, all found on
2026-10-13 with a real account.

- The URL-bag lookup answers an Android client with ten URLs on gsd.apple.com,
  not the 175 on gsa.apple.com. `GrandSlam::new` asks for the bag as a Mac
  (`MAC_CLIENT_INFO`), which keeps sign-in on gsa.apple.com, where the URLs
  hardcoded in `apple_account.rs` live. The lookup carries no anisette data, so
  the Mac identity is not refused there. gsd.apple.com answered `init`,
  `complete` and a too-early `apptokens` exactly as gsa.apple.com did; nothing
  past that was tried on it.
- An accepted password proof comes back with hsc 409 and no `au`. Apple has
  already pushed a code to the trusted devices (the decrypted `spd` has
  `status-code` 409 and `sm`, "A message with a verification code has been sent
  to your other devices… Enter the code to continue."), and `validateCode`
  takes that code with no `trustedDeviceSecondaryAuth` request first. The
  pinned code read a missing `au` as signed in, and the `xcode.auth` request
  after it failed with -22411 (hsc 401, "This action cannot be completed at
  this time"). `state_after_proof` maps the answer to
  `NeedsDevice2FAVerification`, and that state now loads the trusted numbers
  itself. Tests: `cargo test -p isideload --lib state_after_proof`.
- The second-factor pages under gsa.apple.com/auth answer an Android client
  with a bare 403: `GET /auth` (the trusted numbers), `PUT /auth/verify/phone`
  (send a text or a call), `POST /auth/verify/phone/securitycode` (check its
  code) and `GET /auth/verify/trusteddevice` (send the code to the trusted
  devices again). With no numbers the app had no text or call to offer, and
  asking for another code ended the sign-in. Sent with a made-up identity
  token, each answers 403 as the Android phone and 401 as a Mac, a Windows PC
  or an iPhone, on gsd.apple.com too, so the refusal comes before Apple reads
  who is asking; `GsService2/validate` answers 401 to all of them. These four
  are now sent as the Mac as well (`get_sms`, `put_sms`, `post_sms` and the new
  `get_auth`). Test: `cargo test -p isideload --lib client_info_tests`.

With both in place one account went all the way on 2026-10-13: proof, the
pushed code, the second sign-in (hsc 200), an `xcode.auth` token good for a
year, and `listTeams`. That run was `ish/sideinstaller.py`, which sends the
same requests. From this crate, the lookup as a Mac and `listTeams` with that
session's token and anisette state were run. The token request and `listTeams`
also worked with the Mac identity. `listTeams` with the token and a newly
provisioned anisette identity answered 1100, "Your session has expired", so a
token goes with the machine ID that signed in.

The app's own sign-in then ran on an iPhone the same day, with the code from a
trusted device and, once the pages under `/auth` were asked as a Mac, with the
trusted numbers listed and a code by phone.

**Not verified:** an account whose only second factor is a phone number. Apple
no longer says in `au` that such a code goes by text, so the prompt still names
the trusted devices; what Apple sends unasked, and whether `validateCode` takes
it, isn't known.

By 2026-10-15 Apple had closed the Android route: `init` as the Android phone
gets a bare HTTP 503 on every server. A SideStore developer reported that the
Windows client the new Windows-ADI servers hand out goes through on the old
Android-ADI ones too, and it does, so `get_client_info` reports (where the
server's own client info can't be used, below)

```
<PC> <Windows;6.2(0,0);9200> <com.apple.AuthKit/1 (com.apple.iTunes/12.12.4.1)>
```

with akd's user agent, as ani.jkcoxson.com and win.ani.sidestore.io advertise
it. Measured 2026-10-15 with made-up accounts, `init` answers:

| `X-Mme-Client-Info` | Android-ADI servers (ani.npeg.us, ani.stikstore.app, ani.sidestore.io, ani.jaydenha.uk) | Windows-ADI servers (win.ani.sidestore.io, ani.jkcoxson.com) |
|---|---|---|
| `<Pixel 7> <Android;14;…>` (akd) | HTTP 503 | HTTP 503 |
| `<Mac15,7> <macOS;27.0;…>` (akd) | -80045 | -22410 or HTTP 429 |
| `<PC> <Windows;6.2(0,0);9200>` (iTunes or akd) | -20970, "Your account information was entered incorrectly" | hsc 434, -22421, then -20970 after a resync |

-20970 carries the wording -20101 had, so the account check is reached; the
app counts it as a credential error. Anisette state provisioned under the
Android or Mac identity keeps working with the Windows one. Windows-ADI servers
must be provisioned as Windows (as the Android phone, `finishMachineProvisioning`
answered 401), which they now are, since provisioning sends the same client
info.

A Windows-ADI server's machine gets hsc 434 at its first `init`, with resync
data in `Status`'s `X-Apple-I-MD-DATA`. `login_inner` passes it to the server
(`/v3/get_headers` with `sim`, `device_id` and `md_lu`, upstream 0.4.5's
request, through `AnisetteProvider::resync`) and sends `init` again with the
new headers; later sign-ins with that machine need no resync. Tests:
`cargo test -p isideload --lib state_after_proof_tests` (`resync_sim`). A
throwaway `#[ignore]` test ran `AppleAccount::login` with fresh anisette state
through ani.npeg.us, ani.stikstore.app, win.ani.sidestore.io and
ani.jkcoxson.com: -20970 on all four.

Later on 2026-10-15 the rest followed what the SideStore and iLoader
developers had worked out by then: Apple only lets the Windows PC through the
Android-ADI servers by leniency it can withdraw, Windows ADI is the route they
moved to (iLoader 2.3.8 dropped the Android servers; isideload 0.4.6 takes the
client info from the server, 8ca39b62 provisions again on -45061), and a
macOS-ADI server is planned behind it, which clients that take the server's
client info and handle -45061 should follow with no update. Anisette v4 is to
have the server choose the client info outright.

- **Client info from the server, where it is the server's own.**
  `get_client_info` asks `/v3/client_info` once per provider and passes it
  through `client_info_to_use`: a stock identity (anisette-v3-server's
  `<MacBookPro13,2> <macOS;13.1;22C65>`, AltServer/omnisette's
  `<MacBookPro15,1> <Mac OS X;10.15.2;19C57>`, which every Android-ADI server
  hands out, Xcode or akd) or an Android one becomes `WINDOWS_CLIENT_INFO`;
  anything else is kept, as the Windows-ADI servers' own string is. A server
  that can't be asked fails the attempt, so the app moves to the next one.
  That request now comes before the URL bag, so on a network that resolves no
  names for the app (a public Wi-Fi's DNS did that to the Rust side on
  2026-10-15 while URLSession still worked) every server failed alike and the
  app tried all of them. `AppleAccount::new` now fetches the bag as well when
  the server can't be reached at all (`is_unreachable`: connect, DNS or
  timeout), and returns its "Failed to fetch URL Bag … error sending request"
  if Apple can't be reached either, which the app stops on as before.
- **One anisette identity per ADI library.** Measured 2026-10-15: an identity
  provisioned through an Android-ADI server gets `GetHeadersError` "ADI Login
  error: -45061" from all three Windows-ADI servers (ani.jkcoxson.com,
  win.ani.sidestore.io, ani2.stikstore.app), and one provisioned through a
  Windows-ADI server gets "provision.adi.ADIException: not provisioned
  (-45061)" from the Android ones; within a library it works everywhere
  (identical headers from all three Windows servers). The pinned code kept one
  `anisette_state`, so a sign-in loop that crossed libraries failed every
  server of the other one, and upstream's reset on -45061 would give a user who
  alternates a new machine, and Apple's second-factor prompt, each time.
  `RemoteV3AnisetteProvider::provision` now keeps `Slots`
  (`anisette_slots.json`: which identity each server took, and when each
  worked): the identity a server took before; else the first stored one it
  doesn't answer with -45061 (most recently used first, then the old
  `anisette_state`, which stays the first identity's key, so existing state,
  tokens and hand-offs carry on); else a new one, provisioned through it and
  kept only once the server makes headers from it. -45061 from
  `/v3/get_headers` is `SideloadError::AnisetteNotProvisioned`, and
  `AnisetteDataGenerator::get_anisette_data` picks once more on it, which is
  how a server that moves to another library is followed. `state_key_for`
  names a server's identity, for what is handed on with a token.
- **The bag and the pages under `/auth` as the same client.** As the Windows PC
  the lookup returns 122 URLs on gsa.apple.com with every URL this crate uses,
  and `/auth` reaches the token check (401 to a made-up token, as for the Mac),
  and the Mac on those requests alone was a mix the SideStore developers
  expected Apple to close. `GrandSlam::new` asks for the bag as the anisette
  client and only asks again as the Mac if it lacks a URL in `BAG_KEYS` or has
  GsService2 off gsa.apple.com. The `/auth` pages go through
  `AppleAccount::send_auth` (`GrandSlam::auth`), which asks once more as the
  Mac, and keeps to it for the session, if a page answers a bare 403 (no
  `serviceErrors`), the Android phone's refusal.

Also seen 2026-10-15: after a resync through one Windows-ADI server, the same
identity needed none through the other two (Apple keeps it per machine); a
first `init` right after a resync on another server once answered -90010,
"This action cannot be completed at this time", and once HTTP 503, and both
passed on the next try; and a made-up address `init` is sent for too often
starts getting -20209 ("locked") instead of -20970.

Tests: `cargo test -p isideload --lib remote_v3` (`client_info_to_use`, the
slots, and a local stand-in server that answers -45061 to the other library's
identities, including one that changes library under the same address) and
`client_info_tests`. A throwaway binary signed a made-up account in through
ani.sidestore.io, ani.jkcoxson.com, ani.npeg.us, win.ani.sidestore.io,
ani2.stikstore.app and ani.sidestore.io again, on one storage directory: two
identities, provisioned once each (the Windows one resynced once), every later
server matched without provisioning, -20970 throughout. On 2026-10-15 the
app's Certificates sign-in also went through with a real account on an
iPhone, a fresh install (so a new identity, through ani.jkcoxson.com unless
it was down), over mobile data; which second-factor route Apple took, and
whether `/auth` needed the Mac fallback, wasn't logged.

The macOS-ADI servers arrived on 2026-10-16 (iLoader 2.3.9 defaults to
mac-ani.jkcoxson.com; the community list has it as "jkcoxson" and
new.ani.sidestore.io as "SideStore (New)") and needed no change here: both
hand out `<MacBookPro13,3> <Mac OS X;10.12.6;16G29> <com.apple.AuthKit/1
(com.apple.akd/1.0)>`, which `client_info_to_use` keeps. Measured with made-up
accounts through this crate and `ish/sideinstaller.py`: provisioning goes
through, no hsc 434, -20970 at `init`; the two take each other's identity, and
the Windows-ADI servers answer it with -45061 (a third slot). On that identity
Apple also gave -20970 to the Windows PC and to a current Mac
(`<Mac15,7> <macOS;27.0;26A5378j>`). The bag asked as the server's Mac had 122
URLs, every one this crate uses.

A real account did not get through them (2026-10-16, the app on an iPhone,
fresh identity): on both Mac servers Apple took the password, then answered
`complete` with `au` = `secondaryAuth` (a code by text) rather than a push to
the trusted devices the account has, and both `GET /auth` (trusted numbers)
and `PUT /auth/verify/phone` answered a bare 403. `send_auth` doesn't retry
those as `MAC_CLIENT_INFO`, since the client is a Mac already; with a made-up
identity token both Mac strings get 401 there (the Windows PC gets 403 now),
so the 403 came from the session, not the client string alone. The app went on
to win.ani.sidestore.io (Windows identity, one resync), where Apple pushed the
code to the devices (409) and sign-in finished. iLoader 2.3.9's users reported
the same "SMS 2FA … 403" that day. So the app keeps ani.jkcoxson.com as the
first server and tries the macOS ones last.

iLoader 2.3.10 (2026-10-18) added ani3.stikstore.app ("StikStore (Mac)") and
made new.ani.sidestore.io its default, with a note that ani.jkcoxson.com "works
~50% of the time". Measured 2026-10-19 with made-up accounts through
`ish/sideinstaller.py`: ani3.stikstore.app names the same `<MacBookPro13,3>`
Mac, an identity provisioned through it works on mac-ani.jkcoxson.com and gets
-45061 from the Windows-ADI servers, and `init` reaches -20970. Four `init`s
each: ani3, mac-ani and ani2.stikstore.app 4/4; ani.jkcoxson.com 3/4 (one
-22421); new.ani.sidestore.io 2/4 (HTTP 502, no `/v3/client_info`);
win.ani.sidestore.io 0/4 ("spawn engine worker: Resource temporarily
unavailable"). iLoader 2.3.10's issues still report the `/auth` 403 (#995),
also for an account with trusted devices (#994; 2.3.10's new store key puts
everyone on new.ani.sidestore.io unless they pick again), so the app adds ani3
to the macOS group and keeps its order.

From 2026-10-21 Apple lets a sign-in through an Android-ADI server take the
password and the second factor (`validate` ec 0, `complete` hsc 200), then
answers `apptokens` with ec **-80046**, "This action cannot be completed at
this time" (hsc 400), whatever client it names: xtool #378, iPASide #10,
SideStore #1685/#1686, Sideloadly, AltServer 1.8.2 (AltStore #1840), Impactor
#298. xtool 1.23.0 (PR #380), iPASide 1.2.9 and iLoader (902597564, which also
comments out its Windows servers as "works ~50% of the time, and doesn't work
with SMS 2FA") moved to macOS-ADI servers; isideload 065e852 defaults to its own
`ani.iloader.app`. SideStore's users got past it with on-device anisette
(Android ADI under Unicorn) and auto-rotation off, a macOS-ADI server picked
("SideStore (New)" or "jkcoxson"), the default headers and a reset adi.pb.
SideStore's default headers name a current Mac (AnisetteKit:
`<MacBookPro18,3> <macOS;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>`,
user agent `AuthKit/1 (Macintosh; OS X 26.6) (com.apple.akd/1.0)`), not the
servers' Sierra Mac.

Measured 2026-10-23 with made-up accounts (`ish/sideinstaller.py` and this
crate): an identity provisioned through new.ani.sidestore.io while reporting
SideStore's Mac works on mac-ani.jkcoxson.com, ani.iloader.app,
ani3.stikstore.app, ani.stikstore.app, **ani.jkcoxson.com and
ani2.stikstore.app** (both Windows-ADI on 2026-10-19, and all of these now hand
out the Sierra Mac) and gets -45061 from ani.sidestore.io; win.ani.sidestore.io
answers 502. `init` gives -20970 to SideStore's Mac and to the Sierra Mac alike.
new.ani.sidestore.io answered 4 of 6 `/v3/get_headers` requests, the other two
after a minute without an answer, and others with 502; the other macOS servers
answered 6 of 6 within a few seconds.

- `client_info_to_use` reports `CURRENT_MAC_CLIENT_INFO` (SideStore's Mac)
  where the server names a Mac older than macOS 10.13, the floor -23782 named.
- `android_adi` (a stock client or an Android phone, what every Android-ADI
  server hands out) is kept per provider (`AnisetteProvider::runs_android_adi`),
  and the app's `apple_session::open` doesn't log in through such a server
  (`ANDROID_ADI_SKIP`, naming -80046): a saved token is still tried through it.
- `Slots` records the client each new identity was provisioned while reporting
  (`provisioned_as`). Before a full login, `open` calls
  `AnisetteDataGenerator::require_current_mac_identity`: reporting a current
  Mac, only an identity provisioned as one fits (`Slots::fits`), so 1.6.1's
  first login through a macOS-ADI server provisions a new one, as SideStore's
  "Reset adi.pb" after its headers changed; an older identity stays assigned
  until then, for its saved token.
- `/v3/get_headers` is asked again on a 5xx (twice, a second apart) and given
  up on after 20 seconds, so a flaky server ends the attempt sooner and the app
  moves to another server on the library, which takes the same identity.
- A bare 403 from `PUT /auth/verify/phone`, even as a Mac (the 2026-10-16
  route), goes to `NeedsDevice2FA` with `PHONE_CODE_REFUSED` in `last_error`,
  and a bare 403 from the trusted-device request goes on to ask for the code
  with `DEVICE_CODE_UNCONFIRMED`: `validateCode` is outside `/auth`, and Apple
  pushed a code at the proof to the Android and Windows clients.

Tests: `cargo test -p isideload --lib remote_v3`. A throwaway test ran the
app's `apple_session::open` with a made-up account: new.ani.sidestore.io
provisioned a SideStore's-Mac identity (then answered 502), mac-ani.jkcoxson.com
took it and `init` answered -20970, and ani.sidestore.io was skipped with
`ANDROID_ADI_SKIP`. **Not verified:** a real account through the macOS servers
as SideStore's Mac (which second factor Apple picks, the token), and the 2FA
fallbacks.

iLoader 2.4.1 (`d319ce7`, isideload 0.5.2, 2026-10-28) does the same "while
waiting for the anisette servers to update", to fix SMS 2FA's 403, with one
fixed client for every server through isideload 0.5.1's
`set_client_info_override` (`20b06c7`):
`<Mac15,7> <macOS;27.0;26A5378j> <com.apple.AuthKit/1 (com.apple.akd/1.0)>`,
user agent `akd/1.0 CFNetwork/811.5.4`. isideload 0.5.2 (`326e562`) then asks
for the URL bag as that client instead of as a Mac; this crate already asks as
the client and falls back to the Mac only for an incomplete bag. Not ported:
`client_info_to_use` replaces only a Mac older than macOS 10.13, so a server
that starts naming a current one is taken as it is. All six macOS servers
still named the Sierra Mac on 2026-10-28.

From 2026-11-20 (about 02:20 UTC) Apple's edge answers GsService2 with HTTP
503 for every client that names its OS `macOS`, and lets `Mac OS X` through:
SideInstaller 2.1.0 and siboot 0.20.0 failed every sign-in through every
macOS server (SideInstaller #146–#161, siboot's #153), and anisette.lillq.me's
hourly probes list all its `macOS;…` clients as "edge-blocked 503" and the
Sierra Mac as passing. Measured 2026-11-21 with made-up accounts, through
anisette.lillq.me, new.ani.sidestore.io and mac-ani.jkcoxson.com alike:
`<MacBookPro18,3> <macOS;26.6;25F84>` gets 503 at `init`; the Sierra Mac,
`<MacBookPro15,1> <Mac OS X;10.15.7;19H2>` and `… <Mac OS X;10.13.6;17G14042>`
get -20970 (or -1 for an example.com address), also on an identity provisioned
while reporting macOS 26.6. iLoader's fixed `<Mac15,7> <macOS;27.0;26A5378j>`
is a `macOS` client too.

- `CURRENT_MAC_CLIENT_INFO` is now
  `<MacBookPro16,1> <Mac OS X;10.15.7;19H2> <com.apple.AuthKit/1 (com.apple.akd/1.0)>`
  with Catalina akd's user agent, `akd/1.0 CFNetwork/1128.0.1 Darwin/19.6.0`:
  Catalina is the newest macOS that still sends `Mac OS X` (Big Sur renamed
  it), and over the 10.13 floor. It still counts as a current Mac for
  `Slots::fits`, so the identities provisioned as macOS 26.6 are kept.
- `grandslam.rs`'s `MAC_CLIENT_INFO` (the bare-403 and incomplete-bag
  fallback) is the same Mac, where it was `<Mac15,7> <macOS;27.0;26A5378j>`.
- anisette.lillq.me is a pool that switches between Apple's macOS and Android
  libraries by what passes its probes (mac → android on 2026-11-20 02:21,
  pinned back to mac at 23:11), and its identities fit no other server: its
  `adi_pb` is 10,240 bytes where the macOS servers' is 671, they answer it
  `{"result":"GetHeadersError","message":"adi_pb too large"}` (HTTP 200), and
  it answers theirs -45061. `fetch_headers_for` now takes "adi_pb too large"
  as not provisioned too, so `provision` passes over the identity instead of
  failing the attempt with "Failed to check a stored anisette identity", which
  would have failed every other server after one sign-in through lillq.

Tests: `cargo test -p isideload --lib anisette` (17, one new: a stored lillq
identity offered first is passed over). A throwaway test ran the app's
`apple_session::open` with a made-up account through anisette.lillq.me, then
new.ani.sidestore.io, then lillq again on one storage directory: each `init`
answered -20970, new.ani.sidestore.io provisioned an identity of its own after
lillq's, and lillq took its own back. **Not verified:** a real account (the
second factor, `/auth` as this Mac, the token).

Catalina was the wrong pick, from the iLoader 2.4.2 follow-ups (compared
2026-11-24). iLoader 2.4.2 (`7364ae6`, 2026-11-20, isideload still 0.5.2) only
moved its override back to the servers' Sierra Mac with
`akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0`. Its users then reported what this
crate saw through the macOS servers on 2026-10-16: `secondaryAuth`, then 403s
from the trusted-number and text-message pages, or -22410 and -23782 before
the password proof (iLoader #1203, #1205; SideStore #1745). Apple's own
frameworks send `Mac OS X` on every macOS version; AltServer on macOS 15.8.1
signed in once its `macOS` became `Mac OS X` (AltStore #1875). A current Mac
spelled that way (`<Mac OS X;27.3;26C5035r>`, `<Mac OS X;27.2.1;26B131>`,
`<Mac OS X;26.6;25F84>`) got the code on the trusted devices and signed in,
for accounts with a free team and with Advanced Data Protection. In #1304 one
change of client info, with the anisette state kept from 10.12.6, gave -22410;
after "Reset Anisette State" the same account signed in.
None of them tried Catalina with a real account, and neither did this crate.

- `CURRENT_MAC_CLIENT_INFO` is
  `<MacBookPro18,3> <Mac OS X;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>`
  with `AuthKit/1 (Macintosh; OS X 26.6) (com.apple.akd/1.0)`: 1.6.1's Mac
  (SideStore's default) and user agent, with the `Mac OS X` spelling.
- `Slots::fits`: a full sign-in reporting a current Mac takes only an identity
  `provisioned_as` that exact client, no longer any current Mac, so identities
  made as macOS 26.6 spelled `macOS` (1.6.1 to 2.1.0) or as Catalina (2.1.1)
  stay assigned for their saved tokens, and the next password sign-in
  provisions a new one, which may cost one more second factor.

Tests: `cargo test -p isideload --lib remote_v3` (16; `fits` and the mock
server cover a Catalina identity being passed over). A throwaway test ran the
app's `apple_session::open` with a made-up account, twice through each of
anisette.lillq.me, new.ani.sidestore.io, mac-ani.jkcoxson.com, ani.iloader.app
and ani3.stikstore.app on a fresh storage directory: no 503, every `init`
answered -20970 until the tenth (-20209, the made-up address locked), lillq
and the macOS servers each provisioned an identity as this Mac. **Not
verified:** a real account.

Since about 2026-12-20 Apple answers `init` with ec -29004 (hsc 433), "This
action could not be completed due to possible environment mismatch", for about
half of all newly provisioned identities (iLoader #1591, #1600, #1608, #1611,
xtool #556, AltStore #1919, SideStore #1838, SideInstaller #223, #229, #230,
#234, #238, #241–#244). Measured 2026-12-24 with made-up accounts, `init` only:

- 69 of 145 fresh identities were refused, through ani.iloader.app,
  new.ani.sidestore.io, ani2/ani3.stikstore.app and jkcoxson's two alike.
- The answer belongs to the provisioning: 9 refused and 5 accepted identities
  gave the same answer about a minute later, and whichever Mac was reported.
  Provisioning again, also with the same device ID, is a new even chance.
- Another client or the full header set while provisioning changes nothing.

SideStore's PR #1842 (closed, not merged) also starts over with a new identity,
up to three times, and signed in with a real account on iOS 27.3.

- `login_inner` offers another identity on -29004, up to `MAX_IDENTITIES` (6)
  through one server, then returns the error as before.
- `AnisetteProvider::refuse_identity` (default: no other to offer). For
  `RemoteV3AnisetteProvider`, an identity made in this sign-in is deleted, and
  an older one is noted in `anisette_slots.json` (`refused`), so `Slots::fits`
  keeps it for a saved token only.
- `client_info_to_use` replaces a client that names its OS `macOS` with
  `CURRENT_MAC_CLIENT_INFO`. mac-ani.jkcoxson.com and ani.jkcoxson.com suggest
  `<Mac15,7> <macOS;27.0;26A5378j>` since December 2026, which got HTTP 503 in
  3 of 3; the same Mac spelled `Mac OS X` passes.
- Those two and the other macOS servers no longer take each other's identities
  (-45061 both ways, 2026-12-24); within each group they do. ani2.iloader.app
  was down (HTTP 530). anisette.lillq.me says it's offline indefinitely.

Tests: `cargo test --lib` (99; new: `refused_identity_tests` against a stand-in
for GsService2, `a_refused_identity_gives_way_to_another`,
`an_identity_apple_refused_only_fits_a_saved_token`,
`a_mac_spelled_macos_is_never_reported`). A throwaway test ran the app's
`apple_session::open` with made-up accounts, nine sign-ins through six servers,
one on a storage directory holding an identity Apple refuses: all nine got to
-20970, after one to six identities, and none got a 503. With a real account,
SideInstaller signed in and installed all the way through on an iPhone 16 on
iOS 27.3.1 the same day (its owner's report).

Since 2026-12-25 Apple answers `init` with -20970 for Apple IDs that are right
too (SideInstaller #256, #257, BariStore #118, AltStore #1922), when it comes
from the Mac above and names no app. Measured that day with made-up accounts,
`init` only, through the macOS servers:

- Without an app's name, 36 of 36 fresh identities got -20970, and Apple
  wasn't looking at the account: 14 tries never locked an address, and an empty
  one got -20970 too. iLoader's `<MacBookPro17,1> <Mac OS X;27.2.1;26B131>` got
  -29004 instead, 24 of 24.
- With one, any name, in `X-Apple-Client-App-Name`, `X-Apple-I-Client-Bundle-Id`
  or cpd's `capp` or `cbid`, the answers are about the account again: an empty
  address gets -80002, "Username is invalid", and a made-up one is locked
  (-20209) at the tenth try. An empty name counts as none.
- Then -29004 comes for eleven in twelve new identities (27 of 326 were
  accepted), through every macOS server. As on 2026-12-24 the answer belongs to
  the identity. Nothing sent while provisioning or signing in changed it: the
  client, the app, the other identity fields (`X-Apple-I-MD-RINFO` as Apple
  returns it when provisioning ends, LU, time, locale), the one-time password's
  flags, or a version 4 or 5 UUID as the device ID.
- Fourteen refused tries didn't count towards an address's lock.

- `apple_account.rs`'s `app_headers` names SideInstaller in `init` and
  `complete`. The other requests stay as they were: an `apptokens` with a
  nonsense token gets -20356, "Invalid Requester (person or application)", and
  the pages under gsa.apple.com/auth answer 401, with a name or without, so a
  missing name doesn't stop them, and Apple might not give Xcode's token to an
  app of another name.
- `MAX_IDENTITIES` is 20, at 3 to 4 seconds each.

Tests: `cargo test --lib` (76; the stand-in for GsService2 answers an `init`
that names no app as Apple does, so the `refused_identity_tests` fail without
the name). A throwaway test ran the app's `apple_session::open` with made-up
accounts seven times, through four servers. In five runs Apple looked the
account up after 1 to 10 identities (5 to 34 seconds), and the tenth sign-in got
-20209. In the other two all 20 were refused (65 and 75 seconds); there the app
goes on to a second server. With a real account siboot, which names its app in
the same two requests, signed in as far as the token the same day (its owner's
report). **Not verified:** this crate itself with a real account.

What was behind those -29004s: the identities were made without a serial number.
iLoader 2.4.7 (isideload `629759e2`, 1.0.1) and SideStore's users (#1862) send
`X-Apple-I-SRL-NO: C02000000000`. Measured 2026-12-28 with made-up accounts,
`init` only, through ani.iloader.app, ani2/ani3.stikstore.app and jkcoxson's two:

- Apple took 30 of 30 identities made with it (both provisioning requests), and
  4 of 105 made without.
- At `init` it changes nothing: 46 identities, 9 made with it and 37 without, got
  the same answer whether `cpd` had it or not. The URL bag doesn't need it.
- With it in `cpd` an empty address still gets -80002, so the account is looked at.

It isn't a real Mac's: the fourth character of a 12-character serial number is
always a letter.

- `PROVISIONING_SERIAL` goes into both provisioning requests, unless a serial
  number is set by hand (change 23).
- `AnisetteState::serial_number` keeps it with the identity, and `config_for`
  puts it into everything that identity sends from then on, as a serial number
  set by hand is. An identity stored without the key was made without, and
  nothing changes for it. Older versions of this crate ignore the key.
- `refuse_identity` counts the refused ones made with it, and after
  `SERIAL_TRIES` (2) the next are made without. An identity Apple won't provision
  with it is made without straight away and counts as one of the two. That's an
  error number, now checked for in both answers, or an HTTP error, which is how
  its edge blocks a client, but also what a passing fault looks like.

Since 2027-01-01 Apple answers every sign-in that sends the all-zero serial
number `C02000000000` with -20970, whatever the address, and upstream
`isideload` (`be83b0a`, iLoader 2.4.9) switched to `C02000010000`. Measured that
day with an empty address, which gets -80002 once Apple reads the request: it's
the number sent that's refused, and an identity made with the old one is taken
when it sends the new one. `PROVISIONING_SERIAL` is now `C02000010000`, `provision`
skips stored identities made with a retired `PROVISIONING_SERIAL` during a full
sign-in (leaving them on disk for saved tokens), and `refuse_identity` only
counts refusals of identities made with the current `PROVISIONING_SERIAL`.

Tests: `cargo test --lib` (87; new:
`a_full_sign_in_replaces_an_identity_made_with_a_retired_serial_number`, plus
`an_identity_signs_in_with_the_serial_number_it_was_made_with`,
`new_identities_are_made_without_a_serial_number_once_apple_refuses_two_with` and
`an_identity_apple_wont_set_up_with_a_serial_number_is_made_without`, against
stand-ins for an anisette server, its websocket included, and for Apple). A
throwaway test ran the app's `apple_session::open` with made-up accounts through
the five servers. Sixteen sign-ins on empty storage directories got to -20970 with
their first identity, in 4 to 8 seconds; before this change three of four gave up
with -29004 after 20 identities, in over 70. On those directories this one got
through with its first identity, and where the fourth had got one accepted, made
without, it signed in with that one, unchanged. **Not verified:** a real account.

**3. `src/auth/apple_account.rs`, `builder.rs`, `grandslam.rs` — let the user
choose how the 2FA code arrives.**

The pinned revision pushed a code to trusted devices and could only ask for
that code back; its SMS path hardcoded phone number id 1 and aborted on Apple's
412. This ports upstream's reworked flow (branch `apple-codesign-quick`, through
`c7e1bc4`). The login callback is upstream's async
`Fn(TwoFactorCallbackParams) -> Fut`. It receives the trusted numbers (from
`GET https://gsa.apple.com/auth`), the last error and what is pending, and
answers with `SubmitCode`, `SendSms(id)`, `SendToDevices`, `ResendCode` or
`Abort`. A 412 carrying the requested active challenge proceeds to verification,
-22979/-22981 keep the last code valid, and -21669 (wrong code) prompts again.
The GrandSlam client gained upstream's JSON `put_sms`/`post_sms`.

On top of the port, all local:

- `CallNumber(id)` / `PhoneCodeMode::Voice`: the same `/auth/verify/phone`
  requests with `"mode": "voice"`. SideStore offers calls, and a number whose
  `pushMode` is `voice` (a landline) can't take a text. **Never exercised against
  Apple** — only the text path has upstream users behind it.
- A refused phone request other than the throttling codes moves to
  `NeedsUnknown2FA` (pick another method) instead of failing the sign-in, so a
  refused call can fall back to a text.
- `secondaryAuth` still starts from id 1, but switches to the first real trusted
  number when 1 isn't one; a failed trusted-number lookup is logged, not fatal.
- A 412 whose live challenge is for another number than the one asked for
  (`SmsSendOutcome::OtherNumber`) no longer fails the sign-in. This covers id 1
  when the lookup failed, or another of the account's numbers. The request is
  sent once more for Apple's number, which lands on the code Apple already sent,
  as siboot does. If Apple doesn't list its own number, or names another one
  again, it's `NeedsUnknown2FA` with Apple's list. Upstream fixed the same
  failure in isideload #32 (`001673e`, 2026-12-03) by always asking the user to
  pick again. Only the classification is tested; the case has not been seen
  from Apple.
- The login loop allows 30 steps instead of 15, since every resend and change
  of method is one.
- Upstream's contract tests from `f560857` (removed there in `c7e1bc4`) are kept,
  with call and number-fallback cases. Run them from `rust-core/` with
  `cargo test -p isideload --lib auth::apple_account`.

`rust-core/src/account.rs` bridges this callback to Swift as JSON; the shapes
are documented on `SITwoFactorCb` in `rust-core/include/sideinstaller.h`.

**4. `src/sideload/application.rs` — tolerate a negative App ID quota.**

`register_app_ids` converted Apple's `availableQuantity` (an `i64`) with
`try_into()?` before comparing it. Apple can return a negative number, and then
signing died with `out of range integral type conversion attempted` at
`application.rs:192` — even when every App ID already existed and nothing needed
registering. Seen 2026-09-17 on a free account signing LiveContainer+SideStore.
A negative quota now logs a warning and skips the pre-check; if the IDs really
are exhausted, `add_app_id` fails with Apple's own error. Upstream `769e386`
(on `main`) does the same.

**5. `src/dev/` — register App IDs and app groups under a name Apple accepts.**

`add_app_id` and `add_app_group` sent the bundle's `CFBundleName` as is, and
Apple refuses anything but ASCII letters and digits with `Developer error 35: An
invalid value was provided for the parameter 'appIdName'`, so an imported IPA
named e.g. "YouTube Music+" couldn't be signed. `normalize_app_names` in
`dev/mod.rs` strips the rest, and falls back to "App" for a name with nothing
left. Same as upstream `3383885`, `a53be5c` and `37a1c64` (iLoader 2.3.4).
Tests: `cargo test -p isideload --lib dev::tests`.

**6. `src/auth/grandslam.rs` — retry a sign-in request GrandSlam answers 429.**

`plist_request` takes a `retry_429` flag, set for the three sign-in requests in
`apple_account.rs` and not for anisette provisioning. With it, a 429 is retried
after 2 s and again after 5 s; a 429 after that fails with reqwest's status
error as before, which the app matches ("apple.com" and "429 Too Many Requests")
to stop sign-in and explain. Upstream `a00c3a7` (iLoader 2.3.4) has the same
signature shape but retries 10 times without waiting, and replaces the final
error with one that names neither, so a rebase that takes upstream's version
needs the app's match updated too. `tokio`'s `time` feature is enabled for the
wait. Tests (shorter waits under `cfg(test)`, against a local server):
`cargo test -p isideload --lib auth::grandslam`.

**7. `src/sideload/sign.rs`, `cert_identity.rs`, `Cargo.toml` — sign with
apple-codesign-quick.**

Dadoum's [apple-codesign-quick](https://crates.io/crates/apple-codesign-quick)
0.1.0 replaces `isideload-apple-codesign` 0.29, as upstream did in `cc9fa9c`,
`5dd88f1` and `5992f00` (iLoader 2.3.0–2.3.4). It hashes files and signs nested
bundles in parallel, and its dependency tree is far smaller: with it the iOS
static library went from 79.1 MB to 69.0 MB and the app binary from 30.0 MB to
25.0 MB. On an M-series Mac, signing SideStore nightly took 0.024 s instead of
0.151 s, LiveContainer+SideStore 0.045 s instead of 0.39 s, and still 4–6× less
with only two threads.

Ported from upstream: `CertificateIdentity` keeps an `x509_cert::Certificate`
and no `InMemoryPrivateKey`, and `profile_to_certificate_chain` builds the CMS
chain from the profile's certificates plus the bundled WWDR G3 and Apple root
(`src/assets/AppleWWDRCAG3.cer`; the root is `src/auth/apple_root.der`).
`rsa` goes back to 0.9 and `rand` to 0.8, which apple-codesign-quick's
`RustCryptoCmsSigner` needs; stored keys are PKCS#8 either way. Not taken:
upstream's async/progress `sign`, its per-extension profiles (see change 1), and
the wasm and callback changes around them.

Local, on top: `sign` deletes every bundle's `_CodeSignature` folder first.
apple-codesign-quick replaces `CodeResources` but seals anything else in there,
so an IPA carrying a stray `_CodeSignature/ResourceRules` (seen in a re-signed
game) failed `codesign --verify` with "a sealed resource is missing or invalid";
`_CodeSignature` is never a sealed resource, and the old signer skipped it.

Checked on the Mac (2026-10-05) by signing SideStore nightly,
LiveContainer+SideStore and three other IPAs with a test CA and a CMS-wrapped
profile, old signer against new: `codesign --verify --deep --strict` passes for
every new output; identifiers, sealed file counts and profile placement match;
entitlements are now readable where macOS called the old blob invalid; both XML
and DER entitlements are present; code directories carry SHA-1 and SHA-256
where the old ones had SHA-256 only. Not covered: symlinks in a bundle, which
apple-codesign-quick's file walk skips and so leaves unsealed (none of the test
IPAs has one).

**8. `src/dev/certificates.rs`, `developer_session.rs` — revoke "Apple
Development" certificates.**

`ios/listAllDevelopmentCerts` returns the team's cross-platform "Apple
Development" certificates (the kind Xcode makes) next to the "iOS Development"
ones, and `list_ios_certs` keeps them, but `ios/revokeDevelopmentCert` refuses
them by serial:

```
Developer error 7252: There is no 'ios' certificate with serial number
'364D766243450DE16ED0CBBBF07FD9F2' on this team.
```

So the Certificates screen couldn't revoke one, and neither could
`MaxCertsBehavior::Revoke`/`Prompt` if it picked one. iLoader 2.3.5 has the same
bug (it calls the same endpoint). On 7252, `revoke_development_cert` now looks
the serial up in `listAllDevelopmentCerts` and deletes that certificate by
`certificateId` with `DELETE services/v1/certificates/<id>`, the request AltSign
uses for every revoke (`sendServicesRequest`: a POST with
`X-HTTP-Method-Override`, `application/vnd.api+json`, and
`{"urlEncodedQueryParams": "teamId=…"}` as the body). A serial that isn't listed
keeps Apple's 7252. The request's shape and its JSON:API error parsing are
tested against a local server: `cargo test -p isideload --lib
services_request_tests`.

**9. `src/sideload/application.rs`, `bundle.rs`, `sideloader.rs` — what
isideload 0.4.1–0.4.3 adds to the bundle (iLoader 2.3.6).**

- `ALTAppGroups` now goes into every app extension's Info.plist too, not just
  the app's (upstream `c23db68`). Extensions read it from their own bundle, and
  the widget in AltStore and in SideStore releases up to 0.7.0-alpha opens the
  shared database through it (`PersistentContainer.defaultDirectoryURL`). Without
  it the widget opened an empty database in its own container. SideStore
  nightlies read the group from the entitlements instead.
- AltStore gets `ALTDeviceID`: the UDID `sign_app` registers. AltStore registers
  that UDID with the team when it signs in and signs apps for it, and the IPA
  carries whichever UDID it was built with. Upstream `dd44258` writes
  `ALTDeviceId`, which AltStore doesn't read (`Bundle.Info.deviceID` is
  `"ALTDeviceID"`).
- `set_bundle_identifier` also lists each `BGTaskSchedulerPermittedIdentifiers`
  entry under the new bundle identifier (upstream `340cfea`, iLoader issue
  #649). iOS accepts a `BGContinuedProcessingTask` only if its identifier starts
  with the app's bundle identifier, so apps build it from
  `Bundle.main.bundleIdentifier`, and that identifier then wasn't permitted.
  Upstream replaces the old bundle identifier wherever it occurs in an entry and
  drops the original. Here, only an entry equal to the old bundle identifier or
  starting with it and a dot is rebased, and the original stays, so an app that
  registers a hard-coded identifier keeps its background tasks. The rebased
  entries go in front of the originals: Madeira takes the first entry ending in
  `.download.*` (and `.pairing.*`) and builds its task identifier from that, so
  with the originals first it asked iOS for one under its old bundle identifier
  and lost its background downloads. Tests:
  `cargo test -p isideload --lib sideload::`.
- AltStore gets the device's pairing file as `ALTPairingFile.dat` (upstream
  `4f7fb39`), so setting up a Remote AltServer in AltStore Classic 2.3 skips the
  "Pair with a PC" step. The format is AltServer's
  (`ALTDeviceManager.encryptedPairingData` on AltStore's `classic` branch):
  AES-256-GCM under SHA-256 of the certificate's machine identifier, written as
  CryptoKit's `SealedBox.combined` (12-byte nonce, ciphertext, 16-byte tag).
  AltStore opens it in `AppManager.bundledPairingFile()` once signed in, with
  the machine identifier Apple lists for the certificate in `ALTCertificateID`
  (`cert.machine_id` here, the same password the bundled p12 uses), and copies
  it to its Keychain when Remote AltServer is set up. If it can't open the file
  (say, AltStore kept a different certificate from an earlier install), it
  pairs on its own as before.

  Unlike upstream, which bundles iLoader's merged lockdown and RPPairing file as
  is, only an RPPairing record goes in, re-serialized by idevice's
  `RpPairingFile` as AltServer's `rp_pairing_file_to_bytes` writes it
  (`altstore_pairing_file` in `rust-core/src/account.rs`). AltStore's
  `OnDeviceClient` only connects with an RPPairing record (it refuses a file
  without `private_key`), and AltStore keeps a bundled file without checking it,
  so a lockdown-only file would make Remote AltServer look set up while every
  install fails. With no RPPairing record, nothing is bundled. The file never
  leaves the iPhone: AltStore only uses it for its own tunnel over LocalDevVPN.

  Tests: `cargo test -p isideload --lib sideload::` opens a file CryptoKit
  sealed and checks the layout; `cargo test --lib altstore_pairing_file` (from
  `rust-core/`) covers what gets bundled. Checked once on the Mac the other way
  round, too: AltStore's `bundledPairingFile()` code, run as a Swift script,
  opened a file sealed here and got the record back unchanged.

Not needed: upstream `0bee45d` (isideload 0.4.4, after iLoader 2.3.6). It
gives LiveContainer's `LiveProcess.appex` the keychain groups, which every
`.appex` here already gets with the main entitlements (change 1).

**10. `src/sideload/sideloader.rs`, `src/dev/developer_session.rs` — for an app
that renews its own profile (Madeira).**

`sign_app` takes `app_group`: false skips `ensure_app_group`, the group feature
and the assignment. Madeira registers its App ID again when the weekly one runs
out, and a new App ID has no group, so a profile for it would grant less than a
signature made with one. `DeveloperSession::token()` and `adsid()` expose what
the session is signed in with, for `si_signing_account` to hand to Madeira.
Local; upstream has neither. Not testable without an Apple ID.

**11. `src/sideload/cert_identity.rs` — use the certificate that has the key,
whatever its machine name.**

`find_matching` took only a certificate whose machine name was the
`Sideloader`'s (`SideInstaller`) and whose public key matched the stored key.
SideInstaller can now put SideStore's key in that file (`si_cert_import` in
`rust-core/src/certs.rs`), and SideStore names its certificates `SideStore -
<account>'s <device>`, so the match would miss and `retrieve` would ask Apple
for a new certificate, which a free account refuses with 7460. The key alone
decides now: two certificates only share a public key when they were requested
with the same key. `find_matching` is public, so the import checks a key the
same way signing will, and `retrieve_existing` no longer takes a machine name.
Local; upstream still matches on both. Not testable without an Apple ID.

**12. `src/sideload/application.rs`, `sideloader.rs` — register no App IDs for
app extensions (isideload 0.5.0, iLoader 2.4.0).**

`register_app_ids` registered an App ID for the app and for each `.appex` in its
`PlugIns`, and `sign_app` then gave every one of them the app group (feature,
then assignment) and, when asked, the increased memory limit. Only the main
App ID's profile is ever downloaded, though: change 1 signs every extension
with it and with the main entitlements. So each extension cost one of a free
Apple ID's 10 App IDs a week for nothing, plus its registration and group
feature requests the first time and an app group assignment on every install.
SideStore and its `AltWidgetExtension` took 2 instead of 1.

Now only the main bundle gets an App ID, which is what upstream's new
`ExtensionsBehavior::ReuseMain` does (`fc7a81a`), and iLoader 2.4.0 picks it for
every app (`9f5bddb`, "Use main profile"). Upstream keeps `RegisterAll` as the
builder's default, with per-extension profiles; the `ExtensionsBehaviorSelection`
option and its callback type parameter aren't ported, since there is nothing
else to choose here. `si_appid_quota` (`rust-core/src/account.rs`) counts the
main App ID alone to match. App IDs registered for extensions before stay on the
team until they expire.

That's still the usual. Since change 24 an extension can have an App ID and a
profile of its own where the caller asks for it.

**13. `src/sideload/sideloader.rs` — Increased Memory Limit for every app but
the app stores that refresh themselves (iLoader 2.4.1).**

iLoader 2.4.1 (`d319ce7`, 2026-10-28) passes `true` for `install_app`'s
`increased_memory_limit`, so every App ID it signs for gets that capability
("no need for GetMoreRam"). Here the bool is a `MemoryLimit`: `Off`,
`Required` (signing fails if Apple refuses; Madeira) and `Preferred`, which the
Install tab and the Apps tab's refresh use (`si_sign_ipa`'s 2). `Preferred`
leaves out SideStore, LiveContainer+SideStore, AltStore and StikStore, and when
Apple refuses, it logs that and signs without the capability. Since `sign` uses
the profile's entitlements, the capability puts
`com.apple.developer.kernel.increased-memory-limit` into the signature.

Why the app stores are left out: they refresh themselves. Once Apple expires a
free team's App ID (7 days after it was registered), SideStore registers a new
one and refreshes by installing that App ID's profiles, without signing itself
again (`RefreshAppOperation`). On a free team that new App ID never gets the
capability: SideSign's `Feature.freeFeatures` is App Groups and Inter-App Audio
only, and SideSign sends no `bundleIdCapabilities` request (SideStore issue
#1616, open; the fix, SideSign PR #4, unmerged on 2026-10-28, and SideStore's
`develop` pins SideSign `752d1ef`). A SideStore signed with the entitlement, or
a LiveContainer it lives in, would then only get profiles that grant less than
its signature claims, which is what change 10 avoids for Madeira's app group.
How iOS treats that wasn't tried here. AltStore enables the capability again
for an app whose entitlements have it (AltSign `b2c8861`, 2025-03), and
StikStore wasn't checked; none of the four needs the memory.

Apps SideInstaller refreshes are signed again every time, so a new App ID gets
the capability again then. The cost is one more request per App ID per sign:
upstream's `add_increased_memory_limit`, the request GetMoreRam and AltSign
send, which Madeira's signing already used. A free Apple ID's run reported in
SideInstaller PR #79 (iOS 27.0.1, 2026-10-15) got both the app group and the
capability on one App ID, so the request doesn't drop the group. Tests:
`cargo test -p isideload --lib sideloader`. Not tested: a sign with an Apple
ID.

**14. `src/sideload/bundle.rs`, `sign.rs` — app extensions in `Extensions/`
too (SideInstaller issue #110).**

`Bundle::new` looked for app extensions in `PlugIns/` only. Apps keep their
ExtensionKit extensions (`EXAppExtensionAttributes` in the Info.plist) in
`Extensions/`, and an extension there was left out of everything that works
from that list: `update_bundle_id` kept its bundle ID, `sign` gave it neither
the main profile nor the entitlements, and `clear_old_signatures` skipped its
old signature. iOS refuses such an app before it looks at any signature:

```
Failed to set app extension placeholders for com.zarz.mornye.TEAMID1234
Attempted to set app extension placeholder promise with bundle ID
com.zarz.mornye.LinkNowPlaying that does not match required prefix of
com.zarz.mornye.TEAMID1234. for parent
```

That was Mornye's Now Playing remote-media extension (iOS 27). iLoader issue
#394 has the same error for Instagram's `lockscreencamera` extension, where
nab138 named this cause on 2026-08-01; upstream still looks in `PlugIns/` only
(`326e562`, 2026-10-28). `Bundle::new` now also takes the `.appex` folders in
`Extensions/`, after those in `PlugIns/`, so they are rebased
(`com.zarz.mornye.TEAMID1234.LinkNowPlaying`), get the main profile and
entitlements, and get `ALTAppGroups` for the AltStore family, as `PlugIns/`
ones do. Only `.appex` folders count there, so a resource bundle in
`Extensions/` can't make `update_bundle_id` refuse the app for a bundle ID
outside the app's. apple-codesign-quick 0.1.0 had the same blind spot, signing
nested bundles in `Frameworks/` and `PlugIns/` only, so it is vendored with the
same rule (`vendor/apple-codesign-quick/README.md`); with the fix here alone,
the extension would have been rebased but its executable left unsigned.

Tests: `cargo test -p isideload --lib sideload::`
(`finds_app_extensions_in_plugins_and_extensions`,
`rebases_extensions_in_plugins_and_extensions` and
`every_app_extension_is_provisioned`, on that app's layout) and
`cargo test -p apple-codesign-quick --lib`
(`signs_app_extensions_in_extensions`, which fails against 0.1.0).

**15. `Cargo.toml`, `src/lib.rs`, `src/util/mod.rs`, `src/sideload/sideloader.rs`
— build without idevice when `install` is off.**

The `install` feature is meant to be what pulls in `idevice`
(`install = ["dep:idevice"]`), but three uses sat outside it:
`use idevice::IdeviceError` and the `SideloadError::IdeviceError` variant in
`lib.rs`, the `util::device` module (lockdown-based `IdeviceInfo`), and the
`IdeviceInfo` / `IdeviceProvider` imports in `sideloader.rs`. All of them only
serve `install_app`, so they are now behind `#[cfg(feature = "install")]`, as
`sideload::install` already was. `delete_app_after_install` is only read by
`install_app` and gets an `allow(dead_code)` when it is off.

Turning `install` off also showed that `serde`'s `derive` feature had only been
reaching isideload through idevice, so `Cargo.toml` now asks for it.

SideInstaller only calls `sign_app` and installs through idevice-ffi, so
`rust-core/Cargo.toml` now leaves `install` off. Before, it had to turn it on,
which compiled a second `idevice` (0.1.65 from crates.io) next to the patched
git one for code that was never called. Checked with
`cargo check --no-default-features --features fs-storage` and with
`--features install,fs-storage` on this crate, and with
`cargo tree -i idevice` on `rust-core` (one copy left). Upstream `main`
(`326e562`) still has the same three ungated uses.

Checked on the Mac (2026-11-01) with an IPA of that layout (arm64 binaries from
the iOS 27.2 SDK), a self-signed test certificate and a CMS-signed profile, run
through `Application::new`, `update_bundle_id` and `sign` as `sign_app` calls
them. `LinkNowPlaying.appex` came out as
`com.zarz.mornye.TEAMID1234.LinkNowPlaying`, signed under that identifier with
the main entitlements and a copy of the profile, the same as the widget in
`PlugIns/`. `codesign --verify --strict` passes for it, and
`codesign --verify --deep --strict` for the app, whose `CodeResources` seals
the extension's signed files. The same IPA through the code before this change
kept `com.zarz.mornye.LinkNowPlaying`, got no profile and gave "code object is
not signed at all", while `codesign --verify --deep --strict` still passed for
the app, which had sealed the extension's files as its own. **Not verified:**
an install on an iPhone, and whether iOS runs an ExtensionKit extension signed
with the main app's profile and entitlements, the arrangement `PlugIns/`
extensions get (changes 1 and 12).

**16. `src/sideload/application.rs` — leave out the Apple Watch app and
AppleDouble files.**

`Bundle::new` collects `Frameworks/`, `PlugIns/` and `Extensions/`, never
`Watch/`, so an app carrying an Apple Watch app kept it as it came, signed by
someone else, and the install failed; on Discord (2026-12-01) the way round was
to unzip the IPA and delete `Watch/` by hand. `Application::new` now deletes
`Watch/` from the copy it extracts from an IPA, and every
AppleDouble file (`._name`, starting `00 05 16 07`) that macOS added when it
zipped the IPA: Nightflix's newest IPA has one beside its app, the only change
from the version that installs. A `._` file that isn't AppleDouble stays, and
an app given as a folder is left as it is. Tested by
`leaves_out_the_watch_app_and_apple_double_files`. Upstream `main` (`a0742ec`,
2026-12-03) still keeps `Watch/`.

Since change 24, `Application::open` can leave it in, to be signed for a Watch.

**17. `src/sideload/application.rs` — extract an IPA without setuid, setgid or
read-only modes.**

`Application::new` extracted an IPA with `ZipArchive::extract`, which sets each
file's whole mode from the archive, setuid, setgid and sticky bits included.
iOS refuses those in an app's container: the likeliest cause of "Failed to
extract application archive … i/o error: Operation not permitted (os error 1)"
at "Sign the app" (SideInstaller#119, an imported IPA on an iPad, iOS 27.2),
since the extraction writes only into SideInstaller's own temporary folder and
setting a mode is the step there iOS can refuse. The IPA wasn't attached, so
that is unconfirmed. `extract_archive` now does the extraction: it keeps
only the read, write and execute bits of a file's mode and always lets its owner
read and write it, since signing rewrites files and a read-only one (what a
Windows zip's read-only attribute becomes) would stop it. Directories and links
come out as zip makes them. As zip refuses it, a path that would leave the
folder, by `..` or through a link extracted before it, is refused, now before
anything outside is created. Tested by
`extracts_without_setuid_setgid_or_read_only_modes` and
`refuses_to_write_through_a_link_out_of_the_app`; on the Mac those bits can be
set, so the first checks the modes that come out, not iOS's refusal. Upstream
`main` (`9816691`, 2026-12-05) still calls `extract`.

**18. `src/sideload/sideloader.rs`, `sign.rs` — sign with extra entitlements
from the caller.**

`Sideloader::sign_app` takes one more argument, `extra_entitlements:
Option<&plist::Dictionary>`, passed on to `sign::sign`. SideInstaller's
Customize sheet fills it from an entitlements file the person picked, as
Feather does with zsign's `-e`. `install_app` passes `None`.

`sign::merge_extra_entitlements` lays the extra dictionary over the profile's
entitlements, key by key, for the app and every extension alike. Two keys
always stay the profile's: `application-identifier` and
`com.apple.developer.team-identifier`, since iOS refuses an app whose App ID
doesn't match its profile. In the values that are taken, `$(AppIdentifierPrefix)`
and `$(TeamIdentifierPrefix)` (an Xcode `.entitlements` file) become the
signing team's ID and a dot, and a leading 10-character team ID followed by a
dot (an entitlements dump from another team's build, such as
`ABCDE12345.com.example.shared` in `keychain-access-groups`) moves to the
signing team, inside arrays and dictionaries too. What it changed is logged.

An entitlement the profile doesn't grant still goes in: the person asked for
it, and installd's refusal names it. Checked with
`cargo test --no-default-features --features fs-storage --lib sign::`
(`extra_entitlements_merge_over_the_profile`). **Not verified:** a signed
install on an iPhone.

**19. `src/sideload/sideloader.rs`, `application.rs`, `src/auth/grandslam.rs` —
send `sign_app`'s requests to Apple concurrently, and trim sign-in.**

(Written as change 4 on 2026-09-16 in `5f82071`; two days later `aea0018` gave
the number 4 to the negative-quota fix and this entry was lost, while the code
stayed. Restored on 2026-11-09 as change 16; renumbered 19 when it met `main`, which
had given 16 and 17 to other changes by then.)

`sign_app` ran every developer-portal request one after another on a single
`DeveloperSession`: the certificate lookup, `listAppIds` twice, the app group,
one feature check and one group assignment per App ID, then the profile. On an
iPhone 16 that was about 5.5 s of a SideStore install spent waiting on Apple.

It now takes a device `(name, UDID)` to register (`register_device`) and sends
what doesn't depend on anything else at once, each on a clone of the session
(anisette headers are fetched first, so the clones share them rather than each
asking the server):

1. device registration, the certificate lookup, and — once the archive is
   extracted on a blocking thread — the App IDs and the app group together, then
   every App ID's feature check and group assignment side by side;
2. the provisioning profile, which needs all of that, while the certificate is
   written into the bundle.

`register_app_ids` also skips its second `listAppIds` when nothing new was
registered, since the first listing is already current. `install_app` passes
its device through instead of registering it separately first.

Two additions serve `rust-core`'s sign-in, which cost another 1.5 s:
`Sideloader::set_team` takes a team the caller has already listed (so
`get_team` doesn't list them a second time), and `GrandSlam::without_url_bag`
builds a client that skips the URL-bag fetch, for reusing a saved developer
session (`apple_session::reuse_without_url_bag`) — portal requests use fixed
URLs and never read the bag. Measured on an iPhone 16 installing SideStore:
sign-in 3.0 s → 1.8 s, signing 6.3 s → 2.8 s. Local; upstream `main`
(`326e562`) still sends them one by one.

**20. `src/anisette/remote_v3/mod.rs`, `src/sideload/cert_identity.rs` — read
back the anisette state and an existing certificate.**

(From `4a4f3a1`, 2026-08-07, never listed here before 2026-11-09, then as 17.)

- `remote_v3::state` is `pub`, so a caller can read the stored `AnisetteState`
  (its keychain identifier and `adi.pb`) back out of storage.
- `CertificateIdentity::retrieve_existing` is `retrieve` without the fallback
  of asking Apple for a new certificate: `Ok(None)` when the portal holds none
  matching the stored key (since change 11, the key alone). Reading the
  identity must not be able to trigger the revoke-and-replace a new certificate
  means on a free account.

`rust-core/src/account.rs` uses both to hand the signed-in account to another
app (`account_config`). Local; upstream has neither.

**21. `src/sideload/application.rs`, `sideloader.rs` — unpack each IPA into a
folder of its own, and delete it unless the app is handed over.**

`Application::new` unpacked an IPA into `<temp>/<file name>_extracted`, deleting
what was there first. Two signings of files with the same name (a refresh while
Side by Side installs the same app, say) deleted each other's app halfway, and a
signing that failed left the whole unpacked app behind until iOS cleared the
temporary folder. It now unpacks into `<temp>/<uuid>_extracted`, and
`Application` deletes that folder when it's dropped. `into_bundle_dir` takes the
app out and leaves the folder, which is then the caller's to delete: `sign_app`
returns the signed app that way, and so does `rust-core/src/ipa.rs`'s
`si_extract_ipa`. An app given as a folder is never deleted. The folder's place
and its `_extracted` ending are what `Engine.unpackFolder(of:)` in the app
recognizes its own by. Tested by `unpacks_each_ipa_into_a_folder_of_its_own` and
`a_failed_unpacking_leaves_nothing_behind`. The problem was found by
[@wozofa-ship-it](https://github.com/wozofa-ship-it) (SideInstaller#174).

**22. `src/sideload/application.rs`: leave out an IPA's links that could lead
out of the folder it's unpacked into.**

`extract_archive` (change 17) checked where a link itself lands and then made it
with whatever target the archive gave, as zip's `extract` does. Signing writes
by name into the app, following links: `Info.plist` for the app, its extensions
and its frameworks, `embedded.mobileprovision` (apple-codesign-quick's
`bundle.rs`), `ALTCertificate.p12` for a store app. The app is unpacked at
`<container>/tmp/<uuid>_extracted/Payload/X.app`, so an IPA carrying
`embedded.mobileprovision` as a link to `../../../../Library/…` had the profile
written over a file of SideInstaller's own (the pairing file, a preference
file), without having to know the container's name. SideInstaller's upload reads
files through links too, so a link under any name had its target's content sent
to the device as a file of the app.

A link is now made only when `link_stays_inside` says it can't lead out: its
target is relative, every `..` in it comes before the first name, and there are
no more of them than the folder the link is really in is deep below the
extraction folder (really: the entry's own path may go through an earlier link).
That is the form of the links bundles carry (`Versions/Current -> A`,
`X -> Versions/Current/X`, `../Shared`). A target with a `..` after a name
(`a/../../x`) is left out even when it reads as staying inside, because the
`..` is followed from wherever `a` leads once `a` is a link, and following it
at extraction time doesn't settle it either: later entries and signing (which
makes `_CodeSignature` folders) still add to the app. A link with an empty
target, which can't be made, is left out as well. Any other link is left out
with a warning in the log and the rest of the app is extracted. Left out, not
refused: such a link could never have worked once installed, and before this it
reached the device only if its target happened to exist on this iPhone, so an
IPA with a stray one installs as it did. Change 17's refusal of an entry that
goes through a link out of the folder stays as it was, now with no link left
for it to find: `refuses_to_write_through_a_link_out_of_the_app` puts one in
the folder itself to reach it. Tested by
`leaves_out_a_link_with_an_absolute_target`,
`leaves_out_a_relative_link_that_escapes` and
`keeps_relative_links_that_stay_inside`. Upstream `main` (`aa13fec`, 2026-12-14)
calls zip's `extract`, which makes links with any target.

**23. `src/anisette/client_config.rs` (new), `anisette/mod.rs`,
`anisette/remote_v3/mod.rs`, `src/auth/grandslam.rs`, `apple_account.rs`,
`src/dev/developer_session.rs` — report the device the user set by hand.**

SideStore's anisette client config, which siboot has too: client info, user
agent, device ID, local user ID, serial number, routing info, locale, time zone
and Xcode version. `ClientConfig` has SideStore's names for them, and
`RemoteV3AnisetteProvider::set_client_config` puts the ones that aren't empty in
place of this crate's own values, in the sign-in, in provisioning and in the
developer services requests.

An identity signs in only as the device it was provisioned as (-22410
otherwise), so `Slots::fits` compares the whole of what makes another device:
the client info, and the lines `ClientConfig::device` adds after it for the
device ID, the local user ID and the serial number. One made with something set
by hand fits only that very device, and an identity made without fits none of
those. `advertised_client_info` (public) asks a server for what it names itself.

Not in the fork's branch yet: this folder has it alone, so `vendor-forks.sh
check isideload` reports these files until it's committed there as `isideload
change 23`. Tests: `cargo test -p isideload --lib anisette::`. Tried against
Apple with a serial number only, and made-up accounts (2026-12-28, change 2).

**24. `src/sideload/sign_as.rs`, `signed_entitlements.rs` (new), `application.rs`,
`bundle.rs`, `sideloader.rs`, `sign.rs`, `src/dev/app_groups.rs`, `app_ids.rs`,
`device_type.rs`, `devices.rs` — sign an app as something other than the usual.**

The usual is one App ID, `<bundle ID>.<team>`, whose profile the extensions
share, in one app group, for an iPhone. `sign_app` takes a `SignAs` for what
differs, whose default changes nothing, and returns a `SignedApp` that says what
the app was signed as, so that a refresh can repeat it:

- `app_id`: another App ID the team has, of an app that's no longer on the
  device. A free Apple ID gets 10 a week and can't give one back.
- `extension_ids`: an App ID and a profile for each extension, for the few apps
  whose extensions iOS refuses under the app's profile. `sign` takes one profile
  per `Signer`; any extension without one gets the app's, as before.
- `known_ids`: what its parts are called where it's installed.
- `app_groups`: in place of its own (LiveContainer's copies share the first
  one's).
- `watches`: the UDIDs of the Apple Watches its Watch app is signed for.
  Without any it's left out (change 16). The Watch app and its extension each
  need an App ID and a watchOS profile, and names under the app's.
- `tv`: a profile of tvOS's, for an Apple TV.

When Apple lets the team register fewer App IDs than the app needs, extensions
take ones the team has under the app's that nothing here uses (`fit_app_ids`).

An app that came with app groups of its own keeps them all, each with the team
after its name as AltStore writes them (`Application::app_groups`, from the
old signature's entitlements). They used to be replaced by the one group, so an
app that shares data through more than one, or looks for its own, lost it.
Apple gets all of them in one `assignApplicationGroupToAppId`, since each such
request replaces the ones before it. `ALTAppGroups` lists them.

`Application::special_app` also knows LiveContainer's extra copies by their URL
schemes (`livecontainer`), under any bundle ID.

`DeveloperDeviceType::add_platform`: an Apple TV's and an Apple Watch's requests
go to the `ios/` service with `DTDK_Platform` in them, as AltSign and BariStore
send them, instead of to `tvos/` and `watchos/`.

After BariStore (MIT, https://github.com/Barismd/BariStore), whose Python does
all of this, and for the Watch after WatchBridge (MIT, AdminZachary), which it
follows. Tests: `cargo test -p isideload --lib sideload::`; an app with a Watch
app signed here passes `codesign --verify --strict` on a Mac (2026-12-30). No
Watch, Apple TV or real Apple ID has seen it. Not in the fork's branch yet.

**25. `src/proxy.rs` (new), `lib.rs`, `src/auth/grandslam.rs`,
`src/anisette/remote_v3/mod.rs`, `Cargo.toml` — go through a proxy.**

`proxy::set` names an HTTP or SOCKS5 proxy for the whole process, and every
client and websocket made from then on goes through it: GrandSlam, the developer
services, and the anisette server with its provisioning websocket, which
reqwest's clients don't cover, so `proxy::websocket` dials the proxy itself. The
proxy resolves the names. A client made before keeps its way. `proxy::answers`
tries a proxy before it's set and says what's wrong with it. reqwest gets its
`socks` feature. Tested against stand-in HTTP and SOCKS5 proxies (`cargo test -p
isideload --lib proxy::`); no real one. Not in the fork's branch yet.

**26. `src/sideload/cert_identity.rs` — pass over a certificate iOS would refuse.**

`find_matching` took the first certificate with this iPhone's key, whatever
became of it. One that has run out, or that Apple lists as revoked, signs an app
that installd then refuses with 0xe8008018 ("The identity used to sign the
executable is no longer valid"). Those are passed over now, and of several that
are good the one that lasts longest is taken, with its serial number and last day
in the log. Any other status counts as good, since leaving out a certificate that
works would have the user revoke it. Tests: `cargo test -p isideload --lib
cert_identity`. Not in the fork's branch yet.

## Moving to a newer upstream

Rebase the fork branch onto the new revision (NOTES.md, "Vendored crates"),
after committing changes 16–18, 21–26, change 2's part on -29004 and change 3's
other-number fix to it (they're in this folder only for now, so `scripts/vendor-forks.sh check` reports them),
and drop or shrink each commit whose change upstream now has. What to watch
for, change by change:

Upstream's `sign_app` and `install_app` take `increased_memory_limit: bool`, and
iLoader 2.4.1 passes `true` for every app. A rebase has to keep change 13's
`MemoryLimit`, or SideStore gets the capability too.

Upstream fixed change 1 its own way in `baca89d` (per-extension profiles). Since
isideload 0.5.0 (`fc7a81a`) it can also do what change 1 and change 12 do:
`.extensions_behavior(ExtensionsBehaviorSelection::Fixed(ExtensionsBehavior::ReuseMain))`
on the builder gives each extension the main profile and entitlements and
registers no App ID for it. Its default is still `RegisterAll`, so a rebase
that drops changes 1 and 12 has to set `ReuseMain`, as iLoader 2.4.0 does, or SideStore goes back to costing
2 App IDs.

Change 7 is upstream on `main` from `5992f00` (isideload 0.4.0), without the
`_CodeSignature` cleanup.

Upstream still looks for app extensions in `PlugIns/` only (`326e562`), so a
rebase has to keep change 14, and the vendored apple-codesign-quick with it,
or apps with an extension in `Extensions/` fail to install again. An upstream
pull request does the `bundle.rs` half of it: nab138/isideload#28 by
LosFarmosCTL ("Load app extensions from both supported directories", open since
2026-10-20). Its apple-codesign-quick counterpart, Dadoum/apple-crates#6, was
closed because Dadoum fixed it in the Tangled repository instead; crates.io
still has only 0.1.0 (checked 2026-11-09).

A rebase has to keep changes 16, 17 and 18, which upstream doesn't have, or
apps with an Apple Watch app, and IPAs whose files carry setuid or setgid, fail
to install again, and the Customize sheet's entitlements go unsigned.

A rebase has to keep change 15 too, unless upstream gates those uses itself,
or `rust-core/Cargo.toml` has to turn `install` back on. Upstream pull request
nab138/isideload#33 (opened 2026-11-09 from FrizzleM's fork) does that on top of
`326e562`, where `sideloader.rs` also imports `DevicesApi` only for
`install_app`, so that is gated too. On that base the check without `install`
needs `--features tokio-mt,fs-storage`.

Change 2 is upstream on the `apple-codesign-quick` branch at `f6a4d5d` (what
iLoader 2.3.3 pins) but was not on `main` (`b6d1113`) as of 2026-09-13. A
rebase onto `main` that drops change 2 would bring the 503 back.

Upstream has change 2's serial number from 1.0.1 on (`629759e2`), but in
`base_headers`, so in every GrandSlam request whatever the identity was made with,
with a new state key to leave the old identities behind. A rebase that takes that
over change 2's makes everyone sign in again, with a new code.

Changes 19, 20 and 21 are local; upstream `main` (`326e562`) has neither 19 nor
20, and `aa13fec` (2026-12-14) still unpacks into `<temp>/<file name>_extracted`.
A rebase that drops 21 leaves the app with nothing to delete, since it knows an
unpacked app by the folder 21 gives it.

A rebase has to keep changes 24 and 25, which upstream doesn't have, or the app
loses what `si_sign_ipa` and `si_proxy_set` offer (App ID reuse, extensions with
App IDs, own app groups, Apple Watch and Apple TV apps, the proxy).

Upstream's `README.md` is a symlink to the workspace root, which doesn't exist
here; this file replaces it, and the fork's first commit points `readme` in
`Cargo.toml` at it.
