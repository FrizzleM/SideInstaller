# idevice (vendored)

Copy of the `idevice/` crate from
[jkcoxson/idevice](https://github.com/jkcoxson/idevice) @
`7bd551c16c6dd2e058740d85a2d9399a51a776e9` — the same revision the git
dependency in `rust-core/Cargo.toml` pins, so nothing about the
StikPair/StikDebug parity described there changes.

It is vendored so `[patch."https://github.com/jkcoxson/idevice.git"]` can
redirect both our direct dependency *and* `idevice-ffi`'s to this copy, which
keeps cargo unifying a single `idevice` instance.

This folder is generated. It is the `idevice/` folder of the `sideinstaller`
branch of [FrizzleM/idevice](https://github.com/FrizzleM/idevice): the pinned
revision plus one commit per change below (`idevice change N: …`), with the
`vendor/idevice-ffi` commits on the same branch. `rust-core/vendor/forks.txt`
records the fork commit this copy came from, and `scripts/vendor-forks.sh
check idevice` confirms they match. Change the code on that branch and copy it
here with `scripts/vendor-forks.sh sync idevice`, not by editing this folder
alone (NOTES.md, "Vendored crates"). This README is the only file the folder
keeps of its own.

## Local changes

Changes 1–5 and 12–16 are this repo's own. Changes 6–11 are upstream fixes from after
the pinned revision, taken from `master` @ `c8fff6d` (2026-11-22) because
StikDebug ships them: they're in the idevice its 2026-11 builds link. The fork
branch (`forks.txt`) has changes 1–4 as one commit each; changes 5–16 are in
this folder only until they're committed there too, so `scripts/vendor-forks.sh
check` reports them. To list the files again:
`git -C ~/Desktop/SideInstaller-forks/idevice log --stat 7bd551c..sideinstaller -- idevice`,
or diff against cargo's checkout of the pinned revision:
`diff -rq ~/.cargo/git/checkouts/idevice-*/7bd551c/idevice rust-core/vendor/idevice`.

**1. `src/remote_pairing/opack.rs` — OPACK back-reference decoding.**

OPACK deduplicates: when a value repeats, the encoder emits a one-byte pointer
(`0xA0`–`0xC0`, or `0xC1`–`0xC4` with an out-of-line index) at the position of
the repeat instead of the literal, where the index counts scalars in the order
they first appeared. The decoder here never implemented that range, so any pair
record containing a repeat died with `unsupported OPACK tag: 0x??`.

Real devices do send them. An iPad 16,3 reports its `name` as a pointer back to
its `model`, which failed pairing immediately after the PIN was accepted:

```
RPPairing: FAILED — pairing failed: unexpected response from device: failed to
parse OPACK info payload from pair record response: unsupported OPACK tag: 0xab
```

The decoder now threads a back-reference table through the parse and resolves
those tags. Matching the encoder means interning only scalars (strings, data,
sized integers, floats — never collections, booleans, or the single-byte small
integers), and interning a repeated value only once, since a spurious entry
shifts every later index and silently yields wrong values rather than an error.
Cross-checked against pyatv's `pyatv/support/opack.py` and its pointer test
vectors, which are reproduced in this file's tests.

The tag ladder for `0xC1`–`0xC4` is 1/2/4/8 index bytes, matching the encoder
and OPACK's other size classes. (pyatv's *decoder* reads 1/2/3/4 there, which
disagrees with its own encoder; only `0xC1` is reachable below 256 objects, so
the discrepancy has never mattered in practice.)

Two adjacent fixes in the same match, both the identical "valid tag the decoder
never learned" failure:

- `0x31` (16-bit integer) was missing from the integer ladder, between the
  handled `0x30` and `0x32`.
- Encoding remains untouched. Emitting pointers is optional, and this host never
  re-serializes a device-supplied payload.

Still unimplemented, as upstream: `0x04` (null), `0x05` (UUID), `0x06`. None has
been observed in a pair record.

**2. `src/services/afc/packet.rs` — an AFC packet prints its lengths, not its
bytes.**

`AfcPacket::read` logs every packet it receives at DEBUG (`Recv afc: {res:?}`),
and the derived `Debug` printed `header_payload` and `payload` as lists of
decimal bytes. `DeviceConnection.writeVerified` reads back each file it writes,
so the pairing file, SideStore's `Account.sideconf` (a .p12 with its private key
and password, and the anisette `adi.pb`) and Madeira's sign-in hand-off all went
into the activity log, and from there into problem reports. `AfcPacket` now has
a hand-written `Debug` that prints the header and both lengths; a test checks
that no byte list gets through.

**3. `src/remote_pairing/mod.rs` — log the device's `attemptPairVerify` reply.**

Upstream logs only that the reply arrived. The reply carries the device's wire
protocol version and, under `deviceOptions`, what it says it will and won't do,
which is the first thing to look at when a device later accepts a tunnel
connection and then closes it without a reason. One `debug!` line, so it only
shows with Verbose logging on.

**4. `src/remote_pairing/tls_psk.rs` — name the TLS alert a device sends.**

- A shared `describe_alert` turns an alert body into words
  (`fatal handshake_failure (level=2 desc=40)`), covering every TLS 1.2 alert
  code instead of the eight the handshake error named before.
- The handshake loop uses it, and compares against a `CT_ALERT` constant rather
  than a bare `21`.
- `read_app_data` used to report an alert after the handshake as
  `Expected application data, got ct=21`. That alert is encrypted, so it is now
  decrypted (advancing the read sequence number) and named, which is what tells
  "the device hung up" (`close_notify`) apart from "the device rejected us". If
  it can't be decrypted, the error says so.

**5. `Cargo.toml` — no `tun-rs` dev-dependency.**

Only upstream's `tests/` and `examples/` use it, and neither is vendored, but
cargo still builds every dev-dependency for `cargo test`. Resolved fresh by
`scripts/test-rust.sh`, its newest release didn't compile against the tokio
rust-core locks (2026-11-09: `AsyncFd::register` not found), which failed the
pull-request checks for no change of ours. The app never builds dev-dependencies,
so nothing else is affected.

**6. `src/xpc/mod.rs`, `src/services/rsd.rs` — one RSD handshake UUID per
host (upstream `df53825`, `e564574`, 2026-11-16).**

Every RSD handshake sent a new random `UUID`. Since iOS 27.2 the device
remembers the UUID of the last RSD peer on a tunnel, even after it
disconnects, and when a later connection presents a different one it
re-attaches the peer and closes every service listener it advertised, to the
newcomer and to the connections before it. SideInstaller opens several
(the JIT session's own tunnel, a reconnect before each install), and siboot
opens one to check the iPhone and another to install. Now every handshake
presents `default_handshake_uuid()`: `uuid3(NAMESPACE_DNS, hostname)`, as
pymobiledevice3's host id is made, so apps on the same iPhone built on this
idevice (StikDebug's builds are) present the same one and don't close each
other's services. `RsdHandshake::new_with_uuid` and
`send_device_handshake_with_uuid` take another.

**7. `Cargo.toml` — jktcp 0.1.8 (upstream `63a341d`, `9c1ad29`).**

The software TCP stack every tunnel byte goes through. 0.1.7 stops waking every
open tunnel each millisecond (it polls its retransmission timer only while a
segment is unacknowledged); 0.1.8 queues IP packet writes so a write cancelled
in a `select!` can no longer leave half a packet on the tunnel and desync it,
answers an out-of-order segment with a duplicate ACK (fast retransmit) instead
of dropping it silently, takes overlapping segments, honours a FIN only in
order, and tells every reader when its connection closes. No API change.

**8. `src/services/core_device_proxy.rs` — segments capped at 8192 bytes
(upstream `edf2587`).**

The adapter's MSS was the tunnel's MTU less 60, however large the MTU the
device reported. It's now `min(mtu, 8192) - 60`, as upstream sets it.
`vendor/idevice-ffi`'s RPPairing tunnel and siboot's take the same cap.

**9. `src/services/cryptexd.rs`, `src/services/cryptexd/`, `src/darwin_errno.rs`,
`src/tss.rs`, `src/xpc/` — the DeveloperDiskImage as a cryptex (upstream
`7305894`, with `ded303b`'s fix).**

The `cryptexd` service over RemoteXPC, and `install_ddi`/`installed_ddi`, which
personalize and install the DeveloperDiskImage as a Cryptex1 and report it.
Each personalized-image build identity names a chip and board, so that image
only mounts on the devices Xcode knew when it was built (27.1's stops at
iPhone18,5); the Cryptex1 identity names none. StikDebug installs it this way
from iOS 26.4 on, and so does SideInstaller (`DeveloperDiskImage` in
`LocationView.swift`). Copied from upstream, except:

- `tss.rs` keeps the vendored reqwest client (upstream since hand-rolls its
  HTTP) and gains only `add_cryptex1_tags`, `cryptex1_udid`,
  `select_cryptex_build_identity`, and upstream's error that says what Apple
  answered when it refuses.
- `xpc/mod.rs` and `xpc/http2/` gain only what cryptexd's install needs: the
  outbound file transfer (`send_file_transfer`), DATA frames that can carry
  END_STREAM, and RST_STREAM as a frame, taken as completion on a finished
  transfer's stream and as the error it always was on any other.
- `lib.rs` numbers `IdeviceError::Cryptexd` 110, as upstream does.

Behind the new `cryptexd` feature (`xpc`, `rsd`, `tss`), which `full` includes.

**10. `src/services/afc/inner_file.rs` — reading a file to its end (upstream
`df4cf18`).**

`read` asked for a whole transfer however little was left, subtracted what came
back from what was left, and looped until that hit zero: a file that shrank
since its size was read looped for ever on empty reads, and one that grew
underflowed the count. It now asks for what's left and stops at an empty read,
as does `read_n`. SideInstaller reads back every file it writes into another
app's container with it.

**11. `src/services/house_arrest.rs` — a refused vend is an error (upstream
`0940073`).**

house_arrest answers a `VendContainer`/`VendDocuments` it won't do (no such
app, or a container it doesn't vend) with an `Error` key, which was read and
dropped, so the caller got an AFC client on a connection with nothing behind
it and a confusing failure on its first request. It's now
`UnexpectedResponse("house_arrest VendContainer failed: …")`.

**12. `src/remote_pairing/responder.rs`, `Cargo.toml` — a right code is no
longer refused 1 time in 256.**

Pairing answered "SRP auth failed" to the right code whenever the device's SRP
public key started with a zero byte. `idevice-srp` drops leading zero bytes
from the key everywhere it's hashed; Apple's CoreUtils pads it to 384 bytes for
the scrambling parameter `u` and drops them in the two proofs. The host side
computes its proofs itself now (`SrpProofs`), with `num-bigint`, which
`idevice-srp` already brings in. Measured against CoreUtils on macOS 27.3, a
`PairingSession` setup client given the right code: before, 26 of 5050
exchanges were refused, all with a 383-byte key; with this formula, 20 of 20
such exchanges matched, and CoreUtils took the answer. Two exchanges are the
tests' vectors.

**13. `src/remote_pairing/tls_psk.rs`: a server Finished that doesn't match
ends the handshake.**

The TLS-PSK client worked out the server's Finished `verify_data`, compared
it, and on a mismatch logged `Server Finished verify_data mismatch (continuing
anyway)` and went on. The record's MAC had already shown that the peer holds
the key; the `verify_data` is what shows both ends saw the same handshake, the
cipher suite chosen included, and that was never enforced. A mismatch is now an
error (`TLS server Finished doesn't match the handshake`), which
idevice-ffi's dial reports as `TunnelFailureTlsHandshake`.

A peer that follows TLS 1.2 can't mismatch: it sends its Finished only after
accepting the client's, which covers the same messages, and the one message
added after that is the client's own Finished. A device log has the match too
(NOTES.md, "Tunnel dial": `Server Finished verified!`, 2026-08-24). The tests
play back what OpenSSL 4.1.0's `s_server` sent this client for each of the two
suites offered (`TLS_PSK_WITH_AES_256_CBC_SHA384`,
`TLS_PSK_WITH_AES_128_CBC_SHA`), which must be accepted, and the same flight
with the Finished re-encrypted around other `verify_data`, which must not. For
the playback the handshake takes its client random as an argument
(`handshake_with_random`); `tls_psk_handshake` still draws one.

**14. `src/remote_pairing/tls_psk.rs`, `src/remote_pairing/tunnel.rs`: a
length the peer sends is checked before it's used.**

Three lengths were taken from the peer's bytes and used as they came, so a
wrong one was a panic, and a panic under idevice-ffi's `extern "C"` functions
ends the app:

- `decrypt_record` took the padding length from a record's last byte and
  subtracted it from the record's length before the MAC was compared. A byte
  larger than the record underflowed.
- The ServerHello was read up to its session_id length, byte 38, once it had
  38 bytes.
- The CDTunnel handshake answer was sliced by its own length field without a
  look at how many bytes had come.

Each is now an error of the kind its neighbours return (`Decrypted content too
short for MAC`, a ServerHello passed over so the handshake fails on what
follows, `CDTunnel handshake response shorter than its length field`). The
first two run before the server's Finished is checked, so whatever answers the
tunnel port could reach them; the third needs the key. A well-formed exchange
takes the same path as before. The CDTunnel check is in
`handshake_response_body`, taken out of `connect_tls_psk_tunnel_native` so it
can be tested without a server. The tests give `decrypt_record` records whose
last byte claims more padding than they hold, for both suites, play a 38-byte
ServerHello to the handshake, and give `handshake_response_body` length fields
that count more bytes than came.

**15. `src/remote_pairing/controller_srp.rs` (new), `mod.rs`, `errors.rs`: pair
with an Apple TV, and know it again.**

An Apple TV pairs as an iPhone does (`RemotePairingClient::pair`), with a code on
its screen. What was missing:

- *A right code refused 1 time in 128.* The controller's side of change 12:
  `SrpClient` hashes a public key that starts with a zero byte another way than
  CoreUtils. `controller_srp` computes both proofs as CoreUtils does, and draws
  its own key until it has all 384 bytes.
- *Codes of any length.* `pair` cut the code to 6 bytes, and panicked on a
  shorter one.
- *Why it refused.* `WrongCode` and `TryLater` (HAP's errors 2 and 3), each with
  the pause the device asks for, instead of `SrpAuthFailed` for everything.
- *Another device at its address.* `paired_peer_key` is the key the device gives
  itself when it pairs. `expect_peer` has the next `validate_pairing` check that
  what answers signs with it, before this host says who it is when that's
  required (`WrongDevice`).
- A device whose description can't be read is paired all the same.

Run against Apple's own pairing code on a Mac (`CUPairingSession`, 2026-12-30):
right and wrong codes, the pause, and a later connection. No real Apple TV.

**16. `src/tss.rs`: go through a proxy.**

`tss::set_proxy` names an `http://` or `socks5h://` proxy for the request that
has Apple sign the developer disk image, as isideload's change 25 does for the
rest.

## Moving to a newer upstream

Rebase the fork branch onto the new revision (NOTES.md, "Vendored crates"),
after committing changes 5–16 to it.

Upstream merged change 1 as `6fb49ae` (2026-09-12, "fix(rppairing): decode
OPACK back-references"), copied from this file, so a rebase onto a revision
at or after it can take upstream's `opack.rs` — diff it against this one and
keep the tests. Changes 2–4, 12, 15 and 16 are not upstream as of `master` @ `8970209`
(2026-10-27) and have to be carried over, as does change 5 while upstream's
`tun-rs` requirement lets cargo pick a release that doesn't build, and change
12, unless `responder.rs` no longer uses `idevice-srp`'s proofs. Changes 6–11
come with any revision at or after `c8fff6d` (2026-11-22); there, `tss.rs`
can be taken whole. Change 2 matters most:
`rust-core/src/logging.rs` holds idevice's DEBUG output back unless Verbose
logging is on, but the switch exists for exactly the runs where it is.

The same rebase moves `vendor/idevice-ffi`, which lives on the same branch.
Move the pin in `rust-core/Cargo.toml` and in idevice-ffi change 2 to the same
revision.
