import Foundation
import Testing
@testable import SideInstaller

/// Tools › Apple TV: which IPAs are for it, what's kept of an Apple TV and its
/// apps, and where it's reached. The IPAs, teams and Apple TVs are made up.
@Suite("Apple TV")
struct AppleTVTests {

    private static let now = Date(timeIntervalSince1970: 1_800_000_000)
    private static let team = "ABCDE12345"

    private static func plist(_ bundleID: String, _ extra: [String: Any] = [:]) -> [String: Any] {
        ["CFBundleIdentifier": bundleID, "CFBundleName": bundleID].merging(extra) { $1 }
    }

    private static let forTV: [String: Any] = ["CFBundleSupportedPlatforms": ["AppleTVOS"], "UIDeviceFamily": [3]]

    /// A folder of its own, deleted afterwards.
    private func withFolder(_ body: (URL) throws -> Void) throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("AppleTVTests-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        try body(dir)
    }

    private func app(_ bundleID: String, name: String = "App", original: String = "com.example.app",
                     as own: String? = nil, team: String = AppleTVTests.team, expires: Date? = nil) -> AppleTV.App {
        AppleTV.App(bundleID: bundleID, name: name, version: "1.0", team: team, expires: expires,
                    build: InstalledBuild(ipa: "content", line: nil, facts: BuildFacts(),
                                          signing: AppSigning(original: original, bundleID: own ?? original)))
    }

    private func tv(_ apps: [AppleTV.App] = [], paired: Date = AppleTVTests.now) -> AppleTV {
        AppleTV(id: UUID(), paired: paired, name: "Living Room", udid: "UDID", model: "AppleTV14,1",
                host: "192.168.1.20", port: 49152, apps: apps)
    }

    // MARK: IPAs

    @Test("An app is for Apple TV by its platforms, or by its device family where it names none")
    func platform() {
        #expect(IPALibrary.isForAppleTV(Self.forTV))
        #expect(IPALibrary.isForAppleTV(["UIDeviceFamily": [3]]))
        #expect(!IPALibrary.isForAppleTV(["CFBundleSupportedPlatforms": ["iPhoneOS"], "UIDeviceFamily": [1, 2]]))
        // An iPhone app that lists the Apple TV's family is still one.
        #expect(!IPALibrary.isForAppleTV(["CFBundleSupportedPlatforms": ["iPhoneOS"], "UIDeviceFamily": [3]]))
        #expect(!IPALibrary.isForAppleTV(["UIDeviceFamily": [1, 3]]))
        #expect(!IPALibrary.isForAppleTV([:]))
    }

    @Test("An Apple TV app picked for the iPhone is kept for the Apple TV, and says so")
    func importElsewhere() throws {
        try withFolder { dir in
            let phone = dir.appendingPathComponent("Phone"), tvs = dir.appendingPathComponent("TV")
            let ipa = try TestIPA.make(Self.plist("com.example.tv", Self.forTV), named: "TV App.ipa", in: dir)
            #expect(throws: IPALibrary.ImportError.forAppleTV("com.example.tv")) {
                try IPALibrary.replaceCustomImport(with: ipa, into: phone, appleTV: tvs)
            }
            #expect(IPALibrary.customImports(in: phone).isEmpty)
            #expect(IPALibrary.customImports(in: tvs).map(\.url.lastPathComponent) == ["TV App.ipa"])
            #expect(IPALibrary.installableOnAppleTV(in: tvs, store: .init(folder: dir.appendingPathComponent("none")))
                .map(\.info.bundleID) == ["com.example.tv"])
        }
    }

    @Test("Only an app for Apple TV gets in there, in place of an earlier one of it")
    func importThere() throws {
        try withFolder { dir in
            let tvs = dir.appendingPathComponent("TV")
            let phone = try TestIPA.make(Self.plist("com.example.phone"), named: "Phone.ipa", in: dir)
            #expect(throws: IPALibrary.ImportError.notForAppleTV("com.example.phone")) {
                try IPALibrary.replaceAppleTVImport(with: phone, into: tvs)
            }
            let page = dir.appendingPathComponent("Page.ipa")
            try Data("<html>".utf8).write(to: page)
            #expect(throws: IPALibrary.ImportError.notAnIPA) {
                try IPALibrary.replaceAppleTVImport(with: page, into: tvs)
            }
            #expect(IPALibrary.customImports(in: tvs).isEmpty)

            for name in ["One.ipa", "Two.ipa"] {
                let ipa = try TestIPA.make(Self.plist("com.example.tv", Self.forTV), named: name, in: dir)
                _ = try IPALibrary.replaceAppleTVImport(with: ipa, into: tvs)
            }
            #expect(IPALibrary.customImports(in: tvs).map(\.url.lastPathComponent) == ["Two.ipa"])
        }
    }

    @Test("Extensions that Customize leaves out aren't counted for App IDs")
    func removedExtensions() throws {
        try withFolder { dir in
            func plist(_ id: String) throws -> Data {
                try PropertyListSerialization.data(fromPropertyList: Self.plist(id), format: .xml, options: 0)
            }
            let ipa = dir.appendingPathComponent("App.ipa")
            try storedZip([
                ("Payload/App.app/Info.plist", try plist("com.example.app")),
                ("Payload/App.app/PlugIns/Shelf.appex/Info.plist", try plist("com.example.app.shelf")),
                ("Payload/App.app/Extensions/Intent.appex/Info.plist", try plist("com.example.app.intent")),
            ]).write(to: ipa)
            #expect(IPALibrary.extensionIDs(in: ipa) == ["com.example.app.intent", "com.example.app.shelf"])
            #expect(IPALibrary.extensionIDs(in: ipa, without: ["PlugIns/Shelf.appex"]) == ["com.example.app.intent"])
        }
    }

    // MARK: Its apps

    @Test("An app takes the place of the same one, also where that took another app's App ID")
    func place() {
        let usual = app("com.example.app.\(Self.team)")
        let borrowed = app("com.gone.app.\(Self.team)", original: "com.example.other")
        let theirs = app("com.example.app.ZYXWV98765", team: "ZYXWV98765")
        let tv = tv([theirs, borrowed, usual])
        #expect(tv.place(of: "com.example.app", as: "com.example.app", team: Self.team) == usual)
        #expect(tv.place(of: "com.example.other", as: "com.example.other", team: Self.team) == borrowed)
        // With another identifier under Customize it's another app.
        #expect(tv.place(of: "com.example.app", as: "com.mine.app", team: Self.team) == nil)
        #expect(tv.place(of: "com.example.new", as: "com.example.new", team: Self.team) == nil)
        #expect(tv.place(of: "com.example.app", as: "com.example.app", team: "QQQQQ11111") == nil)
    }

    @Test("An app put there again replaces what was known of it")
    func put() {
        var tv = tv([app("a", name: "Old"), app("b")])
        tv.put(app("a", name: "New"))
        #expect(tv.apps.map(\.name).sorted() == ["App", "New"])
    }

    @Test("The ones that run out first come first")
    func order() {
        let tv = tv([app("none", name: "None"), app("late", name: "Late", expires: Self.now + 9),
                     app("b", name: "b", expires: Self.now + 1), app("a", name: "A", expires: Self.now + 1)])
        #expect(tv.soonestFirst.map(\.name) == ["A", "b", "Late", "None"])
    }

    @Test("What the Apple TV says of its apps is taken over, and those that are gone are forgotten")
    func update() throws {
        let installed = try #require(SideloadedApp(plist: [
            "ProfileValidated": true, "CFBundleIdentifier": "stays", "CFBundleDisplayName": "Renamed",
            "CFBundleShortVersionString": "2.0",
        ]))
        var tv = tv([app("stays", expires: Self.now), app("gone"), app("silent")])
        // Listing nothing at all, it says nothing of any.
        #expect(tv.update(from: [], installed: []).isEmpty)
        #expect(tv.apps.count == 3)

        let gone = tv.update(from: [SideloadedAppStatus(app: installed, profiles: [])], installed: ["stays", "silent", "TV"])
        #expect(gone.map(\.bundleID) == ["gone"])
        #expect(tv.apps.map(\.bundleID) == ["stays", "silent"])
        #expect(tv.apps[0].name == "Renamed")
        #expect(tv.apps[0].version == "2.0")
        // No profile found for it: what was known stays.
        #expect(tv.apps[0].expires == Self.now)
        #expect(tv.apps[1] == app("silent"))
    }

    // MARK: What's kept

    @Test("Paired Apple TVs are kept with their pairing, in the order they were paired")
    func store() throws {
        try withFolder { dir in
            let store = AppleTVStore(folder: dir.appendingPathComponent("tvs"))
            #expect(store.all().isEmpty)
            let second = tv([app("a", expires: Self.now)], paired: Self.now + 60), first = tv()
            for tv in [second, first] {
                try store.save(tv)
                try Data("pairing".utf8).write(to: store.pairing(of: tv.id))
            }
            // One whose pairing never came about isn't paired.
            try store.save(tv())
            #expect(store.all() == [first, second])
            store.remove(first.id)
            #expect(store.all() == [second])
            #expect(!FileManager.default.fileExists(atPath: store.pairing(of: first.id).path))
        }
    }

    // MARK: The network

    @Test("It's reached by IPv4 where it has one, and never by a link-local address")
    func address() {
        #expect(NetworkDevice.address(among: ["fe80::1", "fd00::2", "192.168.1.20"]) == "192.168.1.20")
        #expect(NetworkDevice.address(among: ["FE80::1", "fd00::2"]) == "fd00::2")
        #expect(NetworkDevice.address(among: ["fe80::1%en0"]) == nil)
        #expect(NetworkDevice.address(among: []) == nil)
    }

    @Test("The code is handed over once, whichever thread is first")
    func typedAnswer() async {
        let early = TypedAnswer()
        early.give("1234")
        early.give(nil)
        #expect(early.wait() == "1234")

        let late = TypedAnswer()
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.05) { late.give(nil) }
        let said = await Task.detached { late.wait() }.value
        #expect(said == nil)
    }

    @Test("What it says as it pairs is read")
    func paired() throws {
        let said = try JSONDecoder().decode(PairedAppleTV.self,
                                            from: Data(#"{"name":"Living Room","udid":"","model":"AppleTV14,1"}"#.utf8))
        #expect(said == PairedAppleTV(name: "Living Room", udid: "", model: "AppleTV14,1"))
    }

    // MARK: Days left

    @Test("The days left read alike by the day and by the profile")
    func expiry() {
        #expect(ExpiryUrgency.of(until: nil) == .unknown)
        #expect(ExpiryUrgency.of(until: Date() - 60) == .expired)
        #expect(ExpiryUrgency.of(until: Date() + 5 * 86_400) != .expired)
        #expect(ExpiryUrgency.days(until: Date()) == 0)
        #expect(ExpiryUrgency.days(until: Date() + 86_400) == 1)
        #expect(ExpiryUrgency.text(until: nil) == L("No matching profile"))
    }
}
