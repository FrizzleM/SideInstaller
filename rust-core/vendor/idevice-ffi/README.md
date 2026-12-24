# idevice-ffi (vendored)

Copy of the `ffi/` crate from
[jkcoxson/idevice](https://github.com/jkcoxson/idevice) @
`7bd551c16c6dd2e058740d85a2d9399a51a776e9` — the same revision as
`vendor/idevice` and the git dependency in `rust-core/Cargo.toml`. It is the C
API StikDebug ships; `rust-core/src/lib.rs` re-exports its `#[no_mangle]`
symbols into SideInstaller's static library, and `DeviceConnection.swift` calls
them directly.

Upstream's README for this crate is a two-line note about maintenance; this file
replaces it.

This folder is generated. It is the `ffi/` folder of the `sideinstaller`
branch of [FrizzleM/idevice](https://github.com/FrizzleM/idevice), the same
branch as `vendor/idevice`: the pinned revision plus one commit per change
below (`idevice-ffi change N: …`). `rust-core/vendor/forks.txt` records the
fork commit, `scripts/vendor-forks.sh check idevice-ffi` confirms this copy
matches it, and `scripts/vendor-forks.sh sync idevice-ffi` copies the branch
here (NOTES.md, "Vendored crates"). The copy leaves out upstream's `examples/`
(C programs with their own CMake build) and keeps three files of its own: this
README, `idevice.h` (written by `build.rs` on every build, gitignored upstream)
and an old standalone `Cargo.lock`, which cargo ignores for a path dependency.

## Local changes

`Cargo.toml`, `build.rs`, `src/lib.rs` and `src/tunnel_provider.rs` differ from
upstream, `src/cryptexd.rs` is upstream's from a later revision, and `idevice.h`
is generated here. The fork branch (`forks.txt`) has changes 1–4; changes 5–9
are in this folder only until they're committed there too. To list them again:
`git -C ~/Desktop/SideInstaller-forks/idevice log --stat 7bd551c..sideinstaller -- ffi`,
or `diff -rq ~/.cargo/git/checkouts/idevice-*/7bd551c/ffi rust-core/vendor/idevice-ffi`.

**1. `Cargo.toml` — `crate-type = ["rlib"]`.**

Upstream builds `staticlib`, `cdylib` and `rlib` in one pass. The standalone
`cdylib` link fails for the iOS *device* target, and SideInstaller only needs
the `rlib` that `rust-core` links into its own static library.

**2. `Cargo.toml` — `idevice` comes from the pinned git revision.**

Upstream points at `path = "../idevice"`, which doesn't exist in this layout. The
git URL and revision match `rust-core/Cargo.toml`'s direct dependency, so the
`[patch."https://github.com/jkcoxson/idevice.git"]` there redirects both to
`vendor/idevice` and cargo builds one `idevice`.

**3. `build.rs` — the header copy into `../cpp/include` can't fail the build.**

Upstream writes the generated header to `../cpp/include/idevice.h` and panics if
that folder is missing. Here it is created if needed and a failed write is
ignored. That copy is `rust-core/vendor/cpp/include/idevice.h`; the header Swift
actually includes is `rust-core/include/idevice.h`, copied from this crate's
`idevice.h` by hand when the API changes (only some doc-comment wording differs
today).

**4. `src/tunnel_provider.rs` — `tunnel_create_rppairing_multihost`, with a
classified failure.**

About 600 added lines (commits `fe7e3cf`, `2dce8ac` and `4882060`, 2026-08).
`createListener` tells the host which port the device opened for the tunnel but
not which address reaches it. Upstream dials the address RSD was reached on and
gives up on the first error. On a loopback VPN that forwards the RSD port but not
the new one, that error says nothing useful.

- `tunnel_create_rppairing_multihost` takes extra candidate hosts from the caller
  (in practice the local address of the interface pairing ran over) and an
  optional `out_failure_kind`. `tunnel_create_rppairing` keeps its signature and
  calls it with neither.
- Candidates, best first and without duplicates: the host that worked earlier in
  this process, the RSD peer address, `127.0.0.1`, then the caller's extras.
- The list is swept breadth-first (one attempt per candidate, then another
  round), up to 6 rounds, 800 ms per `connect()`, 700 ms between rounds, 18 s in
  all. Depth-first spent long enough on dead candidates that the device's
  listener had gone stale by the time the live one was dialled.
- When a candidate accepts the connection but the TLS-PSK/CDTunnel handshake
  fails, the device is asked for a new listener and the same host is dialled
  again on the new port, at most 3 handshakes per sweep.
- `TunnelFailureKind` (exported to C) says which step failed: RSD unreachable,
  pair-verify refused, tunnel port refused on the host RSD answered on, timed
  out, TLS handshake failed, or other. `DeviceConnection.swift` picks its advice
  from it. The raw error is still in the returned `IdeviceFfiError`.
- Every attempt and its errno is logged at INFO/WARN as it happens, and the
  failure ends with a one-line summary per candidate.

`idevice.h` here, `vendor/cpp/include/idevice.h` and `rust-core/include/idevice.h`
carry the new function and enum.

**5. `src/tunnel_provider.rs` — segments capped at 8192 bytes (upstream
`edf2587`).**

The RPPairing tunnel's adapter takes `min(mtu, 8192) - 60` as its MSS, as
upstream sets it, where it took the MTU less 60 (`vendor/idevice` change 8).

**6. `src/cryptexd.rs`, `src/lib.rs`, `Cargo.toml` — cryptexd's C API
(upstream `2bc58aa`).**

Upstream's file from `master` @ `c8fff6d` as it is, for `vendor/idevice`'s
change 9, behind a `cryptexd` feature that `full` includes.
`DeviceConnection.swift` calls `cryptexd_installed_ddi`, `cryptex1_assets_load`
and `cryptexd_install_ddi`, the calls StikDebug installs the DeveloperDiskImage
with from iOS 26.4 on.

**7. `Cargo.toml` — a `[patch]` to `../idevice`, for build.rs's cbindgen.**

cbindgen runs `cargo metadata` on this crate as its own root, where rust-core's
`[patch]` doesn't apply, so `idevice` resolved to the pinned git revision,
which has no `cryptexd` feature, and the build script failed. The same patch
here makes that run resolve `vendor/idevice` too. In rust-core's build only the
workspace root's patches count, and they name the same folder, so nothing else
changes. `Cargo.lock` here follows: `idevice` from the path, jktcp 0.1.8.

**8. `src/tunnel_provider.rs` — time limits on the RPPairing dial.**

`tunnel_create_rppairing_multihost` had none before the candidate sweep, so a
route that went dead under the dial (a loopback VPN that went down, Airplane
Mode) left the caller waiting for good, and with it everything else queued
behind the device link. The connection now has 10 s, verifying the pairing file
30 s, and the new pairing it falls back to when the device doesn't know the file
and the caller passed a PIN callback (change 9) 120 s, since a person may have
to allow that one. For a limit each,
`RemotePairingClient::connect` is called here in its two parts,
`attempt_pair_verify` with `validate_pairing`, then `pair`. A connection or a
verification that runs out of time is reported as
`TunnelFailureRsdUnreachable`, never as `TunnelFailurePairVerify`: silence says
nothing against the pairing file, and the app would ask for a new one. The
problem was found by [@wozofa-ship-it](https://github.com/wozofa-ship-it)
(SideInstaller#174).

**9. `src/tunnel_provider.rs`: a refused pairing file is an error unless the
caller asked to pair.**

`RemotePairingClient::connect` answers a failed pair-verify with a new pairing,
and `tunnel_create_rppairing_multihost` did the same (change 8 kept it, with a
limit), although the function is documented as verify-only and SideInstaller
calls it with no `pin_callback`, to reuse a pairing file. Pair-verify doesn't
prove who answered, so that pairing, with PIN `000000` when there is no
callback, would be with whatever answered on the address dialled. Now the
fallback runs only when a `pin_callback` is passed. Without one, a file that
fails pair-verify fails the call with the verification's own error, still as
`TunnelFailurePairVerify`, so the app's handling (its own re-pair, or the
advice to pair again) is the same and comes at once instead of after the
pairing attempt. `tunnel_pair_usb` and `tunnel_create_remotexpc`, which call
`connect` itself, are as they were. Tested in `rust-core/src/pair_verify_tests.rs`
against a stand-in pairing service that refuses the file: with no callback the
dial fails and never sends `setupManualPairing`, with one it does send it. The
doc comments, and so the three `idevice.h`, say which is which.

## Moving to a newer upstream

None of changes 1–4 is upstream as of `master` @ `8970209` (2026-10-27); 5 and 6
are from `master` @ `c8fff6d` (2026-11-22). They move with `vendor/idevice`, in
the same rebase of the fork branch (NOTES.md, "Vendored crates"). Keep changes 1, 2 and 7 or the build breaks, and carry changes
4 and 8 over or the Swift side stops compiling and a dead route hangs it. Carry
change 9 over too, or a refused pairing file turns into a new pairing again. Regenerate
`idevice.h` and copy it to `rust-core/include/` afterwards.
