#!/bin/bash
# Builds the ElleKit that SideInstaller adds to an app as CydiaSubstrate.framework
# when a tweak injected into it hooks with Substrate (ios-app/TweakInjector.swift),
# as Feather does with its own copy.
#
#   scripts/build-ellekit.sh
#
# ElleKit (https://github.com/evelyneee/ellekit, BSD-3-Clause) offers Substrate's
# and libhooker's functions without a jailbreak. This clones it at COMMIT, builds
# its library for iOS, keeps the arm64 slice (an app's process loads that one;
# see MachOEditor.thinToARM64), names it as the framework it stands in for, and
# writes, into ios-app/ElleKit/:
#
#   CydiaSubstrate.lzfse   the library, LZFSE-compressed, so the app's bundle
#                          carries no loose Mach-O for its own signing to trip on
#   ElleKit-LICENSE.txt    ElleKit's license, which asks for its notice to come
#                          with the binary; it's copied into the framework too
#
# Needs Xcode with the iOS SDK. Nothing is signed: the app it goes into is
# signed as a whole.
set -euo pipefail

COMMIT=1017a0d09606ea49ba8bc4d6cccc530d372e640e   # main, 2026-07-31
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/ios-app/ElleKit"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

git clone --quiet https://github.com/evelyneee/ellekit "$WORK/ellekit"
git -C "$WORK/ellekit" checkout --quiet "$COMMIT"

# ElleKit's project targets iOS 11, below what current Xcode builds for.
xcodebuild -project "$WORK/ellekit/ellekit.xcodeproj" -scheme ellekit -configuration Release \
  -destination 'generic/platform=iOS' BUILD_DIR="$WORK/build/" \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
  IPHONEOS_DEPLOYMENT_TARGET=15.0 -quiet

LIB="$WORK/build/Release-iphoneos/libellekit.dylib"
lipo "$LIB" -thin arm64 -output "$WORK/CydiaSubstrate"
install_name_tool -id @rpath/CydiaSubstrate.framework/CydiaSubstrate "$WORK/CydiaSubstrate" 2>/dev/null

mkdir -p "$OUT"
compression_tool -encode -a lzfse -i "$WORK/CydiaSubstrate" -o "$OUT/CydiaSubstrate.lzfse"
cp "$WORK/ellekit/LICENSE" "$OUT/ElleKit-LICENSE.txt"

echo "ElleKit $COMMIT: $(stat -f %z "$WORK/CydiaSubstrate") bytes, $(stat -f %z "$OUT/CydiaSubstrate.lzfse") packed"
shasum -a 256 "$WORK/CydiaSubstrate" "$OUT/CydiaSubstrate.lzfse" | sed "s|$WORK/||; s|$ROOT/||"
