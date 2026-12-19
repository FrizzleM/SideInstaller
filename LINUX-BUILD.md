# Experimental Linux IPA build

This is a separate build path, not a replacement for the Xcode release workflow.
It stages the existing Swift sources and Rust FFI as an xtool/SwiftPM project.
It does not sign, install or publish an IPA.

Prerequisites:
- xtool 1.25.1 and a compatible Swift Linux toolchain;
- legitimately obtained Xcode 27.1+ XIP, or an installed Darwin SDK made from it;
- Cargo, Rust iOS target, Clang and llvm-ar (or an arm64 iOS Rust archive built
  from this exact source revision); Python 3.

Obtain Xcode through Apple's official developer downloads while signed into
your own authorized account. No account credentials are needed by this build
script. The Apple SDK is not bundled or downloaded by this repository.

Run from a Linux checkout:

    XCODE_XIP=/path/to/Xcode.xip VERSION=1.6.0 BUILD_NUMBER=1 bash scripts/build-ipa-linux.sh

If the SDK is already installed, omit XCODE_XIP. You can specify XTOOL,
IOS_SDK and RUST_STATICLIB if the tools/files live in different locations.
Output, on a successful validated build: build/SideInstaller-linux.ipa.

The experimental staged app omits the AppIntents/Shortcuts integration because
the Linux metadata toolchain cannot build it. Original sources are untouched.
Native background refresh code and the Live Activity extension are staged.
Simple PNG resources are copied into the bundle rather than compiled via
Xcode asset catalogs, so visual parity is not guaranteed. The original
signing workflow and entitlements remain unchanged in the Xcode project.
No network extension capability is added by this build.

Validation status: the Linux release build succeeded with the genuine iOS
27.3 SDK, Swift 6.4.4, Rust 1.100.1, and xtool 1.25.1. The resulting IPA passed
archive integrity checks, app/extension bundle-ID and version checks, background
task identifier checks and arm64 Mach-O header checks. Installation, device
behavior and visual/resource parity still require testing.

If xtool cannot access its dependency servers directly, its official offline
tarball overrides XTL_OAM_TARBALL and XTL_TOOLSET_TARBALL support the matching
OpenAppleMacros and Darwin toolset release archives from xtool-org GitHub.
On constrained hosts, use an XDG_CONFIG_HOME on a writable disk with sufficient
space for Xcode extraction and SDK installation.
