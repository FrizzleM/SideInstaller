import Foundation
import Testing
@testable import SideInstaller

/// LiveContainer's second and third, made from its IPA. The IPA, teams and App
/// IDs are made up.
@Suite("LiveContainer's copies")
struct LiveContainerCopyTests {

    private static let team = "ABCDE12345"
    private static let installed = "com.kdt.livecontainer.ABCDE12345"
    private static let second = "com.kdt.LiveContainer2.ABCDE12345"
    private static let group = "group.com.kdt.livecontainer.ABCDE12345"
    private static let oldUUID = Data(0..<16)

    private static let plist: [String: Any] = [
        "CFBundleIdentifier": LiveContainerCopy.original,
        "CFBundleName": "LiveContainer",
        "CFBundleDisplayName": "LiveContainer",
        "CFBundleExecutable": "LiveContainer",
        "CFBundleShortVersionString": "3.8.1",
        "CFBundleVersion": "3.8.1",
        "CFBundleURLTypes": [
            ["CFBundleURLName": "com.kdt", "CFBundleURLSchemes": ["livecontainer"]],
            ["CFBundleURLSchemes": ["sidestore"]],
        ],
        "CFBundleIcons": ["CFBundlePrimaryIcon": ["CFBundleIconFiles": ["AppIcon60x60"], "CFBundleIconName": "AppIcon"],
                          "CFBundleAlternateIcons": ["AppIconGrey": ["CFBundleIconName": "AppIconGrey"]]],
        "UTExportedTypeDeclarations": [["UTTypeIdentifier": "com.kdt.app"]],
        "INIntentsSupported": ["ViewAppIntent"],
        "NSUserActivityTypes": ["ViewAppIntent"],
    ]

    /// An arm64 executable of nothing but its UUID.
    private static let program: Data = {
        func le32(_ value: UInt32) -> Data { withUnsafeBytes(of: value.littleEndian) { Data($0) } }
        let header = [0xFEED_FACF, 0x0100_000C, 0, 2, 1, 24, 0, 0].map(le32).reduce(Data(), +)
        return header + le32(0x1B) + le32(24) + oldUUID + Data("the code".utf8)
    }()

    private func plistData(_ plist: [String: Any]) throws -> Data {
        try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
    }

    private func inFolder(_ body: (URL) throws -> Void) throws {
        let dir = FileManager.default.temporaryDirectory
            .appendingPathComponent("LiveContainerCopyTests-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }
        try body(dir)
    }

    private func liveContainer(in dir: URL, named name: String = "LiveContainer.ipa",
                               plist: [String: Any] = LiveContainerCopyTests.plist) throws -> URL {
        let extensionPlist = try plistData(["CFBundleIdentifier": "com.kdt.livecontainer.LiveProcess"])
        let root = "Payload/LiveContainer.app/"
        let url = dir.appendingPathComponent(name)
        try storedZip([
            (root + "Info.plist", try plistData(plist)),
            (root + "LiveContainer", Self.program),
            (root + "Assets.car", Data("icons".utf8)),
            (root + "PlugIns/LiveProcess.appex/Info.plist", extensionPlist),
            (root + "Frameworks/TweakLoader.dylib", Data("loader".utf8)),
            (root + "Metadata.appintents/version.json", Data("{}".utf8)),
        ]).write(to: url)
        return url
    }

    @Test("The copy has LiveContainer's own name, identifier, link and icon for it, and no extensions")
    func made() throws {
        try inFolder { dir in
            let ipa = try liveContainer(in: dir)
            let store = IPACustomizationStore(folder: dir.appendingPathComponent("choices", isDirectory: true))
            var log: [String] = []
            let made = try #require(try IPACustomizer.prepare(ipa: ipa.path, store: store, copy: .third,
                                                              team: Self.team) { log.append($0) })
            let app = URL(fileURLWithPath: made.app)
            defer { try? FileManager.default.removeItem(at: app.deletingLastPathComponent().deletingLastPathComponent()) }
            let info = try #require(NSDictionary(contentsOf: app.appendingPathComponent("Info.plist")) as? [String: Any])
            #expect(info["CFBundleIdentifier"] as? String == "com.kdt.LiveContainer3")
            #expect(info["CFBundleDisplayName"] as? String == "LiveContainer3")
            #expect(info["CFBundleExecutable"] as? String == "LiveContainer3")
            #expect(info["PrimaryLiveContainerTeamId"] as? String == Self.team)
            #expect(info["CFBundleShortVersionString"] as? String == "3.8.1")
            let links = try #require(info["CFBundleURLTypes"] as? [[String: Any]])
            #expect(links.count == 1)
            #expect(links[0]["CFBundleURLSchemes"] as? [String] == ["livecontainer3"])
            #expect(links[0]["CFBundleURLName"] as? String == "com.kdt")
            for key in ["UTExportedTypeDeclarations", "INIntentsSupported", "NSUserActivityTypes"] {
                #expect(info[key] == nil, "\(key)")
            }
            let icons = try #require(info["CFBundleIcons"] as? [String: Any])
            #expect((icons["CFBundlePrimaryIcon"] as? [String: Any])?["CFBundleIconName"] as? String == "AppIconGrey")
            #expect(icons["CFBundleAlternateIcons"] != nil)
            let pad = try #require(info["CFBundleIcons~ipad"] as? [String: Any])
            #expect((pad["CFBundlePrimaryIcon"] as? [String: Any])?["CFBundleIconFiles"] as? [String]
                    == ["AppIconGrey60x60", "AppIconGrey76x76"])

            func isThere(_ path: String) -> Bool {
                FileManager.default.fileExists(atPath: app.appendingPathComponent(path).path)
            }
            #expect(isThere("Assets.car") && isThere("Frameworks/TweakLoader.dylib"))
            #expect(!isThere("PlugIns") && !isThere("Metadata.appintents") && !isThere("LiveContainer"))
            let program = try Data(contentsOf: app.appendingPathComponent("LiveContainer3"))
            #expect(program.count == Self.program.count)
            #expect(program.prefix(40) == Self.program.prefix(40))
            #expect(program[40..<56] != Self.oldUUID)
            #expect(program.suffix(8) == Data("the code".utf8))
            #expect(log.contains { $0.contains("LiveContainer3") })
        }
    }

    @Test("A name, identifier, icon and links chosen for LiveContainer don't reach its copies")
    func choices() throws {
        try inFolder { dir in
            let ipa = try liveContainer(in: dir)
            let store = IPACustomizationStore(folder: dir.appendingPathComponent("choices", isDirectory: true))
            var saved = IPACustomization()
            saved.name = "LC"
            saved.bundleID = "com.example.lc"
            saved.removeURLSchemes = true
            store.saveSigning(saved, bundleID: LiveContainerCopy.original)
            #expect(store.applicable(to: ipa) != nil)
            #expect(store.applicable(to: ipa, copy: .second) == nil)

            let info = try #require(IPALibrary.appInfo(at: ipa))
            #expect(store.effectiveInfo(of: info, ipa: ipa).bundleID == "com.example.lc")
            let copy = store.effectiveInfo(of: info, ipa: ipa, copy: .second)
            #expect(copy.bundleID == "com.kdt.LiveContainer2")
            #expect(copy.name == "LiveContainer2")
            #expect(copy.original == LiveContainerCopy.original)
            #expect(copy.facts.executable == "LiveContainer2")

            // What else is changed applies to both.
            saved.gameMode = true
            store.saveSigning(saved, bundleID: LiveContainerCopy.original)
            #expect(store.applicable(to: ipa, copy: .second)?.customization.gameMode == true)
            #expect(store.applicable(to: ipa, copy: .second)?.customization.bundleID == nil)
        }
    }

    @Test("Installing a copy is chosen once, and changes nothing in LiveContainer itself")
    func onceOnly() throws {
        try inFolder { dir in
            let ipa = try liveContainer(in: dir)
            let store = IPACustomizationStore(folder: dir.appendingPathComponent("choices", isDirectory: true))
            var saved = IPACustomization()
            saved.liveContainerCopy = .second
            store.saveSigning(saved, bundleID: LiveContainerCopy.original)
            let info = try #require(IPALibrary.appInfo(at: ipa))
            #expect(store.choices(for: info, ipa: ipa)?.liveContainerCopy == .second)
            #expect(store.applicable(to: ipa) == nil)
            #expect(store.effectiveInfo(of: info, ipa: ipa).bundleID == LiveContainerCopy.original)
            store.forgetOneTimeChoices(bundleID: LiveContainerCopy.original)
            #expect(store.load(bundleID: LiveContainerCopy.original) == nil)
        }
        // A choice from a version that knows more of them.
        let later = Data(#"{"liveContainerCopy": 4, "gameMode": true}"#.utf8)
        let read = try JSONDecoder().decode(IPACustomization.self, from: later)
        #expect(read.liveContainerCopy == nil && read.gameMode)
    }

    private func app(_ bundleID: String, team: String? = LiveContainerCopyTests.team, groups: [String] = []) -> DeviceApp {
        DeviceApp(bundleID: bundleID, name: "App", team: team, appGroups: groups)
    }

    private func build(_ signing: AppSigning) -> InstalledBuild {
        InstalledBuild(ipa: nil, line: nil, facts: BuildFacts(plist: Self.plist), signing: signing)
    }

    @Test("A copy gets the app groups LiveContainer has, in its order")
    func groups() {
        func shared(_ apps: [DeviceApp]?, _ builds: [String: InstalledBuild] = [:]) -> [String]? {
            LiveContainerCopy.sharedGroups(team: Self.team, onDevice: apps, builds: builds)
        }
        let both = ["group.com.rileytestut.AltStore.ABCDE12345", "group.com.SideStore.SideStore.ABCDE12345"]
        #expect(shared([app(Self.second, groups: ["group.other"]), app(Self.installed, groups: both)]) == both)
        // One under another bundle ID, or another team's, isn't it.
        #expect(shared([app(Self.second, groups: both)]) == nil)
        #expect(shared([app("com.kdt.livecontainer.ZZZZZ99999", team: "ZZZZZ99999", groups: both)]) == nil)
        #expect(shared([]) == nil)

        let own = AppSigning(original: LiveContainerCopy.original, bundleID: LiveContainerCopy.original,
                             appGroups: [Self.group])
        var copy = AppSigning(original: LiveContainerCopy.original, bundleID: "com.kdt.LiveContainer2",
                              appGroups: ["group.wrong"])
        copy.copy = .second
        let builds = [Self.second: build(copy), Self.installed: build(own)]
        #expect(shared(nil, builds) == [Self.group])
        #expect(shared(nil, [Self.second: build(copy)]) == nil)
        // The apps were read and it isn't there: what's noted is out of date.
        #expect(shared([], builds) == nil)
    }

    @Test("An installed copy is refreshed as the copy it is, from LiveContainer's IPA")
    func refreshed() throws {
        var signing = AppSigning(original: LiveContainerCopy.original, bundleID: "com.kdt.LiveContainer2",
                                 appGroups: [Self.group])
        signing.copy = .second
        #expect(!signing.isUnderAnother(Self.second))
        #expect(signing.again(Self.second).appGroups == [Self.group])
        #expect(signing.again(Self.second).appID == nil)
        #expect(signing.again("com.example.Gone.ABCDE12345").appID == "com.example.Gone.ABCDE12345")
        let kept = try JSONDecoder().decode(AppSigning.self, from: JSONEncoder().encode(signing))
        #expect(kept == signing)

        try inFolder { dir in
            let own = try liveContainer(in: dir)
            let other = try TestIPA.make(["CFBundleIdentifier": "com.example.App", "CFBundleName": "App"],
                                         named: "App.ipa", in: dir)
            var library = try [other, own].map { url in
                (entry: IPALibrary.Entry(source: .custom, channel: .stable, url: url, size: 0, modified: nil,
                                         isImported: true, version: nil),
                 info: try #require(IPALibrary.appInfo(at: url)))
            }
            var device = BuildFacts(plist: Self.plist)
            device.executable = "LiveContainer2"
            func pick(_ signing: AppSigning?, _ bundleID: String, _ facts: BuildFacts) -> URL? {
                let candidates = OwnIPA.candidates(for: bundleID, teamID: Self.team, signing: signing, in: library)
                return OwnIPA.pick(for: facts, installedAs: nil, from: candidates)?.url
            }
            #expect(pick(signing, Self.second, device) == own)
            #expect(pick(nil, Self.second, device) == nil)
            // LiveContainer itself, under a bundle ID chosen for it.
            library[1].info = IPALibrary.AppInfo(bundleID: "com.example.lc", name: "LC", version: "3.8.1",
                                                 facts: library[1].info.facts, published: LiveContainerCopy.original)
            #expect(pick(signing, Self.second, device) == own)
        }
    }

    @Test("LiveContainer and a copy that took another app's App ID aren't taken for each other")
    func underAnother() throws {
        let name = "LiveContainerCopyTests"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        defer { defaults.removePersistentDomain(forName: name) }
        let taken = "com.example.Gone.ABCDE12345"
        var signing = AppSigning(original: LiveContainerCopy.original, bundleID: "com.kdt.LiveContainer2")
        signing.copy = .second
        InstalledBuildLedger.record(taken, build(signing), defaults: defaults)
        func found(_ copy: LiveContainerCopy?) -> String? {
            InstalledBuildLedger.underAnother(LiveContainerCopy.original, copy: copy, onDevice: [taken],
                                              team: Self.team, defaults: defaults)?.bundleID
        }
        #expect(found(nil) == nil)
        #expect(found(.second) == taken)
        #expect(found(.third) == nil)
    }
}
