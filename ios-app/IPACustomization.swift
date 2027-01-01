import Foundation
import UIKit
import SideInstallerFFI

// MARK: - What the user changes

/// What the user changed about a custom .ipa before it's signed: the Customize
/// sheet's choices, the ones Feather offers that free signing can carry. Kept
/// per bundle ID (`IPACustomizationStore`), so a refresh, a Shortcut, or a
/// newer copy of the same app is signed the same way without asking again.
struct IPACustomization: Codable, Equatable {
    /// Home Screen name (`CFBundleDisplayName` and `CFBundleName`).
    var name: String?
    /// Main bundle ID; extensions move with it. Signing still adds the team ID.
    var bundleID: String?
    /// `CFBundleShortVersionString` and `CFBundleVersion`.
    var version: String?
    /// The version the IPA had when `version` was set. A newer copy of the app
    /// keeps its own version rather than wearing the old override.
    var versionReplaces: String?
    /// A new icon is saved beside these choices (`IPACustomizationStore.icon`).
    var hasIcon = false
    /// Paths inside the app to leave out, e.g. "Frameworks/Foo.framework".
    var removedFiles: [String] = []
    /// Load commands to take out of the main executable, e.g. "@rpath/Tweak.dylib".
    var removedDylibs: [String] = []
    var appearance: Appearance = .standard
    /// `MinimumOSVersion`; nil keeps the app's own.
    var minimumOS: String?
    /// `UIFileSharingEnabled` and `LSSupportsOpeningDocumentsInPlace`: the app's
    /// Documents folder shows in the Files app.
    var filesAppAccess = false
    /// `UISupportsDocumentBrowser`.
    var documentBrowser = false
    /// `CADisableMinimumFrameDurationOnPhone`: up to 120 Hz on ProMotion screens.
    var proMotion = false
    /// `GCSupportsGameMode`.
    var gameMode = false
    /// `UIRequiresFullScreen`: no Split View or Slide Over on iPad.
    var iPadFullScreen = false
    /// Drops `CFBundleURLTypes`, so links stop opening the app.
    var removeURLSchemes = false
    /// Also writes a new name over the translated ones (`InfoPlist.strings`),
    /// which the Home Screen shows ahead of `CFBundleDisplayName`.
    var renameTranslations = true
    var liquidGlass: LiquidGlass = .standard
    /// Tweak files saved beside these choices (`IPACustomizationStore.tweaks`),
    /// by name, in the order they're added.
    var tweaks: [String] = []
    /// Extensions load the tweaks as well as the app.
    var injectIntoExtensions = false
    /// An entitlements file is saved beside these choices
    /// (`IPACustomizationStore.entitlements`), signed in on top of the
    /// provisioning profile's.
    var hasEntitlements = false
    /// An App ID for each extension, which share the app's otherwise.
    var extensionIDs = false
    /// Its Apple Watch app goes onto the paired Apple Watch.
    var installsOnWatch = false
    /// The next install makes an extra copy of LiveContainer. Used once.
    var liveContainerCopy: LiveContainerCopy?

    enum Appearance: String, Codable, CaseIterable, Identifiable {
        case standard, light, dark
        var id: String { rawValue }
        /// `UIUserInterfaceStyle`'s value; nil leaves the app's own.
        var plistValue: String? {
            switch self {
            case .standard: nil
            case .light:    "Light"
            case .dark:     "Dark"
            }
        }
    }

    enum LiquidGlass: String, Codable, CaseIterable, Identifiable {
        /// As the app was built.
        case standard
        /// `UIDesignRequiresCompatibility`: the look from before iOS 26.
        case off
        /// The executable reports the iOS 26 SDK, so iOS draws it with Liquid
        /// Glass. Not every app copes.
        case on
        var id: String { rawValue }
    }

    /// What `minimumOS` may be set to.
    static let minimumOSChoices = ["18.0", "17.0", "16.0", "15.0", "14.0"]

    init() {}

    /// True when signing it would change nothing.
    var changesNothing: Bool {
        var plain = IPACustomization()
        plain.renameTranslations = renameTranslations
        plain.versionReplaces = versionReplaces
        return self == plain
    }

    /// True when it changes the app itself, not only what it's signed as.
    var changesApp: Bool {
        var app = self
        app.extensionIDs = false
        app.installsOnWatch = false
        app.liveContainerCopy = nil
        return !app.changesNothing
    }

    /// These choices as they change an extra copy of LiveContainer, whose name,
    /// identifier, icon and links are its own.
    var forCopy: IPACustomization {
        var copy = self
        copy.name = nil
        copy.bundleID = nil
        copy.hasIcon = false
        copy.removeURLSchemes = false
        return copy
    }

    /// These choices as they stand for an IPA whose app is `info`: a version
    /// set for another version of the app is dropped, as are a name, bundle ID
    /// and version that only repeat the app's own.
    func resolved(for info: IPALibrary.AppInfo) -> IPACustomization {
        var out = self
        if out.name?.trimmingCharacters(in: .whitespaces).isEmpty != false || out.name == info.name {
            out.name = nil
        }
        if out.bundleID?.trimmingCharacters(in: .whitespaces).isEmpty != false || out.bundleID == info.bundleID {
            out.bundleID = nil
        }
        if out.version?.trimmingCharacters(in: .whitespaces).isEmpty != false
            || out.version == info.version || out.versionReplaces != info.version {
            out.version = nil
        }
        if out.version == nil { out.versionReplaces = nil }
        return out
    }

    // Each key is optional, so choices saved before a key existed still load.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = try c.decodeIfPresent(String.self, forKey: .name)
        bundleID = try c.decodeIfPresent(String.self, forKey: .bundleID)
        version = try c.decodeIfPresent(String.self, forKey: .version)
        versionReplaces = try c.decodeIfPresent(String.self, forKey: .versionReplaces)
        hasIcon = try c.decodeIfPresent(Bool.self, forKey: .hasIcon) ?? false
        removedFiles = try c.decodeIfPresent([String].self, forKey: .removedFiles) ?? []
        removedDylibs = try c.decodeIfPresent([String].self, forKey: .removedDylibs) ?? []
        appearance = (try? c.decodeIfPresent(Appearance.self, forKey: .appearance)) ?? .standard
        minimumOS = try c.decodeIfPresent(String.self, forKey: .minimumOS)
        filesAppAccess = try c.decodeIfPresent(Bool.self, forKey: .filesAppAccess) ?? false
        documentBrowser = try c.decodeIfPresent(Bool.self, forKey: .documentBrowser) ?? false
        proMotion = try c.decodeIfPresent(Bool.self, forKey: .proMotion) ?? false
        gameMode = try c.decodeIfPresent(Bool.self, forKey: .gameMode) ?? false
        iPadFullScreen = try c.decodeIfPresent(Bool.self, forKey: .iPadFullScreen) ?? false
        removeURLSchemes = try c.decodeIfPresent(Bool.self, forKey: .removeURLSchemes) ?? false
        renameTranslations = try c.decodeIfPresent(Bool.self, forKey: .renameTranslations) ?? true
        liquidGlass = (try? c.decodeIfPresent(LiquidGlass.self, forKey: .liquidGlass)) ?? .standard
        tweaks = try c.decodeIfPresent([String].self, forKey: .tweaks) ?? []
        injectIntoExtensions = try c.decodeIfPresent(Bool.self, forKey: .injectIntoExtensions) ?? false
        hasEntitlements = try c.decodeIfPresent(Bool.self, forKey: .hasEntitlements) ?? false
        extensionIDs = try c.decodeIfPresent(Bool.self, forKey: .extensionIDs) ?? false
        installsOnWatch = try c.decodeIfPresent(Bool.self, forKey: .installsOnWatch) ?? false
        liveContainerCopy = try? c.decodeIfPresent(LiveContainerCopy.self, forKey: .liveContainerCopy)
    }
}

// MARK: - Where the choices are kept

/// The Customize sheet's choices, one JSON file per original bundle ID, with
/// what was picked for them beside it: the icon as a PNG, the entitlements
/// file, and a folder of tweaks. The Install tab keeps them in Application
/// Support: custom IPAs' in `installs`, the choices made under Advanced for
/// SideInstaller's own builds (SideStore, LiveContainer + SideStore, Madeira,
/// AltStore) in `knownBuilds`. Side by Side keeps its own with the IPA it
/// picked, so choices made for someone else's iPhone never touch this one's apps.
struct IPACustomizationStore: Equatable {
    let folder: URL
    /// Holds choices for SideInstaller's own builds, which a store of custom
    /// IPAs' choices never applies to, and the other way round.
    var forKnownBuilds = false

    static let installs = IPACustomizationStore(folder: PrivateStore.customizations)
    static let knownBuilds = IPACustomizationStore(
        folder: PrivateStore.customizations.appendingPathComponent("builds", isDirectory: true),
        forKnownBuilds: true)

    /// Choices for the apps an Apple TV gets (Tools › Apple TV).
    static let appleTV = IPACustomizationStore(
        folder: PrivateStore.customizations.appendingPathComponent("apple-tv", isDirectory: true))

    /// The Install tab's store for the IPA at `ipa`: `knownBuilds` for one of
    /// SideInstaller's own builds, `installs` for any other app.
    static func forInstall(of ipa: URL) -> IPACustomizationStore {
        IPALibrary.knownSource(ofIPAAt: ipa) == nil ? .installs : .knownBuilds
    }

    func load(bundleID: String) -> IPACustomization? {
        guard let data = try? Data(contentsOf: file(bundleID, "json")) else { return nil }
        return try? JSONDecoder().decode(IPACustomization.self, from: data)
    }

    /// Saves `customization` for `bundleID`, or forgets it when it changes
    /// nothing. `icon` replaces the saved one when `customization.hasIcon`;
    /// `tweaks` become the saved tweaks, in order, and `entitlements` the
    /// saved file, each copied in unless it's the saved one already.
    func save(_ customization: IPACustomization, icon: UIImage?, tweaks: [URL] = [], entitlements: URL? = nil,
              bundleID: String) throws {
        var customization = customization
        customization.hasEntitlements = entitlements != nil
        customization.tweaks = []
        let fm = FileManager.default
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)

        // Tweaks first: their names go into the choices.
        let tweakFolder = file(bundleID, "tweaks")
        let staging = folder.appendingPathComponent(".tweaks-\(UUID().uuidString)", isDirectory: true)
        if !tweaks.isEmpty {
            try fm.createDirectory(at: staging, withIntermediateDirectories: true)
            for tweak in tweaks where !customization.tweaks.contains(tweak.lastPathComponent) {
                try fm.copyItem(at: tweak, to: staging.appendingPathComponent(tweak.lastPathComponent))
                customization.tweaks.append(tweak.lastPathComponent)
            }
        }
        // The extensions switch means nothing without a tweak.
        if customization.tweaks.isEmpty { customization.injectIntoExtensions = false }
        guard !customization.changesNothing else {
            try? fm.removeItem(at: staging)
            forget(bundleID: bundleID)
            return
        }
        try? fm.removeItem(at: tweakFolder)
        if !tweaks.isEmpty { try fm.moveItem(at: staging, to: tweakFolder) }

        // In a folder of its own, so it keeps the name it was picked with.
        let entitlementsFolder = file(bundleID, "entitlements")
        if let entitlements {
            if entitlements.deletingLastPathComponent().standardizedFileURL != entitlementsFolder.standardizedFileURL {
                try? fm.removeItem(at: entitlementsFolder)
                try fm.createDirectory(at: entitlementsFolder, withIntermediateDirectories: true)
                try fm.copyItem(at: entitlements, to: entitlementsFolder.appendingPathComponent(entitlements.lastPathComponent))
            }
        } else {
            try? fm.removeItem(at: entitlementsFolder)
        }

        let png = file(bundleID, "png")
        if customization.hasIcon {
            if let icon, let data = IconRenderer.png(icon, side: 1024) {
                try data.write(to: png, options: .atomic)
            }
        } else {
            try? fm.removeItem(at: png)
        }
        try JSONEncoder().encode(customization).write(to: file(bundleID, "json"), options: .atomic)
    }

    func forget(bundleID: String) {
        for ext in ["json", "png", "entitlements", "tweaks"] {
            try? FileManager.default.removeItem(at: file(bundleID, ext))
        }
    }

    /// The icon saved for `bundleID`, if one was picked.
    func icon(bundleID: String) -> UIImage? {
        UIImage(contentsOfFile: file(bundleID, "png").path)
    }

    /// The saved tweak files `customization` names, in order.
    func tweaks(bundleID: String, _ customization: IPACustomization) -> [URL] {
        let tweakFolder = file(bundleID, "tweaks")
        return customization.tweaks.map { tweakFolder.appendingPathComponent($0) }
            .filter { FileManager.default.fileExists(atPath: $0.path) }
    }

    /// The saved entitlements file, when `customization` has one.
    func entitlements(bundleID: String, _ customization: IPACustomization) -> URL? {
        guard customization.hasEntitlements else { return nil }
        return (try? FileManager.default.contentsOfDirectory(at: file(bundleID, "entitlements"),
                                                             includingPropertiesForKeys: nil))?
            .first { !$0.lastPathComponent.hasPrefix(".") }
    }

    /// The choices that change the IPA at `ipa` as it's signed, or nil when
    /// none do: nothing saved for its app, or it isn't the kind of app this
    /// store is for. SideInstaller's own builds take only what was chosen for
    /// them under Advanced, never a custom IPA's choices. With `copy`, those
    /// that change that copy of LiveContainer.
    func applicable(to ipa: URL, copy: LiveContainerCopy? = nil)
        -> (info: IPALibrary.AppInfo, customization: IPACustomization)? {
        guard let info = IPALibrary.appInfo(at: ipa), var saved = choices(for: info, ipa: ipa) else { return nil }
        if copy != nil { saved = saved.forCopy }
        return saved.changesApp ? (info, saved) : nil
    }

    /// The choices kept for the IPA at `ipa`, whose app is `info`, with those
    /// that only say what it's signed as; nil without any.
    func choices(for info: IPALibrary.AppInfo, ipa: URL) -> IPACustomization? {
        guard let saved = load(bundleID: info.bundleID)?.resolved(for: info), !saved.changesNothing,
              (IPALibrary.knownSource(ofIPAAt: ipa) != nil) == forKnownBuilds else { return nil }
        return saved
    }

    /// Saves what `customization` says the app is signed as, leaving the files
    /// kept beside it (icon, tweaks, entitlements) as they are.
    func saveSigning(_ customization: IPACustomization, bundleID: String) {
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try? JSONEncoder().encode(customization).write(to: file(bundleID, "json"), options: .atomic)
    }

    /// Drops the choice the install that just ended used up.
    func forgetOneTimeChoices(bundleID: String) {
        guard var saved = load(bundleID: bundleID), saved.liveContainerCopy != nil else { return }
        saved.liveContainerCopy = nil
        if saved.changesNothing { return forget(bundleID: bundleID) }
        try? JSONEncoder().encode(saved).write(to: file(bundleID, "json"), options: .atomic)
    }

    /// What the IPA at `ipa` installs as once its saved choices are applied, or
    /// as that `copy` of LiveContainer: the Sideloaded apps page matches
    /// installed apps to IPAs by this.
    func effectiveInfo(of info: IPALibrary.AppInfo, ipa: URL, copy: LiveContainerCopy? = nil) -> IPALibrary.AppInfo {
        guard let saved = choices(for: info, ipa: ipa) else { return copy?.installs(info) ?? info }
        var facts = info.facts
        if let version = saved.version {
            // `apply` writes it as both.
            facts.version = version
            facts.build = version
        }
        let installs = IPALibrary.AppInfo(bundleID: saved.bundleID ?? info.bundleID,
                                          name: saved.name ?? info.name,
                                          version: saved.version ?? info.version,
                                          minimumOS: saved.minimumOS ?? info.minimumOS,
                                          facts: facts, published: info.bundleID,
                                          isForAppleTV: info.isForAppleTV)
        return copy?.installs(installs) ?? installs
    }

    private func file(_ bundleID: String, _ ext: String) -> URL {
        let safe = String(bundleID.map { $0.isLetter || $0.isNumber || $0 == "." || $0 == "-" ? $0 : "_" })
        return folder.appendingPathComponent("\(safe.isEmpty ? "app" : safe).\(ext)")
    }
}

// MARK: - What the IPA holds

/// What the Customize sheet shows of an IPA, read straight from the archive
/// without unpacking it.
struct IPAContents {
    let ipa: URL
    let info: IPALibrary.AppInfo
    /// The app's own icon, when it ships one as a PNG (most do, beside their
    /// asset catalog).
    let icon: UIImage?
    /// Alternate icons the app ships as PNGs.
    let alternateIcons: [AlternateIcon]
    /// Top-level entries in Frameworks/, PlugIns/ and Extensions/.
    let frameworks: [Item]
    let plugIns: [Item]
    /// Libraries the main executable loads from inside the app, the ones
    /// Feather lists; system libraries are only counted.
    let dylibs: [String]
    let systemDylibCount: Int
    /// `MinimumOSVersion` as the app has it.
    let minimumOS: String?
    /// The app opens links of its own (`CFBundleURLTypes`).
    let hasURLSchemes: Bool
    /// It comes with an Apple Watch app.
    let hasWatchApp: Bool

    struct AlternateIcon: Identifiable {
        let name: String
        let image: UIImage
        var id: String { name }
    }

    /// A framework or extension, by its path inside the app.
    struct Item: Identifiable, Hashable {
        /// e.g. "Frameworks/Foo.framework"
        let path: String
        let size: Int
        var id: String { path }
        var name: String { (path as NSString).lastPathComponent }
    }

    /// Reads `ipa`. Blocking: call it off the main thread.
    static func read(_ ipa: URL) -> IPAContents? {
        guard let info = IPALibrary.appInfo(at: ipa),
              let files = IPALibrary.archiveFiles(at: ipa) else { return nil }
        // "Payload/<name>.app/", the one app's root.
        guard let plistFile = files.first(where: {
                  let parts = $0.path.split(separator: "/", omittingEmptySubsequences: false)
                  return parts.count == 3 && parts[0] == "Payload" && parts[1].hasSuffix(".app")
                      && parts[2] == "Info.plist"
              }),
              let raw = IPALibrary.contents(of: plistFile, in: ipa),
              let plist = (try? PropertyListSerialization.propertyList(from: raw, format: nil)) as? [String: Any]
        else { return nil }
        let root = String(plistFile.path.dropLast("Info.plist".count))
        var inApp: [String: IPALibrary.ArchiveFile] = [:]
        for file in files where file.path.hasPrefix(root) {
            inApp[String(file.path.dropFirst(root.count))] = file
        }

        /// "AppIcon60x60" is stored as AppIcon60x60@2x.png, @3x, ~ipad…: the
        /// largest one that decodes wins. `loose` takes any file starting with
        /// the name, for an asset catalog's name such as "AppIcon".
        func image(named base: String, loose: Bool = false) -> UIImage? {
            let stem = base.hasSuffix(".png") ? String(base.dropLast(4)) : base
            guard !stem.isEmpty else { return nil }
            let candidates = inApp.filter { path, _ in
                guard !path.contains("/"), path.hasPrefix(stem), path.lowercased().hasSuffix(".png") else { return false }
                if loose || path.count == stem.count + 4 { return true }
                return "@~.".contains(path[path.index(path.startIndex, offsetBy: stem.count)])
            }
            for (_, file) in candidates.sorted(by: { $0.value.size > $1.value.size }) {
                if let data = IPALibrary.contents(of: file, in: ipa), let image = UIImage(data: data) {
                    return image
                }
            }
            return nil
        }

        let icons = plist["CFBundleIcons"] as? [String: Any]
        let primary = icons?["CFBundlePrimaryIcon"] as? [String: Any]
        var iconNames = Array((primary?["CFBundleIconFiles"] as? [String] ?? []).reversed())
        iconNames += plist["CFBundleIconFiles"] as? [String] ?? []
        if let single = plist["CFBundleIconFile"] as? String { iconNames.append(single) }
        let catalogNames = [primary?["CFBundleIconName"] as? String, "AppIcon"].compactMap { $0 }
        let icon = iconNames.lazy.compactMap { image(named: $0) }.first
            ?? catalogNames.lazy.compactMap { image(named: $0, loose: true) }.first

        let alternates = (icons?["CFBundleAlternateIcons"] as? [String: Any] ?? [:])
            .compactMap { name, value -> AlternateIcon? in
                guard let files = (value as? [String: Any])?["CFBundleIconFiles"] as? [String],
                      let image = files.reversed().lazy.compactMap({ image(named: $0) }).first else { return nil }
                return AlternateIcon(name: name, image: image)
            }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }

        func items(in folder: String, only ext: String? = nil) -> [Item] {
            var sizes: [String: Int] = [:]
            for (path, file) in inApp where path.hasPrefix(folder + "/") {
                let rest = path.dropFirst(folder.count + 1)
                guard let top = rest.split(separator: "/").first else { continue }
                if let ext, !top.hasSuffix("." + ext) { continue }
                sizes["\(folder)/\(top)", default: 0] += file.size
            }
            return sizes.map { Item(path: $0.key, size: $0.value) }
                .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
        }

        var dylibs: [String] = [], system = 0
        if let exe = plist["CFBundleExecutable"] as? String, let file = inApp[exe],
           let head = IPALibrary.prefix(of: file, in: ipa, maxBytes: 8 << 20) {
            for path in MachOEditor.dylibs(inHeader: head) {
                if path.hasPrefix("/") { system += 1 } else { dylibs.append(path) }
            }
        }

        return IPAContents(ipa: ipa, info: info, icon: icon, alternateIcons: alternates,
                           frameworks: items(in: "Frameworks"),
                           plugIns: items(in: "PlugIns") + items(in: "Extensions", only: "appex"),
                           dylibs: dylibs, systemDylibCount: system,
                           minimumOS: plist["MinimumOSVersion"] as? String,
                           hasURLSchemes: (plist["CFBundleURLTypes"] as? [Any])?.isEmpty == false,
                           hasWatchApp: files.contains { IPALibrary.isInWatchApp($0.path) })
    }
}

// MARK: - Changing the unpacked app

/// Changes an unpacked app the way the Customize sheet's choices say, before
/// it's signed. Feather's `SigningHandler.modify` is the model.
enum IPACustomizer {

    enum Failure: LocalizedError {
        case noInfoPlist
        var errorDescription: String? { L("The app has no Info.plist to change.") }
    }

    /// Unpacks the IPA at `ipa` and changes it as `store` keeps for its app,
    /// returning the `.app` to sign and the entitlements file to sign it
    /// with; nil when nothing is kept for it, and the IPA is signed as it is.
    /// `copy` makes LiveContainer into one of its extra copies for `team`, with
    /// or without anything kept. `keepsWatch` leaves its Apple Watch app in, for
    /// one that gets signed too. Blocking: the sign queues call it.
    static func prepare(ipa: String, store: IPACustomizationStore, copy: LiveContainerCopy? = nil, team: String = "",
                        keepsWatch: Bool = false,
                        log: (String) -> Void) throws -> (app: String, entitlements: String?)? {
        let url = URL(fileURLWithPath: ipa)
        let kept = store.applicable(to: url, copy: copy)
        guard let info = kept?.info ?? (copy == nil ? nil : IPALibrary.appInfo(at: url)) else { return nil }
        let customization = kept?.customization ?? IPACustomization()
        if let copy { log("Making \(info.name) into \(copy.name) …") }
        if kept != nil { log("Changing \(copy?.name ?? info.name) before signing, as set under Customize …") }
        var app: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_extract_ipa(ipa, keepsWatch ? 1 : 0, &app, &error)
        guard rc == 0, let app else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(L("Couldn't unpack %@ to change it: %@", url.lastPathComponent, msg))
        }
        let appPath = String(cString: app)
        si_string_free(app)
        let icon = customization.hasIcon ? store.icon(bundleID: info.bundleID) : nil
        let tweaks = store.tweaks(bundleID: info.bundleID, customization)
        do {
            let folder = URL(fileURLWithPath: appPath)
            try copy?.make(in: folder, team: team)
            let changes = try apply(customization, icon: icon, tweaks: tweaks, to: folder)
            log(changes.isEmpty ? "Customize: nothing to change." : "Customize: \(changes.joined(separator: "; ")).")
        } catch {
            Engine.discardUnpackedApp(at: appPath)
            throw EngineError.message(L("Couldn't change %@ before signing: %@", info.name, error.localizedDescription))
        }
        let entitlements = store.entitlements(bundleID: info.bundleID, customization)
        if let entitlements { log("Customize: signing with the entitlements in \(entitlements.lastPathComponent).") }
        return (appPath, entitlements?.path)
    }

    /// Applies `c` to the `.app` at `app`, with `icon` as its new icon when
    /// `c.hasIcon` and `tweaks` injected. Returns what it changed, for the log.
    static func apply(_ c: IPACustomization, icon: UIImage?, tweaks: [URL] = [], to app: URL) throws -> [String] {
        let fm = FileManager.default
        let plistURL = app.appendingPathComponent("Info.plist")
        guard let data = try? Data(contentsOf: plistURL),
              var info = (try? PropertyListSerialization.propertyList(from: data, format: nil)) as? [String: Any]
        else { throw Failure.noInfoPlist }
        var done: [String] = []

        // Files first, so nothing below edits what's about to go.
        for path in c.removedFiles {
            let target = app.appendingPathComponent(path).standardizedFileURL
            guard target.path.hasPrefix(app.standardizedFileURL.path + "/"),
                  fm.fileExists(atPath: target.path) else { continue }
            try fm.removeItem(at: target)
            done.append("removed \(path)")
        }

        if let newID = c.bundleID, let oldID = info["CFBundleIdentifier"] as? String, newID != oldID {
            info["CFBundleIdentifier"] = newID
            let moved = try moveNestedIdentifiers(in: app, from: oldID, to: newID)
            done.append("bundle ID \(oldID) → \(newID)" + (moved > 0 ? " (and \(moved) extension\(moved == 1 ? "" : "s"))" : ""))
        }
        if let name = c.name {
            info["CFBundleDisplayName"] = name
            info["CFBundleName"] = name
            done.append("name → \(name)")
            if c.renameTranslations {
                let renamed = renameTranslations(in: app, to: name)
                if renamed > 0 { done.append("name written over \(renamed) translation\(renamed == 1 ? "" : "s")") }
            }
        }
        if let version = c.version {
            info["CFBundleShortVersionString"] = version
            info["CFBundleVersion"] = version
            done.append("version → \(version)")
        }
        if c.hasIcon, let icon {
            try writeIcon(icon, into: app, info: &info)
            done.append("new icon")
        }

        func set(_ key: String, _ value: Any, _ label: String) {
            info[key] = value
            done.append(label)
        }
        if let style = c.appearance.plistValue { set("UIUserInterfaceStyle", style, "appearance → \(style)") }
        if let minimum = c.minimumOS { set("MinimumOSVersion", minimum, "minimum iOS → \(minimum)") }
        if c.filesAppAccess {
            info["LSSupportsOpeningDocumentsInPlace"] = true
            set("UIFileSharingEnabled", true, "shown in Files")
        }
        if c.documentBrowser { set("UISupportsDocumentBrowser", true, "document browser") }
        if c.proMotion { set("CADisableMinimumFrameDurationOnPhone", true, "ProMotion") }
        if c.gameMode { set("GCSupportsGameMode", true, "Game Mode") }
        if c.iPadFullScreen { set("UIRequiresFullScreen", true, "iPad full screen") }
        if c.removeURLSchemes, info.removeValue(forKey: "CFBundleURLTypes") != nil {
            done.append("URL schemes removed")
        }
        // A device list keeps the app off any iPhone it doesn't name, and the
        // install would fail on one; Feather drops it every time.
        if info.removeValue(forKey: "UISupportedDevices") != nil { done.append("device list removed") }

        if let exe = info["CFBundleExecutable"] as? String {
            let binary = app.appendingPathComponent(exe)
            if !c.removedDylibs.isEmpty {
                let removed = try MachOEditor.removeDylibs(Set(c.removedDylibs), from: binary)
                done += removed.map { "no longer loads \($0)" }
            }
            if c.liquidGlass == .on, try MachOEditor.raiseSDK(of: binary, toMajor: 26) {
                done.append("SDK version → 26.0")
            }
            done += try TweakInjector.inject(tweaks, into: app, executable: exe,
                                             intoExtensions: c.injectIntoExtensions)
        }
        switch c.liquidGlass {
        case .standard: break
        case .off: set("UIDesignRequiresCompatibility", true, "Liquid Glass off")
        case .on:  set("UIDesignRequiresCompatibility", false, "Liquid Glass on")
        }

        let out = try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
        try out.write(to: plistURL, options: .atomic)
        return done
    }

    /// Moves every nested app and extension from under `oldID` to `newID`,
    /// with the keys that name the app they belong to. Returns how many moved.
    private static func moveNestedIdentifiers(in app: URL, from oldID: String, to newID: String) throws -> Int {
        func moved(_ value: Any?) -> String? {
            guard let id = value as? String, id == oldID || id.hasPrefix(oldID + ".") else { return nil }
            return newID + id.dropFirst(oldID.count)
        }
        var count = 0
        let walker = FileManager.default.enumerator(at: app, includingPropertiesForKeys: nil)
        while let url = walker?.nextObject() as? URL {
            guard url.pathExtension == "appex" || url.pathExtension == "app" else { continue }
            let plistURL = url.appendingPathComponent("Info.plist")
            guard let data = try? Data(contentsOf: plistURL),
                  var info = (try? PropertyListSerialization.propertyList(from: data, format: nil)) as? [String: Any]
            else { continue }
            var changed = false
            if let id = moved(info["CFBundleIdentifier"]) { info["CFBundleIdentifier"] = id; changed = true; count += 1 }
            if let id = moved(info["WKCompanionAppBundleIdentifier"]) { info["WKCompanionAppBundleIdentifier"] = id; changed = true }
            if var ext = info["NSExtension"] as? [String: Any] {
                if var attributes = ext["NSExtensionAttributes"] as? [String: Any],
                   let id = moved(attributes["WKAppBundleIdentifier"]) {
                    attributes["WKAppBundleIdentifier"] = id
                    ext["NSExtensionAttributes"] = attributes
                    changed = true
                }
                if let group = ext["NSExtensionFileProviderDocumentGroup"] as? String, group.contains(oldID) {
                    ext["NSExtensionFileProviderDocumentGroup"] = group.replacingOccurrences(of: oldID, with: newID)
                    changed = true
                }
                info["NSExtension"] = ext
            }
            if changed {
                let out = try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
                try out.write(to: plistURL, options: .atomic)
            }
        }
        return count
    }

    /// Writes `name` over the display name in each translation of the app's
    /// Info.plist, which the Home Screen prefers. Returns how many changed.
    private static func renameTranslations(in app: URL, to name: String) -> Int {
        let fm = FileManager.default
        var count = 0
        let entries = (try? fm.contentsOfDirectory(at: app, includingPropertiesForKeys: nil)) ?? []
        for lproj in entries where lproj.pathExtension == "lproj" {
            let strings = lproj.appendingPathComponent("InfoPlist.strings")
            guard let table = NSMutableDictionary(contentsOf: strings) else { continue }
            var changed = false
            for key in ["CFBundleDisplayName", "CFBundleName"] where table[key] != nil {
                table[key] = name
                changed = true
            }
            if changed, table.write(to: strings, atomically: true) { count += 1 }
        }
        // Newer builds can keep every language in one table at the app's root.
        let loctable = app.appendingPathComponent("InfoPlist.loctable")
        if let data = try? Data(contentsOf: loctable),
           var table = (try? PropertyListSerialization.propertyList(from: data, format: nil)) as? [String: Any] {
            var changed = false
            for (language, value) in table {
                guard var strings = value as? [String: Any] else { continue }
                let keys = ["CFBundleDisplayName", "CFBundleName"].filter { strings[$0] != nil }
                guard !keys.isEmpty else { continue }
                for key in keys { strings[key] = name }
                table[language] = strings
                changed = true
                count += 1
            }
            if changed, let out = try? PropertyListSerialization.data(fromPropertyList: table, format: .binary, options: 0) {
                try? out.write(to: loctable, options: .atomic)
            }
        }
        return count
    }

    /// The new icon's files and the Info.plist keys that point at them. The
    /// icon name matches nothing in the asset catalog, so iOS takes the files.
    private static func writeIcon(_ icon: UIImage, into app: URL, info: inout [String: Any]) throws {
        let base = "SideInstallerIcon"
        let files: [(name: String, side: CGFloat)] = [
            ("\(base)60x60@2x.png", 120), ("\(base)60x60@3x.png", 180),
            ("\(base)76x76@2x~ipad.png", 152), ("\(base)83.5x83.5@2x~ipad.png", 167),
        ]
        for file in files {
            guard let png = IconRenderer.png(icon, side: file.side) else { continue }
            try png.write(to: app.appendingPathComponent(file.name), options: .atomic)
        }
        func primary(_ names: [String]) -> [String: Any] {
            ["CFBundleIconFiles": names, "CFBundleIconName": base]
        }
        // Alternate icons stay as they were.
        var phone = info["CFBundleIcons"] as? [String: Any] ?? [:]
        phone["CFBundlePrimaryIcon"] = primary(["\(base)60x60"])
        info["CFBundleIcons"] = phone
        var pad = info["CFBundleIcons~ipad"] as? [String: Any] ?? [:]
        pad["CFBundlePrimaryIcon"] = primary(["\(base)60x60", "\(base)76x76", "\(base)83.5x83.5"])
        info["CFBundleIcons~ipad"] = pad
    }
}

/// Square PNGs of a picked image, for the icon and its saved copy.
enum IconRenderer {
    /// `image` cropped to a centred square and drawn at `side` pixels.
    static func png(_ image: UIImage, side: CGFloat) -> Data? {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let size = image.size
        guard size.width > 0, size.height > 0 else { return nil }
        let fill = max(side / size.width, side / size.height)
        let drawn = CGSize(width: size.width * fill, height: size.height * fill)
        let origin = CGPoint(x: (side - drawn.width) / 2, y: (side - drawn.height) / 2)
        return UIGraphicsImageRenderer(size: CGSize(width: side, height: side), format: format).pngData { _ in
            image.draw(in: CGRect(origin: origin, size: drawn))
        }
    }
}
