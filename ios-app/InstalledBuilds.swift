import Foundation

// MARK: - Which IPA an installed app came from
//
// A bundle ID doesn't say which build an app is: a fork usually keeps the
// original's. A refresh that signs an app again installs an IPA over it, so
// taking any IPA with the same bundle ID replaced a LiveContainer fork with
// LiveContainer. What was installed is noted here, and a refresh only signs an
// IPA again that is known to be that build, or a later download of the same
// one of SideInstaller's own builds. JIT reads an app's code from no other.

/// What an app's Info.plist says about the build it is. Signing leaves these
/// alone, and installation_proxy reports them for an installed app.
struct BuildFacts: Codable, Equatable {
    /// `CFBundleShortVersionString`
    var version: String?
    /// `CFBundleVersion`
    var build: String?
    var executable: String?
    /// The Xcode, SDK and Mac it was built with.
    var xcode: String?
    var sdk: String?
    var machine: String?

    init(plist: [String: Any] = [:]) {
        func text(_ key: String) -> String? {
            (plist[key] as? String).flatMap { $0.isEmpty ? nil : $0 }
        }
        version = text("CFBundleShortVersionString")
        build = text("CFBundleVersion")
        executable = text("CFBundleExecutable")
        xcode = text("DTXcodeBuild")
        sdk = text("DTSDKBuild")
        machine = text("BuildMachineOSBuild")
    }

    /// True when nothing both of them say differs.
    func agrees(with other: BuildFacts) -> Bool {
        [\BuildFacts.version, \.build, \.executable, \.xcode, \.sdk, \.machine].allSatisfy { fact in
            guard let mine = self[keyPath: fact], let theirs = other[keyPath: fact] else { return true }
            return mine == theirs
        }
    }

    /// True when they agree and both say which version and build they are,
    /// enough to take one for the other with no record of the install.
    func matches(_ other: BuildFacts) -> Bool {
        version != nil && build != nil && other.version != nil && other.build != nil && agrees(with: other)
    }
}

/// The build SideInstaller installed as an app.
struct InstalledBuild: Codable, Equatable {
    /// `IPALibrary.contentID` of the IPA it was signed from. Nil for one that
    /// wasn't signed from an IPA (SideInstaller's copy of itself).
    let ipa: String?
    /// `IPALibrary.Entry.line` of that IPA.
    let line: String?
    /// What the app said once signed, with what Customize changed.
    let facts: BuildFacts
    /// How it was signed. Nil for one installed before that was noted.
    var signing: AppSigning?

    /// `signing`, while the app that reports `device` is still the one
    /// installed then.
    func signing(of device: BuildFacts) -> AppSigning? {
        facts.agrees(with: device) ? signing : nil
    }
}

/// Which build each app SideInstaller installed is, by the bundle ID it has on
/// the device.
enum InstalledBuildLedger {
    private static let key = "installedBuilds"

    static func all(_ defaults: UserDefaults = .standard) -> [String: InstalledBuild] {
        guard let data = defaults.data(forKey: key) else { return [:] }
        return (try? JSONDecoder().decode([String: InstalledBuild].self, from: data)) ?? [:]
    }

    private static func write(_ builds: [String: InstalledBuild], _ defaults: UserDefaults) {
        guard let data = try? JSONEncoder().encode(builds) else { return }
        defaults.set(data, forKey: key)
    }

    /// Notes that `bundleID` is now `build`. `flush` is
    /// `InstalledAppsLedger.record`'s.
    static func record(_ bundleID: String, _ build: InstalledBuild, flush: Bool = false,
                       defaults: UserDefaults = .standard) {
        var builds = all(defaults)
        builds[bundleID] = build
        write(builds, defaults)
        if flush { defaults.synchronize() }
    }

    /// Notes when the Apple Watch app of `bundleID` stops opening
    /// (`AppSigning.watchUntil`).
    static func recordWatchApp(of bundleID: String, until: Date?, defaults: UserDefaults = .standard) {
        var builds = all(defaults)
        guard builds[bundleID]?.signing != nil else { return }
        builds[bundleID]?.signing?.watchUntil = until
        write(builds, defaults)
    }

    /// What the app installed as `bundleID` would be installed as under its own
    /// App ID: what tells which app it is, where it took another's.
    static func ownID(of bundleID: String, defaults: UserDefaults = .standard) -> String {
        guard let signing = all(defaults)[bundleID]?.signing, signing.isUnderAnother(bundleID) else { return bundleID }
        return signing.bundleID
    }

    /// The app of the IPA with bundle ID `original`, or that copy of
    /// LiveContainer, where it's installed under another app's App ID, among the
    /// apps `onDevice`, so that installing it again updates that one: the bundle
    /// ID it has there and how it was signed. Nil when it isn't, or is there
    /// under its own.
    static func underAnother(_ original: String, copy: LiveContainerCopy? = nil, onDevice: Set<String>, team: String,
                             defaults: UserDefaults = .standard) -> (bundleID: String, signing: AppSigning)? {
        guard !onDevice.contains(AppSigning.usualID(copy?.bundleID ?? original, team: team)) else { return nil }
        return all(defaults).compactMap { bundleID, build in
            guard let signing = build.signing, signing.original == original, signing.copy == copy,
                  signing.isUnderAnother(bundleID), onDevice.contains(bundleID) else { return nil }
            return (bundleID, signing)
        }.min { $0.bundleID < $1.bundleID }
    }

    /// Forgets the build of an app SideInstaller has just deleted.
    static func forget(_ bundleID: String, defaults: UserDefaults = .standard) {
        keep(Set(all(defaults).keys).subtracting([bundleID]), defaults: defaults)
    }

    /// Forgets the apps that aren't among `onDevice` any more.
    static func keep(_ onDevice: Set<String>, defaults: UserDefaults = .standard) {
        let builds = all(defaults)
        let kept = builds.filter { onDevice.contains($0.key) }
        if kept.count != builds.count { write(kept, defaults) }
    }
}

/// Which of the IPAs here is an installed app's own: what a refresh may sign it
/// again from, and JIT may read its code in.
enum OwnIPA {
    /// An IPA that has the app's bundle ID.
    struct Candidate {
        let url: URL
        /// `IPALibrary.contentID`
        let content: String?
        /// `IPALibrary.Entry.line`
        let line: String?
        /// As it installs, with what Customize changes.
        let facts: BuildFacts
    }

    /// The IPAs of `library`, newest first, with the bundle ID of the app
    /// installed as `bundleID`. Another build's can be among them. `signing` is
    /// how SideInstaller signed it: one under another app's App ID isn't told by
    /// its bundle ID, and a copy of LiveContainer is made from LiveContainer's.
    static func candidates(
        for bundleID: String, teamID: String?, signing: AppSigning? = nil,
        in library: [(entry: IPALibrary.Entry, info: IPALibrary.AppInfo)]
    ) -> [Candidate] {
        library.filter { ipa in
            if signing?.copy != nil { return ipa.info.original == LiveContainerCopy.original }
            if let signing { return ipa.info.bundleID == signing.bundleID }
            return ProfileMatcher.installed(bundleID, isBuiltFrom: ipa.info.bundleID, teamID: teamID)
        }.map {
            Candidate(url: $0.entry.url, content: IPALibrary.contentID(of: $0.entry.url),
                      line: $0.entry.line, facts: (signing?.copy?.installs($0.info) ?? $0.info).facts)
        }
    }

    /// The IPA among `candidates`, newest first, that the app reporting
    /// `device` is; nil when none is known to be. `record` is what
    /// SideInstaller noted installing it.
    ///
    /// With a record that still describes the app, that very IPA, or, once it's
    /// gone, a later download of the same build. An app from before the record,
    /// or that something else has replaced or updated since, takes the only one
    /// that says it's the same build: two different ones can't be told apart.
    static func pick(for device: BuildFacts, installedAs record: InstalledBuild?,
                     from candidates: [Candidate]) -> Candidate? {
        if let record, let ipa = record.ipa, record.facts.agrees(with: device) {
            if let own = candidates.first(where: { $0.content == ipa }) { return own }
            guard let line = record.line else { return nil }
            return candidates.first { $0.line == line }
        }
        let same = candidates.filter { $0.content != nil && $0.facts.matches(device) }
        return Set(same.map(\.content)).count == 1 ? same.first : nil
    }
}
