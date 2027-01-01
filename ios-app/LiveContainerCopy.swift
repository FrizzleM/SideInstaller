import Foundation

// MARK: - LiveContainer's extra copies
//
// Two apps in LiveContainer can only be open side by side in its windows; a
// second LiveContainer opens one beside the first's. LiveContainer makes its
// second and third itself, but only gives them to the SideStore or AltStore
// that installed it, so here they're made from its IPA, the way it makes them
// (LCUtils.m, archiveIPAWithBundleName). They find each other by the links they
// open with (livecontainer2://) and share apps through LiveContainer's app
// groups. After BariStore, which does the same.

/// Which extra copy of LiveContainer an app is.
enum LiveContainerCopy: Int, Codable, CaseIterable, Identifiable {
    case second = 2, third = 3

    /// LiveContainer's bundle ID: only its own IPA makes a copy.
    static let original = "com.kdt.livecontainer"

    var id: Int { rawValue }
    /// What it's called, everywhere: on the Home Screen, its executable, and,
    /// in lower case, the link it opens with.
    var name: String { "LiveContainer\(rawValue)" }
    var bundleID: String { "com.kdt.\(name)" }

    /// What LiveContainer leaves out of a copy: its extensions, the SideStore
    /// some builds carry, and its Shortcuts actions.
    static let leavesOut = [
        "PlugIns", "Frameworks/SideStoreSupport.framework", "Frameworks/SideStore.framework",
        "Frameworks/SideStoreApp.framework", "Intents.intentdefinition", "ViewApp.intentdefinition",
        "Metadata.appintents",
    ]

    /// The app groups a copy signed for `team` gets, so that it finds
    /// LiveContainer's apps where LiveContainer finds them: all of the ones the
    /// LiveContainer among the apps `onDevice` has, in its order. Where they
    /// couldn't be read (nil), the ones it was last signed with, from `builds`.
    /// Nil without a LiveContainer of that team's.
    static func sharedGroups(team: String, onDevice: [DeviceApp]?,
                             builds: [String: InstalledBuild]) -> [String]? {
        if let onDevice {
            return onDevice.first {
                $0.team == team && $0.bundleID.lowercased().hasPrefix(original + ".") && !$0.appGroups.isEmpty
            }?.appGroups
        }
        return builds.sorted { $0.key < $1.key }.compactMap { bundleID, build -> [String]? in
            guard let signing = build.signing, signing.original == original, signing.copy == nil,
                  bundleID.hasSuffix("." + team), !signing.appGroups.isEmpty else { return nil }
            return signing.appGroups
        }.first
    }

    /// LiveContainer's Info.plist as the copy has it. `team` signs both: a
    /// LiveContainer refuses to share apps with one of another team's.
    func info(from plist: [String: Any], team: String) -> [String: Any] {
        var info = plist
        info["CFBundleDisplayName"] = name
        info["CFBundleName"] = name
        info["CFBundleExecutable"] = name
        info["CFBundleIdentifier"] = bundleID
        var link = (info["CFBundleURLTypes"] as? [[String: Any]])?.first ?? [:]
        link["CFBundleURLSchemes"] = [name.lowercased()]
        info["CFBundleURLTypes"] = [link]
        for key in ["UTExportedTypeDeclarations", "INIntentsSupported", "NSUserActivityTypes"] {
            info[key] = nil
        }
        // The grey icon LiveContainer ships for them.
        info["CFBundleIconName"] = "AppIconGrey"
        for (key, files) in [("CFBundleIcons", ["AppIconGrey60x60"]),
                             ("CFBundleIcons~ipad", ["AppIconGrey60x60", "AppIconGrey76x76"])] {
            var icons = info[key] as? [String: Any] ?? [:]
            icons["CFBundlePrimaryIcon"] = ["CFBundleIconFiles": files, "CFBundleIconName": "AppIconGrey"]
            info[key] = icons
        }
        info["PrimaryLiveContainerTeamId"] = team
        return info
    }

    /// Makes the unpacked LiveContainer at `app` into the copy.
    func make(in app: URL, team: String) throws {
        let fm = FileManager.default
        let plistURL = app.appendingPathComponent("Info.plist")
        guard let plist = (try? PropertyListSerialization.propertyList(
                  from: Data(contentsOf: plistURL), format: nil)) as? [String: Any],
              let executable = plist["CFBundleExecutable"] as? String, !executable.isEmpty
        else { throw IPACustomizer.Failure.noInfoPlist }
        for path in Self.leavesOut {
            let left = app.appendingPathComponent(path)
            if fm.fileExists(atPath: left.path) { try fm.removeItem(at: left) }
        }
        // iOS takes two executables with one UUID for the same one.
        let binary = app.appendingPathComponent(executable)
        try MachOEditor.renewUUID(of: binary)
        if executable != name { try fm.moveItem(at: binary, to: app.appendingPathComponent(name)) }
        let changed = try PropertyListSerialization.data(fromPropertyList: info(from: plist, team: team),
                                                         format: .xml, options: 0)
        try changed.write(to: plistURL, options: .atomic)
    }

    /// What the copy made of the LiveContainer `info` describes installs as.
    func installs(_ info: IPALibrary.AppInfo) -> IPALibrary.AppInfo {
        var facts = info.facts
        facts.executable = name
        return IPALibrary.AppInfo(bundleID: bundleID, name: name, version: info.version,
                                  minimumOS: info.minimumOS, facts: facts, published: info.original)
    }
}
