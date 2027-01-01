import Foundation
import Testing
@testable import SideInstaller

/// An app's Apple Watch app: what it's signed as, and when a refresh sends it to
/// the Watch again. The IPAs, teams and Watches are made up.
@Suite("Apple Watch apps")
struct AppleWatchTests {

    private static let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func plist(_ bundleID: String) throws -> Data {
        try PropertyListSerialization.data(fromPropertyList: ["CFBundleIdentifier": bundleID], format: .xml, options: 0)
    }

    /// An IPA whose files are the bundles in `bundles`, by their folders in it.
    private func withIPA(_ bundles: [(folder: String, id: String)], _ body: (URL) throws -> Void) throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("AppleWatchTests-\(UUID().uuidString).ipa")
        try storedZip(try bundles.map { ("Payload/App.app/\($0.folder)Info.plist", try plist($0.id)) }).write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        try body(url)
    }

    @Test("An IPA's Watch apps are read with their extensions, and nothing else of it")
    func watchApps() throws {
        try withIPA([
            ("", "com.example.app"),
            ("PlugIns/Widget.appex/", "com.example.app.widget"),
            ("Watch/W.app/", "com.example.app.watchkitapp"),
            ("Watch/W.app/PlugIns/E.appex/", "com.example.app.watchkitapp.ext"),
            ("Watch/W.app/Frameworks/F.framework/", "com.example.framework"),
        ]) { ipa in
            #expect(IPALibrary.watchApps(in: ipa) == [
                IPALibrary.WatchApp(bundleID: "com.example.app.watchkitapp", extensions: ["com.example.app.watchkitapp.ext"]),
            ])
            #expect(IPALibrary.extensionIDs(in: ipa) == ["com.example.app.widget"])
            #expect(IPAContents.read(ipa)?.hasWatchApp == true)
        }
        try withIPA([("", "com.example.app"), ("PlugIns/Watch.appex/", "com.example.app.w")]) { ipa in
            #expect(IPALibrary.watchApps(in: ipa).isEmpty)
            #expect(IPAContents.read(ipa)?.hasWatchApp == false)
        }
    }

    @Test("Its App IDs are counted under the names signing gives them")
    func identifiers() {
        func names(_ app: IPALibrary.WatchApp, as bundleID: String = "com.example.app") -> [String] {
            WatchApp.identifiers(of: [app], original: "com.example.app", bundleID: bundleID)
        }
        let usual = IPALibrary.WatchApp(bundleID: "com.example.app.watchkitapp",
                                        extensions: ["com.example.app.watchkitapp.ext"])
        #expect(names(usual) == ["com.example.app.watchkitapp", "com.example.app.watchkitapp.ext"])
        #expect(names(usual, as: "com.mine.app") == ["com.mine.app.watchkitapp", "com.mine.app.watchkitapp.ext"])
        // One that isn't under the app, as signing doesn't leave it.
        let elsewhere = IPALibrary.WatchApp(bundleID: "org.elsewhere.watch",
                                            extensions: ["org.elsewhere.watch.extension", "com.example.app.other"])
        #expect(names(elsewhere) == ["com.example.app.watch", "com.example.app.watch.extension",
                                     "com.example.app.watch.other"])
    }

    @Test("A refresh sends it again with few days left, and when it never got there")
    func due() {
        var signing = AppSigning(original: "com.example.app", bundleID: "com.example.app")
        #expect(!WatchApp.isDue(nil, now: Self.now))
        #expect(!WatchApp.isDue(signing, now: Self.now))
        signing.watchUntil = Self.now + 6 * 86_400
        #expect(!WatchApp.isDue(signing, now: Self.now))
        signing.watchUntil = Self.now + 3 * 86_400
        #expect(WatchApp.isDue(signing, now: Self.now))
        signing.watchUntil = WatchApp.notThereYet
        #expect(WatchApp.isDue(signing, now: Self.now))
        #expect(ExpiryUrgency.text(forWatchApp: WatchApp.notThereYet) == L("Not on the Watch yet"))
    }

    @Test("Only a free team's goes to the Watch from here")
    func free() {
        #expect(WatchApp.goesFromHere(expires: Self.now + 7 * 86_400, now: Self.now))
        #expect(!WatchApp.goesFromHere(expires: Self.now + 364 * 86_400, now: Self.now))
        #expect(WatchApp.goesFromHere(expires: nil, now: Self.now))
    }

    @Test("Signed again, an app keeps its Watch app only if it had one")
    func again() throws {
        var signing = AppSigning(original: "com.example.app", bundleID: "com.example.app",
                                 ownIDs: ["Watch/W.app": "com.example.app.ABCDE12345.watchkitapp"])
        let installed = "com.example.app.ABCDE12345"
        #expect(signing.again(installed, watches: ["UDID"]).watches.isEmpty)
        signing.watchUntil = Self.now
        let again = signing.again(installed, watches: ["UDID"])
        #expect(again.watches == ["UDID"])
        #expect(again.knownIDs == signing.ownIDs)
        // The Watch app's isn't one of its extensions'.
        #expect(!again.extensionIDs && signing.extensionIDs.isEmpty)
        let json = try #require(again.json)
        let sent = try #require(JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any])
        #expect(sent["watches"] as? [String] == ["UDID"])
    }

    @Test("What became of it is noted beside how the app was signed")
    func noted() throws {
        let name = "AppleWatchTests"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        defer { defaults.removePersistentDomain(forName: name) }
        let facts = BuildFacts(plist: ["CFBundleShortVersionString": "1.0"])
        let signing = AppSigning(original: "com.example.app", bundleID: "com.example.app")
        InstalledBuildLedger.record("a", InstalledBuild(ipa: nil, line: nil, facts: facts, signing: signing), defaults: defaults)
        InstalledBuildLedger.record("b", InstalledBuild(ipa: nil, line: nil, facts: facts, signing: nil), defaults: defaults)
        func until(_ id: String) -> Date? { InstalledBuildLedger.all(defaults)[id]?.signing?.watchUntil }
        for date in [Self.now, WatchApp.notThereYet, nil] {
            for id in ["a", "b", "c"] { InstalledBuildLedger.recordWatchApp(of: id, until: date, defaults: defaults) }
            #expect(until("a") == date)
        }
        #expect(InstalledBuildLedger.all(defaults).keys.sorted() == ["a", "b"])
    }

    @Test("A refresh that worked says what went wrong with the Watch app")
    func problems() {
        var job = RefreshJob(bundleID: "a", name: "App", ipa: nil, teamID: nil)
        #expect(job.problem == nil)
        job.state = .done
        job.note = "note"
        #expect(job.problem == "note")
        job.state = .failed("why")
        #expect(job.problem == "why")
    }
}
