import Foundation
import Testing
@testable import SideInstaller

/// Refresh with profiles only: which apps it leaves to the full refresh, and
/// when a new profile can stand in for the one an app runs under. App IDs,
/// teams, certificates and UDIDs are made up.
@Suite("Refresh with profiles only")
struct ProfileRefreshTests {

    private static let appID = "ABCDE12345.com.example.App.ABCDE12345"
    private static let udid = "00008110-000A1B2C3D4E801E"
    private static let now = Date(timeIntervalSince1970: 1_800_000_000)
    private static let certificate = Data([0x30, 0x82, 0x01, 0x0A])
    private static let otherCertificate = Data([0x30, 0x82, 0x02, 0x0B])

    private static func granted(_ appID: String = ProfileRefreshTests.appID) -> [String: Any] {
        ["application-identifier": appID,
         "com.apple.developer.team-identifier": "ABCDE12345",
         "get-task-allow": true,
         "keychain-access-groups": ["ABCDE12345.*"],
         "com.apple.security.application-groups": ["group.com.example.App.ABCDE12345"]]
    }

    /// A profile as misagent hands it back, running out `days` after `now`.
    private func profile(_ uuid: String = "NEW", days: Double = 7,
                         entitlements: [String: Any] = ProfileRefreshTests.granted(),
                         certificates: [Data] = [ProfileRefreshTests.certificate],
                         devices: [String] = [ProfileRefreshTests.udid],
                         allDevices: Bool = false, free: Bool = false) throws -> ProvisioningProfile {
        var plist: [String: Any] = [
            "UUID": uuid,
            "AppIDName": "App",
            "TeamName": "Example",
            "ExpirationDate": Self.now.addingTimeInterval(days * 86_400),
            "Entitlements": entitlements,
            "DeveloperCertificates": certificates,
            "ProvisionedDevices": devices,
        ]
        if allDevices { plist["ProvisionsAllDevices"] = true }
        if free {
            plist["LocalProvision"] = true
            plist["TeamIdentifier"] = ["ABCDE12345"]
        }
        let xml = try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
        // Wrapped as the CMS blob wraps it.
        return try #require(ProvisioningProfile(data: Data([0x30, 0x80]) + xml + Data([0x00, 0x00])))
    }

    /// The profile the app runs under, two days from running out.
    private func current() throws -> ProvisioningProfile { try profile("OLD", days: 2) }

    private func canReplace(_ old: ProvisioningProfile, _ new: ProvisioningProfile,
                            udid: String = ProfileRefreshTests.udid) -> Bool {
        ProfileRefresh.replacementProblem(old: old, new: new, udid: udid, now: Self.now) == nil
    }

    @Test("A profile reads its certificates and devices")
    func decodes() throws {
        let read = try profile(certificates: [Self.certificate, Self.otherCertificate])
        #expect(read.developerCertificates == [Self.certificate, Self.otherCertificate])
        #expect(read.provisionedDevices == [Self.udid])
        #expect(!read.provisionsAllDevices)
        let anyDevice = try profile(devices: [], allDevices: true)
        #expect(anyDevice.provisionsAllDevices)
        #expect(anyDevice.provisionedDevices.isEmpty)
    }

    @Test("A profile says whose it is, with what it has")
    func teamLabel() throws {
        #expect(try profile().teamLabel == "Example (ABCDE12345)")
        #expect(try profile(entitlements: [:]).teamLabel == "Example")
    }

    @Test("A later profile for the same App ID, certificate, entitlements and device replaces the old one")
    func replaces() throws {
        let old = try current()
        let new = try profile()
        #expect(canReplace(old, new))
        #expect(ProfileRefresh.replacementProblem(old: old, new: new, udid: Self.udid, now: Self.now) == nil)
        // More certificates than before are fine.
        let wider = try profile(certificates: [Self.otherCertificate, Self.certificate])
        #expect(canReplace(old, wider))
        // A profile that has run out can still be replaced.
        let lapsed = try profile("OLD", days: -1)
        #expect(canReplace(lapsed, new))
        // The UDID is matched whatever its case; a profile for any device needs none.
        #expect(canReplace(old, new, udid: Self.udid.lowercased()))
        let anyDevice = try profile(devices: [], allDevices: true)
        #expect(canReplace(old, anyDevice, udid: ""))
    }

    @Test("Another App ID or a wildcard doesn't replace it")
    func otherAppID() throws {
        let old = try current()
        let other = try profile(entitlements: Self.granted("ABCDE12345.com.example.Other.ABCDE12345"))
        #expect(!canReplace(old, other))
        let wildcard = try profile(entitlements: Self.granted("ABCDE12345.*"))
        #expect(!canReplace(old, wildcard))
        let oldWildcard = try profile("OLD", days: 2, entitlements: Self.granted("ABCDE12345.*"))
        #expect(!canReplace(oldWildcard, wildcard))
    }

    @Test("A profile that doesn't last longer doesn't replace it")
    func expiry() throws {
        let old = try current()
        let same = try profile(days: 2)
        #expect(!canReplace(old, same))
        let earlier = try profile(days: 1)
        #expect(!canReplace(old, earlier))
        let lapsed = try profile("OLD", days: -3)
        let lapsedLater = try profile(days: -1)
        #expect(!canReplace(lapsed, lapsedLater))
    }

    @Test("A changed or unknown certificate doesn't replace it")
    func signingCertificate() throws {
        let old = try current()
        let new = try profile()
        let changed = try profile(certificates: [Self.otherCertificate])
        #expect(!canReplace(old, changed))
        let none = try profile(certificates: [])
        #expect(!canReplace(old, none))
        let oldWithNone = try profile("OLD", days: 2, certificates: [])
        #expect(!canReplace(oldWithNone, new))
        let oldWithTwo = try profile("OLD", days: 2, certificates: [Self.certificate, Self.otherCertificate])
        #expect(!canReplace(oldWithTwo, new))
    }

    @Test("A profile that grants less, or something else, doesn't replace it")
    func grants() throws {
        let old = try current()
        var noGroup = Self.granted()
        noGroup["com.apple.security.application-groups"] = nil
        let withoutGroup = try profile(entitlements: noGroup)
        #expect(!canReplace(old, withoutGroup))
        var otherGroup = Self.granted()
        otherGroup["com.apple.security.application-groups"] = ["group.com.example.Other"]
        let withOtherGroup = try profile(entitlements: otherGroup)
        #expect(!canReplace(old, withOtherGroup))
        var noDebugging = Self.granted()
        noDebugging["get-task-allow"] = false
        let withoutDebugging = try profile(entitlements: noDebugging)
        #expect(!canReplace(old, withoutDebugging))
    }

    @Test("An entitlement turned on since takes signing the app again")
    func grantsMore() throws {
        let old = try current()
        var more = Self.granted()
        more[ProfileRefresh.memoryLimitKey] = true
        let wider = try profile(entitlements: more)
        #expect(!canReplace(old, wider))
        let oldWithIt = try profile("OLD", days: 2, entitlements: more)
        #expect(canReplace(oldWithIt, wider))
    }

    @Test("One with more app groups replaces it, one with fewer doesn't")
    func appGroups() throws {
        var more = Self.granted()
        more[ProfileRefresh.appGroupsKey] = ["group.com.example.Shared.ABCDE12345", "group.com.example.App.ABCDE12345"]
        let old = try current()
        let wider = try profile(entitlements: more)
        #expect(canReplace(old, wider))
        let oldWithBoth = try profile("OLD", days: 2, entitlements: more)
        let narrower = try profile()
        #expect(!canReplace(oldWithBoth, narrower))
    }

    @Test("Only a free team's profiles that a newer one covers whole are removed")
    func superseded() throws {
        var more = Self.granted()
        more[ProfileRefresh.memoryLimitKey] = true
        let older = try profile("OLD", days: 2, free: true)
        let all = [
            older,
            try profile("NEW", free: true),
            try profile("OTHER CERTIFICATE", days: 1, certificates: [Self.otherCertificate], free: true),
            try profile("GRANTS MORE", days: 1, entitlements: more, free: true),
            try profile("OTHER APP", days: 1, entitlements: Self.granted("ABCDE12345.com.example.Other.ABCDE12345"),
                        free: true),
            try profile("PAID", days: 1),
        ]
        #expect(ProfileRefresh.superseded(all, teamID: "ABCDE12345").map(\.uuid) == ["OLD"])
        #expect(ProfileRefresh.superseded(all, teamID: "ZZZZZ99999").isEmpty)
        #expect(ProfileRefresh.superseded([older], teamID: "ABCDE12345").isEmpty)
    }

    @Test("What an App ID registered again is given comes from the current profile")
    func appIDSetup() throws {
        let plain = try current()
        #expect(ProfileRefresh.appGroups(of: plain) == ["group.com.example.App.ABCDE12345"])
        #expect(!ProfileRefresh.hasIncreasedMemoryLimit(plain))
        // Madeira's has the memory limit and no app group.
        var madeira = Self.granted()
        madeira[ProfileRefresh.appGroupsKey] = nil
        madeira[ProfileRefresh.memoryLimitKey] = true
        let other = try profile(entitlements: madeira)
        #expect(ProfileRefresh.appGroups(of: other).isEmpty)
        #expect(ProfileRefresh.hasIncreasedMemoryLimit(other))
    }

    @Test("A profile without this device doesn't replace it")
    func device() throws {
        let old = try current()
        let new = try profile()
        let otherDevice = try profile(devices: ["00008110-00FFFFFFFFFFFFFF"])
        #expect(!canReplace(old, otherDevice))
        let noDevices = try profile(devices: [])
        #expect(!canReplace(old, noDevices))
        #expect(!canReplace(old, new, udid: ""))
    }

    private func installed(_ bundleID: String = "com.example.App.ABCDE12345", version: String? = "1.2",
                           extensions: [ProvisioningProfile] = []) throws -> SideloadedAppStatus {
        var plist: [String: Any] = ["ProfileValidated": true, "CFBundleIdentifier": bundleID]
        plist["CFBundleShortVersionString"] = version
        return SideloadedAppStatus(app: try #require(SideloadedApp(plist: plist)),
                                   profiles: [try current()], extensionProfiles: extensions)
    }

    private func reason(_ app: SideloadedAppStatus, ipa: String? = "1.2", customized: Bool = false) -> String? {
        ProfileRefresh.fullRefreshReason(for: app, ipa: .init(version: ipa, isCustomized: customized))
    }

    @Test("With no IPA, only what a profile can't do counts")
    func withoutIPA() throws {
        #expect(ProfileRefresh.fullRefreshReason(for: try installed(), ipa: nil) == nil)
        #expect(ProfileRefresh.fullRefreshReason(for: try installed(version: nil), ipa: nil) == nil)
        let widget = try profile("EXT", days: 2, entitlements: Self.granted(Self.appID + ".Widget"))
        #expect(ProfileRefresh.fullRefreshReason(for: try installed(extensions: [widget]), ipa: nil) != nil)
    }

    @Test("Any app at its IPA's version may be refreshed with a profile, app stores too")
    func eligible() throws {
        for id in ["com.example.App", "com.SideStore.SideStore", "com.rileytestut.AltStore", "app.stik.store",
                   "com.kdt.livecontainer", MadeiraPairingHandoff.bundleID] {
            let app = try installed("\(id).ABCDE12345")
            #expect(reason(app) == nil, "\(id)")
        }
    }

    @Test("A newer IPA is installed; an older one doesn't take an updated app back")
    func versions() throws {
        let app = try installed()
        #expect(reason(app, ipa: "1.3") != nil)
        #expect(reason(app, ipa: "1.1") == nil)
        // Builds of one version can't be told apart by age.
        #expect(reason(app, ipa: "1.2-nightly.2") != nil)
        #expect(reason(app, ipa: nil) != nil)
        let unknown = try installed(version: nil)
        #expect(reason(unknown) != nil)
        let empty = try installed(version: "")
        #expect(reason(empty, ipa: "") != nil)
    }

    @Test("A customized app is installed again")
    func customized() throws {
        let app = try installed()
        #expect(reason(app, customized: true) != nil)
    }

    @Test("Extensions with profiles of their own are signed again, unless those are left over")
    func extensionProfiles() throws {
        let id = Self.granted(Self.appID + ".Widget")
        let beside = try profile("EXT", days: 2, entitlements: id)
        let leftOver = try profile("EXT-OLD", days: -3, entitlements: id)
        let withOwn = try installed(extensions: [beside])
        #expect(reason(withOwn) != nil)
        let withLeftOver = try installed(extensions: [leftOver])
        #expect(reason(withLeftOver) == nil)
    }

    @Test("Matching gives an app its extensions' profiles, and none of another app's")
    func matchesExtensions() throws {
        let app = try #require(SideloadedApp(plist: [
            "ProfileValidated": true, "CFBundleIdentifier": "com.example.App.ABCDE12345",
            "Entitlements": ["application-identifier": Self.appID]]))
        let own = try profile("APP")
        let widget = try profile("EXT", entitlements: Self.granted(Self.appID + ".Widget"))
        let other = try profile("OTHER", entitlements: Self.granted("ABCDE12345.com.example.Apple.ABCDE12345"))
        let entry = try #require(ProfileMatcher.match(apps: [app], profiles: [own, widget, other]).entries.first)
        #expect(entry.profiles.map(\.uuid) == ["APP"])
        #expect(entry.extensionProfiles.map(\.uuid) == ["EXT"])
    }

    @Test("An extension's profile isn't listed as unused, unless it's left over")
    func unusedProfiles() throws {
        let app = try #require(SideloadedApp(plist: [
            "ProfileValidated": true, "CFBundleIdentifier": "com.example.App.ABCDE12345",
            "Entitlements": ["application-identifier": Self.appID]]))
        let id = Self.granted(Self.appID + ".Widget")
        let own = try profile("APP")
        let widget = try profile("EXT", entitlements: id)
        let leftOver = try profile("EXT-OLD", days: 1, entitlements: id)
        let other = try profile("OTHER", entitlements: Self.granted("ABCDE12345.com.example.Apple.ABCDE12345"))
        let unmatched = ProfileMatcher.match(apps: [app], profiles: [own, widget, leftOver, other]).unmatched
        #expect(Set(unmatched.map(\.uuid)) == ["EXT-OLD", "OTHER"])
    }

    @Test("On until the user turns it off")
    func onByDefault() throws {
        let suite = "ProfileRefreshTests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        #expect(ProfileRefresh.isEnabled(in: defaults))
        defaults.set(false, forKey: ProfileRefresh.enabledKey)
        #expect(!ProfileRefresh.isEnabled(in: defaults))
        defaults.set(true, forKey: ProfileRefresh.enabledKey)
        #expect(ProfileRefresh.isEnabled(in: defaults))
    }
}
