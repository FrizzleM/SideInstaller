# SideInstaller — build notes

Raw, full-featured on-device sideloader. Combines StikPair's RPPairing, a
LocalDevVPN-loopback lockdown connection, and SideStore's install/refresh model
into one app. The UI is a deliberately raw test harness (buttons + log console);
everything below the UI is the real pipeline.

## How to build

```sh
./build-rust.sh        # cross-compiles rust-core -> SideInstallerFFI.xcframework
xcodegen generate      # regenerates SideInstaller.xcodeproj from project.yml
# then open SideInstaller.xcodeproj, or:
xcodebuild build -project SideInstaller.xcodeproj -scheme SideInstaller \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' \
  CODE_SIGNING_ALLOWED=NO
```

Toolchain used here: Xcode 27.0 beta (iOS 27.0 SDK), Rust 1.96 with targets
`aarch64-apple-ios` + `aarch64-apple-ios-sim`, xcodegen.

### Checks (what every pull request runs)

`.github/workflows/checks.yml` runs three jobs on each pull request and push to
main, each a script that runs the same on a Mac:

```sh
scripts/test-rust.sh            # rust-core's tests, then the vendored crates' (idevice, isideload, apple-codesign-quick)
(cd rust-core && cargo clippy --all-targets -- -D warnings)
scripts/check-ios.sh            # simulator build + SideInstallerTests (ios-tests/), in a clean clone or worktree
scripts/check_translations.py   # every L("…") string against each *Strings.swift table
```

- The vendored crates aren't workspace members (siboot, in
  [FrizzleM/siboot](https://github.com/FrizzleM/siboot), builds them from outside
  rust-core through a submodule of this repository), so `test-rust.sh` tests each from
  its own folder with the features the app's build gives it, rust-core's
  `[patch.crates-io]` entries and a copy of `rust-core/Cargo.lock`, put back
  after. idevice's `test_pairing_file_roundtrip` is skipped: it reads
  `/var/lib/lockdown/test.plist` from the machine running it.
- `check-ios.sh` builds only the Rust library's simulator slice
  (`DEVICE=0 ./build-rust.sh`) and runs the tests inside the app on the newest
  iPhone simulator. With `-quiet`, xcodebuild names a failing test only; the
  script prints each failure from the result bundle.
- The translation check fails on a duplicate key (Swift stops the app on the
  first lookup in that table), a translation whose `%@`/`%d` differ from its
  key, a key built with `\(…)`, and, given `--base`, a string untranslated now
  that wasn't at that commit. Gaps a language already had are listed, not
  failed: as of 2026-11-09, Turkish lacks 32 strings and Spanish, Italian and
  Vietnamese lack "Beta". Names read the same everywhere (Discord, Wi-Fi,
  LocalDevVPN…) are in its `SAME_IN_EVERY_LANGUAGE`; labels translated later
  with `L(value)` are found through `EXTRA_KEY_SOURCES`.

## Pins

| dependency | pin | features |
|---|---|---|
| idevice (jkcoxson) | rev `7bd551c16c6dd2e058740d85a2d9399a51a776e9` | `remote_pairing tunnel_tcp_stack rsd tcp xpc core_device_proxy installation_proxy installcoordination_proxy afc house_arrest misagent heartbeat mobile_image_mounter pair usbmuxd aws-lc` |
| idevice-ffi (vendored) | same rev, `vendor/idevice-ffi` | `full aws-lc` |
| isideload (nab138, vendored) | rev `e319d93`, `vendor/isideload` | `fs-storage` (no keyring, no `install`) |
| apple-codesign-quick (Dadoum, vendored) | 0.1.0 = `91fad87`, `vendor/apple-codesign-quick` | (isideload's signer, via `[patch.crates-io]`) |

idevice itself is vendored too (`vendor/idevice`, the same rev), through
`[patch."https://github.com/jkcoxson/idevice.git"]`. How the vendored copies are
kept: "Vendored crates" below.

The idevice rev matches StikPair's (RPPairing host) and StikDebug's
(`tunnel_create_rppairing` loopback connection), so both replicated mechanisms
track known-good implementations.

### Architecture decision: reuse idevice's own FFI for connection/install

Rather than re-implement idevice's threading-sensitive RSD tunnel + service
clients by hand (untestable here, high risk), `rust-core` depends on **both**:

- `idevice` (library) — for our forked RPPairing host (`pairing.rs`) and the
  logging spine.
- `idevice-ffi` (the crate StikDebug ships) — for the proven C-FFI
  (`tunnel_create_rppairing`, `installation_proxy_*`, `afc_*`, `lockdownd_*`,
  `rsd_*`, `rp_pairing_file_*`). `extern crate idevice_ffi as _;` re-exports its
  `#[no_mangle]` symbols into our single staticlib; cargo unifies the one
  `idevice` instance (no duplicate symbols — verified with `nm`).

idevice-ffi is **vendored** under `rust-core/vendor/idevice-ffi`. The first
change was `crate-type = ["rlib"]` (upstream is `staticlib+cdylib+rlib`; rustc
emits all in one pass and the standalone **cdylib** link fails on the iOS
*device* target); it has since gained `tunnel_create_rppairing_multihost` and a
few build fixes, all listed in `rust-core/vendor/idevice-ffi/README.md`.
Swift gets both headers via the module map and calls idevice's
FFI directly from `DeviceConnection.swift`, exactly as StikDebug does.

The generated `idevice.h` (8948 lines, cbindgen, plist.h appended) is copied to
`rust-core/include/idevice.h`.

## Vendored crates

`rust-core/vendor/` holds patched copies of four crates. Since 2026-11-09 each
is generated from a fork branch instead of being edited by hand:

| vendor folder | fork, branch `sideinstaller` | folder in the fork | upstream base |
|---|---|---|---|
| `idevice` | [FrizzleM/idevice](https://github.com/FrizzleM/idevice) | `idevice/` | jkcoxson/idevice `7bd551c` |
| `idevice-ffi` | same fork and branch | `ffi/` | same |
| `isideload` | [FrizzleM/isideload](https://github.com/FrizzleM/isideload) | `isideload/` | nab138/isideload `e319d93` |
| `apple-codesign-quick` | [FrizzleM/apple-crates](https://github.com/FrizzleM/apple-crates) | `apple-codesign-quick/` | Dadoum/apple-crates `91fad87` (crates.io 0.1.0) |

Each branch is the upstream base plus one commit per numbered change in that
folder's README (`isideload change 7: …`), plus a vendor-layout commit where the
copy needs one (isideload's `readme` path, apple-codesign-quick's
crates.io manifest). `rust-core/vendor/forks.txt` records the fork commit each
folder was made from. The build only reads `vendor/`, so it needs no fork and
nothing from GitHub: with `Cargo.lock` in place, `cargo tree --offline` resolves
with an empty `~/.cargo/git` (checked 2026-11-09). ish-bootstrap's path
dependency on `vendor/idevice` keeps working for the same reason.

The forks are cloned next to the main checkout, in `~/Desktop/SideInstaller-forks`
(or `$SIDEINSTALLER_FORKS`), with `origin` = the FrizzleM fork and `upstream` =
the original. `scripts/vendor-forks.sh` does the rest:

- `fetch`: clone missing forks, fetch `origin` and `upstream`.
- `status`: recorded commit, branch tip, and whether `vendor/` matches.
- `check [crate]`: fails, listing the files, if a folder differs from its
  recorded commit. Run it before committing anything under `vendor/`.
- `sync [crate]`: copy the branch tip into `vendor/`, touching only the files
  that differ, record the commit in `forks.txt`, and tag it
  `vendored/<hash>` in the fork so it stays reachable after a rebase.

Each vendor folder keeps a few files of its own, which `sync` never touches:
the README (the change list), and for idevice-ffi the `idevice.h` its build
writes and an unused old `Cargo.lock`. idevice-ffi also leaves out upstream's
C `examples/`.

**Changing a vendored crate.** Work in the fork, not in `vendor/`:

1. In `~/Desktop/SideInstaller-forks/<repo>`, on `sideinstaller`, commit the
   change. A fix to an existing change belongs in that change's commit:
   `git commit --fixup=<its hash>`, then
   `GIT_SEQUENCE_EDITOR=true git rebase -i --autosquash <base>`. A new change
   gets its own commit, `<crate> change N: …`, with the next free number.
2. `scripts/vendor-forks.sh sync <crate>`, build (`./build-rust.sh`), and run
   the crate's tests from `rust-core/` (`cargo test -p isideload --lib`).
3. Describe the change in the vendor README under the same number.
4. Commit `vendor/<crate>`, `forks.txt` and the README together. Push the fork
   branch (`git push --force-with-lease origin sideinstaller` after a rebase)
   and its tags (`git push origin --tags`).

Editing `vendor/` directly to try something is fine; before committing, move
the edit into the fork and `sync`, or `check` will fail.

**Moving to a newer upstream.** In the fork: `git fetch upstream`, then
`git rebase --onto <new rev> <old base> sideinstaller`. Drop each commit
upstream now has, and shrink the ones it partly has (each README's last section
lists what upstream had merged when it was last checked). Fix conflicts commit
by commit, and check every commit still builds. Then update the `base` column
in `forks.txt`, `sync`, and move the pins to the new revision: for idevice, the
`rev` in `rust-core/Cargo.toml` and in idevice-ffi change 2, which have to stay
equal. apple-codesign-quick's upstream moved to tangled.org
(`https://tangled.org/dadoum.zone/apple-crates`); its README says how to rebase
onto a release there.

`git log --oneline <base>..sideinstaller` in a fork lists its changes; this
replaces diffing `vendor/` against cargo's checkout of the pinned revision.

## Environment limits (important, honest)

The four make-or-break **runtime** steps cannot be tested in this build
environment — they need a physical iOS 17.4+ device with Developer Mode, the
LocalDevVPN app, and a real Apple ID. A simulator has none of that. So:

- Steps that are **device-independent** (FFI/log spine, IPA download, project
  build) are verified here.
- Steps that are **device-dependent** (RPPairing PIN, loopback connect,
  install, Apple ID sign-in) are written as real code but **unverified** until
  run on hardware. No fake success is stubbed anywhere.

## Progress (gate-by-gate)

### Step 1 — scaffold + logging spine ✅ (runtime-verified in simulator)

- `rust-core/` C-FFI crate: `si_log_init` installs a global `tracing`
  subscriber whose writer forwards every formatted line to a Swift callback;
  `si_ping` exercises `tracing::info!`.
- `build-rust.sh` + `project.yml` mirror StikPair; produce
  `SideInstallerFFI.xcframework` (ios-arm64 + ios-arm64-simulator).
- `ios-app/`: `Engine` (all logic, singleton so the C log callback can target
  it), raw `ContentView` (inputs / per-stage buttons / scrollable monospaced
  log console with Copy + Clear), `SideInstallerApp`.
- **Gate result:** built for the simulator and launched; the console shows Rust
  tracing output live, e.g.
  `[rust]  INFO sideinstaller_ffi: si_ping: Rust core alive (idevice @7bd551c linked)`.
  Transport/pairing-record types: N/A at this step.

### Step 2 — pairing + connection — code complete; device steps unverified

**Pairing (RPPairing host, make-or-break #1).** `pairing.rs` ports StikPair's
`run_host` (FFI `si_pairing_run_host`); `PairingController.swift` requests Local
Network, keeps the app alive with silent audio (works iOS 17.4+, vs StikPair's
iOS-26 `BGContinuedProcessingTask`), advertises over Bonjour via `NetService`,
runs the host off-thread, surfaces the PIN, and writes the pairing file to
`Application Support/rp_pairing_file.plist`. Reports every step into the log
console.

**Re-read against StikPair 1.1.0 (2026-08-24).** `pairing.rs` is still a faithful
port — same bind, same `RpPairingSocket::new_device`, same TXT records from
`PairableHostInfo::mdns_txt_records`, same callback shape — plus the milestone
logging and the zero-byte guard, which StikPair doesn't have. **StikPair has no
tunnel code at all**: it pairs, writes the file, and stops, so it has nothing to
say about the `createListener` failure below. Two other differences are
deliberate and stay as they are: silent audio instead of
`BGContinuedProcessingTask` (iOS 17.4+ vs 26+), and no Apple TV path, which needs
`RemotePairingClient` as a *client* and is out of scope here.

One real defect came out of the comparison, and it was in both apps. StikPair's
own comment — *"A production app should persist both the pairing file and
`host_info.alt_irk` so already-paired devices keep working"* — describes what
neither did:

- `PairableHostInfo::generate` mints a **random `alt_irk` every run**, and the
  `authTag` in the Bonjour TXT record is derived from it
  (`compute_auth_tag(alt_irk, identifier)`). A device that has paired before can
  therefore never recognise this host.
- `RpPairingFile::generate` mints a **fresh Ed25519 key pair every run**. The
  identifier doesn't move (it's `Uuid::new_v3(NAMESPACE_DNS, name)` — which is
  why `d8442cca-…` is constant in every log), but the keys do. That costs
  SideInstaller much more than it costs StikPair, because SideInstaller *writes
  its pairing file into other apps*: every re-pair silently invalidated the copy
  already placed in SideStore, Feather and StikDebug, while the file on disk
  still looked fine.

Both are now carried across pairings. `si_pairing_run_host` takes the
`host_alt_irk_hex` a previous run returned (`PairingController` keeps it in
`UserDefaults` under `rpPairingHostAltIRK`; it was already being returned and
thrown away, exactly as in StikPair), and `run()` loads the existing
`rp_pairing_file.plist` and reuses its key pair instead of generating one,
falling back to generation when there isn't a usable file. Safe because
`pair_setup` only ever *reads* `e_private_key`/`e_public_key`/`identifier` — to
sign M6 — and the one field it writes is `pairing_file.alt_irk`, the **device's**
IRK (responder.rs:402), which is cleared before a re-pair so a different iPhone
can't inherit the last one's. Re-presenting a stable key across a pair-setup is
what a real Mac does; the device replaces its record for the identifier and every
previously placed file keeps working.

`si_pairing_run_host` gained a parameter, so `rust-core/include/sideinstaller.h`
had to be hand-edited alongside it — there is no cbindgen for that header.

**LocalDevVPN's actual shape** (read from its source, `TunnelProv/PacketTunnelProvider.swift`).
`NEIPv4Settings(addresses: [ifaceIP])` puts the tunnel's own end on the `utun`, with
`includedRoutes` = the peer's route only and `excludedRoutes = [.default()]`. We connect
to the peer, which is on no interface — the provider swaps source and destination on every
packet it reads, so anything sent to the peer comes back to the tunnel's own address.

**Its 2026-08 rewrite changed the address model, and broke our tunnel detection.** Before
it, `TunnelDeviceIP` = **10.7.0.0** with a separate user-editable subnet mask (/24) and
`TunnelFakeIP` = **10.7.0.1**. After it, the mask field is gone — addresses are CIDR now,
validated by a new `TunnelProv/CIDRValidator.swift` — and the defaults are
`TunnelIfaceIP` = **10.7.1.1/32**, `TunnelPeerIP` = **10.7.0.1/32**. The keys were renamed
with no migration, so upgrading users silently land on those defaults. Two things follow:

- A **/32 on the `utun` can never contain the peer**, so "is `deviceIP` inside a tunnel
  interface's subnet" — which is all `NetworkStatus` used to ask — reads a perfectly
  healthy point-to-point tunnel as "no tunnel". This is not a LocalDevVPN bug; a /32
  interface plus a host route is the correct shape for a P2P tunnel. `NetworkStatus`
  therefore asks the **routing table** first (`tunnelCarriesRoute`, a UDP `connect` that
  sends nothing and only resolves a source address), and keeps the subnet test as a
  fallback so wider tunnels still answer. The user workaround going round the community —
  setting the tunnel IP to `10.7.0.2/30` so its mask reaches the peer — only widens the
  mask far enough to satisfy the old test, and is unnecessary once the route test lands.
- LocalDevVPN now **prints its addresses with the prefix attached** (`10.7.0.1/32`), so a
  Device IP copied out of it arrives here as a CIDR string. `Engine.deviceHost` strips the
  suffix. Untreated, that string failed `ipv4Value`, fell through to the broad
  tunnel-name check — which iOS's own always-up `utun` satisfies — and reported a tunnel
  that wasn't there, before failing much later in `inet_pton`.
- Its **main screen shows the wrong address to copy**: the status line is
  `connected_to_ip` filled with `TunnelIfaceIP`, i.e. “Connected to 10.7.1.1/32”, this
  iPhone's own end. Only its Settings label the peer (“Device IP 10.7.0.1/32”). Users
  copy the status line into our Device IP, and iOS answers an app's `connect` to any of
  the iPhone's own addresses with **EPERM** at once (`Socket(Os { code: 1, kind:
  PermissionDenied })`, as with `127.0.0.1` and the Wi-Fi address in
  [iOS 27: lockdownd won't pair on-device](#ios-27-lockdownd-wont-pair-on-device-over-any-route)).
  `Engine.deviceIPIsUsable` runs before every tunnel use (Install,
  `ensureNetwork`, `ensurePairingConnection`): when the tunnel carries 10.7.0.1 it switches
  Device IP back to it, otherwise it stops with the address to use.
  `DeviceConnection.connect` turns any remaining EPERM into a `TunnelError` (kind
  `RsdUnreachable`, so nothing re-pairs) with plain advice. Device-tested 2026-10-21
  (iPhone 16, iOS 27, LocalDevVPN up as `utun6` = 10.7.1.1/32): a raw `connect` to
  10.7.1.1:62078 or 127.0.0.1:62078 fails with EPERM in 0 ms, while 10.7.0.1:62078
  connects in 1 ms; with Device IP set to 10.7.1.1 the Pairing scan switched to 10.7.0.1
  and found its apps. The RPPairing route behaves differently on the own address:
  10.7.1.1:49152 accepts, then resets (ECONNRESET), which the Rust side classifies as
  `PairVerify` — “The device rejected this pairing file … pair again”, wrong advice that
  would also make an install re-pair. Another reason the check runs before any dial.

Two further consequences of the shape itself:

- The tunnel routes nothing off-device, so it needs **no Wi-Fi**. Only pairing does
  (Bonjour on the local network). `Engine.needsFreshPairing` is what gates the Wi-Fi
  requirement now. Wi-Fi counts when a Wi-Fi interface (`isLAN`)
  holds an IPv4 address, or `en0` a global or unique-local IPv6 one
  (`NetworkStatus.wifiIsJoined`, 2026-11-23; `links()` reads it the same way, so such a
  network isn't taken for mobile data only): a network that runs
  IPv6 alone (NAT64, as T-Mobile USA's DNS64 prefix `2607:7700:0:5b::/96` showed in a
  siboot log) gives no IPv4 address, and `en0` was only ever looked for among the IPv4
  interfaces. On such a network Settings can only dial this iPhone's pairing host over
  IPv6, so this iPhone's own host binds `::`, which takes IPv4 too. Side by Side's stays on
  `0.0.0.0`: their iPhone's address is kept from the connection, and Side by Side dials
  IPv4 only. Neither has run on an IPv6-only network.
- Its config sets `isOnDemandEnabled = true` with `NEEvaluateConnectionRule(matchDomains:
  [tunnelIfaceIP, tunnelPeerIP])`, and never disables it. Those are **DNS domain** matches and
  we connect by raw IP, so they can never fire for our traffic — iOS is left free to tear
  the tunnel down whenever it likes. That is the mechanism behind the 0.6.5 "adapter
  closed (NetworkUnreachable)" failures. **Never trust `DeviceConnection.isConnected` to
  mean the tunnel is alive** — it only says our handles are non-null. Re-establish before
  any device work; a pair-verify is cheap and needs no PIN.

Since 0.7.0 the pairing file and isideload's `FsStorage` root both live in
Application Support rather than Documents — `UIFileSharingEnabled` exposes the
whole of Documents in Files (so an IPA can be dropped in), and that's no place
for a pairing record or a signing certificate. `PrivateStore` in
`SideStoreDownloader.swift` owns both paths and migrates 0.6.x's copies across
on first use, falling back to the Documents location if the move can't complete.

**Connection (loopback lockdown, make-or-break #2).** `DeviceConnection.swift`
drives idevice's FFI on the StikDebug recipe:
`rp_pairing_file_read` → `tunnel_create_rppairing(deviceIP:49152, pairing)` →
`(AdapterHandle, RsdHandshakeHandle)`; device info via
`lockdownd_connect_rsd` + `lockdownd_get_value(nil)` → plist
(ProductVersion/ProductType/UDID/…); apps via `installation_proxy_connect_rsd`
+ `installation_proxy_get_apps`. Default device IP `10.7.0.1` (LocalDevVPN
default), configurable in the UI.

**Transport used:** RPPairing pair-verify over the LocalDevVPN Wi-Fi loopback →
TLS-PSK tunnel → in-process software TCP stack (`tunnel_tcp_stack`) → RSD
handshake → services over RSD. Pairing-record type for **our own connection**:
**RPPairing** (`rp_pairing_file.plist`), not a classic lockdown record. The file
handed to *other* apps carries both records — see the format section under
step 4.

**Verified here (simulator):** project builds for device + sim; app launches;
network scan works; the idevice FFI is callable and errors surface raw —
a connect attempt with no pairing file returned
`idevice FFI error code=1 sub=0: NotFound` and was handled gracefully (no crash).

**NOT verifiable here (needs a physical iOS 17.4+ device + LocalDevVPN):** the
actual RPPairing PIN approval, the loopback tunnel, real device info, and the
app list. These are real code, unverified until run on hardware.

#### Connect transport — `Socket(ENOENT)` was NOT usbmuxd

On-device `Connect` failed instantly with
`Socket(Os { code: 2, NotFound, "No such file or directory" })`. ENOENT on a
socket op *looks* like a usbmuxd Unix-socket attempt — but there is **no
usbmuxd anywhere** in the connect path (`grep` confirms; the transport is
`tunnel_create_rppairing`, pure TCP). The real cause, from idevice's own
source: `IdeviceError::Socket(#[from] io::Error)` maps **every** `io::Error` to
the `Socket` variant, and `RpPairingFile::read_from_file` is just
`tokio::fs::read(path)`. So the ENOENT is `rp_pairing_file_read` failing because
`rp_pairing_file.plist` **didn't exist** — pairing never completed.

Fixes applied (connect path + pairing gate only):
- `Connect` now refuses to run unless the pairing file exists and is non-empty,
  with a clear message — never calls into idevice with a missing file.
- The RPPairing step logs explicit milestones (device connected on advertised
  port → PIN issued → handshake complete → **pairing file path + byte size**),
  and fails loudly if the written file is zero bytes.
- **Proven TCP, not usbmuxd:** with a valid pairing file, connecting to a dead
  `127.0.0.1:49152` returns `InternalError("connect: Connection refused (os
  error 61)")` — ECONNREFUSED, a real TCP error, **never ENOENT**. (Verified in
  the simulator via a temporary helper, since removed.)

#### Tunnel dial — the candidate sweep is breadth-first, and why

`createListener` returns the port the device opened and **no host**, so
`finish_tunnel` (`tunnel_provider.rs`) guesses: the RSD peer address first, then
`127.0.0.1`, then the local interface addresses the Swift side passes in.

On a 2026-08-24 nightly log the three guesses behaved as three different
failures at once — `10.7.0.1` (the LocalDevVPN fake IP) black-holed the SYN,
`127.0.0.1` refused it, and the device's own Wi-Fi address `192.168.31.125`
accepted it, completed the TLS-PSK handshake (`Server Finished verified!`) and
then answered the CDTunnel request with a TLS alert. So the listener really is
bound to the local-network interface only, and the session key really is the
right one — the connection just arrived too late. The sweep used to be
**depth-first**: each candidate got its whole retry window before the next was
looked at, which spent **10.2s** — two black-holed SYNs waited out, then a
refusal re-tried six times at 700ms apart — before dialling the one address that
answers. Both runs in that log took the same 10.2s and failed the same way.

The sweep is now **breadth-first**: one attempt at every candidate, then round
again, up to `DIAL_MAX_ROUNDS` within the same 18s `DIAL_BUDGET`. Every
candidate is a local address, so `DIAL_ATTEMPT_TIMEOUT` dropped from 3s to
800ms — it is not a latency allowance, only a cap so a black-holed SYN can't
stall the candidates behind it. Same log, same candidates: the live listener is
now reached ~0.85s after `createListener` instead of 10.2s, and a listener that
genuinely isn't accepting yet still gets its six attempts.

Two smaller changes fall out of the same log:

- **A rejected handshake re-dials the same host immediately.** That connection
  burns the listener, so a replacement has to be requested either way; the
  replacement is at its youngest right now, so the sweep steps back onto the
  same candidate instead of advancing. Bounded by `DIAL_MAX_HANDSHAKES` (3).
- **`CACHED_TUNNEL_HOST` records a host that merely *accepted*,** not only one
  that completed a tunnel. It was written on full success only, so the second
  run in that log re-walked all three dead guesses in the same order. The cache
  decides ordering alone, so a weaker signal is the right thing to store.

None of that made the tunnel come up, and the next log said why. `read_app_data`
now decrypts the alert body and names it (`describe_alert`, from 36fc210 — which
**had never been built**: `build-rust.sh` last ran 2026-08-19, so every Rust
change from 36fc210 onwards was missing from the shipped `.a` while the Swift
half of that commit shipped. **Check `strings
SideInstallerFFI.xcframework/ios-arm64/libsideinstaller_ffi.a` against the source
before reading any FFI log as evidence.**) The alert is
`warning close_notify` — an *orderly* shutdown, not a rejection.

#### The RPPairing `createListener` route cannot work on-device

With the sweep fixed, the live listener is dialled 13ms after `createListener`
and still gets `close_notify`, three times in a row on three fresh listeners.
That kills the expiry reading and leaves a much simpler one. Put the three
candidates' behaviour together:

| candidate | tunnel port | what it means |
|---|---|---|
| `127.0.0.1` | refused (RST) | the listener is **not** bound to `0.0.0.0` |
| `10.7.0.1` (LocalDevVPN) | no answer, no RST | not on the VPN's address either |
| `192.168.31.125` (en0) | accepts, TLS-PSK completes | bound to the **local network interface** |

So `createListener` opens the tunnel listener on the Wi-Fi interface alone —
which is coherent, since the same response carries a Bonjour `serviceName`. Two
consequences, and they close the route off:

1. Over the loopback VPN the tunnel port is **unreachable by construction**. The
   VPN can forward the fixed RSD port all it likes; the tunnel port is a fresh
   ephemeral one the listener never binds on that interface.
2. Over en0 it is reachable, but the peer is this iPhone's own address — the
   device is being asked to build a tunnel to itself. It completes the TLS
   handshake (the PSK is genuinely right: `Server Finished verified!` compares
   real `verify_data`) and then hangs up cleanly, before it has even read the
   `clientHandshakeRequest` — the `close_notify` arrives in the same millisecond
   as the write.

Nothing the client sends changes that, which is why re-pairing, retrying, fresh
listeners and candidate ordering all failed identically. The whole point of the
loopback VPN is to present a peer address that is *not* the device's own; the
en0 fallback quietly threw that away and only looked like progress.

#### The way through: mint the classic record, take CoreDeviceProxy

CoreDeviceProxy needs no inbound listener at all — it rides the lockdown
connection that already works (see [Two tunnel routes](#step-2--pairing--connection--code-complete-device-steps-unverified)).
`DeviceConnection.connect` already prefers it whenever the pairing file carries a
classic lockdown record. On-device pairing produces only the RPPairing half, so
that route was never offered, and `lockdownPairRecord` — which mints the classic
half — runs *inside* the RSD tunnel, so it could never break the deadlock.

`DeviceConnection.pairOverLockdown` breaks it: `idevice_new_tcp_socket` →
`lockdownd_new` → `lockdownd_pair` against **lockdownd's own port (62078)**, no
tunnel, no provider, no pre-existing pair record. All three symbols were already
exported. `connect` falls back to it when every route the pairing file supports
is spent, stores the record (minting is interactive and spends a device pairing
slot), and retries CoreDeviceProxy with it.

**The open question is whether lockdownd answers on 62078 from on-device**, and
on which address — `enableWirelessLockdown`'s own comment says lockdownd answers
over USB only until `EnableWifiDebugging` is set, and setting it needs a session,
which needs a record. That is why `lockdownPairRecordDirect` takes a *list* of
hosts and tries the VPN peer and plain loopback in turn, logging each. If neither
answers, the record can't be minted on-device at all and an imported pairing file
stays the only way through for this iPhone.

**Answered for iOS 27 (2026-09-30): neither answers.** The VPN peer resets the
first request and loopback is refused by iOS, so on iOS 27 `connect` no longer
tries this fallback — see
[iOS 27: lockdownd won't pair on-device](#ios-27-lockdownd-wont-pair-on-device-over-any-route).

#### Side by Side: iOS 27's lockdownd won't pair over Wi-Fi (issue #52)

Side by Side pairs another iPhone with `lockdownPairRecordDirect` against
`<their IP>:62078`. On iOS 27 targets that never gets anywhere: lockdownd accepts
the TCP connection and resets it (`ECONNRESET`, error 54) the moment the first
request arrives — `GetValue(DevicePublicKey)`, the opening of `lockdownd_pair` —
so no Trust prompt ever appears. Reproduced on two networks by the reporter. The
way iOS 27 pairs over a network is the device-initiated one this app already uses
for itself: the target taps a `_remotepairing-pairable-host._tcp` host under
Settings › Privacy & Security › Developer Mode and types the PIN that host shows.

So `SideBySideManager` keeps the lockdown attempt (it costs one round trip) and,
when lockdownd answered but wouldn't pair — any failure of the `Pair` exchange
except `UserDeniedPairing`, or a refused connection — runs
`PairingController.pairPeer` instead, shows the instructions and the PIN on the
Side by Side page, and tunnels with the resulting RPPairing file. A connection that
never answers at all is the address or the network, and stops there.
`DeviceConnection.LockdownPairError` carries which stage failed.

Things the peer run must not do, all of which the plain `startAndWait` path does:

- **Write this iPhone's pairing file.** `pairPeer` writes
  `peer-pairings/remote-<ip>.plist`; the stored `altIRK`, `Engine.pairingStatus`,
  `pairingPIN`, the imported-file mark and the merged file are left alone. Going
  through `startAndWait` would have overwritten `rp_pairing_file.plist` with the
  target's `alt_irk` — and replaced an *imported* file outright, since the Rust
  side regenerates keys when the file isn't an RPPairing one.
- **Share the host identifier.** A new file's identifier is
  `uuid_v3(NAMESPACE_DNS, name)`, and every SideInstaller self-pairs as
  `SideInstaller` (`d8442cca-…`). Pairing a target under that identifier would
  replace the record *their* SideInstaller pairs itself with, breaking the files it
  placed in SideStore and the rest. Side by Side's host is
  `SideInstaller (Side by Side)` (`cd4b8503-…`) — never rename it.
- **Mint a lockdown record.** `connect` falls back to minting one for an
  RPPairing-only file, which stores *this* iPhone's record and dials its own
  lockdownd on 127.0.0.1. Side by Side passes `allowLockdownMinting: false`.

`cancelPeer` resolves the wait, stops advertising, and connects to the host's own
listener on 127.0.0.1 and hangs up, so a host still blocked in `accept()` fails its
handshake and returns — otherwise the next run would find the host busy. A target
that has already connected keeps the host until it finishes or gives up.

Verified here in the simulator against an address that refuses :62078: the switch
to Remote Pairing, the advertisement (seen from a Mac with `dns-sd`), the
instructions, Cancel ending the host, and a second run starting cleanly. The PIN
exchange and the tunnel need a second iPhone; the reporter ran the same mechanism
(pairable host → RPPairing tunnel → RSD → install) end to end on two iOS 27 iPhones.

#### Side by Side, step by step: SideStore and LiveContainer too

Side by Side is a wizard (`SideBySideManager.Stage`): a welcome, four numbered pages (what to
install, whether they have their iPhone's IP address, the Apple ID, getting their iPhone ready,
with an editable summary), then the run and its outcome on the same page. Pages slide in the
direction of travel
(`movingForward` is published a beat before `stage`, so the leaving page is drawn with it). The
pairing code, the Trust prompt, errors and the last steps are inline, so `RootView` no longer
stacks Side by Side popups. The page keeps the screen awake while a run goes.

It installs `SideBySideApp`: SideInstaller (its latest release, as before), or SideStore /
LiveContainer + SideStore, downloaded exactly as the Install tab does
(`SideStoreDownloader.downloadLatest`, shared Documents copy, imported IPAs used as they are;
`$reportProgress` reports the download's fraction). Every app gets a `setUp` step that hands it
the pair record the run connected with (XML, UDID stamped into a lockdown record):

- **SideStore builds** get what `Engine.performWritePairing` writes: `ALTPairingFile`, the split
  files and `isPairingReset`/`activePairingProtocol`, the anisette settings, and `Account.sideconf`.
- **SideInstaller** (2026-11-06, user's request) gets it as an imported pairing file, as
  `Engine.importPairingFile` leaves one: the record at
  `Library/Application Support/rp_pairing_file.plist` (`PrivateStore.pairingFile`, written with
  `house_arrest_vend_container`, `DeviceConnection.writeFile(intoBundleID:containerPath:data:)`),
  `combined_pairing_file.plist` deleted, and `importedPairingFileName` = `SideBySide.plist` in
  `Library/Preferences/<bundle id>.plist`. Release 1.6.5 reads the same paths and key. Not
  Documents: `PrivateStore.migrate()` moves a Documents copy in only when Application Support has
  none, and deletes it otherwise, so a reinstall would keep the old file. The mark also makes it
  ask for Local Network before connecting on iOS 27 (`ensureLocalNetworkForImportedPairing`), and
  it connects with the file without pairing itself, so the "Needs iOS 27" label is gone: it works
  wherever the record does (below 26.4 with a lockdown record, on 27 with an RPPairing one). On
  26.4 to 26.x a lockdown-only record can't get through LocalDevVPN, so SideInstaller is installed
  without it (`pairingLeftOutOn`) and the last page asks for a computer-made file.
- **Each record lives on in an app on their iPhone**, so each pairing gets an identity of its
  own: a fresh UUID identifier for Remote Pairing (`pairPeer(outPath:identifier:)`, always into a
  fresh `remote-new.plist`, since an existing file lends its identifier) and a fresh HostID for
  the lockdown `Pair` (SystemBUID stays this install's). With a shared one, a later Side by Side
  pairing of the same iPhone would replace the record and break the file an app holds. This
  iPhone still forgets its copy once the run succeeds.
- **No certificate for an Apple ID saved on this iPhone.** `Account.sideconf` carries the
  certificate's private key; handing the user's own over would leave it on someone else's iPhone.
  Their SideStore then asks to resign itself on first sign-in.
- **The IP address is a Yes/No question** ("Do you have the device's IP?", Optional; the field
  shows under Yes). Without it the run pairs from their Settings, which only iOS 27 offers; with
  it, lockdown `Pair` with a Trust prompt, which is how iPhones below 27 pair. For a "No" run,
  the address their iPhone was reached at stays in memory (`pairedAddress`): a retry probes it
  (6 s, port 62078) and reuses the record saved for it, and silence or a record that no longer
  opens a link falls back to pairing from Settings again. A typed address is corrected to the one
  their iPhone paired from.
- **Lockdown-only on 26.4+:** a SideStore build can't use a lockdown record through LocalDevVPN
  from 26.4 on (see below), so `checkCompatibility` stops before anything is signed; SideInstaller
  goes on without the record (above).
- **A typed address is probed first** (`NetworkStatus.probeConnect`, 6 s, port 62078): silence
  fails at once with the unreachable advice instead of after the system's ~75 s connect timeout,
  and a refusal goes straight to Remote Pairing. The Trust card only shows once lockdownd has
  answered (`lockdownPairRecordDirect(onConnected:)`), after 1.2 s, so a lockdownd that resets the
  connection at once (iOS 27) never flashes it.
- The step 1 app cards have no description lines, and the Side by Side copy, its translations
  and its log lines use no dashes (hyphens inside words such as Wi-Fi stay), at the user's request
  (2026-11-06).
- A blocking call that ends in an error after Cancel counts as the cancel.

Verified in the iPhone 17e simulator (iOS 27.2): every page and run state, English, Italian and
Japanese; a real run against 192.0.2.1 (fails in ~6 s; Try again and Change details); a real
Remote Pairing wait with the per-run identifier seen in the advertisement from the Mac, then
Cancel. **Not run on a second iPhone**: the pairing itself, sign-in, install and the SideStore
hand-off on their side.

#### Side by Side: someone else's Apple ID signs in from a temporary folder

isideload's `FsStorage` folder holds the signing key (`<sha256(email)>/key`) and
the anisette identities (`anisette_state*`, `anisette_slots.json`). Side by Side
used to sign the other person in from `PrivateStore.isideload`, this iPhone's own
folder, so their private key stayed here after the run, able to sign as them with
the certificate it made. Now an Apple ID that isn't saved in Settings › Account
signs in from `tmp/peer-sign-ins/<UUID>/` (`PrivateStore.newPeerSignInFolder`).
`SideBySideManager.signOut` deletes it with the session: when another Apple ID
signs in, at the end of a successful run (`finishSuccess` signs out now) and on
Clear their details. A new Apple ID or team in Settings signs out only a session
of this iPhone's own (`savedAccountChanged`), not theirs. Folders left by a launch
that ended mid-run go when the next launch creates the manager (`RootView`'s
`@StateObject`). A failed or cancelled run keeps both, so a retry signs with the
same key and finds the certificate it made.

- **The key is needed until the run ends, not just until the install.** `setUp`
  builds SideStore's `Account.sideconf` from it (`si_account_config` reads the
  session's `storage_dir`), so the folder goes in `finishSuccess`, after `setUp`;
  the deletion is queued on `signQueue`, behind anything still signing. The
  signed `.app` isn't in the folder: isideload unpacks it into
  `tmp/<uuid>_extracted`, deleted when the run ends (`Engine.discardUnpackedApp`).
- **Install another app signs in again.** The finished run signed out, so someone
  else's Apple ID gets a new folder: a new anisette identity, so Apple may ask
  their iPhone for a code again, and a new certificate. Keeping the session until
  Done would save both, but the key would then stay on this iPhone for as long as
  the done page is left open, and Done is easy to skip. The run already forgets
  the pairing at the same point, so Install another app pairs again anyway.
- **A saved Apple ID still uses `PrivateStore.isideload`**, so "My Apple ID" keeps
  reusing this iPhone's own key and certificate instead of minting a certificate
  for a key that is thrown away. It gets no `Account.sideconf` (see above).
- **Each new session mints a certificate on their account**, since the key that
  matched the last one is gone. A free account has three; when they're taken, the
  run stops with 7460 (`MaxCertsBehavior::Error`, nothing is revoked) until one is
  revoked. Never revoke the run's certificate at the end: the app just installed
  on their iPhone is signed with it, and their SideStore was handed it.
- **The server it signed in through doesn't become the Auto pick.**
  `anisetteSignedIn` moves Auto to a server because it keeps this iPhone's
  identity and the saved token with it; a temporary folder's identity is thrown
  away, so only the server's recent failure is cleared.

Keys earlier versions left in `isideload` stay: nothing tells them apart from
the folders of Apple IDs removed from Settings › Account, whose keys still match
certificates.

Checked in the iPhone 17e simulator (iOS 27.2) with a hook in a scratch copy and
no anisette server, so nothing reached Apple: the real sign-in step making,
reusing and replacing the folder, `start()` with another Apple ID, `finishSuccess`,
Install another app, Clear, a saved Apple ID signing in from `isideload`, `deinit`,
and the launch sweep. Not run with a real Apple ID or a second iPhone, so a real
key and the SideStore certificate hand-off before the deletion are unchecked.

#### The pairing Live Activity

Pairing this iPhone means typing a code SideInstaller shows into a prompt in
Settings, with SideInstaller behind it. `PairingLiveActivity` puts the code over
Settings instead: `PairingController` starts the activity when the host goes up
(the app is still in front then, which `Activity.request` needs), updates it with
the code from `presentPin`, and ends it when the run does. The updates come from
the background, which works because pairing's keep-alive audio keeps the app
running. Both the code and "Paired" go out with an `AlertConfiguration`: that is
what opens the Dynamic Island, and on an iPhone without one it drops the Lock
Screen card down as a banner for about six seconds. Side by Side doesn't use it:
that code is typed into the other iPhone, with this app in front.

A Live Activity's views have to live in a widget extension, so there is a second
target, `SideInstallerLiveActivity` (`ios-live-activity/`), embedded as
`PlugIns/SideInstallerLiveActivity.appex`. It shares
`ios-app/PairingActivityAttributes.swift` with the app and nothing else: the copy
arrives in the content state, already translated, since the extension has neither
the tables nor the language setting.

An extension needs an application-identifier of its own, under the app's.
`scripts/sign_with_all_certs.sh` (in FrizzleM/SideInstaller-Signed) therefore signs it only under a wildcard profile
(`TEAM.*`), renamed to sit under the app's new bundle id; under an explicit
profile, which covers one id, it removes `PlugIns/`. Every certificate in the pool
on 2026-10-11 had an explicit profile, so none of those builds carry the
extension. Xcode's automatic signing and SideStore/AltStore give the extension
its own App ID, which on a free Apple ID counts against the weekly limit.

Those builds get the code as a local notification instead (`PairingNotification`):
"Pairing code" with the code as its subtitle, replaced by "Paired" under the same
identifier, and cleared when the app is back in front. That costs the system's
"would like to send you notifications" prompt, which comes up when the first
pairing starts, with a step added to the guide saying why. `PairingController`
picks the Live Activity or the notification once, on
`PairingLiveActivity.hasExtension`, and `PairingNotification` checks it again
before it asks or posts: a build with the extension never asks, also when Live
Activities are switched off for the app. A refusal leaves the old wording and
the popup in the app.

Verified in the iOS 27 simulator with a staged run (start → code → paired): the
compact and expanded island on an iPhone 17 (not the minimal one, which takes a
second app's activity), the Lock Screen card, the banner on an iPhone 17e, and the
activity ending 15 s after "Paired". The
signing paths were run against the built app with an ad-hoc identity (wildcard,
wildcard with `FORCED_BUNDLE_ID`, explicit). The notification path was staged the
same way on a build with `PlugIns/` deleted: the prompt, both banners over
Settings, one delivered notification going to none on return, and no prompt on
the second run; the build with the extension stayed at "not determined"
throughout. Not verified: a real pairing on a device, an install of a build
signed through the wildcard path, and a refused prompt.

#### Install progress outside the app

A one-click run left the app's foreground and was suspended within seconds:
nothing kept it going, and nothing showed where it was. `InstallActivity` does
both now, started by `runOneClick` and told how the run ended.

**iOS 26 and later: `BGContinuedProcessingTask`.** The run is submitted as one,
which keeps the app running in the background and has iOS draw the title,
subtitle and progress in a Live Activity of its own (with a stop button). The
title is "Installing <build>", the subtitle the checklist's current step (or, while
the run needs the user, what it needs and what to do; see below), and the progress
the Install tab's percentage out of 1000 units. Info.plist permits
`$(PRODUCT_BUNDLE_IDENTIFIER).install.*` (replacing the `.pairing` entry left
over from StikPair's port, which nothing registered); each run registers and
submits `<bundle id>.install.<UUID>`, since registering an identifier twice ends
the app. The header requires the identifier to start with the bundle ID, so a
build re-signed under another bundle ID without its Info.plist rewritten can't
have one, and is told so in the log. `strategy = .fail`: a task iOS only queued
would start after the user stopped waiting. On iOS 27 the submission goes through
the async `submitTaskRequest(_:)` (the sync one is deprecated there, and the
header says not to call the new one on the main thread). If iOS ends the task
while the app is in the background, that's the stop button or iOS reclaiming the
time, which can't be told apart, and the run is cancelled, unless it's waiting for
the user; in front, the run just carries on.

*What counts as in the background (2026-12-25).* On an iPhone 16 Pro (iOS 27.3) a
run was cancelled 12 s after it asked for the 2FA code, with nobody touching the
stop button. The rule was "anything but `.active`", and `.inactive` is also an app
with a system alert over it, such as Apple's own sign-in one. The log has the app
resigning active 2 s after the prompt (SideInstaller's own activity went up for the
need), not whether it went on to the background, so both are covered
(`afterExpiry`): only `.background` counts, and there a run that waits for the
user (`currentNeed()`) isn't cancelled either. It makes no progress, and the header says iOS may expire a
task that appears stalled. Without the task it has the half minute any app gets,
then it's paused until SideInstaller is open again, as below iOS 26. The price: the
stop button doesn't cancel a run that is waiting, or one whose app is only covered,
by Notification Center for instance. Cancel in the app does. The log line now tells
the cases apart. Not yet seen on a device.

**Below 26, or when iOS turns the task down: a Live Activity.**
`InstallActivityAttributes` (shared with the extension like the pairing one) and
`InstallActivityWidget` draw the same title, step and percentage: a bar and a
percentage on the Lock Screen card, the Install tab's symbol and the percentage in
the compact island, a ring in the minimal one. A UIKit background task is held through the whole run, on every iOS: it is
the ~30 s any app gets, and the time to wind down after a cancel. When it runs
out the activity turns to "Paused · Open SideInstaller to finish the install"
before the time is handed back (within a second, whatever is still queued: iOS
kills an app that keeps it past the end), and back to the step once the app is
in front again. A run that ends in the background leaves "Installed" on the Lock
Screen, or "Install stopped" up in the Dynamic Island too, until the app is
opened; one that ends in front takes it down at once. Builds without the
extension get the background time without the activity.

**When the run needs the user, or stops.** `currentNeed()` reads it off the
engine: a 2FA prompt (`twoFactor` asking; the generic instruction, without the
number Apple masks, since this shows on the Lock Screen), the App ID go-ahead
(`appIDCost`), a Trust prompt (`AttentionGate`, which now posts `didChange` on
the main queue, below iOS 27), or the network step waiting on its guide (VPN,
Wi-Fi). Pairing isn't one: its own activity has that. The activity turns orange
(`waiting`, and `paused`) or red (`stopped`, with `lastError`): the need's own
symbol in the badge and the compact island, a mark where the percentage was, a
tinted glow and outline on the Lock Screen card, and "Tap to return to
SideInstaller" where the bar was. Coming into a need, or stopping, updates it
with an `AlertConfiguration` (not while the app is in front, where its popup
says so), which opens the Dynamic Island or drops a banner, and a relevance score
of 100, against 50 for progress. A stopped run's activity isn't ended, so it stays
in the Dynamic Island until the app is opened; iOS ends any after 8 hours, and
launch takes leftovers down.

On iOS 26 and later the task's UI takes only a title and a subtitle: they say the
need and the instruction, or "Install stopped" and the reason. A task the run
stopped on in the background isn't completed at once, since that takes its UI
down: it says so until the app is in front again, or for at most 3 minutes.
SideInstaller's own activity can't stand in there whenever it likes: iOS lets an
app start one only while it's in front. On the iPhone 16 (iOS 27, 2026-10-17)
with the task running, `Activity.request` worked at `willResignActive` and at
`didEnterBackground`, and failed with `visibility` 4 s and 12 s into the
background. So it's started at those two moments when the run needs the user
right then (the user left with the 2FA sheet up, say), comes down once it doesn't
or the app is in front, and turns red if the run stops meanwhile. A need that
comes up later in the background is in the task's title only. Running it for the
whole background stretch instead would put two activities up for every install.

**Not while pairing.** Both can only be started with the app in front, and
neither is while this iPhone still has to pair (no pairing file and the pair
step not done, or the pair step waiting): the pairing Live Activity needs the
Dynamic Island for its code, `KeepAlive` already keeps the app running, and a
task stuck at "Get pairing file" for a minute looks stalled, which iOS may
expire. On a first install the surface goes up when the user comes back from
Settings; the install doesn't carry on in the background before that. A stale
pairing file re-paired mid-run is the exception: the surface is already up and
stays, next to the pairing activity.


### Step 3 — Apple ID + signing — code complete; device/account steps unverified

`account.rs` wraps isideload behind three FFI calls:
- `si_apple_signin` — `AppleAccount::builder().anisette_provider(RemoteV3…)
  .login(password, 2fa_cb)` → `DeveloperSession::from_account` →
  `SideloaderBuilder` (team `First`, `FsStorage`, machine name) → opaque
  `SignSession`. 2FA is bridged to a Swift prompt via a blocking semaphore
  callback (`SITwoFactorCb`).
- `si_sign_ipa(session, ipa, udid, device_name, …)` — first calls
  `DeveloperSession::ensure_device_registered(team, name, udid)` so the team has
  the connected device, then `Sideloader::sign_app(ipa, None, memory_limit, …)` → signed
  `.app` bundle path. sign_app internally registers the App ID + provisioning
  profile and retrieves/creates the dev certificate, then signs with
  `apple-codesign`. **Device registration is mandatory here:** we use the
  sign-only path (not isideload's `install_app`, which is the only place
  isideload registers the device), so without this step a fresh/free team has no
  devices and the profile download fails with developer error **8220** ("Your
  team has no devices …"). The UDID comes from the lockdown handshake, captured
  by Swift during Connect and passed down; a registration failure is prefixed
  `device registration failed for UDID <udid>:` so Swift can surface the UDID.
- `si_account_config(session, …)` — builds the `Account.sideconf` payload
  SideStore imports at launch: Apple ID, the signing certificate as a PKCS#12
  encrypted with its machine id (the convention AltStore-family apps expect),
  and the anisette identity the session signed in with (since 1.5.2 there is
  one per ADI library, Android and Windows, which can't use each other's:
  `remote_v3::state_key_for` names the session server's). Swift writes it into
  SideStore's Documents in the
  same step as the pairing file (step 8), and SideStore's
  `LaunchViewController.detectAndImportAccountFile` adopts it and deletes it.

  **Why:** SideStore only signs with a certificate it holds the private key for.
  Ours never leaves this app, so its first sign-in revokes ours, mints its own,
  and shows "Resign SideStore". Nothing else fixes that. In particular isideload
  *already* injects `ALTCertificate.p12` + `ALTCertificateID` into the bundle
  (`application.rs::apply_special_app_behavior`) — recent SideStore reads
  neither for itself, so that path is inert here. `Account.sideconf` is the one
  hand-off it still honours automatically.

  Two **vendored additions** back this: `CertificateIdentity::retrieve_existing`
  (isideload's `retrieve` mints a certificate when it finds no match, which on a
  free account means revoking the one in use — reading the identity must never
  be able to do that, so this returns `None` instead), and `pub mod state` in
  `anisette::remote_v3`, so the stored `AnisetteState` can be read back.
  `anisetteIdentifier`/`anisetteAdiBlob` are base64 of `keychain_identifier` and
  `adi_pb` — exactly the encoding both sides already send the anisette server.
  The Apple ID password is omitted: it isn't needed to keep the certificate, and
  the file is plaintext JSON until SideStore consumes it.

  **Only builds that import it silently get the file.** SideStore's
  `ImportAccountAlertController` (2026-08-10) changed `detectAndImportAccountFile`:
  it now puts up an *Import Account* alert asking for a **file password**, accepts
  only the AES-GCM format `ImportExport.exportAccount` writes, never deletes the
  file, and records its checksum only once a decryption succeeds. Handing plaintext
  JSON to such a build means that alert on **every** launch, forever — it can never
  decrypt, so the checksum is never stored. iLoader shows no alert for the simple
  reason that it never writes the file (`install_sidestore_operation` places only
  `ALTPairingFile.mobiledevicepairing`), and step 8 now does the same when the
  hand-off can't land silently.

  `Engine.importsAccountConfigSilently()` decides, by scanning the SideStore
  binary in the signed bundle for `acctFileChecksum` — the `UserDefaults` key
  added in that same change, present as both a `#function` literal and an `@objc`
  accessor name. It is read off the binary rather than the version because the
  two don't track each other: LiveContainer's *stable* IPA bundles SideStore
  `0.6.4-20260714`, which still imports silently, while its nightly bundles
  `0.6.4-20260816`, which doesn't. Verified against all four shipping IPAs.
  Under LiveContainer the binary to read is the guest copy at
  `Frameworks/SideStoreApp.framework/SideStore`, where `build_github.sh` moves
  and dylibifies `SideStore.app`. When the check can't run, it errs towards not
  writing the file.

**Increased Memory Limit (since iLoader 2.4.1 does it):** the Install tab and
the Apps tab's refresh pass `si_sign_ipa` a `memory_limit` of 2, so isideload
enables that capability on the App ID before the profile is requested and the
app is signed with `com.apple.developer.kernel.increased-memory-limit`. If Apple
refuses, the app is signed without it. SideStore, LiveContainer+SideStore,
AltStore and StikStore are left out: they refresh themselves, and the App ID
SideStore registers each week doesn't get the capability on a free team
(SideStore issue #1616), so their next profiles would grant less than they're
signed with. Madeira passes 1 (required), Side by Side 0. See the vendored
isideload README, change 13.

**Which developer team signs:** an Apple Account is on the free team every
account has, and on a paid Apple Developer Program membership too when there is
one, its own or a company's. Until this change the first team Apple lists
signed. Now `si_apple_signin` and `si_cert_signin` take the team ID remembered
for the Apple ID (`AccountStore.team(for:)`, by email in lower case) and a
`SITeamCb`: the remembered team signs when the account is still on it, its only
team when it has one, and otherwise Rust asks the callback, which shows the team
sheet (`SigningTeams.swift`) in the sheet the 2FA prompt uses, takes it over once
the code has gone through, and blocks like a 2FA request. The pick is remembered
for an Apple ID saved in Settings › Account (swiping one there and tapping Team
forgets it, so the next sign-in asks again); Side by Side with someone else's
Apple ID keeps nothing. Closing the sheet stops the sign-in without trying other
anisette servers (`AppleSignInTicket.teamQuestionWasCancelled`).
- Free or paid is siboot's rule (`minis/src/team.rs` in FrizzleM/siboot), which
  is AltSign's, so AltStore and SideStore read teams the same way: a
  "Company/Organization" team is paid; an "Individual" one is free when its only
  membership's name contains "free", and paid with any other memberships;
  anything else is unknown and listed without a mark (`rust-core/src/team.rs`).
  isideload's `DeveloperTeam` drops `memberships`, so listTeams is asked once
  more for them, only when there's a question to ask. No two-team account has
  been seen yet, so the real membership names are unconfirmed.
- The sheet starts on the team that signed this SideInstaller, read from its own
  `embedded.mobileprovision` (`InstalledSigner`), when it's one of the account's
  teams, and otherwise on Apple's first. siboot asks the same question since
  0.19.0, and SideInstaller's bundle ID ends in the signing team's ID, so a copy
  siboot installed with another team keeps refreshing itself in place.
- Certificates and Entitlements sign in on the same team, so they show the
  certificates and App IDs of the team that signs.

**idevice version coexistence:** isideload pulls idevice **0.1.61** (crates.io,
behind its `install` feature, which is required because its feature-gating is
incomplete) while the rest of the app uses idevice **0.1.63** (git). The two
versions coexist as distinct crates (different symbol hashes, no collision). We
only call the sign-only path, which takes no provider and never touches
idevice, so isideload's 0.1.61 install code is compiled-but-unused.
*(2026-11-09: no longer true. The vendored isideload gates those uses behind
`install` (its README, change 15) and `rust-core` leaves `install` off, so only
the git idevice is built.)*

`SideStoreDownloader.swift` fetches the latest SideStore release IPA from the
GitHub API into `Documents/SideStore.ipa`.

**Verified here:** the account module compiles against isideload's API and the
whole tree cross-compiles for iOS; the SideStore download path is plain
URLSession (runs in the simulator).

**NOT verifiable here (needs a real Apple ID + 2FA + an Apple Developer
relationship):** the actual login, anisette handshake, cert/App ID/profile
creation, and signing. Real code, unverified until run with real credentials.

### Step 4 — install + finalize — code complete; device steps unverified

`DeviceConnection.swift` (idevice-ffi over the RSD tunnel from step 2):
- **Install:** `afc_client_connect_rsd` → recursively upload the signed `.app`
  bundle to `/PublicStaging/<name>.app` (afc_make_directory + chunked
  afc_file_write) → `installation_proxy_connect_rsd` →
  `installation_proxy_install_with_callback` (progress % streamed to the log).
- **Write pairing into SideStore:** `house_arrest_client_connect_rsd` →
  `house_arrest_vend_documents(bundleID)` → write the pairing file to
  `Documents/ALTPairingFile.mobiledevicepairing`. The bundle id is read from the
  signed bundle's Info.plist (isideload rewrites it to `<orig>.<teamID>`),
  falling back to `com.SideStore.SideStore`.
- **A custom IPA that is one of the app's own builds** (#108): where GitHub
  can't be reached, users bring the .ipa as a custom IPA.
  `IPALibrary.knownSource` tells SideStore, LiveContainer + SideStore and
  Madeira apart by the IPA's bundle id (published, or with a team id appended);
  LiveContainer counts only with `Frameworks/SideStoreApp.framework` inside,
  since plain `LiveContainer.ipa` carries no SideStore. The run then treats it
  as that build (`Engine.installedBuild`): pairing file and `Account.sideconf`
  where it reads them (under LiveContainer, `SideStore/Documents/`), the split
  pairing and anisette hand-offs, LiveContainer's certificate-import popup, and
  no App ID prompt, which the downloaded builds don't get either. The early,
  ahead-of-install pairing write stays off for custom IPAs; the one after the
  install covers it.

**Pairing-file format — resolved in 0.9.0 (was a documented caveat).** What the
RPPairing host produces is an **RPPairing** record (`public_key`,
`private_key`, `identifier`, `alt_irk`). That is all *our* tunnel needs, and all
StikDebug's sideloaded build reads — and nothing an AltStore-family app can
parse. SideStore hands its `ALTPairingFile.mobiledevicepairing` straight to
**minimuxer** (`AppBootManager.startMinimuxer`, via
`PairingFileManager.fetchPairingFile`), which wants a *classic* lockdown record:
`HostID`, `SystemBUID`, the host/root/device certificates and keys, `EscrowBag`,
`WiFiMACAddress`, `UDID`. Feather is the same.

iLoader ships **both records in one plist** (`pairing.rs::pairing_file` merges
`generate_lockdown_plist` with `generate_rppairing_plist`), and every reader
ignores the keys it doesn't know: idevice's `RpPairingFile::from_bytes` `remove`s
its four and drops the rest, and the classic side is a serde struct
(`RawPairingFile`) with no `deny_unknown_fields`.

We now build the same merged file, minting the missing half **on-device**:

- `DeviceConnection.lockdownPairRecord` runs the classic `Pair` handshake over
  the RSD tunnel that is already open — `lockdownd_connect_rsd` →
  `lockdownd_pair` → `idevice_pairing_file_serialize`. All of it is idevice-ffi
  that was already linked (`pair` is in our feature list); **no Rust change and
  no `build-rust.sh` run was needed**. idevice retries `Pair` internally on
  `PairingDialogResponsePending`, so the call blocks while the device shows its
  Trust prompt.
- Then `EnableWifiDebugging` in `com.apple.mobile.wireless_lockdown`, as iLoader
  does — without it lockdownd answers over USB only, and every app reading this
  record reaches it over a loopback. Tried **without** a session first: over USB
  (iLoader's route) `SetValue` in that domain needs `StartSession`, but over RSD
  the stream is already inside the RPPairing tunnel and the endpoint is the
  *trusted* one, while `StartSession` there would have to negotiate a second TLS
  session inside the first. A session attempt is the fallback.
- `CompositePairingFile` (in `PairingTargets.swift`) merges the two and stamps in
  the `UDID`, which the `Pair` response doesn't carry and minimuxer needs. Output
  is **XML, never binary**: SideStore reads the file with `String(contentsOf:)`
  and hands minimuxer the *string*.
- The classic half is cached (`Application Support/lockdown_pair_record.plist`,
  keyed on the device UDID) because minting it is interactive and spends a
  pairing slot; the merge itself is redone per write. A new RPPairing record
  invalidates the merged file but keeps the cached classic one.

Our lockdown half has the **same key set as iLoader's**: iLoader also
round-trips usbmuxd's record through `PairingFile::serialize()`, i.e. the same
`RawPairingFile` ten fields. Only the provenance differs — lockdown `Pair` over
RSD instead of a usbmuxd cache entry.

**Fallback, not a hard dependency:** if any of that fails, the write proceeds
with the RPPairing record alone — what shipped before — and says so in the log.

**Checked on hardware (iPhone 16, iOS 27, 2026-09-30): lockdownd refuses it.**
`Pair` on `com.apple.mobile.lockdown.remote.trusted` answers `InvalidHostID`
(FFI code 18) straight away, with no Trust prompt, and no variant of the request
does better (see
[iOS 27: lockdownd won't pair on-device](#ios-27-lockdownd-wont-pair-on-device-over-any-route)).
On iOS 27 the attempt is now skipped and every write hands over the RPPairing
record alone. SideStore nightlies from 2026-09-20 on can load that (see
[SideStore's split pairing files](#fix-sidestore-nightly-asks-for-the-pairing-file)).

**Transport used (whole pipeline):** the classic lockdown *transport* (usbmuxd,
port 62078) is **not** used — every device service (lockdown info,
installation_proxy, AFC, house_arrest) is reached over the in-process RSD tunnel
(`tunnel_create_rppairing` → software TCP stack → RSD handshake), authenticated
by the RPPairing record. The classic lockdown *protocol* is spoken over that same
tunnel for exactly one thing: minting the pair record other apps read
(`lockdownd_pair` on `com.apple.mobile.lockdown.remote.trusted`).

**Verified here:** full app builds for **both** the iOS *simulator* and a
*generic iOS device* (no undefined/duplicate symbols despite idevice 0.1.61 +
0.1.63 coexisting); launches; logging spine + ping + network scan + SideStore
download all run in the simulator.

**NOT verifiable here (needs a physical iOS 17.4+ device + LocalDevVPN + a real
Apple ID):** the AFC upload, installation_proxy install, and house_arrest write.
Real code, unverified until run on hardware.

#### Fix: house_arrest write double-free + write never committing

On-device, writing the pairing file crashed with `SIGABRT`
(`POINTER_BEING_FREED_WAS_NOT_ALLOCATED`) inside
`house_arrest_client_free`, and the file never landed. Root cause (confirmed in
idevice-ffi source): `house_arrest_vend_documents` does `Box::from_raw(client)`
— it **consumes** the HouseArrestClient (success *and* failure) and moves the
underlying `Idevice` into the returned AfcClient. The old code's
`defer { house_arrest_client_free(ha) }` then double-freed that `Idevice`. Fixes
(write path only):
- Never free the HouseArrestClient after vend (it's consumed); free only the
  AfcClient, once. `afc_file_close`/`afc_client_free` each consume their handle
  → called exactly once each.
- Check the `afc_file_close` error (AFC commits on close; the old defer ignored
  it — the silent-write bug).
- **Read-back verification:** re-open the path read-only and assert the byte
  length equals what was written (`afc_file_read_entire`); throw on mismatch.
  Returns the verified byte count, surfaced in the log.

#### Fix: house_arrest write `Afc(PermDenied)` — wrong AFC path

After the double-free fix, the install succeeded end-to-end (0→100%) but the
pairing write failed `Afc(PermDenied)` on the first `afc_file_open`. Cause:
idevice's `vend_documents` roots AFC at the app **container**, not at the
Documents dir, so writing bare `ALTPairingFile.mobiledevicepairing` targets the
(non-writable) container root. Fix (matches iLoader's `place_file`): write to
**`/Documents/ALTPairingFile.mobiledevicepairing`** (with the `/Documents/`
prefix), `mk_dir` the parent first, and open with `AfcWr`.

#### Fix: house_arrest `ApplicationLookupFailed` — wrong bundle id

In a session where the user hadn't just signed, `signedAppPath` was nil and the
code fell back to the hardcoded `com.SideStore.SideStore` — but isideload
installs the app as **`com.SideStore.SideStore.<teamID>`**, so `VendDocuments`
returned `ApplicationLookupFailed`. Fix: resolve the *installed* bundle id from
**installation_proxy** (`DeviceConnection.findInstalledBundleID(base:)` — exact
or `<base>.<teamID>` match), falling back to the signed bundle's id only if the
lookup finds nothing. The installation_proxy is the source of truth for what's
actually on the device.

#### Fix: LiveContainer nightly stopped shipping `LiveContainer+SideStore.ipa`

Checked 2026-09-02 against the live releases. Three of the four derived download
URLs answer 200; `releases/download/nightly/LiveContainer+SideStore.ipa` answers
**404**. LiveContainer's rolling `nightly` release now carries only
`LiveContainer.ipa` (4.7 MB) and `apps_nightly.json`, and that plain IPA has no
`Frameworks/SideStoreApp.framework` — verified by unzipping it — so it cannot
stand in. Its own `apps_nightly.json` advertises only the plain build, and
`apps_ss_lc.json` (release tag `1.0`) still points at 3.6.1, so upstream doesn't
treat a nightly combined build as a shipped product. The CI *artifact*
`LiveContainer+SideStore.ipa` (34 MB) does exist on the 2026-08-30 run, and every
step of that run reported success — it just never reaches the release.

`selectAsset` was already safe here: its loose fallback needs `"sidestore"` in
the asset name, so it does **not** silently pick the SideStore-less
`LiveContainer.ipa`. The run failed with `noIPAAsset` instead.

Fix: `SideStoreDownloader.fetchViaReleaseScan` — a third rung under the derived
URL and the `releaseAPI` lookup. On `noIPAAsset`/`noRelease` only (never a rate
limit, an outage or an undecodable body — see `DownloadError.isChannelEmpty`) it
reads `/releases?per_page=20` and takes the newest release whose assets
`selectAsset` matches. A `stable` request skips pre-releases, so asking for
stable is never answered with a nightly; a `nightly` request takes whatever is
newest. The file is filed under the *served* release's track (`Fetched.channel`),
so a tagged build is never listed in Downloads as a nightly.

Verified against the live API by compiling the real file with a test `main`
(there is no test target): LC nightly → release 3.8.0 →
`LiveContainer+SideStore.ipa` → filed as `LiveContainer+SideStore.ipa`; LC stable
→ 3.8.0; SideStore nightly → the `nightly` prerelease; SideStore stable → 0.6.3,
skipping the prerelease. Full `downloadLatest` run for LC nightly downloads 35.4
MB from 3.8.0 and logs each rung.

The fallback is a good one, not just a survivable one: 3.8.0's guest SideStore is
`0.6.4-20260714`, whose binary has **no** `acctFileChecksum`, so the certificate
hand-off still lands silently there — better than the nightly would have been.

#### Fix: SideStore nightly asks for the pairing file

SideStore nightly `0.7.0-20260920.1479+0dd743f7` (develop `0dd743f7`, "implement
dual pairing file support") changed how it finds the pairing file, and prompted
for a manual import right after a SideInstaller install. Its
`PairingFileManager.fetchPairingFile` now:

- reads only `Documents/PairingFile_Lockdown.plist` or
  `Documents/PairingFile_RemoteRP.plist`. `ALTPairingFile.mobiledevicepairing` is
  migrated only by `MaintenanceManager` pass 7, which runs once per app group
  (the counter lives there and outlives reinstalls) and *after* the boot check;
- returns nil while `isPairingReset` is true, which `registerDefaults` makes the
  default, and only an import sets it to false;
- picks the file through `preferredPairingProtocol`, then `activePairingProtocol`,
  and neither is set until an import;
- hands minimuxer the string, whose `PairingFileParser.parse(preferred: nil)`
  throws `.ambiguous` for a file with both records, i.e. our merged file.

Confirmed from the phone's own SideStore console log: `Minimuxer check completed`
1 ms after starting, with no `startMinimuxer` in between.

Fix: `SideStorePairingHandoff` (in `PairingTargets.swift`) splits the file into
a lockdown-only and an RPPairing-only record (XML, UDID stamped in), and
`Engine.handOffSplitPairing` writes each under its new name next to the legacy
file, then sets `isPairingReset = false` and `activePairingProtocol` (lockdown
when there is a complete record, else `rppairing`) in SideStore's preferences
plist. That is what SideStore's own import does. `preferredPairingProtocol` is left
alone. Standalone SideStore's plist is `Library/Preferences/<bundle id>.plist`,
reached with `house_arrest_vend_container` (development-signed apps only);
LiveContainer's guest keeps it at `Documents/SideStore/Library/Preferences/
com.SideStore.SideStore.plist` (signing leaves framework ids alone). Older
builds read `ALTPairingFile` from Documents regardless of `isPairingReset`, so
the extra files and keys are harmless there. LiveContainer nightly's guest is
still `0.7.0-20260918` (legacy).

**cfprefsd caches.** Once SideStore has run, editing its plist directly, even
via a staging file and rename, isn't seen on the next launch: cfprefsd keeps
serving its cached copy. A reinstall through installd drops that cache. Verified
on the iPhone 16: after a full Nightly install the next launch logged
`startMinimuxer() entered`, then `connection test SUCCEEDED` in `.rppairing` mode,
and no prompt. The Pairing tab's write (no reinstall) says so in the log.

#### iOS 27: lockdownd won't pair on-device, over any route

Probed on the iPhone 16 (iOS 27, 2026-09-30) with a temporary hook that sent raw
lockdown requests over the working RPPairing tunnel and logged lockdownd's whole
reply, not just idevice's mapped error. `com.apple.mobile.lockdown.remote.trusted`
and `.remote.untrusted` (both listed in the tunnel's RSD) answered identically:

| `Pair` request | answer |
|---|---|
| no `PairRecord` | `MissingPairRecord` |
| empty `PairRecord` | `InvalidResponse` |
| any `PairRecord` with a `HostID`, `PairingOptions {ExtendedPairingErrors: true}` | `InvalidHostID` |
| the same without `ExtendedPairingErrors` (absent or false; `ProtocolVersion` "2", "1" or absent) | `PasswordProtected`, with the phone unlocked |

The `HostID`s tried: the stored `lockdownHostID`, and the RPPairing `identifier`
uppercased and as stored (lowercase). Each went with idevice's full record
(certificates plus `DevicePublicKey`, `RootPrivateKey`, `WiFiMACAddress`), with
libimobiledevice's set (certificates, `HostID`, `SystemBUID`), and as `HostID` +
`SystemBUID` with no certificates at all. Same answer every time, so lockdownd
decides before it looks at the certificates, and no request brought up a Trust
prompt.

So `InvalidHostID` isn't about the HostID. It is lockdownd's extended code for
"won't pair on this connection", and `PasswordProtected` is the legacy code for
the same refusal. Apple's own host side never asks: MobileDevice.framework logs
"Pairing over RemoteXPC is only supported for devices discovered via
MobileDevice" and pairs those through RemotePairing, and pymobiledevice3's
`RemoteLockdownClient.pair` raises `NotImplementedError` ("RemoteXPC lockdown
version does not support pairing operations"). A connection over RSD is trusted
because of its RPPairing record, and lockdown `Pair` isn't available on it.

lockdownd's own port (`lockdownPairRecordDirect`) is closed too:

- `10.7.0.1:62078` (the LocalDevVPN peer): the TCP connection opens, then
  lockdownd resets it on the first request, `QueryType`, which normally needs no
  pairing. `EnableWifiDebugging` and `EnableWifiConnections` were both already
  true (read over RSD from `com.apple.mobile.wireless_lockdown`), so they aren't
  the cause. This reset isn't new in iOS 27: it started with 26.4, see
  [iOS 26.4+: lockdownd hangs up on loopback connections](#ios-264-lockdownd-hangs-up-on-loopback-connections).
- `127.0.0.1:62078` and the phone's own Wi-Fi address: `connect` fails with EPERM
  (os error 1) on an ordinary socket. An IPv4-mapped one from the Wi-Fi address
  gets through, which wasn't known then: see "A VPN-free route to lockdownd".

A classic record is therefore useless through the loopback on iOS 27.
minimuxer and Feather reach lockdownd at `10.7.0.1:62078`, and
[SideStore#1532](https://github.com/SideStore/SideStore/issues/1532) reports
exactly this with a complete computer-made record on iOS 27: every connection
closed within 1–2 ms. Side by Side sees the same reset over Wi-Fi.

**What changed:** `Engine.canMintLockdownRecord` is false on iOS 27 and later
(since 2026-10-21 from iOS 26.4, see the next section).
There, `placementPairingFile` no longer attempts `Pair`: it hands over the
RPPairing record and logs one plain line, with no round trip and no ⚠️. And
`DeviceConnection.connect` no longer falls back to
`connectByMintingLockdownRecord` when the RPPairing tunnel fails. A pairing file
that already carries a lockdown record (imported) still goes over as it is. On
iOS 27, apps that only read a classic record can't be served: SideStore before
nightly 0.7.0-20260920, LiveContainer's built-in SideStore (0.7.0-20260918), and
Feather. They need a build that reads the RPPairing record. Before iOS 26.4 the
attempt still runs; it is only reachable with an imported RPPairing-only file,
and whether it works there is unverified (pymobiledevice3's refusal suggests it
doesn't).

#### iOS 26.4+: lockdownd hangs up on loopback connections

From iOS 26.4 beta 1 (February 2026) on, lockdownd hangs up on a connection that
reaches it through a loopback VPN, on its first request. A classic lockdown pair
record (jitterbugpair, `pymobiledevice3 lockdown pair`, idevice_pair's “Lockdown”)
can't open the CoreDeviceProxy route there, however fresh; re-pairing on a
computer only makes another one that fails the same way. It's the reset measured
at `10.7.0.1:62078` on iOS 27 above, which began with 26.4. An RPPairing record
connects, over `connectRemotePairing`.

**What the lockdown route sees (verified on the Mac, 2026-10-21).**
`tunnel_create_usb` → `CoreDeviceProxy::connect` → TCP to :62078 → `start_session`,
whose first request is a `GetValue(ProductVersion)` it doesn't check (`.ok()`),
then `StartSession`. A scratch probe (not committed) ran exactly that with the
vendored idevice against a stand-in lockdownd on 127.0.0.1:62078:

| stand-in | FFI message |
|---|---|
| RST on the first request (`GetValue`) | `Socket(Os { code: 32, kind: BrokenPipe, message: "Broken pipe" })` |
| FIN on the first request | `Socket(Custom { kind: UnexpectedEof, error: "early eof" })` |
| RST or FIN right after accept | `Socket(Os { code: 32, kind: BrokenPipe, … })` |

A reset that lands between a write and its read reads `ConnectionReset` instead,
as in AirCard's log below. `DeviceConnection.lockdownHungUp` matches all of them.

**Reported, not verified here (no iOS 26.x device; the iPhone 16 runs 27):**

- [StikDebug](https://github.com/StikDebug/StikDebug)'s README from 2026-02-26:
  on 26.4 beta 1 lockdownd “appears to be dropping connections”, breaking the
  device's loopback connection to itself. Dropped on 2026-03-30 with
  3.1.0, after jkcoxson's “Replace lockdown code with rppairing” (StikDebug#354,
  “tested it on my device”): `rp_pairing_file_read` +
  `tunnel_create_rppairing(10.7.0.1:49152)`, i.e. our `connectRemotePairing`, whose
  first candidate is the same address.
- [LiveContainer#1152](https://github.com/LiveContainer/LiveContainer/issues/1152)
  (hugeBlack, member, 2026-03-29): nightly LC+SS reads RPPairing files, which
  “bypasses 26.4 lockdownd connection limits”; users then refresh with LocalDevVPN
  alone on 26.4.
- [SideStore#1174](https://github.com/SideStore/SideStore/issues/1174) and
  [#1222](https://github.com/SideStore/SideStore/issues/1222) (26.4; members: the
  nightly “should work with no changes to LocalDevVPN”),
  [#1460](https://github.com/SideStore/SideStore/issues/1460) (26.6.1: a misagent
  BrokenPipe went away once a lockdown file was swapped for an RPPairing one from
  idevice_pair 0.1.14),
  [#1656](https://github.com/SideStore/SideStore/issues/1656) (“On versions iOS 26.4+,
  Lockdown is not supported”).
- [AirCard-iOS#67](https://github.com/Mak5er/AirCard-iOS/issues/67) (26.6.2,
  official LocalDevVPN 1.3.0 at 10.7.1.1/32 ↔ 10.7.0.1/32, fresh jitterbugpair file):
  `QueryType` gets `Socket(Os { code: 54, kind: ConnectionReset, … })`, then
  `StartSession` `Socket(Os { code: 32, kind: BrokenPipe, … })`; SideStore on the
  same phone, “Broken pipe / early eof”.

So the cutoff is 26.4 and it holds through 26.6.2 at least; nothing says why.

**Making an RPPairing record on a computer** (read in each tool's source, not run):

- idevice_pair from v0.1.9-rppairing (2026-03-28); in 1.x, Remote pairing → Create →
  Save to file… writes `pairingFile.plist` with `RpPairingFile::to_bytes`
  (`public_key`, `private_key`, `identifier`, `alt_irk`), which is what
  `rp_pairing_file_read` and `PairingFileKind` read. It pairs over USB through
  remotepairingdeviced's lockdown channel, for iOS 17.4+.
- iLoader from PR #360 (2026-04-04): Manage Pairing File › Export (Not Recommended)
  writes `pairingFile.plist` with its lockdown and RPPairing dicts merged (iOS 17.4+),
  the same shape as `CompositePairingFile`.
- pymobiledevice3 `remote pair`: its record holds `public_key`, `private_key` and
  `remote_unlock_host_key` but no `identifier` (the host id is `generate_host_id()`,
  never stored), so idevice refuses it (`missing_field("identifier")`). Not suggested.
- Neither idevice_pair nor iLoader writes into SideInstaller (both look apps up by
  display name in fixed lists), hence Save/Export and an import.
- SideStore answers `sidestore://pairing` with its active pairing file
  (`ExportPairingFileHandler` → `PairingFileManager.fetchPairingFile()`), so a
  SideStore nightly set up with an RPPairing file hands that over through “Get it
  from SideStore”.

**Workarounds for a lockdown record, not offered in the app:**

- An IKEv2 “Personal VPN” connected first, then LocalDevVPN (SideStore#1174, #1222,
  March–April 2026): many confirmations on 26.4 with SideStore stable, some
  failures, no explanation. It needs a third-party VPN carrying all traffic, and
  SideStore's members call it “just a workaround”.
- LocalDevVPN's addresses inside the Wi-Fi subnet: the fork
  [SiamSadik/LocalDevVPN](https://github.com/SiamSadik/LocalDevVPN) (cdbc3299,
  1b9ff7a2, 2026-08-15/16, AI-assisted) says 26.4+ lockdownd “resets connections
  whose source IP is outside the WiFi subnet”, and puts the tunnel's own address and
  the peer on unused Wi-Fi addresses as /32s, the peer as a /32 included route so it
  beats the Wi-Fi /24. Its one release (v1.1.6-custom, 234 downloads, built on the
  pre-rewrite app) has no issues and no confirmations; a blog repeats it as early
  reports on 26.4 beta 2. Official LocalDevVPN 1.3.0 can make the same layout with no
  fork: its `PacketTunnelProvider` gives the utun `TunnelIfaceIP` with that address's
  own prefix and routes only `TunnelPeerIP`, and `CIDRValidator` takes any unicast
  address with an explicit prefix. In its Settings › Network Configuration, Tunnel IP
  and Device IP would be two unused Wi-Fi addresses with /32, and our Device IP the
  second one (`NetworkStatus` accepts it: the routing-table check sees a utun source).
  The first edit there raises a one-time Warning whose “I Understand” resets both
  fields to the defaults, so they have to be typed again after it. Not offered: it's
  unconfirmed, and the addresses would change with every Wi-Fi network.

**What changed:**

- `Engine.lockdownWorksOverLoopback`, false from 26.4.
- `DeviceConnection.connect`: with both records, RPPairing goes first from 26.4. A
  lockdown-route failure that `lockdownHungUp` matches becomes a `TunnelError` with
  `lockdownRouteClosed` and advice (`ErrorHelp.explained`), only for this iPhone's
  own link: Side by Side (`allowLockdownMinting: false`) reaches another iPhone,
  whose iOS may be anything, and still falls through to pairing again.
  `repairingCouldHelp` is `Engine.deviceCanSelfPair` for it: on iOS 27 Install's
  re-pair makes the RPPairing record that fixes it, and below 27 nothing pairs.
- `Engine.pairAndConnect`, below 27: `Guides.remotePairingNeeded` (idevice_pair's
  Remote pairing steps, “Get idevice_pair”) and a short error. On 27, a log line
  saying why, then the re-pair as before.
- `Guides.importPairing` from 26.4: the same idevice_pair steps instead of
  jitterbugpair's.
- `canMintLockdownRecord` false from 26.4 (was 27): no minting fallback in `connect`
  (its stored record and `lockdownPairRecordDirect` both go through :62078), and
  `placementPairingFile` hands over the RPPairing record alone, since other apps
  read a lockdown record through the loopback too.
- Developer Mode's lockdownd fallback is skipped from 26.4, and `adoptPairingFile`
  logs a warning for a lockdown-only import.

None of this has run on a 26.x device, and the new copy hasn't been seen on
screen.

#### A VPN-free route to lockdownd (from ldprobe)

The section above is why a loopback VPN was needed at all, and why it died on
26.4: lockdownd resets a connection whose source address is the VPN peer
(`10.7.0.1`), and the sandbox refuses a plain `connect` to `127.0.0.1:62078` or
the iPhone's own Wi-Fi address with EPERM. [zhosix/ldprobe](https://github.com/zhosix/ldprobe)
(a research note + diagnostic PoC, AGPL-3.0) shows one socket that gets past both,
with no VPN, and SideKite ships it as its "Direct (no VPN)" transport:

- an `AF_INET6` socket with `IPV6_V6ONLY` **off** (dual-stack, so it carries an
  IPv4-mapped destination `::ffff:a.b.c.d`),
- `IPV6_BOUND_IF = lo0`, so iOS delivers it locally — the sandbox's 62078 rule is
  scoped to off-interface delivery, so a loopback-bound socket slips past it,
- destination `::ffff:<this iPhone's own en0 / bridge100 IPv4>`, so the **source**
  lockdownd sees is a real on-link address, which its 26.4+ check accepts.

Personal Hotspot matters: with it on, iOS brings up `bridge100` (`172.20.10.1/28`)
even with no tethered client, so there's an on-link address on cellular with no
Wi-Fi. Pure cellular (`pdp_ip0`, point-to-point) and Airplane Mode have none and
can't be reached this way: the app asks for Wi-Fi or Personal Hotspot there.

**What we built on it.** `DirectLockdownTransport` (a clean-room reimplementation
of the socket dance — **no ldprobe code is copied**; ldprobe is AGPL, this repo
isn't) opens the socket and hands the fd to `idevice_from_fd`.
`DeviceConnection.openDirectTunnel` then speaks lockdown over it: `lockdownd_new`
→ `lockdownd_start_session` with the file's lockdown record →
`lockdownd_start_service`, dialling the port it gives from the same address
(`idevice_start_session` when it asks for TLS). It starts
`com.apple.mobile.heartbeat` first, then CoreDeviceProxy, and runs the ordinary
chain over that socket: `core_device_proxy_new` → `…get_server_rsd_port` →
`…create_tcp_adapter` → `adapter_connect(rsdPort)` → `rsd_handshake_new`. Nothing
in the path touches a loopback provider. Until 2026-12-24 the raw lockdownd socket
went straight to `core_device_proxy_new`, whose CDTunnel handshake lockdownd
doesn't speak: it hung up every time (`early eof`, `ConnectionReset`), on every
iPhone. Every symbol was
already exported in the pinned FFI — no Rust change, no `build-rust.sh` run.
`DeviceConnection.connect` tries this route first, on every iOS, for this iPhone's
own link (never Side by Side, which reaches another iPhone), and falls through to
the loopback-VPN routes on any failure. The one exception is `triesBackupFirst`:
once it failed from the current addresses and the backup is on, the backup goes
first and this route last, so a run doesn't pay for the same failure at every
connect. `DeviceConnection.route` says which one a connection came up over.
`Engine.directConnectionAvailable` (cached with the rest of the network state, since
it reads the interface list) says whether it can be dialled: a pairing file with a
lockdown record, and an address to source from.

**Which pairing files can use it: only those with a lockdown record.** Measured on
an iPhone 16 on iOS 27.3.1 (2026-12-24, Wi-Fi, no VPN, a probe in a scratch copy):

- lockdownd answers `QueryType` on a socket from en0's address, bound to lo0 or
  not. From a loopback address it resets.
- The remote-pairing listener (49152), which takes an RPPairing record, reset all
  77 address combinations that connected. The same bytes from a Mac get its normal
  434-byte answer, so it's the source it turns down, not the message.
- Without a session `StartService` answers `SessionInactive`, and a session wants a
  record the iPhone knows (`InvalidHostID` otherwise).
- `GetValue DevicePublicKey`, which making a lockdown record starts with, answers
  `GetProhibited`, so the iPhone doesn't look able to make itself one this way.
  `Pair` itself wasn't tried.

So an iPhone that paired itself (iOS 27, RPPairing alone) has no way in but the
loopback. `Engine.opensDirectly` is that rule, and `pairingOpensDirectly` its
answer for the file in use. With no file yet it's false where the iPhone can pair
itself, since that's the kind it will make.

**The loopback VPN is the backup where the file connects directly, and the way in
where it doesn't.** In the first case the app calls it the *backup connection*, and
nothing mentions it until this route failed. In the second the pages ask for
Loopback before anything is tried. `Engine.reach` is what every page shows, through
`ConnectionHelp.status` (the dot) and `ConnectionNote` (the card):

| `reach` | When | What it says |
| --- | --- | --- |
| `.direct` | there's an address, and it didn't fail from there | Ready |
| `.backup` | it failed or there's no address, and the loopback is on | Backup connection on |
| `.needsNetwork` | no Wi-Fi or Personal Hotspot | Join Wi-Fi, or turn on Personal Hotspot (only where the file connects directly) |
| `.needsLoopback` | the file doesn't connect directly, and the loopback is off | Turn on Loopback |
| `.needsBackup` | it failed, or that Wi-Fi gives no IPv4 address | the other network first, then the backup |

**Who uses it: everything that opens the device link.** All of it goes through
`connect`, so what kept the other pages on the VPN was the checks in front of it.
While `directConnectionAvailable` is true:

- `ensureReachable` (pages, JIT) and `ensureNetwork` (a run) go straight on. No
  VPN is waited for, LocalDevVPN isn't opened, and Device IP, which this route
  doesn't use, isn't checked. `Shortcuts.ensureTunnel` returns at once too.
  With no network at all, a run waits at its first step (`Guides.network`) and goes
  on once there is one.
- What a page reads by itself as it opens (`readsDeviceQuietly`: the app lists,
  Pairing's scan, Location's setup, crash logs) runs. Those attempts aren't
  actions, so they only log a failure.
- `MobileDataMode.prepareNewTunnel` asks nothing: the route doesn't go through
  the pairing listener that's closed on mobile data, and Airplane Mode would turn
  the hotspot off, and the route with it.
- The status dot and Settings say "Ready", and the pages' connection cards stay
  away (`showsConnectionNote`).

**When it doesn't open.** That shows only once it's dialled, after the checks
above were passed over. `connect` tries the loopback routes next, and if those
don't reach the iPhone either (`TunnelError.neverReachedDevice`) with the loopback
off, `openDeviceLink` has it turned on and dials once more: a run waits at
`Guides.backup`, on the row it had got to, until the backup is on or this iPhone
has joined another network; a page the user tapped starts LocalDevVPN when that's
set, or says what to try. With no VPN carrying Device IP, `requireInReach` gives the
loopback routes 1.5 s, so the card comes up at once rather than after their time
limits. On mobile data with LocalDevVPN on, the refused dial offers Mobile Data Mode
then (`directFailed`). That this iPhone wasn't reached directly is remembered only
for the addresses it was dialled from (`DirectLockdownTransport.failedHere`), so
joining another network starts over with the direct route.

**When lockdownd doesn't answer.** The handshakes have no time limit, so a
lockdownd that takes the connection and stays silent would hold the device queue,
and every feature with it, for good. `DirectLockdownTransport.SetupLimit` hangs up
after 10 s, and the loopback routes get their turn.

**The descriptor.** `idevice_from_fd` works on a `dup` of the one it's given, so
`connectDirectLockdown` keeps its own for that limit and closes it whichever way
it goes. It used to count it as handed over, which left a connection to lockdownd
open for every connect.

**On a device:** an iPhone 16 on iOS 27.3.1 (2026-12-24), on Wi-Fi with no VPN and
a lockdown record made by a Mac: the tunnel came up in 0.11 s, listed 51 user apps,
took a second connection beside the first, and still answered after 37 s. An earlier
note here said Pairing and Install worked with no VPN on 2026-12-23, over Personal
Hotspot too. No log backed it, and the code of that day couldn't have connected
directly. **In the simulator:** `DirectLockdownTransportTests` for the
interface selection and ordering (Wi-Fi first, then the hotspot bridge; loopback,
cellular, tunnels and link-local dropped), the socket and who owns its descriptor
(a listener on 127.0.0.1 standing in for lockdownd), and the rules above that are
plain functions. Also run there on 2026-12-23, from a scratch copy with a made-up
pairing file and no VPN: with nothing on port 62078 of the Mac, Install waits for
Loopback after about 10 s and Pairing's Scan says it isn't on; it goes on by
itself when Wi-Fi is joined; a lockdownd that resets the connection is given up on
at once, and one that never answers after 10 s. **Not run on a device yet:**

- Install, Location, JIT, refreshes, Developer Mode, crash logs and Shortcuts, one
  by one.
- Anything below iOS 27.
- Personal Hotspot. [ldprobe#1](https://github.com/zhosix/ldprobe/issues/1)
  reports lockdownd on iOS 27.2 resetting every direct connection there, which
  would leave the loopback as the way in on mobile data.
- A location set over this route when the iPhone leaves that Wi-Fi: the
  connection is tied to the Wi-Fi address, so it probably ends, where one through
  LocalDevVPN went on.
- JIT while a location is set: each opens a direct tunnel with an RSD heartbeat
  of its own.

#### Port 49152 refused on iOS 27 (issues #56, #100)

Both reports: an iOS 27 iPhone with a pairing file it made itself, LocalDevVPN
up, and `tunnel_create_rppairing` to 10.7.0.1:49152 answered with a reset
(ECONNREFUSED, kind `RsdUnreachable`), so nothing on the iPhone accepted on that
port. #56 says pairing again didn't help. #100's log shows SideInstaller running
inside LiveContainer: its Live Activity failed with “Target does not include
NSSupportsLiveActivities plist key” and its continued-processing task with
BGTaskScheduler error 3 (not permitted), although the released 1.6.1 IPA has both
keys. LiveContainer's own Info.plist has neither. What that does to the tunnel is
unknown. Local Network permission isn't it: TN3179 counts VPN interfaces out of
local network privacy.

49152 is just the first port iOS hands out. On a Mac, rapportd holds it. On an
iPhone remotepairingd normally gets it, which is why StikDebug and SideInstaller
can dial it blind, but whatever binds first at boot wins. The iPhone advertises
its real listener as `_remotepairing._tcp` (pymobiledevice3 takes the port from
there), and a local browse sees the iPhone's own services (on a Mac, `dns-sd -B`
lists the Mac's own adverts on interface 1). So after a refused 49152,
`DeviceConnection.connectRemotePairing` calls
`NetworkStatus.ownRemotePairingAdvert` (NetServiceBrowser on the main run loop,
3 s at most; only a service resolving to one of this iPhone's own addresses
counts), logs what it found, and dials the advertised port when it's another one.
Side by Side never does this, since its listener isn't this iPhone's.
`_remotepairing._tcp` is in NSBonjourServices, and LiveContainer's plist lists it
too.

The refusal advice now reads `security.mac.amfi.developer_mode_status`
(`Engine.developerModeIsOn`): off says so plainly, on drops the “turn on
Developer Mode” advice and suggests pairing again, then a restart. Where the
sysctl can't be read, the old text stays. Problem reports list Developer Mode,
Device IP and whether SideInstaller runs inside LiveContainer.

Checked in the iPhone Duo simulator (2026-10-27), with a fake advert from
`dns-sd -R … _remotepairing._tcp local. 49170` and a hook dialling a closed port
first: the refusal, the lookup (“port 49170”), the second dial and the Developer
Mode text (the simulator reads the Mac's sysctl, 1) all behaved. Never run on an
iPhone: whether its own advert is seen from inside the app, whether the sysctl
can be read there, and whether either report's iPhone had moved its port.

**Knocking for the listener (2026-11-18).** That day siboot users with Developer
Mode on and LocalDevVPN connected were refused at 10.7.0.1:49152, while another
iPhone on the same Wi-Fi advertised `_remotepairing._tcp` on 55021. iOS hands
TCP ports out in order from 49152, not at random (`net.inet.tcp.randomize_ports`
is 0, as on a Mac), so remotepairingd's listener gets 49152 only when it binds
first; started later, it gets the next free one. siboot 0.19.1 knocks on the
other dynamic ports for it, and SideInstaller now does the same when 49152
refuses and the advert gives no port, or its port refuses too:
`DeviceConnection.knockForListener` calls `si_find_pairing_port`
(`rust-core/src/pairing_port.rs`, siboot's `reach`/`search`/`knock` from
`minis/src/preflight.rs`). In Rust rather than Swift because the answer that
counts is RPPairing's handshake, which idevice already speaks, and because the
search can be tested against loopback stand-ins there.

- It knocks on 49152–65535 except lockdownd's 62078 and the ports already
  refused, in order, 32 connections at a time: 2 s to connect, then 3 s for the
  answer to RPPairing's first message (`attemptPairVerify`, which only the
  listener answers). The first port that answers is dialled with
  `tunnel_create_rppairing_multihost`, as before.
- It stops after 64 connections in a row that neither refuse nor connect
  (LocalDevVPN went), once more than 48 ports take the connection without
  answering (another VPN or a proxy answers for the address), and after running
  out of descriptors or buffers 256 times. Each of those (EMFILE, ENFILE,
  ENOBUFS, EADDRNOTAVAIL, EAGAIN) halves the width, down to 4, and the port is
  knocked on again later.
- From a Mac over Wi-Fi, iOS refused all 16,382 closed ports in 24 s at 32
  wide, with no rate limiting (siboot's measurement).
- The port found, by the advert or the knock, is remembered
  (`movedListenerPort`) for the next connect in the same run of the app, which
  dials it first and falls back to 49152 when it refuses; an install connects at
  least twice. A restart, which moves the listener, ends the run too.
- Side by Side never knocks (`findsMovedPort` is false there): its listener is
  another iPhone's.
- The log gets a line when the knock starts, one at each quarter of the ports,
  and the result, like the advert lookup's:

      Knocking on this iPhone's other ports: found on port 55021 (RPPairing, wire protocol 26) after 5869 of 16381 ports, in 9.2 s.

  A search that finds nothing ends on the same refusal advice as before, for
  49152 or the advertised port.

Tested in rust-core: a fake listener that answers the handshake as the iPhone
does, one that takes the connection and says nothing, one that answers HTTP, and
closed ports, plus scripted knocks for each stop and the narrower retry. The
simulator build compiles the Swift side. Never run on an iPhone: how fast
LocalDevVPN carries 32 knocks at once, and whether the app's descriptor limit is
ever reached, are unmeasured.

**Probing before the dial (2026-11-18).** Only a refusal started the search,
and `tunnel_create_rppairing_multihost` has no time limit. So when something
else held 49152 and took the connection without a word, as the iPhone's other
listeners do, the dial waited for its handshake answer for ever; when it
answered something else, the dial failed as `TunnelFailurePairVerify`, whose
advice is to pair again, and Engine paired again once for nothing when the
pairing file was a reused one. Now, on this
iPhone (`findsMovedPort`), `connectRemotePairing` probes each port before it
dials it: `probeListener` calls `si_probe_pairing_port`, the knock with siboot's
first-dial limits, 8 s to connect and 10 s for the answer to `attemptPairVerify`
(the message the dial sends first: `RemotePairingClient::connect` starts with
it).

- Answered: dialled. Refused, or failed at once some other way (no route,
  EPERM, out of descriptors): dialled too, since the dial gets the same answer
  at once and its error says why, so the refusal handling and its advice stay
  as they were.
- Took the connection without answering as the listener, by saying nothing
  within 10 s or something else: not dialled, and passed over like a refused
  port. The remembered port falls back to 49152, 49152 goes on to the advert
  and the knock, and the knock skips it. When the listener is on no port, the
  error is `RsdUnreachable`, so nothing pairs again, with advice of its own:
  something at the address took the connection but didn't answer as the
  pairing port; check that LocalDevVPN is the VPN that's on and that Developer
  Mode is on, then restart the iPhone. A new string, in all nine tables.
  From iOS 27 the advice is another (2026-12-22, `takenAdvice`): close any
  other pairing app and tap “Regenerate” under Tools › Pairing, which is what
  brought the listener back in #182. Loopback and Developer Mode were on in
  #183, #208 and #220. It still doesn't pair again by itself: whether pairing
  always brings the listener back hasn't been tried on a device.
- Neither took nor refused the connection within 8 s: not dialled, and nothing
  else is tried. The error is the unreachable one (“Couldn't reach the device
  at … at all”), after 8 s where the dial waited for the OS to give up on the
  connect (`net.inet.tcp.keepinit`, 75 s on a Mac).
- A probe is logged only when the port doesn't answer, as in

      Port 49152 took the connection but didn't answer the RPPairing handshake within 10 s. This iPhone's remote pairing advertisement: …

  On the usual path it costs one more connection and round trip through
  LocalDevVPN before the dial: milliseconds.
- Side by Side isn't probed (`findsMovedPort` is false), so its dial still has
  no time limit.

Tested in rust-core with the same stand-ins: the probe's result and log line
for the RPPairing one, a closed port, the silent one and the HTTP one, the first
and second through the C call too, and the silence and failures from scripted
knocks. Never run on an iPhone. The dial comes milliseconds after the probe's
connection closes; siboot has probed before pairing since its first Open Minis
version (2026-11-10), and its 0.18.0 paired an iPhone, but its next connection
comes later.

## Resuming downloads

Every IPA download from GitHub — SideStore, LiveContainer + SideStore, the
LiveContainer mirror copy, a version picked under Advanced, Madeira's Actions
build — goes through `SideStoreDownloader.fetch`, which runs `ResumingDownload`
(since 2026-10-29; before, a single `URLSession.download` that started over on
any failure, retried twice by `perform`). Pasted links (`fetchDirect`) don't.

- One data task per attempt writes straight to a temp file. The start link
  (`github.com/<repo>/releases/download/…` or nightly.link) redirects to a
  signed storage URL (`response.url`), and a later attempt asks that URL for
  `Range: bytes=<saved>-`. When it refuses (expired), the next attempt goes back
  to the start link, the Range carried through the redirects, without a pause.
- The rest must be of the same file. A 206 has to start at the saved byte and
  carry the ETag the file began with; otherwise, and for a 200 or a 416, the
  saved part is dropped and the file starts over. `If-Range` is sent too, but
  GitHub's release storage ignores it: given a stale ETag it still answered
  206 (checked 2026-10-29), so the ETag comparison is what catches a nightly
  replaced mid-download.
- Until something has answered, it behaves as the download always did: a 60 s
  request timeout, a timeout fails at once (where GitHub is blocked, more waits
  would only multiply it), and a dropped or refused connection or a 5xx is
  tried again after 1 and 3 s. Once the file is arriving, the idle timeout is
  30 s and attempts in a row that get no new byte pause 2, 4, 8 and 15 s, then
  give up with the last error. An attempt that got new bytes pauses 1 s.
- A refusal that says when to come back (Retry-After, or GitHub's rate-limit
  headers) is passed on, not retried, as before. A 4xx from the start link (a
  missing asset: the API fallback takes over) fails at once, as does a TLS
  failure or any error `passing` doesn't list.
- The ETag ends up in the ledger, as before, so `unchangedDownload` still skips
  a file GitHub serves unchanged. The log's "HTTP 200 for … — N bytes, release
  …" line says 206 and "resumed n×" after a resume.

Release storage (`release-assets.githubusercontent.com`) answers Range through
both redirects with the asset's ETag; its links carried an expiry about 50
minutes out. Tested against a local server that drops, stalls, expires links
after one use, ignores or misplaces the Range, swaps the file's ETag, refuses
with 503 or 429 + Retry-After, never answers, or isn't there; and live against
SideStore, LiveContainer + SideStore and the mirror.

## Madeira

[Madeira](https://github.com/willfaust/Madeira) (Windows PC games through Wine and
FEX) is a fourth `InstallSource`. Four things differ from SideStore.

**The download.** Since 1.6.5 Madeira has both channels, like SideStore, but
only once upstream has a full release from 0.2.0 on
(`InstallSource.firstStableVersion`; `isStableRelease(tag:)` counts "v0.2.0",
"0.2.1" and "v1.0", not "v0.2.0-beta"). Until then `channels(stableReleased:)`
offers Nightly alone, so the picker stays hidden and Madeira installs its CI
build, as in 1.6.2–1.6.4. `Engine.checkStableRelease` asks GitHub whenever
Madeira is picked (`SideStoreDownloader.hasStableRelease`: one HEAD on
`releases/latest`, no API call) and keeps the answer in the `stableReleased`
default, so the picker shows straight away on the next launch; no answer keeps
what was known, and the answer isn't applied during a run. `latestAsset` also
refuses a stable download of an older release (`noRelease`).

Stable is upstream's newest full release: its tag is read off where
`github.com/willfaust/Madeira/releases/latest` redirects (no API call), and the
asset is named after it (`assetFileName(forTag:)`: `Madeira-0.1.3.ipa` on
`v0.1.3`), saved as `Madeira.ipa`; when that 404s, the releases API is asked,
as for the others. Nightly is the newest CI build of upstream's main branch
(`InstallSource.actionsBuild(.nightly)`): the `Madeira-ipa` artifact that
willfaust/Madeira's "Build IPA" workflow (`build.yml`) uploads on every push, a
zip holding `Madeira.ipa`. Upstream's newest release, 0.1.3, predates the
self-refresh (willfaust/Madeira#264, merged 28 October 2026) and lacks the
`MadeiraSigningAccountVersion` key, which is why Stable waits for 0.2.0. A
release without the key would be refreshed under Tools › Sideloaded apps like
any other app. In 1.6.2–1.6.4 Latest was the CI build and there was no channel
picker; before 1.6.2 Madeira came from releases of the fork FrizzleM/Madeira.

For Nightly: GitHub serves artifacts only to a signed-in account (the API's
`/zip` answers 401), so:
- One unauthenticated API call, `actions/artifacts?name=Madeira-ipa&per_page=100`,
  lists the uploads with each one's commit and the SHA-256 GitHub recorded
  (`digest`). Only runs of `main` in the repository itself count: pull requests
  upload the artifact too, and a fork's runs have the fork as head repository
  even from a branch named `main`. An upload without a digest is skipped. When
  the newest 100 uploads are all pull requests', `newestRunBuild` asks for the
  newest successful `main` run of the workflow, then its artifacts (two calls).
- The zip is downloaded through nightly.link
  (`nightly.link/<repo>/actions/artifacts/<id>.zip`), which redirects to the
  file in GitHub's own storage, and must match that digest before anything is
  kept, so nightly.link can't substitute a file. Mismatch: `unverifiedBuild`;
  nightly.link refusing or unreachable: `relayFailed`.
- `IPALibrary.extractIPA(fromArtifact:to:)` streams the IPA out of the zip
  (stored, as the workflow uploads it with `compression-level: 0`, or deflated)
  and the IPA is saved as `Madeira-nightly.ipa`. The ledger records the zip's
  digest as its ETag, so a later run that finds the same build skips the
  download. At launch, `IPALibrary.moveMadeiraCIBuildsToNightly` renames a CI
  build 1.6.2–1.6.4 saved under the stable names (`Madeira.ipa`,
  `Madeira (e96065a).ipa`) to the nightly ones, told apart by that bare 64-hex
  ETag (a release's is GitHub's quoted one).

The API's hourly limit (60 per address) applies, unlike the release downloads;
when it's hit, the download step falls back to the `Madeira-nightly.ipa` an
earlier run left, as for any failed download. GitHub's artifact storage was about 4×
slower than release downloads from here (0.8 against 3.6 MB/s on 28 October
2026, the same with four parallel ranges), so the 183 MB zip takes minutes;
the prefetch during pairing and sign-in hides part of it. Artifacts expire after
90 days without a push to `main`.

**Resuming.** A second run that evening crawled at 0.13 MB/s, then went
silent and failed on URLSession's 60 s idle timeout with half the file there.
Every download now resumes: see "Resuming downloads" below. For the artifact,
nightly.link's storage link is valid for ten minutes (`st`…`se`) and answers 403
once expired (checked on the real one), which sends the download back to
nightly.link for a new one.

Advanced lists the releases under Stable and, under Nightly, the `main` builds
from that same API call, one per commit, labelled with the short commit and
build date ("e96065a · 28 Oct 2026"); a picked one is saved as
`Madeira-nightly (e96065a).ipa`. Listing both costs two API calls
(`ReleaseCatalog(source:releases:builds:)`); pre-releases aren't offered, since
Nightly never installs one.
`minimumOSMajorVersion` stops a run below iOS 26, which Madeira's JIT helper
needs.

**Signing.** Madeira isn't ready to play without
`com.apple.developer.kernel.increased-memory-limit`. For it `si_sign_ipa` gets a
`memory_limit` of 1: isideload enables that capability on the app's App IDs
before the profile is requested, and signing fails if Apple refuses (other apps
get 2, which signs without it then) (`Engine.isMadeira` also catches a Madeira IPA imported as custom, or
refreshed from Documents, by its bundle id: `com.willfaust.madeora` or any id under
it, such as the `.test` one of a local development build). Its `MadeiraJITHelper.appex` is signed like every
extension here, with the main app's profile and entitlements, and renamed with the
app (`<id>.<team>.JITHelper`), which is how Madeira finds it. Madeira picks its
background task from `BGTaskSchedulerPermittedIdentifiers` by taking the first
entry ending in `.download.*`, so the rebased entries now go first (vendored
isideload README, change 9).

**The pairing file.** Madeira keeps it in its Keychain, which nothing outside can
write, but moves in a file it finds at `Documents/StikJIT/pairingFile.plist`
whenever it reads the pairing (`JITPairingFileStore.moveLegacyFile`, there for
its builds from before the Keychain). `MadeiraPairingHandoff` writes the RPPairing
record there, cut down to its own keys. Madeira refuses anything else and would
leave it lying in Documents, so a file without that record isn't written. A
failed hand-off doesn't fail the install: Madeira can pair itself on iOS 27. A
Madeira IPA imported as a custom IPA is recognised by its signed bundle id and
handled the same way.

**The refresh.** Madeira renews its own profile, so it doesn't depend on
SideInstaller staying installed. What it lacks is an Apple sign-in, and
`MadeiraSigningHandoff` gives it one without the password: `si_signing_account`
reads the session's `com.apple.gs.xcode.auth` token, its adsid, the team and the
anisette identity (identifier and `adi.pb`) — what SideStore's `AuthManager`
keeps to refresh from — and the engine adds the anisette servers a sign-in
tries that are on the same ADI library as the one in use (only those can use
that identity), the one in use first (HTTPS ones, six at most), so one server
going away doesn't strand Madeira. It goes
as a binary plist to `Library/Application Support/SigningAccount.plist` in
Madeira's container (not Documents, which Files shows), and only when the signed
bundle's Info.plist has `MadeiraSigningAccountVersion`, so a token is never left
in a build that won't take it in. Madeira moves it to its Keychain at launch,
then per refresh: anisette `v3/get_headers`, `listAppIds` (or `addAppId` once the
weekly App ID has run out, plus the Increased Memory Limit capability),
`downloadTeamProvisioningProfile`, and misagent over the RPPairing tunnel with
its pairing file. Because a re-registered App ID has no app group, `si_sign_ipa`
takes an `app_group` flag and Madeira is signed without one; otherwise its later
profiles would grant less than its signature claims. When Apple rejects the
token (expiry, or a password change), Madeira says to install again, which hands
over a new one. The token's real lifetime wasn't measured here: Apple states it
in the token, SideInstaller logs it at sign-in, and Madeira shows it.

The Madeira side is a patch on the fork (branch `sideinstaller-refresh`):
`SigningRefresh.swift`, one function in its Rust library, docs and checks.
SideInstaller itself no longer renews anything for Madeira beyond "Refresh all".

Verified on the Mac, 2026-10-11: the downloader against GitHub (tag from the
redirect, URL, ETag reuse, the version list); `IPALibrary.appInfo` on the real
`Madeira-0.1.3.ipa`; the vendored signer on that IPA with a test certificate and
profile (`codesign --verify --deep --strict` passes, bundle ids and task
identifiers as above, the entitlement present); the hand-over format through
both apps' code; and Madeira's portal client against a stubbed Apple. Not
verified, since they need the iPhone and an Apple ID: an install of Madeira,
Apple granting the capability, Madeira picking up the pairing file and the
sign-in, and a refresh in Madeira (Apple accepting the handed token, the tunnel,
misagent accepting the profile).

## AltStore

AltStore Classic is the fifth `InstallSource` (`.altStore`, 2026-11-10, on the
redesign branch), offered on the Install tab and in Side by Side.

**The download** isn't from GitHub, which only has a "Notarized" 2.3: it comes
from AltStore's own source, `https://apps.altstore.io` (it redirects to
`cdn.altstore.io/file/altstore/apps.json`), the list AltServer installs AltStore
from (`ALTDeviceManager+Installation.swift`, `altstoreSourceURL`). AltServer
takes the first listed version whose `minOSVersion` the device meets; so does
`SideStoreDownloader.listedVersions` (`InstallSource.feed`, `AltSourceFeed`),
with the target's iOS in Side by Side and this iPhone's on the Install tab. Only
`com.rileytestut.AltStore` is read: the beta is listed under `.Beta`, which the
vendored isideload doesn't treat as AltStore (no `ALTDeviceID`, certificate or
app group). Versions before 2.3 (no Remote AltServer, so a computer for
everything) are left out (`AltSourceFeed.oldestVersion`). Each listed version
carries a SHA-256, which the download must match (`DownloadError.unverifiedListing`);
the ledger keeps it as the file's ETag, so an unchanged listing reuses
`AltStore.ipa`. One channel, Stable; Advanced lists the other versions from the
same source (`ReleaseCatalog(listed:)`). Errors name AltStore's host, not GitHub
(`sourceUnreachable`, `sourceStatus`, `badSource`, `noListedVersion`), and the
"Bring the .ipa yourself" GitHub card isn't shown for it.

**The pairing file.** AltStore 2.3 read it from its bundle, sealed with the
certificate's machine ID (`ALTPairingFile.dat`, isideload change 9). On
2026-09-23 AltStore moved it (altstoreio/AltStore 5811912, in 2.3.1 and later):
AltServer now writes the RPPairing record, plain XML as idevice's
`rp_pairing_file_to_bytes` writes it, to `Documents/ALTPairingFile.plist` in
AltStore's container after the install, and AltStore takes it into its Keychain
when Remote AltServer is set up, which then skips pairing. The 2.3.3 binary has
`ALTPairingFile.plist` and no `ALTPairingFile.dat`. Step 8 does what AltServer
does (`AltStorePairingHandoff`: `identifier`, `private_key`, `public_key`,
`alt_irk`), and so does Side by Side's `setUp`. AltStore's `OnDeviceClient`
refuses a record without `private_key`, so a lockdown-only pairing file writes
nothing, and AltStore pairs during its Remote AltServer setup. The file is
optional, as for Madeira: failing to write it doesn't fail the install. Signing
still bundles the sealed copy for a 2.3 picked under Advanced. An imported
AltStore IPA is recognized (`IPALibrary.knownSource`) and set up the same way,
without the App ID popup a custom IPA gets.

Verified 2026-11-10: a Mac harness compiling `SideStoreDownloader.swift` and
the pairing types against the live source (list 2.3.3, 2.3.2, 2.3.1, 2.3;
iOS 17.0 gets `noListedVersion`; a real download matching the listed SHA-256;
the second run skipped; a wrong SHA-256 refused with nothing kept; the IPA
recognized as AltStore; the record split), and the simulator (picker, version
list, Side by Side choice). Not verified, since it needs the iPhone and an Apple
ID: signing and installing AltStore, and AltStore picking up the file.

## JIT

Tools › JIT (2026-11-23) turns JIT on the way StikDebug does, written from
StikDebug's source (`JITEnableContext.swift`, its scripts) in Swift on the
idevice FFI the app already links (`JIT.swift`, `JITView.swift`, the debugging
section of `DeviceConnection.swift`): no Rust change, every symbol was already
in the xcframework. Its tile sits between Pairing and Certificates.

**Pairing file.** With none on disk, Load apps and Enable JIT generate it on
iOS 27 before going on (`JITManager.ensurePairingFile`), through the Pairing
page's own manager (`PairingManager.shared.generateForPage`), so the same code
and Settings steps come up and closing them stops quietly. Developer Mode and
the tunnel are checked first, since JIT can't go on without them; opening the
page never pairs (its quiet load waits for a pairing file). Below iOS 27 the
connect reports the missing file, as on every Tools page.

**The recipe.** The page lists the apps whose entitlements have
`get-task-allow` (`JITApp`), which every development profile grants, so
whatever SideStore or SideInstaller signed. Enable JIT checks Developer Mode,
runs `ensurePairingConnection` and mounts the personalized disk image
(`Engine.prepareDeveloperDiskImage`, split out of location setup), then a
`JITSession` opens DVT (`remote_server_connect_rsd`, `process_control_new`) and
debugserver (`debug_proxy_connect_rsd`, `com.apple.internal.dt.remote.debugproxy`),
launches the app suspended (`process_control_launch_app`, KillExisting on, where
StikDebug passes false: an app checks for JIT as it starts, so a running copy
is restarted), acks twice, `QStartNoAckMode`, `vAttach;<pid>`. Up to iOS 18,
and from iOS 26 without TXM, `D` follows at once and JIT stays on until the app
quits.

**TXM.** From iOS 26 on A15/M2 and later (from iOS 27 everything but the A12Z
iPad Pros, as StikDebug's `hasTXM` has it; StikDebug's decimal model formula
also leaves out iPad14,1–14,4, A15 and M2, which `JITDevice` doesn't), a
debugged app still can't map writable and executable memory: it stops on a
breakpoint and the debugger prepares the region by writing a byte to each
16 KB page (`$M<addr>,1:69`, 128 written before their answers are read). The
debugger stays attached answering, in the ways StikDebug's scripts do, here in
Swift rather than JavaScriptCore (`JITProtocol`): universal (`brk #0xf00d`,
`x16` 0 detach, 1 prepare at `x0` or allocate with `_M<size>,rx`, address
back in `x0`; `#0x69` prepared when it names a region, else answered
0xE0000069 as universal.js does), legacy
(`brk #0x69` regions, then detach: 1 for UTM/DolphiniOS/Flycast/ARMSX2, 3 for
maciOS) and Geode (`#0x69`, `#0x70` copy ≤ 4 MB, `#0x71`). Auto picks by app
name from StikDebug's list (`JITApps`), then by the requests in the app's own
code, the universal calls for any other app on TXM; the menu under an app
overrides it (`jitModes` in UserDefaults).

**The app's own code** (2026-12-26, from siboot). `JITCodeScan` streams the
first slice's `__TEXT` out of the IPA the app was signed from and looks for
`brk #0xf00d` and `brk #0x69`. Legacy only when the legacy call is there alone;
LiveContainer is always universal, whatever its code has, since the apps it
opens decide. An app with no IPA in the library stays universal.

**In LiveContainer** (2026-12-26, from siboot). `LiveContainerApps.swift` reads
LiveContainer's apps over house_arrest, as its own `LCAppInfo.m` does, without
the hidden and locked ones and those in the app group. Opening one launches
LiveContainer suspended with `-selected <folder>`, which is what LiveContainer's
own JIT launch passes, so it opens the app without showing itself. An app it
never ran gets its data container first, as LiveContainer would make it: with
none, the launch goes to LiveContainer's own screen. Its Multitask windows are
separate `LiveProcess` processes, so a second DVT session lists processes every
0.25 s and each new window gets a debugserver connection of its own (one is kept
ready, since the window waits for nobody).
Differences from the scripts: a stop that isn't a known request passes its
signal on with `vCont;S<sig>:<tid>` and takes that reply as the next stop
(universal.js sends another `c` after it, dropping the stop), SIGINT/SIGSTOP
aren't passed, an unknown `brk` gets SIGTRAP passed so the app crashes as it
would without a debugger (the scripts loop on it), `#0x71` steps past the
breakpoint before detaching, and apps' own scripts (`x16 = 2`, `brk #0x68`)
aren't run, only logged. Since 2.8.0 a script of the user's own can answer in place of
all this (`JITScripts.swift`, [below](#from-baristore-2026-12-30)).

**Its own tunnel.** A session runs on its own thread over a second
`DeviceConnection`, as StikDebug opens a fresh tunnel per session: the shared
connection reconnects for every page action, which would end a session lasting
as long as the app runs. On the RPPairing route the session answers the RSD
heartbeat (`heartbeat_connect_rsd`, as StikDebug does while attached). On the
lockdown route the two connections share one lockdown heartbeat
(`acquireHeartbeat`/`releaseHeartbeat`, keyed by device IP, counted), since a
second heartbeat would close the tunnels opened under the first; with one
connection every connect still starts a fresh heartbeat, as before. Silent audio
(`KeepAlive`) keeps SideInstaller running while the app is in front: an app
waits at each request until the debugger answers. Quit ends a session with
`process_control_kill_app` from another thread, the one call that doesn't need
debugserver, which a thread waiting on `c` owns.

Verified 2026-11-23: the simulator build, unit tests for the packet parsing,
TXM detection and modes (`JITTests.swift`, run by `check-ios.sh`), and the page
in the simulator with a staged app list and a staged running session (a
`SIMHOOK_JIT` hook in a scratch snapshot, never committed). 2026-11-24, in the
iOS 27.2 simulator with the hook counting the tunnel as up: Load apps with no
pairing file put up the Pairing page's steps and started its pairing run
(the Live Activity came up), and closing them ended it with no error. Not
verified, since it needs an iPhone: a pairing that completes and goes on to
load the apps, everything that talks to debugserver or DVT, the TXM answers,
and the shared lockdown heartbeat.

## Mobile Data Mode (beta)

Built on branch `mobile-data-mode` (2026-11-27) to test which features it
works for, and merged into main the same day once it worked on the user's
iPhone (no per-feature results recorded). Before it, main only said to join
Wi-Fi when this happens (4f22ebb).

**Why.** While the iPhone is on mobile data and not on Wi-Fi, iOS keeps its
remote pairing listener closed, so every new connection LocalDevVPN carries
to 10.7.0.1:49152 is refused, on every port. In Airplane Mode (Wi-Fi off,
LocalDevVPN still connected) the listener is open, and a tunnel opened then
keeps working once mobile data is back. Both measured on an iPhone 16, iOS
27.2.1, on 2026-11-26: Location started in Airplane Mode, then moved and
reset with mobile data back. StikDebug's connection diagnosis gives the same
advice (`ConnectionDiagnostics.swift`, "Enable Airplane Mode").

**How.** `MobileDataMode.swift`:

- *Asking.* Whatever the user starts runs as an action
  (`MobileDataMode.run(feature)`, a task-local context that child tasks
  inherit). On mobile data only, the first new tunnel an action needs puts up
  the offer: Try Mobile Data Mode, or Use Wi-Fi or Hotspot Instead (Use Wi-Fi
  Instead where the hotspot is on and didn't do), which ends the action like
  Cancel. It also says those are the simpler way. The offer needs a loopback
  that goes on in Airplane Mode (`Loopback.App.worksInAirplaneMode`), LocalDevVPN
  or, since 2.8.0, Clash Mi: with no VPN on, the app asks for Wi-Fi or Personal
  Hotspot instead (see [A VPN-free route](#a-vpn-free-route-to-lockdownd-from-ldprobe)).
  A page's own quiet attempts (auto-scan, auto-load, the Location page's
  setup on open, Report a problem's crash logs) aren't actions and never ask; on
  mobile data only they skip unless a kept tunnel may be open. With Personal
  Hotspot on, the direct lockdown route comes first, and nothing is
  asked until a dial shows it doesn't open.
- *Airplane Mode on.* Before each new tunnel (`prepareNewTunnel`), the popup
  walks through Control Center. It carries on by itself once mobile data is
  gone and LocalDevVPN's route is still up, polling `NetworkStatus.links()`
  every 0.4 s, and says so if LocalDevVPN dropped. Wi-Fi coming on instead
  just carries on.
- *Airplane Mode off.* Before a step that needs the internet
  (`requireInternet`): the install's sign-in, download and signing, a refresh's
  sign-in and each app's signing, the disk image's download and its Apple
  personalization (TSS). It waits for mobile data and an internet path.
- *Kept tunnel.* From the first yes until Wi-Fi is back, `connect` reuses the
  open tunnel while lockdownd still answers through it
  (`DeviceConnection.keepsOpenTunnel`, `tunnelAnswers`) instead of dialling
  every time as on Wi-Fi. When the kept tunnel turns out closed (the dial is
  refused with `TunnelError.refusedOnMobileData`), the Engine asks for
  Airplane Mode again and dials once more (`Engine.openDeviceLink`).
- *Done.* When an action ends with Airplane Mode still on, a note says it can
  go off; it closes itself once the iPhone is online.

The popups sit in a window of their own above the app (`MobileDataOverlay`),
so they also show over the Settings and Report a problem sheets.

**Per feature.**

| Feature | New tunnels | Internet after |
|---|---|---|
| Install (incl. Sources, links, Shortcuts) | 1, plus 1 if the kept one closed before installing | sign-in, download, signing |
| Pairing this iPhone | the pairing host, then 1 | none; Bonjour in Airplane Mode is the unknown |
| Pairing › scan / write into apps | 1 | none |
| Location | 1 | the disk image's download and TSS, when it isn't on yet |
| JIT | 1 for the app list, 1 for the session's own tunnel | as Location |
| Sideloaded apps, Refresh | 1 | sign-in, signing |
| Crash logs, Developer Mode | 1 | none |
| Shortcuts | come forward first, then as the feature | as the feature |
| Side by Side | not offered: it talks to another iPhone over Wi-Fi | |

Every step logs under "Mobile Data Mode:", and each action ends with a line
counting its tunnels and Airplane Mode requests. Problem reports list mobile
data and Mobile Data Mode.

**Unknown until tested on the iPhone:** whether Clash Mi goes on in Airplane Mode
(see [Loopback](#loopback-wireguard)); whether a kept tunnel survives the
minutes of a sign-in with 2FA; whether new service connections inside a kept
tunnel work once mobile data is back, not just the session already open, as
Location showed; whether pairing can find SideInstaller with no Wi-Fi at all;
whether the JIT session's tunnel stays up when Airplane Mode goes off; and
whether `pdp_ip`'s IPv6 addresses linger in Airplane Mode, which would read as
mobile data still being on.

## Loopback (WireGuard)

Built on branch `loopback-vpn` (2026-12-10), for 2.5.0. LocalDevVPN was taken
down from the App Store in December 2026, and sing-box MT, tried first in
its place, is going too, so the loopback is WireGuard (App Store id
1441195209) now. LocalDevVPN keeps working where it's installed.

**Why WireGuard needs SideInstaller.** WireGuard only carries packets to a
peer; it can't hand them back. So SideInstaller is the peer, as SideStore's
em_proxy is: `rust-core/src/wireguard.rs` answers WireGuard at
127.0.0.1:51820 (its own Noise IK handshake, ChaCha20-Poly1305 transport, no
boringtun) and sends each IPv4 packet for 10.7.0.1 back with source and
destination swapped, ports untouched. Same keys as em_proxy, so
**Loopback.conf** (`si_wireguard_config`, shared from Settings › Backup connection and
sideinstaller.net/loopback) is SideStore.conf, with the tunnel at
10.7.0.10/24. siboot 2.3.0 runs the same server in Python.

**How.** `ios-app/Loopback.swift`:

- *Which app.* The route to Device IP goes through the tunnel's own address:
  10.7.0.10 is WireGuard, 10.7.0.0 or 10.7.1.1 LocalDevVPN, 172.19.0.1 Clash Mi
  (or another app on the same core), anything else a
  loopback this can't name (`Loopback.app(source:)`). A packet the server saw
  in the last 15 s also means WireGuard.
- *The server.* `WireGuardServer` is on while SideInstaller is in front or
  works in the background (a run, pairing, a kept location), and lets the port
  go otherwise, so SideStore's em_proxy (its **EMProxy (WireGuard) Server**
  toggle) or siboot can have it. When another app holds the port, the server
  tries again every 3 s and the backup's card becomes Close the other
  app (`Guides.wireGuardTaken`).
- *The check.* `si_loopback_check` connects to Device IP at a port
  SideInstaller listens on: the connection arrives only through the loopback.
- *Mobile Data Mode.* WireGuard pauses while the iPhone is offline, Airplane
  Mode included, so the mode isn't offered through it: on mobile data only,
  SideInstaller says to join Wi-Fi, and names Clash Mi. LocalDevVPN and Clash Mi
  get the offer.

**Clash Mi, for Mobile Data Mode (2026-12-30).** With LocalDevVPN gone, nobody new
could use the mode. [Clash Mi](https://github.com/KaringX/clashmi) (GPL-3.0, App
Store id 6744321968) runs mihomo, whose `loopback-address` hands packets back as
LocalDevVPN did; BariStore uses it so (`docs/loopback.yaml`). **On mobile data**,
under Settings › Backup connection, opens `clashmi://install-config` with an address
on this iPhone (`LocalShare`, `ClashMiProfile`), where Clash Mi fetches the profile
once the user taps Add.

- Read in its source, not seen on an iPhone: `loopback-address` isn't among the keys
  its own settings put over a profile's; it takes a profile over plain http from
  127.0.0.1; its tunnel is 172.19.0.1/30, and it carries every connection, sent on as
  it is (`MATCH,DIRECT`); nothing in its extension stops when the network goes.
- It stays the one for mobile data. On Wi-Fi the pages go on asking for WireGuard,
  which carries nothing but the loopback.
- Each Add makes another profile, since the address is new each time. Rejected: a file
  on sideinstaller.net, which wouldn't have a changed Device IP in it.

**Tested.** `cargo test --lib wireguard` against boringtun (Cloudflare's
WireGuard, what em_proxy and the WireGuard app run on) playing the app with
SideStore.conf's keys, through siboot's `wgpeer` (`WGPEER=…`): the handshake,
packets back swapped, a taken port. `ios-tests/LoopbackTests.swift` for the
address rules and the config. **Not yet run on an iPhone with WireGuard.**

## Running on a device (what you do)

1. Keep Wi-Fi or Personal Hotspot on. No VPN is needed; if SideInstaller can't connect by itself, it shows how to set up the backup (WireGuard with Loopback.conf, under Settings › Backup connection).
2. Build SideInstaller in Xcode (`./build-rust.sh && xcodegen generate`, then
   run on the device with your signing team).
3. In the app: type your Apple ID email + password and tap **Install
   SideStore**. The one-click flow runs every step in order — check the connection →
   pair (it shows a PIN to enter + tells you where) → connect → Apple ID sign-in
   (enter the 2FA code when prompted) → download → sign → install → write
   pairing file — with a progress bar and a contextual instruction card at each
   gate. When it finishes, follow the final card to trust the cert
   (Settings › General › VPN & Device Management) and open SideStore.
4. If a step stops, the card shows a plain-English reason; open **Advanced** to
   run any step individually and **Copy** the raw log (idevice FFI codes +
   isideload `Report`s) for debugging.

### UI (friend-ready)

The raw test harness was replaced by a guided installer (`ContentView.swift`):
one primary **Install SideStore** button drives the whole `Engine.runOneClick()`
orchestrator; per-step buttons + the log console moved into a collapsible
**Advanced** section. The one-click path and the per-step buttons call the same
async step cores in `Engine`, so they can never drift. State for the progress
bar/checklist (`Engine.stepStates`, `installProgress`, `pairingPIN`, `guide`)
is all `@Published`. Reused-pairing/sign-in/download are skipped when already
valid; a stale pairing file triggers one automatic re-pair before giving up.

#### Report a problem: GitHub's link limits (issue #100)

A new-issue link can't carry a file, and its length is capped twice (measured
2026-10-27 with curl): GitHub answers 414 from about 8 KB, and a browser that
isn't signed in (the in-app Safari keeps its own cookies) is redirected to
`/login?return_to=…`, which carries the whole link escaped again (each `%`, `&`,
`=`, `/` and `?` grows by two) and fails with GitHub's “Whoops, something went
wrong!” 500 from about 6.6 KB. The old 7,500-character cap hit that with an
ordinary log, and the saved report file was hardly ever attached (inside
LiveContainer it isn't under Files › SideInstaller at all).

`ProblemReport.issueDraft` now caps the sign-in link's length
(`signInLength`, 6,000) and puts the whole log in the issue. If it fits in the
link, it goes there. Otherwise the link carries the description, details, error and
the log's last lines, the rest is copied to the clipboard (log first, newest
lines kept, then a description or error the link had to cut, then crash logs,
within GitHub's 65,536-character body limit, counting line breaks twice), and an
alert says to paste it at the end of the issue, where the body says
“Paste below this line”. “Copy the full log” copies it again. A non-Latin
description can cost 15 sign-in characters a character, so the loop can cut the
description and error from the link entirely and the title to 30 characters.
Rust's `{:#?}` byte lists are put on one line by `LogRedactor` (a public key was
35 lines of #100), after the redaction rules.

## Honest status summary

Everything below the UI is real, wired end-to-end, and compiles for device +
sim. The pieces that need a physical device, LocalDevVPN, or a real Apple ID
(RPPairing PIN, loopback tunnel, Apple ID login/2FA, cert/profile creation,
signing, install, house_arrest write) are written but **unverified** — they
cannot run in this environment. No step fakes success; failures surface raw
errors in the log.

## Certificates › Import Certificate (2026-12-22, #222)

A fifth caller of `CertManager.runImport`, through `importCertificateFile`. It takes a .p12 alone,
for the Apple ID's own certificate; Settings › Signing › Import Certificate
(`CertificateImportSheet`) stays the path for a certificate with a provisioning profile. The
picker hands over a copy, so there is no security-scoped access. A wrong password and a file that
isn't a .p12 share one message, since the Rust core can't tell them apart. Not yet run on an
iPhone.

## Pause to switch VPNs (2026-12-22, #211)

Step order is unchanged, because the UDID comes from the device link and signing needs it, so the
link goes first and the user switches twice. Before the first pause the run awaits
`devicePreparation`, so nothing touches the device while Loopback is off. Before the second it
awaits the account hand-off, the last Apple call, then `ensureNetwork(holding: .install)` waits
for Loopback, and `install` opens the device link again as it always does. The mode is skipped
with an imported certificate and on mobile data alone, and `prestage` stays nil. Not yet run on an
iPhone.

## Refreshing with a profile only (2026-12-22, #209)

`Engine.refreshProfileOnly` runs before `performSign` when `profileOnlyRefresh` is on:
`si_fetch_profile`, then `ProfileRefresh.replacementProblem`, then `openDeviceLink`,
`misagent_install`, and `misagent_copy_all` again to confirm the new UUID is there. The old
profile is left on the device (until 2.8.0, see [below](#from-baristore-2026-12-30)). Every failure returns `.fullRefresh(reason:usedDeviceLink:)`, the
reason is logged, and the existing path runs unchanged; `requireInternet(.signing)` is asked again
if the device link was opened. Not yet run on an iPhone: `misagent_install` over the RSD tunnel,
and an app launching after the old profile's expiry with only the new one installed, are the two
things to confirm before the Beta badge comes off.

**On by default, and for the app stores too (2026-12-26).** siboot refreshes this way always, on
the same iPhones, and was much faster for it.

- `si_fetch_profile` no longer changes an App ID the team still has: it lists the App IDs and
  downloads the profile, as siboot does. It used to set the app group and Increased Memory Limit
  each time, which is wrong for SideStore, LiveContainer + SideStore (whose group is SideStore's)
  and Madeira (no group). An expired App ID is registered again with the group and memory limit the
  *current* profile grants, so one rule covers every app.
- That is what `alwaysReinstalled` guarded, so it is gone. What a full refresh renews inside an app
  store is its certificate, which `replacementProblem` already requires to be unchanged, and
  AltStore's sealed pairing file, which Tools › Pairing replaces. SideStore's own refresh, for
  itself included, installs profiles only. LiveContainer decides whether to sign a guest again by
  asking iOS about its signature, not by the profile in its bundle. SideStore reads its own expiry
  from that embedded profile, so it can show fewer days than it has until it refreshes itself.
- New refusals: a profile that grants *more* than the current one (an entitlement turned on under
  Tools › Entitlements needs the app signed with it, and a refresh used to bring that), and
  extensions with App IDs of their own (`SideloadedAppStatus.extensionProfiles`), whose profiles
  this wouldn't renew. SideInstaller signs extensions with the app's profile, so that is about apps
  another tool signed, or a SideStore that has refreshed itself.
- An IPA older than what's installed no longer forces the full refresh, which took an app that had
  updated itself back.
- A paid team's download can return the profile it already has; that doesn't last longer, so the
  app is signed again as before.

Run on an iPhone 16 on iOS 27.3.1 (2026-12-26, this change on top of main at 72e7bcd, over
LocalDevVPN): SideStore Nightly was refreshed in 1.9 s once signed in. `misagent_install` over the
RSD tunnel worked, `devicectl` lists the new profile beside the old ones with the same
entitlements, the app's bundle folder is the same as before, and SideStore opens. Still owed: an
app opening once its old profile has run out, an App ID registered again, and a refresh that falls
back to signing.

## Refresh all: SideInstaller's own copy goes last (2026-12-26, #268)

A daily automation running the Refresh All Apps shortcut on 2.7.1 ended every time with
"SideInstaller unexpectedly quit", though the refresh had worked. `startRefresh` ran the jobs in
the page's order and treated SideInstaller's own copy like any app. A full refresh of it installs
over the running app, and iOS ends the process as it replaces the app (what `Engine.install`
already notes for #194), so the shortcut never gets its result, and any job after it never runs.

- `SideloadedAppsManager.ownCopyLast` moves the job whose bundle ID is `Bundle.main`'s to the end.
  It's in `startRefresh`, so the page, My apps and both shortcuts get it.
- With a profile-only refresh (the default from 2.7.2) the app isn't replaced, so this matters
  only when the full refresh is needed: a newer IPA, another certificate, an imported one.
- Not done: answering Shortcuts before the app replaces itself. The result would have to be given
  before the last job has run. In that case the shortcut still reports that the app quit.
- Not seen on a device. The reporter's SideInstaller was last in the list already, so no app of
  theirs was skipped.
- The reporter then turned on profile-only refresh in 2.7.1: SideInstaller stayed open and 3 of 3
  apps were refreshed (LiveContainer signed again, the other two by profile), yet the shortcut
  still ended with "unknown error". So the app closing is one cause and not the only one. Not
  established: whether the action runs out of the time iOS gives one in the background. The
  refresh actions run there, kept alive by the silent audio, while the install actions open the
  app (`openAppWhenRun`). The iOS 27 SDK has `IntentCancellationReason.timeout` and
  `LongRunningIntent.performBackgroundTask`, which nothing here uses.

## A refresh signs only the app's own IPA, or none (2026-12-26)

A user refreshed a LiveContainer fork and got LiveContainer back. With the IPAs deleted, the
refresh was refused; with the fork's IPA kept, it worked. Two faults:

- `pair` matched an installed app to an IPA by bundle ID alone, newest first, and `installable()`
  kept one IPA per bundle ID. The fork has the original's bundle ID, so a LiveContainer downloaded
  later was taken for it. A higher version in that IPA even forced the full refresh, as an update.
  In 2.7.1 LiveContainer was signed again whatever the setting (`alwaysReinstalled`).
- A job needed an IPA, though a profile-only refresh uses it just to look for a newer version and
  for Customize.

Now `InstalledBuildLedger` notes, at each install and full refresh, the IPA's `contentID` (a hash of
the archive's file list, so a copy or a second import of it counts), its `line` (source and channel,
for the app's own downloads only) and what the signed Info.plist says (`BuildFacts`).
`OwnIPA.pick` gives a job that IPA, or a later download of the same line, or nothing. With no
record, or one the device contradicts (the app updated itself, or another tool replaced it), it
takes an IPA only when exactly one agrees on version and build, and on executable, Xcode, SDK and
Mac where both say.

- A job without an IPA gets a new profile whatever the setting. When that can't do, the error says
  to install the app again. When Apple or the device link failed, it's that error instead, since
  the next try may work.
- An imported certificate has no profile to fetch, so those jobs are left out with one picked.
- Lost on purpose: a newer IPA that was only imported, or that shares nothing but the bundle ID with
  an app from before the record, no longer updates the app. That is what replaced the fork.
- Rejected: IPAs that can't be deleted while their app is installed (the user's other idea). They
  can take hundreds of megabytes, the Files app deletes them anyway, and the wrong one could still
  be picked with both in storage.
- Left as it is: importing an app's IPA still replaces an earlier import with the same bundle ID
  (#192), so importing LiveContainer drops a fork's IPA. The fork then gets profiles only.
- siboot has neither fault: it keeps the path of each app's own IPA, and asks for a profile first.
- JIT had the first fault too (fixed 2026-12-27): Auto reads how an app asks for JIT in its IPA, and
  took the newest with its bundle ID, so a fork that makes the legacy call could be opened with the
  universal mode of the original. `JITManager.ownIPAs` goes through `OwnIPA` as the refresh does. An
  app with no IPA known to be its own, one that updated itself included, gets Auto's default, as an
  app with no IPA always did.
- Not run on an iPhone. The device's side of `BuildFacts` rests on installation_proxy's answer
  carrying the Info.plist keys; one it leaves out isn't compared.

## No pairing file for an unrecognised custom IPA (2026-12-22)

`performWritePairing` used to end, for a custom IPA that is none of the known builds, by writing
the whole pairing file to `Documents/ALTPairingFile.mobiledevicepairing` of whatever was
installed. `pairingIsOptional` only made a failed write harmless. An app that sets
`UIFileSharingEnabled` could count on getting the file, and with it this iPhone's developer
services, without the user being asked or told. `InstallSource.receivesPairingFile` now decides:
the four builds offered here always, a custom IPA only when its signed bundle id is SideStore's
or Madeira's (the two the step already recognised that way). Everything else returns before any
hand-off, with a log line pointing to Tools › Pairing, which stays the deliberate route.

Rejected for now: asking at install time whether the app should get the file, off by default. It
needs a popup, new strings and a run on a device. Not changed: an IPA that carries one of the
known bundle ids is still set up as that app, and the copy signing seals inside an AltStore
bundle is a separate path. A SideStore fork under another bundle id loses the automatic write
and is covered by Tools › Pairing when its name is "SideStore". Not yet run on an iPhone.

## Links in an IPA that lead out of the app (2026-12-22)

`extract_archive` checked where a link itself lands and then made it with whatever target the
archive gave. Signing writes `Info.plist`, `embedded.mobileprovision` and `ALTCertificate.p12` by
name into the app, following links, and the app is unpacked under SideInstaller's own container
(`tmp/<uuid>_extracted/Payload/X.app`), so `embedded.mobileprovision -> ../../../../Library/…`
had the profile written over a file of SideInstaller's. The upload read files through links too
(`DeviceConnection.bundleEntries`), so a link under any name sent its target's content to the
device as a file of the app.

Decided: a link is made only when reading its target shows it can't lead out
(`link_stays_inside`, isideload change 22): relative, every `..` before the first name, no more
of them than the folder the link is really in is deep. Everything else is left out with a
warning and the install goes on. `bundleEntries` leaves out a link that resolves outside the
bundle as well, for anything that reaches the upload another way.

Rejected: refusing the whole IPA. A link like that could never have worked once installed, so an
IPA with a stray one should install as it did. Rejected: resolving the target at extraction time
and keeping the link when it lands inside. A `..` after a name is followed from wherever that
name leads, and later entries and signing still add to the app, so what is inside when the link
is made can be outside afterwards. The cost is that an absolute target, or `a/../b`, is left out
even when it would have stayed inside. Neither is usual in an iOS bundle.

Not yet run on an iPhone. The Rust side has tests; the Swift branch has none, since
`bundleEntries` is private and needs a bundle on disk.

## Pair-verify without the fallback, and the Finished check (2026-12-22)

Two things in the RPPairing dial that were looser than they read.

`tunnel_create_rppairing_multihost` is documented as verify-only and the app calls it with no PIN
callback (`DeviceConnection`, to reuse a pairing file), but a file the device refused fell
through to `rpc.pair`, with PIN `000000`. Pair-verify doesn't prove who answered, so that pairing
would have been with whatever was listening on the address dialled. Decided: the fallback runs
only when a `pin_callback` is passed (idevice-ffi change 9). Without one the verification's own
error comes back as `TunnelFailurePairVerify`, the kind the app already handles with its own
re-pair or the pair-again advice. Rejected: removing the fallback for every caller, which would
change `RemotePairingClient::connect`'s behaviour for callers that do ask to pair.

What this leaves open: the device still isn't authenticated. `validate_pairing` doesn't check
the device's signature and the pairing file holds no device key, so something that answers
pair-verify without an error is accepted and knows the secret the TLS-PSK key comes from.
Closing that means keeping the device's key at pairing and checking it at every verify, which
changes the pairing file and needs a device.

The TLS-PSK client compared the server's Finished `verify_data` and went on when it didn't match
("continuing anyway"). The record MAC shows the peer holds the key; the `verify_data` is what
shows both ends saw the same handshake, cipher suite included. Decided: a mismatch is an error
(idevice change 13), reported by the dial as `TunnelFailureTlsHandshake`. A peer that follows
TLS 1.2 can't mismatch, and the device log of 2026-08-24 ("Tunnel dial") has
`Server Finished verified!`.

Tested without a device: `rust-core/src/pair_verify_tests.rs` dials a stand-in pairing service
that refuses the file, and `tls_psk.rs` plays back what OpenSSL 4.1.0's `s_server` sent for both
suites, as recorded and with other `verify_data`. Not yet run on an iPhone. Two things only a
device shows: whether anyone connects today only because the `000000` pairing succeeds after a
refused file (they would now get the pair-again advice), and whether any iOS version sends a
Finished that used to be ignored.

## Shortcuts: the pairing file actions ask first (2026-12-22)

Get Pairing File returned the file to whatever shortcut called it, with nothing on screen, and a
shortcut can send what it gets anywhere. Import Pairing File replaced the file in use without a
question, where a `sideinstaller://pairingFile` link asks. Decided: both get
`authenticationPolicy = .requiresAuthentication`, Get Pairing File calls `requestConfirmation`
every time, after the file is read and before it is returned, and Import Pairing File calls it
when a pairing file is already in use. The question is asked outside `Shortcuts.run`, because a
refusal throws and `run` would log and report it as a failure. Import Pairing File checks the
terms itself first (`Shortcuts.requireAcceptedTerms`), so the question isn't asked and then
turned down.

Rejected: a setting to allow the export without asking. An automation that needs the file
unattended is the case the question is for. Known gap: when the question is turned down, the log
has the action's name and no outcome line.

`requestConfirmation(result:)` and `authenticationPolicy` aren't used anywhere else in the app.
Not yet run on an iPhone: what the question looks like in Shortcuts, Siri and an automation, and
whether `.requiresAuthentication` behaves as the actions' descriptions say, are the things to
confirm.

## The release waits for the checks (2026-12-22)

`main` has no branch protection and a merge doesn't wait for `checks.yml`, whose macOS jobs are
often cancelled before a runner takes them. So `release-sideinstaller.yml` could build and
publish a commit that no check had passed for. Decided: before building, the release job reads
the commit's check runs and stops unless each of the three job names in `REQUIRED_CHECKS` has a
run that passed for that very commit. Any attempt that passed counts, so a later re-run that was
cancelled takes nothing away. A dry run skips the step, since it publishes nothing.

Rejected: branch protection with required checks, which is the owner's setting to make and would
also block merges while the macOS runners are short. Rejected: calling `checks.yml` from the
release (`workflow_call`), which adds the macOS queue to every release even when the commit is
already green.

What to keep in mind: the jobs are found by name, so a job renamed, added or removed in
`checks.yml` has to be changed in `REQUIRED_CHECKS` too (a comment in `checks.yml` says so), and
a job of the same name in another workflow would count. A pull request's run doesn't count for a
merge commit, which is another commit: the push run on `main` has to be green, or `checks` run
by hand on it. The step can't be tried by a pull request, since the release only starts by hand.
Its script was run on its own against commits of this repo (2026-12-22): it stops at `a723386`,
whose Rust and simulator jobs were cancelled, at a commit with no check runs and at a sha that
doesn't exist, and lets `527d4a6` through, where all three passed. Its first run inside the
workflow is the next release.

## The -29004 reports after 2.6.0 (2026-12-24)

Sixteen reports of GrandSlam -29004 at sign-in came in after 2.6.0 (#229–#236, #238,
#240–#244, #246, #247). Every one that names a version or whose log shows one is on 2.6.0 or
older, which kept the identity Apple had refused and sent it through every server sharing it.
#231 names the error in its own words and not in its short log. #233, on 2.0.1 and then on "the
latest version", shows only the Windows server failing, the last one Auto tries, and is placed
here by that and by its date. #247 is a second filing of #246. 2.7.0 makes a new identity when
one is refused (`MAX_IDENTITIES` in isideload's `apple_account.rs`, the stop after two servers in
`AnisetteServer.AppleRefusals`), so none of them needed new code for the cause.

One thing changed. With a server picked in Settings (#235, #236) only that server's six
identities are tried, and `anisetteSignInFailure` returned the -29004 message before the branch
that adds the Auto sentence to a picked server's other failures. Decided: the -29004 message of
a picked server ends with that same sentence, already in all nine tables, and not a new string.
With Auto on it's unchanged.

Rejected: taking win.ani.sidestore.io (502 in these logs) or lillq's server (404) off the list.
Both were down, not wrong: a server that's down costs Auto one failed try and it goes on, the
Windows one is tried last, and lillq's, since 2.7.0, after the Mac servers and is kept for when
it comes back. Rejected: a message for HTTP 403 from Apple's developer services (#237). That
text is siboot's, the report has no log, and nothing shows SideInstaller's own signing getting
that answer, so the advice would be a guess. Rejected: an in-app way for 2.6.0 to get 2.7.0. No
code in a newer build runs on the iPhone that needs it: the old version's banner reads
`/releases/latest`, which leaves out a pre-release, and its "Sign it with your Apple ID" needs
the sign-in that fails. What reaches those people is 2.7.0 becoming the regular release, which
the banner then offers, and until then the README's "Sign-in stops at error -29004".

That README section lists two ways that need no sign-in in the old version: an enterprise-signed
build from the install page, once it carries 2.7.0, and the release IPA in LiveContainer. The
install page's first way is siboot, which signs in to Apple by itself, so the section points at
the certificates under Legacy and not at the page as a whole. It names no computer sideloader as
a way through: iLoader signs in through isideload and the same servers, has the same reports
since 22 December (its #1591, #1600, #1608) and no release after 2.4.5 of 13 December.

Not run on an iPhone: the message of a picked server, and neither of the README's two ways.
## The Mach-O editor bounds what it reads from the file (2026-12-24)

Offsets read from the file are bounded where they are read. A 64-bit value goes through
`Int(exactly:)`, and every range check compares against what is left of the data (`size <= count -
start`) so no sum can overflow. Malformed input keeps the results callers already handle (nothing
listed, `.noARM64`, the file unchanged) and adds no error type. Two choices: a dylib command under
24 bytes is copied as it is by `changeDylibPaths`, since it has no timestamp and versions to carry
over; a segment whose file offset or size does not fit an `Int` makes `firstDataOffset` return nil,
so growing the load commands fails with `noRoom`. Skipping that segment and using the others was
rejected: a huge size on a low offset could let the commands grow into data. Tried on macOS only,
with headers built byte by byte (`ios-tests/MachOEditorTests.swift`); not yet run on an iPhone.

## A re-sign handover that stopped halfway (2026-12-24)

It is cleaned up from both sides. `Engine.handOver` removes the files it started to write when a
write fails. `SelfResign.takeHandoff` removes handover files that have no info plist beside them
only when they were written more than `SelfResign.handoffGrace` (five minutes) ago. Removing them
at once was rejected: the info plist is written last, so a new copy opened while the old one is
still writing would delete the certificate from under a handover that then completes, and the user
would have to re-sign. Both copies are on the same iPhone, so the file dates and the clock agree; a
date further in the future than the grace period (clock set back) or no date counts as left behind.
Still open: the files of a completed handover stay in Documents until the new copy is first opened.
Not yet run on an iPhone.

## Links in the log lose their query (2026-12-24)

Log redaction takes a link's whole query and fragment out instead of adding more parameter names to
the key list. Signed links name their secret differently on every host (access_token,
X-Amz-Signature, rlkey, sig, key), so a list is always one name behind; nothing in a query is
needed to debug a download, while scheme, host, port and path are and stay. Userinfo before the
host is dropped by the same rule, which has to run before the email rule: that one read `pass@host`
as an address and kept part of the password. A quote or an angle bracket ends the host and the
path, so links listed in quotes are each read alone, but a query runs to the next whitespace or
`"`: an apostrophe is legal there and what follows it is still the secret. A second rule takes out
a `?name=value` that follows other text, for a link written without its scheme or with a space or
an apostrophe in its path; the cost is that a sentence like `work?yes=no` loses its tail. Both
patterns are flat, with a bounded scheme and name length, for the same ICU reasons as the
number-list rule. Rejected: extending `secretKeys`. A report's description and MetricKit JSON go
through `LogRedactor.redact` as well, since they reach the same public issue as the log. Still
logged whole: a secret that sits in a link's path, and a custom anisette server's address.

## The version check matches the deployment target (2026-12-24)

`Engine.minimumTunnelOSMajorVersion` was 18 from the commit that made 18 the floor (ea572f1) and
was not lowered when the deployment target went to 17.4, so iOS 17.4 to 17.x installed the app and
was then refused. The floor is now `Engine.minimumTunnelOS` (17.4), compared with its minor version
in `Engine.runsTunnel(on:)`. The other way to make code and documents agree was to raise README,
project.yml and the changelog back to iOS 18; that was rejected because every other record here
(deployment target, compatibility table, the changelog line "installs on iOS 17.4 and later, down
from iOS 18") says 17.4 is intended. With the floor equal to the deployment target the check passes
on every iPhone the app launches on; it and the requirement card are kept for the day the two
differ again. Not yet run on an iPhone with iOS 17.4 to 17.x.

## Install links the app writes itself (2026-12-24)

The Sources page goes through `DeepLink.installLink(for:)`, which escapes everything but letters
and digits in the address. `URLComponents.queryItems` leaves `://` and `?` in a value, and
`DeepLink.unencodedLink` takes a link with both for one whose sender didn't encode it and keeps its
text as written, escapes included. The reader was left alone because hand-written links from other
senders depend on it (DeepLinkTests). Handing Engine the parsed `.install(URL)` without a text
round trip was not done because it would touch receiveLink's popup flow.

## One row per Apple ID (2026-12-24)

Teams and the saved Apple session are kept by email, not by account id, so two rows with one email
share them. An edit into another saved account's email merges into that account rather than being
refused: no new string in nine languages, and the user's intent (this email, this password, active)
is met. Editing either row of a double left by an earlier version merges the two the same way.
Removing an account forgets the session and team only when no other saved account has the same
email, so doubles left by earlier versions can also be cleaned up by removing one.

## The IPA's hash: in the source and on the run page (2026-12-24)

The releases API gives every asset a `digest` (`sha256:<hex>`; v2.5.0 to v2.7.0 have it, and
v2.6.0's equals `shasum -a 256` of the downloaded file). `scripts/update_altsource.py` copies it
into the version entry as `sha256` when it is a whole SHA-256 and drops the key otherwise, so a
hash never outlives its file. AltStore and SideStore both read that key and refuse a download whose
hash differs (`verifyHash` in each one's `VerifyAppOperation.swift`, read on 2026-12-24), so an IPA
replaced on a release stops installing from the source until the next source update (every 6 hours)
lists the new hash. The release workflow compares GitHub's digest with the hash of the IPA it built
and fails on a difference, after the release is published: the failure stops the signing and source
jobs, and the release has to be deleted by hand. Not done: the hash is not in the release notes,
because they become the source's description and the in-app notes; no second asset, because
SideInstaller-Signed and siboot pick the release's files and couldn't be checked from here. Left
for the owner: immutable releases (a repository setting) and a check of the download in
UpdateChecker.

## Imported certificates: the bundle ID under an explicit App ID (2026-12-24)

An app signed with an imported certificate keeps its own bundle ID in every case but one. Under the
team's wildcard (`TEAMID.*`) each bundle gets its own `application-identifier`. Under a narrower
wildcard (`com.example.*`) an app outside it goes under it whole, as `com.example.<its bundle ID>`:
the one case where the bundle ID changes. Under an explicit App ID the app is not renamed to the
profile's bundle ID: it and its extensions are signed with the profile's `application-identifier`
as it is, which is how Feather, ESign and KSign sign through zsign. Renaming would make every app
signed with a store's single-App-ID certificate the same app to iOS, each install replacing the
last; keeping the bundle ID lets any number install side by side (`bundle_id_for` in
`rust-core/src/identity.rs`). The module doc and `sideinstaller.h` said the opposite until now; the
code and its test (`one.bundle_id_for("org.other.app") == "org.other.app"`) were already this way.

## The C header is checked against the Rust functions (2026-12-24)

`rust-core/include/sideinstaller.h` stays hand-written. `scripts/check_ffi_header.py` compares it
with every `extern "C" fn si_*` in `rust-core/src`: same functions, same parameter names in the
same order. It runs in the Translations job of the checks workflow, so the release gate covers it.
Generating the header with cbindgen, as idevice-ffi does, would also compare types, but it would
replace the header's comments and layout and could only be verified in CI; the script runs anywhere
with python3. Types are not compared, so the header has to use the Rust parameter names, and a
function pointer has to go through a typedef (the script refuses one written in place).

## Sign-in names the app, and offers twenty identities (2026-12-25)

Since 25 December Apple answers GrandSlam's `init` with -20970 for Apple IDs that are right (#255 to
#258, now #260). It does so when the request doesn't name the app it comes from, and then doesn't
look at the account at all. The measurements are in `rust-core/vendor/isideload/README.md`, change 2.
Decided: `init` and `complete` name SideInstaller (`app_headers` in isideload's `apple_account.rs`).
With the name Apple answers about the anisette identity again, and it took only 27 of 326 new ones
that day, so `MAX_IDENTITIES` went from 6 to 20.

Rejected: the name of an app of Apple's. Any name works, so it's our own. Rejected: the name in every
request of the sign-in. The token request and the 2FA pages answer a made-up account the same without
it, and one of the token request's errors is "Invalid Requester (person or application)".

What to keep in mind: an identity takes 3 to 4 seconds, so a sign-in takes about 40 seconds on
average and two and a half minutes at most. With Auto about one in 30 still ends with -29004, with a
picked server about one in six. Cancel takes effect between servers only (`si_apple_signin` can't be
stopped), so it can take over a minute; stopping between identities needs a cancel like pairing's
`PairCancel`. An address with a typo still gets -20970, so its message stays.

The same change in siboot signed in with a real account on a Mac (2026-12-25, its owner's report).
SideInstaller's own sign-in was tried with made-up accounts only, and not yet on an iPhone.

## Parity with siboot (2026-12-26)

Every feature only one of the two apps had was looked at, and ported where the platform allows it.
siboot's side is in its `ashell/README.md`. What came here:

- **Developer portal** (`portal.rs`, `si_portal`, `DeveloperPortal*.swift`). One FFI call that takes
  and returns JSON, rather than one per request: there are 17. It runs over the Certificates page's
  sign-in (`CertManager.askPortal`), so opening it doesn't sign in twice. Apple replaces an App ID's
  groups with the ones sent, and its lists don't say which it has, so they're read from its profile
  before they can be changed.
- **Client config** (`client_config.rs`, `AnisetteClientConfig*.swift`, isideload change 23). The
  fields and the file are SideStore's. An identity belongs to the device it was provisioned as
  (-22410 otherwise), so another client info, device ID, local user ID or serial number gets one of
  its own and the saved sign-ins are dropped; the rest changes nothing about the identity.
- **JIT** in LiveContainer, by the app's code, and from Shortcuts: see "JIT" above.
- **Sources**: `releaseChannels`, screenshots, two more tries, and the last answer kept in Caches.
  A beta track is never offered as an update: its versions don't compare with the stable ones.
- **My apps › Refresh them every day with Shortcuts**, the steps for an automation.

Rejected: a **Stable** channel for SideStore and LiveContainer + SideStore, which siboot has. It was
taken out here in 2.6.0 on purpose.

Verified: unit tests (`DeveloperPortalTests`, `AnisetteClientConfigTests`, `JITTests`,
`SourcesTests`; in Rust `portal.rs`, `client_config.rs` and isideload's anisette tests), and each new
page in the iOS 27.3 simulator with staged data from a scratch copy; Sources with SideStore's and
LiveContainer's real sources. Not verified: nothing was sent to Apple, so no portal request and no
sign-in with a client config; and nothing ran on an iPhone, so no launch into LiveContainer, no
window and no container made for a first run.

## Source updates by build and marketing version (2026-12-26, #266)

`SourceListing.update` compares `version` with the installed `CFBundleShortVersionString` first, as
before. Only when the two are the same text does it go on to `buildVersion`, against the installed
`CFBundleVersion`, and then to `marketingVersion`. AltStore's source format lets the marketing
version be anything (faq.altstore.io/developers/make-a-source, read on 2026-12-26) and it isn't in
the IPA, so it is compared with that of the release that was installed. `SourceReleaseLedger` notes
the release of each IPA downloaded from the Sources page, by the file's fingerprint as
`DownloadLedger` does, and once it is installed, by bundle ID.

- With no record, no marketing version on one side, or a record from another source, the marketing
  version makes no update. Rejected: comparing it with the installed version instead. A source may
  number the two differently, and apps installed until now would show updates that aren't.
- The release recorded as installed is never an update. Otherwise a source whose `buildVersion`
  isn't its IPA's, or an app whose version Customize changed, would be offered the same one forever.
- Only dotted numbers are compared: "1.3 (4)" or a name has no order here.
- An install from any other IPA clears the record. One by another tool can't be seen: if it leaves
  version and build the same, the update stays until the app is installed from Sources.

Not yet run on an iPhone.

## Apple refuses the serial number `C02000000000` (2027-01-01)

Since about 03:20 UTC on 1 January Apple answers every sign-in that sends it with -20970, whatever the
address. Measured through ani.iloader.app with an empty address, which gets -80002 once Apple reads the
request: -20970 with the old number, -80002 with `C02000010000` (iLoader 2.4.9's), and -80002 as well for
an identity made with the old number that sends the new one. So it's the number, not the identity.

Decided: `PROVISIONING_SERIAL` and `SideStoreAnisetteHandoff.serialNumber` are `C02000010000`. A full
sign-in passes over identities made with an older one (`retired_serial`) and leaves them stored, for the
saved token one may have. SideStore is never left with the old number or given it, even when it's been
opened: with it every sign-in fails, and its identity signs in with the new one. Newer SideStore builds
aren't handed SideInstaller's identity, so otherwise they'd have kept it.

One typed by hand in the client config is sent as it is, and -20970 then says to look there.

Not verified: a real account, an iPhone, and whether the developer services still take a saved token sent
with the old number (if they don't, SideInstaller signs in again).

## New anisette identities have a serial number (2026-12-28)

SideStore's users got past -29004 by saving the serial number `C02000000000` and making a new identity
(SideStore #1862), and iLoader 2.4.7 sends it too. Measured here with made-up accounts: Apple took 30 of 30
identities made with it and 4 of 105 made without. What counts is the two provisioning requests; sent at
sign-in only, it changes nothing. The measurements are in `rust-core/vendor/isideload/README.md`, change 2.

Decided: new identities are made with it, and each signs in with the one it was made with, which it keeps
(`AnisetteState::serial_number`). The ones from before have none and go on without, so the update asks
nobody for a new code. After two refusals in a sign-in, of an identity or of the provisioning itself, the
rest are made without: every sideloader sends the same number, so Apple can stop taking it.
`MAX_IDENTITIES` stays at 20 for that day.

SideStore signs in with SideInstaller's identity where `Account.sideconf` is handed over, and its serial
number is set to that one's. Newer builds get no such file and make their own, so a SideStore that has
never been opened gets `C02000000000`. One opened before may be signed in with an identity made without,
so it's left alone, and the README has the steps for it.

Rejected: a different made-up number for each identity. It could be a real person's Mac; this one can't,
as the fourth character of a 12-character one is always a letter. Rejected: leaving it out at sign-in, as
Sidelight does. Apple's first answer is the same, but the sign-ins with real accounts we know of (iLoader,
SideStore) sent it in both, and Apple can refuse an identity that signs in as another device than it was
made as (-22410). Rejected: making it the client config's own value (`Field.ownValue`). Whoever typed it in
2.7.2 would be signed out.

What to keep in mind: the serial number is in the client config's lines for the device (`ClientConfig::device`)
only when it's set by hand. Typing `C02000000000` there still counts as another device and makes a new identity.

Not verified: a real account with an identity made this way (a made-up one gets as far as the first answer),
SideStore after a hand-over, Madeira, which gets the identity without its serial number, and an iPhone.

## Sources as a tab, one source at a time, and what location spoofing can't hide (2026-12-29)

Three requests from a user.

**Sources is a tab** and is no longer in Tools: one place for it, and five tabs is the most an iPhone
shows without a More tab. The update count moved from the tile to the tab. `RootView` asks for it on
every redraw, so `SourcesManager.updateCount` keeps the last count until a source, the installed apps or
the recorded releases change.

**The filter** (`pickedSource`, read through `shownSource`) lasts until SideInstaller closes; kept longer,
apps would seem to be missing at the next launch. Updates are listed from every source whatever is picked,
to match the number on the tab. A picked source with no apps to list counts as none picked. The menu is a
`Picker`, not `Toggle`s: `SoundingToggleStyle` is set on the whole app and draws a `.switch`, which leaves
a toggle in a menu disabled.

**Location spoofing** goes through DVT's location simulation, as Xcode does. Apple documents that Core
Location sets `CLLocationSourceInformation.isSimulatedBySoftware` for on-device software simulation, and that
an app may reject such a location. Developers report it true with Xcode's simulation, and false or missing
with some desktop tools (Apple forums, threads 803179 and 706056). PalmHR publishes nothing on what it
checks, so that it goes by this mark is likely, not known. Decided: say so on the page and in the README.
Rejected: a way around it. The mark is set by iOS, so it would take changing the other app, and for an
attendance app that is falsifying a work record.

Verified in the iOS 27.3 simulator (iPhone SE) with four live sources: the tab, the filter, and the note in
English, French and Japanese. Not verified: the mark itself on an iPhone, PalmHR, and the number on the tab
with a real update.

## From BariStore (2026-12-30)

The user had [BariStore](https://github.com/barismd/BariStore) (MIT, 1.7.5) compared with SideInstaller and
siboot, and asked for everything it had that they lacked, but for its plug-in modules, its supporters list and
its exit screen. siboot has the same in Python (its `ashell/README.md`), and most of what's here was ported
from there. The Rust side is isideload's changes 24 and 25, idevice's 15 and 16 and apple-codesign-quick's 3.

**What an app was signed as is kept** with its build (`InstalledBuild.signing`, an `AppSigning`), and signing it
again repeats it: the App ID it took, its extensions' App IDs, its app groups, which copy of LiveContainer it
is, and when its Watch app runs out. An install that changes one of these is a new choice; a refresh never is.

**App IDs** (`AppSigning.swift`). With `app_id` in `si_sign_ipa`'s options an app takes an App ID the team has.

- One is free when no installed app has it or is the app its extension belonged to. That needs the iPhone's
  list of apps, so nothing is offered without it. Apps on other devices are only known from what
  SideInstaller noted itself (`OtherDeviceApps`: Side by Side's and the Apple TV's).
- SideStore and the others that sign themselves again can't take one: they'd register their own and install a
  second copy (`AppIDUse.renewsItself`).
- Extensions go on sharing the app's profile. An App ID each is offered when iOS refuses the app for something
  that can cause (`EngineError.extensionsRefused`), and under Customize. Rejected: one each for every app, as
  AltStore does. It is what makes free Apple IDs run out. Not offered for a refused certificate (0xe8008018) or a
  banned profile (0xe8008024, `Engine.isBannedProfile`): both are refused whatever the app holds. That another Apple
  ID gets past a banned profile is what a few people reported on Apple's forums, so the message says "probably". Never
  seen on a device here.
- An app keeps all the app groups it was signed with, each with the team after it. LiveContainer gets its own
  alone: with SideStore's too, it would keep its shared apps in whichever has an Apps folder.

**Refreshing.** Jobs are grouped by the saved Apple ID that signs for their team (`SideloadedAppsManager.signers`).
Superseded profiles go only on a free team, for the same App ID, when the newest has every certificate and
entitlement of the old one (`ProfileRefresh.superseded`). A missing IPA is fetched from the release it was
installed from, or the same version in another source, and has to pass `OwnIPA` like any other
(`SourceDownloads`). **Update all** is a refresh whose jobs bring an IPA to download.

**LiveContainer.** `LiveContainerInstall` serves the imported IPA on 127.0.0.1 and opens
`livecontainer://install?url=`; a source's IPA goes by its own link. Copies 2 and 3 are made from its IPA the way
it makes them itself (`LiveContainerCopy`), and need the first one there, whose app groups they get.

**JIT.** `JITScripts` runs a script in JavaScriptCore with the functions StikDebug gives it, on the session's own
debugserver connection. It attaches and detaches by itself, so the modes' own handling stays out of it. A Home
Screen icon is a Web Clip in a configuration profile (`HomeScreenIcon`): iOS has no other way for an app to put
one there. It opens `sideinstaller://jit?app=`, the one link that never asks.

**Apple Watch** (`AppleWatch.swift`, `rust-core/src/watch.rs`). watchOS takes a free team's Watch app only from an
installer it trusts, not from the iPhone's copy, so it goes through `companion_proxy` with a pairing of its own,
after [WatchBridge](https://github.com/AdminZachary/WatchBridge) (MIT). It can't be given a new profile alone, so
a refresh signs and sends it again once it has less than 4 days left. Off by default: it takes at least one App
ID more, most often two, and a minute or more.

**Apple TV** (`AppleTV*.swift`, `rust-core/src/tv.rs`). Pairing with a typed code, then a tunnel straight to it, with
no loopback in between.

- The code's length, Developer Mode and the trust question aren't settled by any source found, so the field
  takes any length and the last two are hints, never a stop.
- Whether an Apple TV proves itself with the key it paired with is noted at the first connection, and asked for
  from then on only if it did, since none was seen doing it.
- Its page is pushed, not a sheet: a sign-in may ask for a code, and `RootView`'s sheet for that can't come up
  over another one.
- An install, a refresh and the Apple TV share one Apple session, so only one of them works at a time
  (`Engine.signingIsBusy`).

**Sources.** News, import and export as plain links, order, and sources left out (`off`), which keep their place.
The built-in source can be moved, not removed or turned off. An app of a source that's off has no updates.

**Proxy** (`WebProxy.swift`, `rust-core/src/proxy.rs`). `Web.session` for everything in Swift, `si_proxy_set` for
Rust. All of it is in the keychain, since the password is. `AsyncImage` can't be given a session, so icons and
screenshots go through `IconThumbnails` and `WebImage`. Changing the proxy drops the Apple sessions: their
connections were made without it.

**Languages.** Dutch, Russian, Arabic and Traditional Chinese, as Taiwan writes it. No native speaker has read them.
Arabic runs from the right, and iOS doesn't turn the app around, since its bundle is in English only:
`LayoutDirection.swift` does, in the root view's environment and in the scene's traits (sheets, alerts, the tab bar).
For a new screen:

- An arrow that shows the way is `chevron.forward` or `arrow.up.forward`. The `.right` ones don't turn around.
- Codes, hex codes and the log are `.alwaysLeftToRight()`: a view per digit would come out in reverse.
- A text field takes `.startsWithLanguage()`. SwiftUI leaves an empty one's text on the left.
- Several facts on one line go through `Localizer.line`, "1.4 → 1.5" through `Localizer.change`, a size through
  `Localizer.size`. `L` keeps the text put into it in its own order.
- An Arabic text that would open with a Latin name has U+200F first. A test checks it.
- `L("Value|None")` is "None" as a value. Alone, it's the button that takes every tick off.

**Verified:** the unit tests of each (`AppSigningTests`, `AppUpdatesTests`, `AppleWatchTests`, `AppleTVTests`,
`LiveContainerCopyTests`, `JITScriptsTests`, `LocalShareTests`, `WebProxyTests`, `LoopbackTests`, `SourcesTests`), the
Rust ones, and every new page in the iOS 27.3 simulator with made-up data, from a scratch copy, in Italian, Arabic and
Russian. A Watch app signed here passes `codesign --verify --strict` on a Mac. Pairing with an Apple TV was run against a stand-in made of Apple's own
pairing code (`CUPairingSession`), the Watch's installer against one of ours.

**Not verified: none of it has run on an iPhone, an Apple Watch or an Apple TV, or with a real Apple ID.** The
ones most likely to surprise: iOS taking an app under another app's App ID, the Watch's Trust question, the
tunnel to an Apple TV after pairing (`tv::connect`), whether Safari inside the app takes a profile from
127.0.0.1, a copy made from LiveContainer's real IPA, a real proxy, and Clash Mi in Airplane Mode.

## Loopback through a router (2027-01-01, #293)

Some routers can send connections to Device IP (usually `10.7.0.1`) back to the iPhone that
opened them. With WireGuard those connections stay on the phone. With a router they leave it,
and a gateway could return the probe but answer the pairing ports itself. That's why this is
off by default and the switch says to use it only on a network you control.

The switch remembers one network, the outgoing interface and IPv4 subnet on the route to
Device IP. A new DHCP lease on that subnet keeps the choice. A different interface or subnet
turns the switch off until you return, and enabling it there replaces the saved network.
Two networks using the same interface and subnet look alike.

With no loopback VPN, `si_loopback_check` listens on a temporary port, dials Device IP at that
port and waits up to 500 ms for the connection to come back from Device IP. The status check
shares an in-flight probe and caches either answer for 5 s. A change of source address,
network or Device IP invalidates it. A successful LAN check never marks a VPN as on.

The device queue remembers the restriction before trying the direct route, but only probes when
it needs the LAN backup, waiting up to 1.5 s so one lost packet doesn't fail it. It rechecks
the route before pairing retries and before keeping the tunnel. Switching off during a dial
can't relax the restriction for that attempt. While a network is saved, an open port alone
can't authorize a backup connection on another LAN. Clearing the setting restores the usual
port check for subsequent connections.

Added when it was merged: on this route alone, the other end has to give this iPhone's UDID before
the tunnel is kept (`DeviceConnection.requireThisIPhone`), since the pairing file and the certificate
may go through it. It's compared with the pairing file's UDID, or, as a file this iPhone made for
itself has none, with the one the first tunnel over that network gave. Setting the switch forgets
that one, which a new iPhone with the old one's data needs. This stops another device, not one that
knows the UDID and lies: the device still isn't authenticated ("Pair-verify without the fallback,
and the Finished check").

**Verified:** by its author, on an iPhone 18 Pro Max with iOS 27.3.1 and a gateway of their own, before
it was merged with 2.8.0. **Not verified:** the UDID check, on any device, and the route together with
2.8.0's other changes.

## SideStore's auto-rotation stays on where sign-in can fail over (2027-01-01, #298)

The hand-off turned SideStore's auto-rotation off, since older builds rotate onto servers on Apple's
Android library (-80046). Builds with `SignInFailover` (LiveContainer/SideStore `41ced8c`, 2026-12-29)
ask each server for its client info and skip those, but with rotation off `signInServers()` is the
picked server alone, so one "server busy" ends the sign-in.

Decided: a build with `signInAnisetteClientInfo` in its binary keeps rotation on, and one turned off
before is turned on again. Who turned it off can't be told, so a choice made by hand goes too, as it did
the other way round. Builds without it, and a binary that can't be read, are set as before.

Outside sign-in (`AnisetteProvider.fetchRemote`) those builds rotate with no look at the library. That's
safe with an identity saved: it's sent as it is, and a server on another library refuses it (-45061).

ani.sidestore.io, .app and .zip are kept when picked in SideStore. Changed when it was merged:
ani.846969.xyz isn't among them, as its TLS handshake fails and an older build would be stuck on it; the build is checked in the hand-off, off the main thread; and the log no longer says to
turn Auto Rotation off by hand in a build that needs it on.

Then added to Auto (`sideStoreADIOrder`), which still counted those three as Android's. Measured that day
with a made-up identity from ani.iloader.app: each took it, as the same machine, and refused one from
mac-ani.jkcoxson.com (-45061; .app wasn't seen to, being busy). All three, new.ani.sidestore.io and
ani.846969.xyz are one address, 167.86.81.105, which answered most requests 503 or "server busy". So they
come after jkcoxson's, though a saved identity would work on them: when new.ani.sidestore.io has failed
they likely fail too, and each can take half a minute to.

**Verified:** the key is in LiveContainer+SideStore's nightly of 2026-12-31 and not in SideStore's own of
2026-10-27; the rest by reading SideStore's, SideSign's and AnisetteKit's code. **Not verified:** a
sign-in in SideStore that fails over, on an iPhone, and any sign-in through the three servers: they were
too busy to make an identity of their own.

## A refresh link, and the one setting that lets a link run unasked (2027-01-01, #278)

A SideInstaller running inside LiveContainer has no Shortcuts actions: iOS registers them for the
installed app, and the guest isn't one. What a shortcut can do is open LiveContainer's
`livecontainer://livecontainer-launch?…&open-url=` link, which hands the guest a link. So
`sideinstaller://refresh` does what the Refresh All Apps action does, through the same
`SideloadedAppsManager.refreshForShortcut` (reads the device afresh, then every refreshable app,
with the silent audio, since the automation may leave the app). What stops it shows in the Apps
popup, as on the page, and My apps comes forward.

Every link asks first, and an automation has nobody to answer. Decided: the link asks by default,
and Settings › Advanced › Refresh links run without asking, off by default, lets this one link
skip the popup (`Engine.linkRunsUnasked`). A refresh only signs again what is installed, with the
Apple ID already saved, so the worst a stray link does with the switch on is start a refresh
nobody asked for; a second link while one runs is left out. During an install it asks like the
rest, once the install ends. Rejected: a link that never asks, and a general "links run without
asking" switch, which would cover install and certificate links too.

The link takes no parameters. One app by bundle ID was left out until somebody needs it.

With 2.8.0 a link that opens an app with JIT never asks, so the switch's text says that links that install or
import something still ask, where it said every other link does.

Not verified: anything on an iPhone. That the link reaches a guest inside LiveContainer, and that
a refresh started by hand there finishes, are the reporter's words in #278.
