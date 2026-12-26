import Foundation
import Testing
@testable import SideInstaller

/// Which IPA a refresh may sign an app again from. A fork keeps the original's
/// bundle ID, so an IPA that merely has the installed app's isn't always its
/// own. Teams, versions and build numbers are made up.
@Suite("The IPA an app is refreshed from")
struct InstalledBuildsTests {

    private static let team = "ABCDE12345"
    private static let bundleID = "com.kdt.livecontainer"
    private static let installedID = "com.kdt.livecontainer.ABCDE12345"

    private static func plist(_ version: String = "3.8.1", build: String = "1", xcode: String = "26A1") -> [String: Any] {
        ["CFBundleIdentifier": bundleID, "CFBundleName": "LiveContainer", "CFBundleExecutable": "LiveContainer",
         "CFBundleShortVersionString": version, "CFBundleVersion": build, "DTXcodeBuild": xcode]
    }

    /// An empty folder of its own, gone after `body`.
    private func inScratch(_ body: (URL) throws -> Void) throws {
        let dir = FileManager.default.temporaryDirectory
            .appendingPathComponent("InstalledBuildsTests-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        try body(dir)
    }

    /// `url` as `IPALibrary.installable` lists it. `source` is set for one the
    /// app downloaded itself.
    private func listed(_ url: URL, source: InstallSource? = nil,
                        channel: ReleaseChannel = .stable) throws -> (entry: IPALibrary.Entry, info: IPALibrary.AppInfo) {
        (IPALibrary.Entry(source: source ?? .custom, channel: channel, url: url, size: 0, modified: nil,
                          isImported: source == nil, version: nil),
         try #require(IPALibrary.appInfo(at: url)))
    }

    /// What SideInstaller notes when it installs `ipa`.
    private func build(of ipa: (entry: IPALibrary.Entry, info: IPALibrary.AppInfo)) -> InstalledBuild {
        InstalledBuild(ipa: IPALibrary.contentID(of: ipa.entry.url), line: ipa.entry.line, facts: ipa.info.facts)
    }

    /// The job for the app on the device, which reports `device`.
    private func job(_ device: [String: Any], recorded: Bool = true, build: InstalledBuild? = nil,
                     library: [(entry: IPALibrary.Entry, info: IPALibrary.AppInfo)]) -> RefreshJob? {
        let app = SideloadedAppsManager.InstalledRef(
            bundleID: Self.installedID, name: "LiveContainer", teamID: Self.team,
            facts: BuildFacts(plist: device), isRecorded: recorded, build: build)
        return SideloadedAppsManager.pair([app], with: library).first
    }

    @Test("A fork is never signed again from the original's IPA")
    func forkKeepsItsBuild() throws {
        try inScratch { dir in
            let fork = try listed(TestIPA.make(Self.plist(), code: "fork", named: "Fork.ipa", in: dir))
            // The original, newer and downloaded later, so it's listed first.
            let original = try listed(TestIPA.make(Self.plist("3.9.0"), code: "original", named: "LC.ipa", in: dir),
                                      source: .liveContainer)
            let device = Self.plist()
            #expect(job(device, build: build(of: fork), library: [original, fork])?.ipa == fork.entry.url)
            // The fork's IPA was deleted: the app is still refreshed, without one.
            let without = try #require(job(device, build: build(of: fork), library: [original]))
            #expect(without.ipa == nil)
            // Even one that says exactly the same about itself.
            let twin = try listed(TestIPA.make(Self.plist(), code: "original", named: "Twin.ipa", in: dir),
                                  source: .liveContainer)
            #expect(job(device, build: build(of: fork), library: [twin, fork])?.ipa == fork.entry.url)
            let twinOnly = try #require(job(device, build: build(of: fork), library: [twin]))
            #expect(twinOnly.ipa == nil)
        }
    }

    @Test("An app installed before the record takes the one IPA that says it's the same build")
    func withoutRecord() throws {
        try inScratch { dir in
            let fork = try listed(TestIPA.make(Self.plist(), code: "fork", named: "Fork.ipa", in: dir))
            let newer = try listed(TestIPA.make(Self.plist("3.9.0"), code: "original", named: "LC.ipa", in: dir),
                                   source: .liveContainer)
            let otherXcode = try listed(TestIPA.make(Self.plist(xcode: "26B2"), code: "original", named: "LC2.ipa",
                                                     in: dir), source: .liveContainer)
            let twin = try listed(TestIPA.make(Self.plist(), code: "original", named: "LC3.ipa", in: dir),
                                  source: .liveContainer)
            let device = Self.plist()
            #expect(job(device, library: [newer, otherXcode, fork])?.ipa == fork.entry.url)
            let none = try #require(job(device, library: [newer, otherXcode]))
            #expect(none.ipa == nil)
            // Two that can't be told apart: neither.
            let ambiguous = try #require(job(device, library: [twin, fork]))
            #expect(ambiguous.ipa == nil)
            // The same IPA twice, as a download and an import, is one.
            let copy = try listed(TestIPA.make(Self.plist(), code: "fork", named: "Fork 2.ipa", in: dir))
            #expect(job(device, library: [copy, fork])?.ipa == copy.entry.url)
            // A device that doesn't say which version it has.
            let unknown = try #require(job(["CFBundleIdentifier": Self.installedID], library: [fork]))
            #expect(unknown.ipa == nil)
        }
    }

    @Test("A later download of the same build is still an update; an imported one isn't")
    func laterDownload() throws {
        try inScratch { dir in
            let installed = try listed(TestIPA.make(Self.plist(), code: "a", named: "Old.ipa", in: dir),
                                       source: .liveContainer, channel: .nightly)
            let later = try TestIPA.make(Self.plist("3.9.0"), code: "b", named: "New.ipa", in: dir)
            let device = Self.plist()
            let nightly = try listed(later, source: .liveContainer, channel: .nightly)
            #expect(job(device, build: build(of: installed), library: [nightly])?.ipa == later)
            // Its own IPA comes first while it's there.
            #expect(job(device, build: build(of: installed), library: [nightly, installed])?.ipa == installed.entry.url)
            for other in [try listed(later, source: .liveContainer, channel: .stable), try listed(later)] {
                let refused = try #require(job(device, build: build(of: installed), library: [other]))
                #expect(refused.ipa == nil)
            }
        }
    }

    @Test("An app something else updated since isn't taken back to the IPA it was installed from")
    func updatedSince() throws {
        try inScratch { dir in
            let installed = try listed(TestIPA.make(Self.plist(), code: "a", named: "Old.ipa", in: dir))
            let updated = try #require(job(Self.plist("3.8.2"), build: build(of: installed), library: [installed]))
            #expect(updated.ipa == nil)
        }
    }

    @Test("An app with no IPA is refreshed when SideInstaller installed it, and left out otherwise")
    func withoutIPA() throws {
        let mine = try #require(job(Self.plist(), library: []))
        #expect(mine.ipa == nil)
        #expect(mine.teamID == Self.team)
        #expect(job(Self.plist(), recorded: false, library: []) == nil)
    }

    @Test("An IPA is told by its files, not by its name or date")
    func contentID() throws {
        try inScratch { dir in
            let one = try TestIPA.make(Self.plist(), code: "fork", named: "One.ipa", in: dir)
            let copy = dir.appendingPathComponent("Copy.ipa")
            try FileManager.default.copyItem(at: one, to: copy)
            try FileManager.default.setAttributes([.modificationDate: Date.distantPast], ofItemAtPath: copy.path)
            let other = try TestIPA.make(Self.plist(), code: "real", named: "Other.ipa", in: dir)
            let id = try #require(IPALibrary.contentID(of: one))
            #expect(id == IPALibrary.contentID(of: copy))
            #expect(id != IPALibrary.contentID(of: other))
            #expect(IPALibrary.contentID(of: dir) == nil)
        }
    }

    @Test("The record keeps each app's build until it's gone from the device")
    func ledger() throws {
        let suite = "InstalledBuildsTests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let fork = InstalledBuild(ipa: "aa", line: nil, facts: BuildFacts(plist: Self.plist()))
        let nightly = InstalledBuild(ipa: "bb", line: "sideStore.nightly", facts: BuildFacts())
        #expect(InstalledBuildLedger.all(defaults).isEmpty)
        InstalledBuildLedger.record(Self.installedID, nightly, defaults: defaults)
        InstalledBuildLedger.record(Self.installedID, fork, defaults: defaults)
        InstalledBuildLedger.record("com.SideStore.SideStore.ABCDE12345", nightly, defaults: defaults)
        #expect(InstalledBuildLedger.all(defaults)[Self.installedID] == fork)
        InstalledBuildLedger.keep([Self.installedID, "com.apple.mobilesafari"], defaults: defaults)
        #expect(InstalledBuildLedger.all(defaults) == [Self.installedID: fork])
    }
}
