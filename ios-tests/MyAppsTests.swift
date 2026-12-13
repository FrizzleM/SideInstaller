import Foundation
import Testing
@testable import SideInstaller

/// My apps' choice of which sideloaded apps are SideInstaller's, and the
/// record it keeps of what it installed. Bundle IDs and teams are made up.
@Suite("My apps")
struct MyAppsTests {

    private func app(_ bundleID: String) throws -> SideloadedAppStatus {
        let app = try #require(SideloadedApp(plist: ["ProfileValidated": true,
                                                     "CFBundleIdentifier": bundleID,
                                                     "CFBundleDisplayName": bundleID]))
        return SideloadedAppStatus(app: app, profiles: [])
    }

    private func job(_ bundleID: String, team: String?) -> RefreshJob {
        RefreshJob(bundleID: bundleID, name: bundleID,
                   ipa: URL(fileURLWithPath: "/tmp/\(bundleID).ipa"), teamID: team)
    }

    /// A scratch suite, emptied first, so the test leaves the app's own alone.
    private func defaults() throws -> UserDefaults {
        let name = "MyAppsTests"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    @Test("Mine are the apps it recorded, and those it signed from an IPA it holds")
    func selects() throws {
        let entries = try [
            app("com.SideStore.SideStore.ABCDE12345"),   // recorded
            app("com.kdt.livecontainer.ABCDE12345"),     // from before the record: IPA + team suffix
            app("com.SideStore.SideStore"),              // an IPA it holds, signed by another tool
            app("com.example.Feather"),                  // someone else's
        ]
        let mine = MyApps.select(entries,
                                 recorded: ["com.SideStore.SideStore.ABCDE12345"],
                                 refreshable: [job("com.kdt.livecontainer.ABCDE12345", team: "ABCDE12345"),
                                               job("com.SideStore.SideStore", team: "ABCDE12345")])
        #expect(mine.map(\.id) == ["com.SideStore.SideStore.ABCDE12345", "com.kdt.livecontainer.ABCDE12345"])
        #expect(MyApps.select(entries, recorded: [], refreshable: [job("com.example.Feather", team: nil)]).isEmpty)
    }

    @Test("Refresh uses verified matching accounts before unknown accounts")
    func accountRouting() {
        let first = UUID(), second = UUID(), third = UUID()
        let ids = [first, second, third]
        #expect(RefreshRouting.candidates(ids, team: "BBBBBBBBBB",
                    verified: [first: "AAAAAAAAAA", third: "BBBBBBBBBB"], unavailable: []) == [third, second])
        #expect(RefreshRouting.candidates(ids, team: "BBBBBBBBBB",
                    verified: [first: "AAAAAAAAAA"], unavailable: [second]) == [third])
    }

    @Test("The installer itself is refreshed last")
    func selfLast() {
        let own = job("installer", team: "AAAAAAAAAA")
        let other = job("other", team: "BBBBBBBBBB")
        #expect(RefreshRouting.ordered([own, other], selfID: "installer").map(\.bundleID) == ["other", "installer"])
    }

    @Test("Three-day automatic refresh includes expired and unknown expirations")
    func expiryFilter() {
        let now = Date(timeIntervalSince1970: 100_000)
        #expect(RefreshRouting.due(now.addingTimeInterval(-1), now: now, withinDays: 3))
        #expect(RefreshRouting.due(now.addingTimeInterval(3 * 86_400), now: now, withinDays: 3))
        #expect(!RefreshRouting.due(now.addingTimeInterval(3 * 86_400 + 1), now: now, withinDays: 3))
        #expect(RefreshRouting.due(nil, now: now, withinDays: 3))
    }

    @Test("An app's icon comes from its bundle ID")
    func icons() {
        #expect(MyApps.source(of: "com.SideStore.SideStore.ABCDE12345") == .sideStore)
        #expect(MyApps.source(of: "com.kdt.livecontainer.ABCDE12345") == .liveContainer)
        #expect(MyApps.source(of: "com.rileytestut.AltStore.ABCDE12345") == .altStore)
        #expect(MyApps.source(of: "com.SideStore.SideStoreBeta") == .custom)
        #expect(MyApps.source(of: "com.example.Feather.ABCDE12345") == .custom)
    }

    @Test("The record keeps what was installed until it's gone from the device")
    func ledger() throws {
        let defaults = try defaults()
        #expect(InstalledAppsLedger.installed(defaults).isEmpty)
        InstalledAppsLedger.record("com.SideStore.SideStore.ABCDE12345", defaults: defaults)
        InstalledAppsLedger.record("com.kdt.livecontainer.ABCDE12345", defaults: defaults)
        #expect(InstalledAppsLedger.installed(defaults) == ["com.SideStore.SideStore.ABCDE12345",
                                                            "com.kdt.livecontainer.ABCDE12345"])
        InstalledAppsLedger.keep(["com.kdt.livecontainer.ABCDE12345", "com.apple.mobilesafari"], defaults: defaults)
        #expect(InstalledAppsLedger.installed(defaults) == ["com.kdt.livecontainer.ABCDE12345"])
        defaults.removePersistentDomain(forName: "MyAppsTests")
    }

    /// An IPA as far as IPALibrary reads one: a zip holding only
    /// `Payload/App.app/Info.plist`, stored.
    private func ipa(_ bundleID: String, named fileName: String, in dir: URL) throws -> URL {
        let plist = try PropertyListSerialization.data(fromPropertyList: ["CFBundleIdentifier": bundleID],
                                                       format: .xml, options: 0)
        let name = Data("Payload/App.app/Info.plist".utf8)
        var archive = Data()
        func put16(_ value: Int) { withUnsafeBytes(of: UInt16(value).littleEndian) { archive.append(contentsOf: $0) } }
        func put32(_ value: Int) { withUnsafeBytes(of: UInt32(value).littleEndian) { archive.append(contentsOf: $0) } }
        // Local header: version, flags, method (stored), time, date, CRC, sizes, name length, extra length.
        put32(0x0403_4B50); put16(20); put16(0); put16(0); put16(0); put16(0)
        put32(0); put32(plist.count); put32(plist.count); put16(name.count); put16(0)
        archive.append(name); archive.append(plist)
        // Central directory: as above, after "made by"; then comment, disk,
        // attributes and the local header's offset.
        let central = archive.count
        put32(0x0201_4B50); put16(20); put16(20); put16(0); put16(0); put16(0); put16(0)
        put32(0); put32(plist.count); put32(plist.count); put16(name.count); put16(0)
        put16(0); put16(0); put16(0); put32(0); put32(0)
        archive.append(name)
        // End of central directory.
        let centralLength = archive.count - central
        put32(0x0605_4B50); put16(0); put16(0); put16(1); put16(1)
        put32(centralLength); put32(central); put16(0)
        let url = dir.appendingPathComponent(fileName)
        try archive.write(to: url)
        return url
    }

    @Test("Every custom app keeps its IPA; a new one of the same app replaces it (#192)")
    func customImports() throws {
        let fm = FileManager.default
        let scratch = fm.temporaryDirectory.appendingPathComponent("MyAppsTests-\(UUID().uuidString)")
        let picked = scratch.appendingPathComponent("Picked")
        let custom = scratch.appendingPathComponent("Custom")
        try fm.createDirectory(at: picked, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: scratch) }
        func kept() -> Set<String> { Set(IPALibrary.customImports(in: custom).map(\.url.lastPathComponent)) }

        let liveContainer = try ipa("com.kdt.livecontainer", named: "LiveContainer.ipa", in: picked)
        #expect(IPALibrary.appInfo(at: liveContainer)?.bundleID == "com.kdt.livecontainer")
        _ = try IPALibrary.replaceCustomImport(with: liveContainer, into: custom)
        _ = try IPALibrary.replaceCustomImport(
            with: ipa("com.frizzle.SideInstaller", named: "SideInstaller.ipa", in: picked), into: custom)
        #expect(kept() == ["LiveContainer.ipa", "SideInstaller.ipa"])

        // A newer LiveContainer, whatever its name, takes the older one's place.
        _ = try IPALibrary.replaceCustomImport(
            with: ipa("com.kdt.livecontainer", named: "LiveContainer 3.8.1.ipa", in: picked), into: custom)
        #expect(kept() == ["LiveContainer 3.8.1.ipa", "SideInstaller.ipa"])

        // Another app under a name already taken: both stay.
        let other = try IPALibrary.replaceCustomImport(
            with: ipa("com.example.Other", named: "SideInstaller.ipa", in: picked), into: custom)
        #expect(other.lastPathComponent == "SideInstaller 2.ipa")
        #expect(kept() == ["LiveContainer 3.8.1.ipa", "SideInstaller.ipa", "SideInstaller 2.ipa"])
    }
}
