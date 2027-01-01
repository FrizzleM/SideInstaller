import Foundation
import Testing
@testable import SideInstaller

/// Which release of the sources' an installed app gets, by Update all and when
/// its IPA is gone. Apps, sources and versions are made up.
@Suite("Updates and missing IPAs from the sources")
struct AppUpdatesTests {

    private static let first = URL(string: "https://example.com/first.json")!
    private static let second = URL(string: "https://example.org/second.json")!

    private func source(_ versions: [(version: String, build: String?)], app: String = "com.example.App",
                        host: String) throws -> AppSource {
        let list = versions.map { version, build in
            ["version": version, "downloadURL": "https://\(host)/\(app)-\(version)-\(build ?? "").ipa"]
                .merging(build.map { ["buildVersion": $0] } ?? [:]) { a, _ in a }
        }
        let json: [String: Any] = ["name": host, "apps": [["bundleIdentifier": app, "name": "App", "versions": list]]]
        return try JSONDecoder().decode(AppSource.self, from: JSONSerialization.data(withJSONObject: json))
    }

    private func listing(_ source: AppSource, at url: URL, installed: String?, from release: SourceRelease? = nil) -> SourceListing {
        SourceListing(app: source.apps[0], sourceURL: url, sourceName: source.name, installedVersion: installed,
                      installedID: installed.map { _ in "com.example.App.ABCDE12345" }, installedRelease: release)
    }

    @Test("One update an app, from the source it was installed from, else the newest")
    func updates() throws {
        let one = try source([("1.1", nil)], host: "one"), two = try source([("1.2", nil)], host: "two")
        let both = [listing(one, at: Self.first, installed: "1.0"), listing(two, at: Self.second, installed: "1.0")]
        let newest = SourceDownloads.updates(in: both)
        #expect(newest.map(\.to) == ["1.2"])
        #expect(newest.first?.bundleID == "com.example.App.ABCDE12345")
        // Installed from the first, it's not turned into what the second calls the same app.
        let old = SourceRelease(try #require(source([("1.0", nil)], host: "one").apps[0].latest), source: Self.first)
        let own = [listing(one, at: Self.first, installed: "1.0", from: old),
                   listing(two, at: Self.second, installed: "1.0", from: old)]
        #expect(SourceDownloads.updates(in: own).map(\.to) == ["1.1"])
        let current = [listing(one, at: Self.first, installed: "1.1", from: SourceRelease(one.apps[0].latest!, source: Self.first)),
                       listing(two, at: Self.second, installed: "1.1", from: SourceRelease(one.apps[0].latest!, source: Self.first))]
        #expect(SourceDownloads.updates(in: current).isEmpty)
        #expect(SourceDownloads.updates(in: [listing(one, at: Self.first, installed: nil)]).isEmpty)
    }

    @Test("A missing IPA comes from its own release first, then from the same version elsewhere")
    func again() throws {
        let one = try source([("1.2", "3"), ("1.1", "2")], host: "one"), two = try source([("1.1", "2"), ("1.1", "9")], host: "two")
        let sources = [(url: Self.second, source: two), (url: Self.first, source: one)]
        let facts = BuildFacts(plist: ["CFBundleShortVersionString": "1.1", "CFBundleVersion": "2"])
        let release = SourceRelease(one.apps[0].versions[1], source: Self.first)
        let found = SourceDownloads.again("com.example.App", facts: facts, release: release, in: sources)
        #expect(found.map(\.source) == [Self.first, Self.second])
        #expect(found.allSatisfy { $0.version.buildVersion == "2" })
        #expect(SourceDownloads.again("com.example.Other", facts: facts, release: release, in: sources).isEmpty)
        // The newest version isn't the one that's installed.
        let gone = BuildFacts(plist: ["CFBundleShortVersionString": "0.9", "CFBundleVersion": "1"])
        #expect(SourceDownloads.again("com.example.App", facts: gone, release: nil, in: sources).isEmpty)
    }

    @Test("What a source has under another bundle ID isn't the app")
    func sameApp() {
        let info = IPALibrary.AppInfo(bundleID: "com.example.App", name: "App", version: "1.0")
        let other = IPALibrary.AppInfo(bundleID: "com.example.Other", name: "Other", version: "1.0")
        #expect(SourceDownloads.isSameApp(info, installs: info, as: "com.example.App.ABCDE12345", signing: nil))
        #expect(!SourceDownloads.isSameApp(other, installs: other, as: "com.example.App.ABCDE12345", signing: nil))
        // One under another app's App ID is told by the record.
        let signing = AppSigning(original: "com.example.App", bundleID: "com.example.App")
        #expect(SourceDownloads.isSameApp(info, installs: info, as: "com.example.Gone.ABCDE12345", signing: signing))
        #expect(!SourceDownloads.isSameApp(other, installs: other, as: "com.example.Gone.ABCDE12345", signing: signing))
    }

    @Test("An IPA kept for a refresh leaves the Install tab's pick alone")
    func pickStays() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("AppUpdatesTests-\(UUID().uuidString)")
        let from = dir.appendingPathComponent("from"), into = dir.appendingPathComponent("into")
        try FileManager.default.createDirectory(at: from, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        func ipa(_ id: String, _ name: String) throws -> URL {
            try TestIPA.make(["CFBundleIdentifier": id, "CFBundleName": id], named: name, in: from)
        }
        _ = try IPALibrary.replaceCustomImport(with: ipa("com.example.Pick", "Pick.ipa"), into: into)
        _ = try IPALibrary.replaceCustomImport(with: ipa("com.example.App", "App.ipa"), into: into, isPick: false)
        #expect(IPALibrary.customImports(in: into).map(\.url.lastPathComponent) == ["Pick.ipa", "App.ipa"])
        // The pick's own update takes its place.
        _ = try IPALibrary.replaceCustomImport(with: ipa("com.example.Pick", "Pick 2.ipa"), into: into, isPick: false)
        #expect(IPALibrary.customImports(in: into).first?.url.lastPathComponent == "Pick 2.ipa")
    }
}
