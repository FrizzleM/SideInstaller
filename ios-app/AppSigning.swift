import Foundation

// MARK: - What an app is signed as
//
// SideInstaller signs an app under one App ID, its bundle ID with the team
// after it, whose profile its extensions share. A free Apple ID gets ten App
// IDs, each for seven days, and can't take one back, so with all ten used an
// app can take the one of an app that's gone; and an app whose extensions iOS
// refuses that way can have an App ID for each. What's chosen for one signing
// is in `SignAs`, and `AppSigning` keeps it for the next refresh. After
// BariStore, whose idea it is.

/// `si_sign_ipa`'s options: what an app is signed as, where that isn't the
/// usual. As it's made, it's the usual.
struct SignAs: Encodable, Equatable {
    /// The App ID it takes in place of its own.
    var appID: String?
    /// An App ID and a profile for each extension.
    var extensionIDs = false
    /// `AppSigning.ownIDs`, from when it was signed before.
    var knownIDs: [String: String] = [:]
    /// The app groups it gets in place of its own.
    var appGroups: [String] = []
    /// The UDIDs of the Apple Watches its Watch app is for.
    var watches: [String] = []
    /// For an Apple TV.
    var tv = false

    private enum CodingKeys: String, CodingKey {
        case appID = "app_id", extensionIDs = "extension_ids", knownIDs = "known_ids"
        case appGroups = "app_groups", watches, tv
    }

    /// As the C function takes it; nil for the usual.
    var json: String? {
        guard self != SignAs() else { return nil }
        return (try? JSONEncoder().encode(self)).map { String(decoding: $0, as: UTF8.self) }
    }
}

/// What `si_sign_ipa` says of the app it signed.
struct SignedApp: Decodable, Equatable {
    /// The signed `.app`.
    let path: String
    let bundleID: String
    /// The identifiers of its extensions and Watch apps that have an App ID of
    /// their own, by their folders in the app.
    let ownIDs: [String: String]
    /// How many extensions were signed with the app's own profile.
    let sharing: Int
    let appGroups: [String]
    /// When the first of its profiles runs out.
    let expires: Date?

    private enum CodingKeys: String, CodingKey {
        case path, bundleID = "bundle_id", ownIDs = "own_ids", sharing, appGroups = "app_groups", expires
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        path = try c.decode(String.self, forKey: .path)
        bundleID = try c.decode(String.self, forKey: .bundleID)
        ownIDs = try c.decode([String: String].self, forKey: .ownIDs)
        sharing = try c.decode(Int.self, forKey: .sharing)
        appGroups = try c.decode([String].self, forKey: .appGroups)
        expires = try c.decodeIfPresent(Double.self, forKey: .expires).map(Date.init(timeIntervalSince1970:))
    }
}

/// How SideInstaller signed an installed app, which signing it again repeats.
struct AppSigning: Codable, Equatable {
    /// The bundle ID in its IPA, which a source lists it under.
    let original: String
    /// The same with what Customize changed, or its own for a copy of
    /// LiveContainer. The installed app's is this one with the team after it,
    /// except under another app's App ID.
    let bundleID: String
    /// `SignedApp.ownIDs`
    var ownIDs: [String: String] = [:]
    var appGroups: [String] = []
    /// Which extra copy of LiveContainer it is.
    var copy: LiveContainerCopy?
    /// When its Apple Watch app stops opening on the Watch, or
    /// `WatchApp.notThereYet`. Nil when it has none, or none was wanted.
    var watchUntil: Date?

    /// Its extensions have App IDs of their own.
    var hasExtensionIDs: Bool { ownIDs.keys.contains { !Self.isOnWatch($0) } }

    /// The App IDs a new profile alone refreshes, besides the app's. Not the
    /// Watch app's: watchOS takes no new profile without the app.
    var extensionIDs: [String] {
        ownIDs.filter { !Self.isOnWatch($0.key) }.map(\.value).sorted()
    }

    /// Whether `folder`, in an app, holds an Apple Watch app or a part of one.
    static func isOnWatch(_ folder: String) -> Bool {
        folder.hasPrefix("Watch/") || folder.hasPrefix("com.apple.WatchPlaceholder/")
    }

    /// The usual App ID of an app with this bundle ID.
    static func usualID(_ bundleID: String, team: String) -> String {
        bundleID.hasSuffix("." + team) ? bundleID : "\(bundleID).\(team)"
    }

    /// Whether the app installed as `installed` runs under another app's App ID.
    func isUnderAnother(_ installed: String) -> Bool {
        installed != bundleID && !ProfileMatcher.installed(installed, isBuiltFrom: bundleID, teamID: nil)
    }

    /// What signs the app installed as `installed` as it was signed, for
    /// `watches`.
    func again(_ installed: String, watches: [String] = []) -> SignAs {
        var signAs = SignAs()
        if isUnderAnother(installed) { signAs.appID = installed }
        signAs.extensionIDs = hasExtensionIDs
        signAs.knownIDs = ownIDs
        if copy != nil { signAs.appGroups = appGroups }
        signAs.watches = watchUntil == nil ? [] : watches
        return signAs
    }
}

// MARK: - App IDs and the apps that use them

/// One of the team's App IDs.
struct TeamAppID: Hashable, Identifiable {
    /// With the team after it, as signing registers them.
    let identifier: String
    let name: String
    let expires: Date?

    var id: String { identifier }
    var isWildcard: Bool { identifier.hasSuffix("*") }
}

/// An installed app and the team that signed it: only its team's apps can use
/// one of its App IDs.
struct DeviceApp: Equatable {
    let bundleID: String
    let name: String
    let team: String?
    var appGroups: [String] = []

    /// From installation_proxy's plist of the app; nil without a bundle ID.
    init?(plist: [String: Any]) {
        guard let bundleID = plist["CFBundleIdentifier"] as? String else { return nil }
        let names = ["CFBundleDisplayName", "CFBundleName"].compactMap { plist[$0] as? String }
        let entitlements = plist["Entitlements"] as? [String: Any]
        self.init(bundleID: bundleID, name: names.first { !$0.isEmpty } ?? bundleID,
                  team: Self.team(of: entitlements?["application-identifier"] as? String),
                  appGroups: entitlements?[ProfileRefresh.appGroupsKey] as? [String] ?? [])
    }

    init(bundleID: String, name: String, team: String?, appGroups: [String] = []) {
        (self.bundleID, self.name, self.team, self.appGroups) = (bundleID, name, team, appGroups)
    }

    /// The team in front of an application identifier.
    static func team(of identifier: String?) -> String? {
        guard let identifier, let dot = identifier.firstIndex(of: "."), dot != identifier.startIndex else { return nil }
        return String(identifier[..<dot])
    }
}

/// Which app each of a team's App IDs belongs to. Static functions with no
/// device state, so they can be tested on their own.
enum AppIDUse {
    /// The app among `bundleIDs` that the App ID `identifier` belongs to: the
    /// one under that very ID, or the one it's an extension of. Nil when no app
    /// uses it.
    static func user(of identifier: String, among bundleIDs: some Sequence<String>) -> String? {
        bundleIDs.filter { identifier == $0 || identifier.hasPrefix($0 + ".") }.max { $0.count < $1.count }
    }

    /// The App IDs of `listed` that no app on `apps` uses, for another app of
    /// `team`'s to take.
    static func free(_ listed: [TeamAppID], apps: [DeviceApp], team: String) -> [TeamAppID] {
        let used = apps.filter { $0.team == team }.map(\.bundleID)
        return listed.filter { !$0.isWildcard && user(of: $0.identifier, among: used) == nil }
    }

    /// True for an app that signs itself again and registers its own App ID
    /// for it: under another app's it would install a second copy of itself.
    static func renewsItself(_ bundleID: String) -> Bool {
        if bundleID == "app.stik.store" || SelfResign.isSideInstaller(bundleID: bundleID) { return true }
        return InstallSource.allCases.contains { source in
            source != .liveContainer
                && source.pairingBundleIDBase.map { bundleID == $0 || bundleID.hasPrefix($0 + ".") } ?? false
        }
    }
}

/// Which app uses each of a team's App IDs, as the Developer portal page says.
struct AppIDUsers: Equatable {
    /// The apps known to use them.
    let apps: [DeviceApp]
    /// They're all of this iPhone's, so an App ID none of them uses is free.
    let isComplete: Bool

    enum User: Equatable {
        case app(String), nobody
    }

    /// Who uses the App ID `identifier`; nil when that isn't known.
    func user(of identifier: String) -> User? {
        guard !identifier.hasSuffix("*") else { return nil }
        if let id = AppIDUse.user(of: identifier, among: apps.map(\.bundleID)) {
            return .app(apps.first { $0.bundleID == id }?.name ?? id)
        }
        return isComplete ? .nobody : nil
    }
}

/// The apps SideInstaller put on other devices with an Apple ID: someone
/// else's iPhone (Side by Side) or an Apple TV. This iPhone can't see them, and
/// they use App IDs too.
enum OtherDeviceApps {
    struct Entry: Codable, Equatable {
        let bundleID: String
        let name: String
        let team: String
        /// The device, by its UDID.
        let device: String
        /// When its App ID is given back, unless it's signed again.
        let until: Date
    }

    private static let key = "appsOnOtherDevices"

    /// The ones whose App IDs are still in use.
    static func all(now: Date = Date(), defaults: UserDefaults = .standard) -> [Entry] {
        guard let data = defaults.data(forKey: key) else { return [] }
        return ((try? JSONDecoder().decode([Entry].self, from: data)) ?? []).filter { $0.until > now }
    }

    static func record(_ entry: Entry, now: Date = Date(), defaults: UserDefaults = .standard) {
        write(all(now: now, defaults: defaults).filter {
            $0.bundleID != entry.bundleID || $0.device != entry.device
        } + [entry], defaults)
    }

    /// Forgets the app `bundleID` on `device`, or all of that device's.
    static func forget(_ bundleID: String? = nil, on device: String, defaults: UserDefaults = .standard) {
        write(all(defaults: defaults).filter {
            $0.device != device || (bundleID != nil && $0.bundleID != bundleID)
        }, defaults)
    }

    private static func write(_ entries: [Entry], _ defaults: UserDefaults) {
        guard let data = try? JSONEncoder().encode(entries) else { return }
        defaults.set(data, forKey: key)
    }

    static func deviceApps(now: Date = Date(), defaults: UserDefaults = .standard) -> [DeviceApp] {
        all(now: now, defaults: defaults).map { DeviceApp(bundleID: $0.bundleID, name: $0.name, team: $0.team) }
    }
}
