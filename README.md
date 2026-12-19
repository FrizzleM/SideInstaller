<div align="center">
  <img src="app-icon.png" width="128" alt="SideInstaller Multi app icon">
  <h1>SideInstaller Multi</h1>
  <p>Multi-account app management and an expanded iOS utility toolkit.</p>
  <p><a href="latest_version.txt">Version 1.7.0</a> · <a href="#build-and-install">Build and install</a> · <a href="#features">Features</a> · <a href="LICENSE.md">License</a></p>
</div>

SideInstaller Multi is Kush-009's independent, non-commercial community fork of [SideInstaller by FrizzleM](https://github.com/FrizzleM/SideInstaller). It is **not** the upstream distribution or signing service. The original license and credits are retained.

## Features

- Saved Apple Accounts, account-specific signing and refresh history, and expiry-aware automatic refresh (subject to iOS scheduling and the required connection).
- Install, My Apps, Tools and About screens, with app search, bundled icons, and accessible motion.
- Source management: add your own compatible JSON sources. The original built-in source is removed; manually added sources are retained.
- Fork-specific update notification and release notes. The update card offers an update only when a newer stable version from this repository includes a matching IPA release asset.
- Device monitor, battery diagnostics, network diagnostics, certificate and pairing management, and the existing utility console.
- Local file transfer and static web hosting. File transfer streams to/from disk rather than loading an entire file in memory; the former 20 MiB limit is removed.
- Optional download-only [HTTPS relay](relay/README.md), with revocable private links. A separate trusted relay server is required.

## Build and install

This repository distributes **source code**, not an unofficial mirror of the original IPA. No signing certificates, Apple credentials or proprietary SDKs are supplied. Verify the source before building and never share Apple account credentials.

### macOS and Xcode (no existing IPA installer required)

1. Install Xcode with the iOS 27.1+ SDK from Apple, XcodeGen, and Rust with the `aarch64-apple-ios` target.
2. Clone this repository's `main` branch.
3. From the checkout, build the device Rust framework and generate the project:

   ```sh
   SIMULATOR=0 ./build-rust.sh
   xcodegen generate
   open SideInstaller.xcodeproj
   ```

4. In Xcode, select your own signing team and available bundle identifiers for the application and its Live Activity extension, keeping the extension's identifier under the app's identifier. Use the connected device as the destination and choose Run. The Apple Personal Team supports personal development installs subject to Apple's provisioning restrictions and available capabilities.

   See [Apple's developer account overview](https://developer.apple.com/help/account/basics/about-your-developer-account) for current free provisioning limits. This method requires a Mac, but no pre-existing IPA installer app. It does not use a shell exploit or shared enterprise certificate.

### Build an unsigned package

On macOS, from a clean clone:

```sh
VERSION="$(cat latest_version.txt)" BUILD_NUMBER=11 bash scripts/build-ipa.sh
```

Linux builders can follow [LINUX-BUILD.md](LINUX-BUILD.md). An unsigned archive cannot be installed directly; it requires valid Apple signing/provisioning. The experimental Linux build omits AppIntents integration and must be tested on hardware.

## Updates

Update notifications and release notes are scoped to this fork's GitHub releases. The existing signing/install flow is used when the user taps Update; normal signing requirements still apply. No upstream release is offered as an update. The card is inactive while a release has no eligible IPA asset, as this project is distributing source only until any required distribution permission is obtained.

## File transfer

- On a trusted local Wi-Fi network, open Tools → File transfer, pick a file, then Start server. Share the private session link with intended recipients only.
- For sending outside the local network, run your own [HTTPS relay](relay/README.md). Enter its HTTPS origin and access key, then Create public link.
- The relay is optional, download-only, and does not persist files on the server. Revoking the session or leaving the screen ends public sharing. iOS can suspend background connections; network, available storage, and provider limits still apply.
- Local HTTP is not encrypted. Do not share private information; always use a trusted network or a trusted HTTPS relay.

## Repository layout

| Path | Purpose |
| --- | --- |
| `ios-app/` | SwiftUI app, models and utilities |
| `ios-live-activity/` | Live Activity extension |
| `ios-tests/` | Unit tests |
| `rust-core/` | Native library and vendored dependencies |
| `scripts/` | Build and validation helpers |
| `relay/` | Optional self-hosted HTTPS file relay |

## Credits and license

Developed as SideInstaller Multi by **Kush-009**. Based on **SideInstaller by FrizzleM** ([original repository](https://github.com/FrizzleM/SideInstaller)). Thanks to the upstream project and its dependency authors. See [LICENSE.md](LICENSE.md) for redistribution and non-commercial-use conditions; the original compiled releases are not redistributed here.
