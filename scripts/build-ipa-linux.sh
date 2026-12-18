#!/usr/bin/env bash
# Experimental, unsigned Linux build; does not sign or install anything.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
die() { echo "error: $*" >&2; exit 1; }
XTOOL="${XTOOL:-xtool}"
command -v "$XTOOL" >/dev/null || die "Install xtool first."
XTOOL="$(command -v "$XTOOL")"
status="$("$XTOOL" sdk status)"
if [[ "$status" != *"Darwin SDK is installed"* ]]; then
  [[ -n "${XCODE_XIP:-}" ]] || die "Apple iOS SDK missing. Set XCODE_XIP to an authorized Xcode 27.1+ .xip or locally built .xtoolsdk."
  [[ -e "$XCODE_XIP" ]] || die "SDK input file does not exist"
  "$XTOOL" sdk install --slim "$XCODE_XIP"
  status="$("$XTOOL" sdk status)"
fi
[[ "$status" == *"Darwin SDK is installed"* ]] || die "SDK installation did not complete."
command -v swift >/dev/null || die "Install the Swift toolchain supported by xtool."
command -v python3 >/dev/null || die "Python 3 required."
sdk_bundle="$(printf '%s\n' "$status" | sed -n 's/^  Path: //p')"
if [[ -z "${IOS_SDK:-}" ]]; then
  IOS_SDK="$(find -L "$sdk_bundle" -type d \( -name 'iPhoneOS.sdk' -o -name 'iPhoneOS[0-9]*.sdk' \) -print -quit)"
fi
[[ -d "$IOS_SDK" ]] || die "Set IOS_SDK to the genuine iPhoneOS SDK directory."
python3 - "$IOS_SDK" <<'PY'
import json, plistlib, sys
from pathlib import Path
sdk = Path(sys.argv[1])
if (sdk / "SDKSettings.json").exists():
    settings = json.loads((sdk / "SDKSettings.json").read_text())
else:
    settings = plistlib.loads((sdk / "SDKSettings.plist").read_bytes())
version = str(settings["Version"])
if tuple(map(int, version.split(".")[:2])) < (27, 1):
    sys.exit(f"error: iOS SDK {version} too old; need 27.1+")
print(f"Using iOS SDK {version}")
PY
if [[ -z "${RUST_STATICLIB:-}" ]]; then
  command -v cargo >/dev/null || die "Cargo required (or supply RUST_STATICLIB from same source revision)."
  command -v clang >/dev/null || die "Clang required."
  command -v clang++ >/dev/null || die "Clang++ required."
  command -v llvm-ar >/dev/null || die "llvm-ar required."
  export SDKROOT="$IOS_SDK" IPHONEOS_DEPLOYMENT_TARGET=17.4
  export CC_aarch64_apple_ios="$(command -v clang)"
  export CXX_aarch64_apple_ios="$(command -v clang++)"
  export AR_aarch64_apple_ios="$(command -v llvm-ar)"
  export CFLAGS_aarch64_apple_ios="-target arm64-apple-ios17.4"
  export CXXFLAGS_aarch64_apple_ios="$CFLAGS_aarch64_apple_ios"
  export XTOOL_IOS_CLANG="$CC_aarch64_apple_ios"
  export XTOOL_IOS_LD="$sdk_bundle/toolset/bin/ld64.lld"
  [[ -x "$XTOOL_IOS_LD" ]] || die "Missing Darwin linker."
  mkdir -p "$ROOT/build"
  cat > "$ROOT/build/ios-clang-linker" <<'LINKER'
#!/usr/bin/env bash
exec "$XTOOL_IOS_CLANG" -target arm64-apple-ios17.4 -isysroot "$SDKROOT" -fuse-ld=lld --ld-path="$XTOOL_IOS_LD" "$@"
LINKER
  chmod +x "$ROOT/build/ios-clang-linker"
  export CARGO_TARGET_AARCH64_APPLE_IOS_LINKER="$ROOT/build/ios-clang-linker"
  export CARGO_TARGET_DIR="$ROOT/build/rust-linux"
  if command -v rustup >/dev/null; then rustup target add aarch64-apple-ios; fi
  (cd rust-core && cargo build --locked --release --target aarch64-apple-ios)
  RUST_STATICLIB="$CARGO_TARGET_DIR/aarch64-apple-ios/release/libsideinstaller_ffi.a"
fi
[[ -f "$RUST_STATICLIB" ]] || die "Rust static archive missing."
bundle_id="${BUNDLE_ID:-com.frizzlem.sideinstaller}"
version="${VERSION:-$(cat latest_version.txt)}"
build_number="${BUILD_NUMBER:-1}"
python3 scripts/prepare-xtool.py --rust-staticlib "$RUST_STATICLIB" --bundle-id "$bundle_id" --version "$version" --build "$build_number"
stage="$ROOT/build/xtool-project"
(cd "$stage" && "$XTOOL" dev build --configuration release --ipa </dev/null)
ipa="$(find "$stage" -type f -name '*.ipa' -print -quit)"
[[ -f "$ipa" ]] || die "No IPA produced."
python3 - "$ipa" "$bundle_id" "$version" "$build_number" "$stage/App-Info.plist" <<'PY'
import plistlib, struct, sys, zipfile
ipa, appid, version, build, expected_path = sys.argv[1:]
with zipfile.ZipFile(ipa) as z:
    if z.testzip():
        sys.exit("Corrupt IPA.")
    names = z.namelist()
    apps = [p for p in names if p.startswith("Payload/") and p.count("/") == 2 and p.endswith(".app/Info.plist")]
    if len(apps) != 1:
        sys.exit("Expected exactly one app.")
    root = apps[0].removesuffix("Info.plist")
    widgets = [p for p in names if p.startswith(root + "PlugIns/") and p.endswith(".appex/Info.plist")]
    if len(widgets) != 1:
        sys.exit("Expected Live Activity extension.")
    for path, identifier in [(apps[0], appid), (widgets[0], appid + ".LiveActivity")]:
        info = plistlib.loads(z.read(path))
        assert info["CFBundleIdentifier"] == identifier, info
        assert info["CFBundleShortVersionString"] == version, info
        assert info["CFBundleVersion"] == build, info
        binary = path.removesuffix("Info.plist") + info["CFBundleExecutable"]
        with z.open(binary) as f:
            magic, cpu = struct.unpack("<II", f.read(8))
        assert (magic, cpu) == (0xfeedfacf, 0x0100000c), f"Expected arm64 Mach-O: {binary}"
    app = plistlib.loads(z.read(apps[0]))
    with open(expected_path, "rb") as f:
        expected = plistlib.load(f)
    assert app.get("BGTaskSchedulerPermittedIdentifiers") == expected.get("BGTaskSchedulerPermittedIdentifiers")
print("Validated IPA archive, identifiers, Live Activity, background tasks and arm64 executable headers.")
PY
cp "$ipa" "$ROOT/build/SideInstaller-linux.ipa"
echo "Unsigned IPA: $ROOT/build/SideInstaller-linux.ipa"
