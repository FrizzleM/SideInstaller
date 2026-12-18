#!/usr/bin/env python3
"""Stage a SwiftPM/xtool project without modifying the original Xcode sources."""
import argparse
import json
import plistlib
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SHORTCUT_FILES = {"AppsShortcuts.swift", "DeviceShortcuts.swift",
                  "LocationShortcuts.swift", "ShortcutsSupport.swift"}
SHARED = ("PairingActivityAttributes.swift", "InstallActivityAttributes.swift")
PACKAGE = """// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SideInstallerLinux",
    platforms: [.iOS("17.4")],
    products: [
        .library(name: "SideInstaller", targets: ["SideInstaller"]),
        .library(name: "SideInstallerLiveActivity", targets: ["SideInstallerLiveActivity"]),
    ],
    targets: [
        .binaryTarget(name: "SideInstallerFFI", path: "SideInstallerFFI.xcframework"),
        .target(name: "SideInstaller", dependencies: ["SideInstallerFFI"],
            linkerSettings: [
                .linkedLibrary("c++"), .linkedFramework("Security"),
                .linkedFramework("CoreFoundation"), .linkedFramework("SystemConfiguration"),
                .linkedFramework("CFNetwork"),
            ]),
        .target(name: "SideInstallerLiveActivity"),
    ],
    swiftLanguageModes: [.v5]
)
"""

def expand_plist(source, output, bundle_id, executable, version, build):
    values = {"PRODUCT_BUNDLE_IDENTIFIER": bundle_id, "EXECUTABLE_NAME": executable,
              "PRODUCT_NAME": executable, "MARKETING_VERSION": version,
              "CURRENT_PROJECT_VERSION": build, "DEVELOPMENT_LANGUAGE": "en"}
    def expand(v):
        if isinstance(v, str):
            result = re.sub(r"\$\(([^)]+)\)", lambda m: values[m.group(1)], v)
            return result
        if isinstance(v, list):
            return [expand(x) for x in v]
        if isinstance(v, dict):
            return {k: expand(x) for k, x in v.items()}
        return v
    data = expand(plistlib.loads(source.read_bytes()))
    # Preserve the existing installed bundle ID, background tasks and URL schemes.
    data["CFBundleIdentifier"] = bundle_id
    data["CFBundleExecutable"] = executable
    output.write_bytes(plistlib.dumps(data))

def stage(args):
    output = ROOT / "build" / "xtool-project"
    # Only replace our generated staging directory.
    if output.exists():
        shutil.rmtree(output)
    app = output / "Sources" / "SideInstaller"
    ext = output / "Sources" / "SideInstallerLiveActivity"
    resources = output / "Resources"
    for directory in (app, ext, resources):
        directory.mkdir(parents=True)
    for file in sorted((ROOT / "ios-app").glob("*.swift")):
        if file.name in SHORTCUT_FILES:
            continue
        content = file.read_text()
        if file.name == "LocationView.swift":
            content = content.replace("        SideInstallerShortcuts.updateAppShortcutParameters()\n",
                                      "        // Shortcuts unsupported in the experimental Linux build.\n")
        if "import AppIntents" in content or "SideInstallerShortcuts." in content:
            raise ValueError(f"Unexpected AppIntents dependency in {file.name}")
        (app / file.name).write_text(content)
    for file in sorted((ROOT / "ios-live-activity").glob("*.swift")):
        shutil.copy2(file, ext / file.name)
    for name in SHARED:
        shutil.copy2(ROOT / "ios-app" / name, ext / name)
    # Put the original PNG image sets in the root bundle. This avoids needing
    # Apple's asset-catalog compiler for the simple image sets in this project.
    resource_paths = []
    assets = ROOT / "ios-app" / "Assets.xcassets"
    for imageset in sorted(assets.glob("*.imageset")):
        catalog = json.loads((imageset / "Contents.json").read_text())
        for item in catalog["images"]:
            filename = item.get("filename")
            if not filename or item.get("appearances"):
                continue
            src = imageset / filename
            scale = item.get("scale", "1x")
            suffix = "" if scale == "1x" else "@" + scale
            dest = resources / (imageset.stem + suffix + src.suffix)
            if dest.exists():
                raise ValueError(f"Duplicate image resource: {dest}")
            shutil.copy2(src, dest)
            resource_paths.append(str(dest.relative_to(output)))
    icon = resources / "SideInstallerIcon.png"
    shutil.copy2(assets / "AppIcon.appiconset" / "AppIcon~ios-marketing.png", icon)
    app_id = args.bundle_id
    ext_id = app_id + ".LiveActivity"
    expand_plist(ROOT / "ios-app" / "Info.plist", output / "App-Info.plist",
                 app_id, "SideInstaller", args.version, args.build)
    expand_plist(ROOT / "ios-live-activity" / "Info.plist", output / "Widget-Info.plist",
                 ext_id, "SideInstallerLiveActivity", args.version, args.build)
    config = {"version": 1, "bundleID": app_id, "product": "SideInstaller",
              "infoPath": "App-Info.plist", "iconPath": "Resources/SideInstallerIcon.png",
              "resources": resource_paths, "extensions": [{"product": "SideInstallerLiveActivity",
              "bundleID": ext_id, "infoPath": "Widget-Info.plist"}]}
    # JSON is a subset of YAML and is accepted by xtool's YAML parser.
    (output / "xtool.yml").write_text(json.dumps(config, indent=2) + "\n")
    (output / "Package.swift").write_text(PACKAGE)
    if args.rust_staticlib:
        library = args.rust_staticlib.resolve()
        with library.open("rb") as f:
            if f.read(8) != b"!<arch>\n":
                raise ValueError("Expected a real static archive (.a), not an executable")
        xcframework = output / "SideInstallerFFI.xcframework"
        slice_dir = xcframework / "ios-arm64"
        slice_dir.mkdir(parents=True)
        shutil.copy2(library, slice_dir / "libsideinstaller_ffi.a")
        shutil.copytree(ROOT / "rust-core" / "include", slice_dir / "Headers")
        (xcframework / "Info.plist").write_bytes(plistlib.dumps({
            "CFBundlePackageType": "XFWK", "XCFrameworkFormatVersion": "1.0",
            "AvailableLibraries": [{"LibraryIdentifier": "ios-arm64",
                "LibraryPath": "libsideinstaller_ffi.a", "HeadersPath": "Headers",
                "SupportedArchitectures": ["arm64"], "SupportedPlatform": "ios"}]
        }))
    else:
        print("Staging only: real iOS ARM64 Rust archive still required.")
    print(f"Staged {len(list(app.glob('*.swift')))} app Swift files, "
          f"{len(list(ext.glob('*.swift')))} widget Swift files, "
          f"{len(resource_paths)} image resources in {output}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--rust-staticlib", type=Path)
    parser.add_argument("--bundle-id", default="com.frizzlem.sideinstaller")
    parser.add_argument("--version", default="0.9.0")
    parser.add_argument("--build", default="1")
    stage(parser.parse_args())
