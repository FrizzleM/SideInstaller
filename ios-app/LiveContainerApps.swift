import Foundation

/// An app inside LiveContainer, which the JIT page opens with JIT in one tap
/// (Tools › JIT › In LiveContainer).
///
/// LiveContainer keeps each app in a folder of its own Documents, with what it
/// needs to know about it in an `LCAppInfo.plist` next to the app's
/// `Info.plist`. SideInstaller reads them over house_arrest, as LiveContainer's
/// own LCAppInfo.m does.
struct LiveContainerApp: Equatable {
    /// Its folder in `LiveContainerFiles.apps`, which LiveContainer's
    /// `selected` setting names to open it.
    let folder: String
    /// Its bundle ID as LiveContainer shows it.
    let bundleID: String
    let name: String
    let version: String?
    /// The JIT script it was given in LiveContainer's own settings.
    let script: String?

    /// Nil for an app without a bundle ID, and for one LiveContainer hides or
    /// locks: it asks for Face ID before it shows or opens those.
    init?(folder: String, info: [String: Any], settings: [String: Any]) {
        guard settings["isHidden"] as? Bool != true, settings["isLocked"] as? Bool != true else { return nil }
        func text(_ dict: [String: Any], _ key: String) -> String? {
            (dict[key] as? String).flatMap { $0.isEmpty ? nil : $0 }
        }
        // An app given LiveContainer's own bundle ID keeps its real one aside.
        // The key is spelled the way LiveContainer spells it.
        let original = settings["doUseLCBundleId"] as? Bool == true
            ? text(settings, "LCOrignalBundleIdentifier") : nil
        guard let bundleID = original ?? text(info, "CFBundleIdentifier") else { return nil }
        self.folder = folder
        self.bundleID = bundleID
        name = text(info, "CFBundleDisplayName") ?? text(info, "CFBundleName")
            ?? text(info, "CFBundleExecutable") ?? folder
        version = text(info, "CFBundleShortVersionString") ?? text(info, "CFBundleVersion")
        // LiveContainer keeps it in Base64 (LCAppSettingsView.swift).
        script = text(settings, "jitLaunchScriptJs").flatMap { Data(base64Encoded: $0) }
            .flatMap { String(data: $0, encoding: .utf8) }.flatMap { $0.isEmpty ? nil : $0 }
    }

    /// The picture files its `Info.plist` names for its icon, the largest
    /// first, among the files `there` in its folder. None for an app that has
    /// it only in its asset catalog.
    static func iconFiles(info: [String: Any], there: [String]) -> [String] {
        let icons = info["CFBundleIcons"] as? [String: Any]
        let primary = icons?["CFBundlePrimaryIcon"] as? [String: Any]
        let names = primary?["CFBundleIconFiles"] as? [String] ?? info["CFBundleIconFiles"] as? [String] ?? []
        return names.reversed().flatMap { name -> [String] in
            let base = name.hasSuffix(".png") ? String(name.dropLast(4)) : name
            return ["@3x.png", "@2x.png", ".png"].map { base + $0 }
        }.filter(there.contains)
    }
}

/// Where LiveContainer keeps its apps and their data, and what it makes for an
/// app before the first time it opens it.
enum LiveContainerFiles {
    /// Its apps, relative to its container. The ones it shares with
    /// LiveContainer 2 and 3 are in its app group, which house_arrest doesn't
    /// open.
    static let apps = "Documents/Applications"
    /// Its apps' data containers.
    static let data = "Documents/Data/Application"

    /// True for the bundle ID of LiveContainer or one of its copies.
    static func isLiveContainer(_ bundleID: String) -> Bool {
        bundleID.lowercased().hasPrefix("com.kdt.livecontainer")
    }

    /// The LiveContainer whose apps are listed, of the ones installed:
    /// LiveContainer itself before its copies, which share their apps with it.
    static func host(among bundleIDs: [String]) -> String? {
        bundleIDs.filter(isLiveContainer).min { a, b in
            let (first, second) = (isCopy(a), isCopy(b))
            return first == second ? a < b : !first
        }
    }

    /// LiveContainer 2 and 3 have the number at the end of the name.
    private static func isCopy(_ bundleID: String) -> Bool {
        bundleID.dropFirst("com.kdt.livecontainer".count).first?.isNumber ?? false
    }

    /// What an app needs before LiveContainer can open it straight away.
    struct FirstRun {
        /// The app's `LCAppInfo.plist`, naming its container.
        let settings: [String: Any]
        /// The container to make: its folder in `data`, and the
        /// `LCContainerInfo.plist` that goes in it. Nil when the app has one
        /// already that just isn't its default.
        let container: (folder: String, info: [String: Any])?
    }

    /// LiveContainer gives an app a data container the first time it's opened
    /// from its own page (LCAppModel.swift, LCContainer.swift). Opened from
    /// outside without one, it stops at “Container not found!”
    /// (LCBootstrap.m), so the same container is made here. Nil when the app
    /// has its default container.
    static func firstRun(of bundleID: String, settings: [String: Any],
                         newContainer: String = UUID().uuidString,
                         keychainGroup: Int = .random(in: 0..<128)) -> FirstRun? {
        if let current = settings["LCDataUUID"] as? String, !current.isEmpty { return nil }
        var settings = settings
        let existing = (settings["LCContainers"] as? [[String: Any]] ?? [])
            .compactMap { $0["folderName"] as? String }.first { !$0.isEmpty }
        if let existing {
            settings["LCDataUUID"] = existing
            return FirstRun(settings: settings, container: nil)
        }
        settings["LCContainers"] = [["folderName": newContainer, "name": newContainer]]
        settings["LCDataUUID"] = newContainer
        return FirstRun(settings: settings, container: (newContainer, [
            "appIdentifier": bundleID,
            "name": newContainer,
            "keychainGroupId": keychainGroup,
            "isolateAppGroup": false,
            "spoofIdentifierForVendor": false,
        ]))
    }
}
