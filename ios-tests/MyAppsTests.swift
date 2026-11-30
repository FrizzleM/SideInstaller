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
}
