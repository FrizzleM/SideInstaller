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
                         allDevices: Bool = false) throws -> ProvisioningProfile {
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

    @Test("A later profile for the same App ID, certificate, entitlements and device replaces the old one")
    func replaces() throws {
        let old = try current()
        let new = try profile()
        #expect(canReplace(old, new))
        #expect(ProfileRefresh.replacementProblem(old: old, new: new, udid: Self.udid, now: Self.now) == nil)
        // More certificates and entitlements than before are fine.
        var more = Self.granted()
        more["com.apple.developer.kernel.increased-memory-limit"] = true
        let wider = try profile(entitlements: more, certificates: [Self.otherCertificate, Self.certificate])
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

    private func reason(_ bundleID: String = "com.example.App.ABCDE12345", installed: String? = "1.2",
                        ipa: String? = "1.2", customized: Bool = false) -> String? {
        ProfileRefresh.fullRefreshReason(bundleID: bundleID, installedVersion: installed,
                                         ipaVersion: ipa, isCustomized: customized)
    }

    @Test("An app at its IPA's version, signed as it is, may be refreshed with a profile")
    func eligible() {
        #expect(reason() == nil)
    }

    @Test("App stores, LiveContainer and Madeira are always installed again")
    func alwaysReinstalled() {
        #expect(reason("com.SideStore.SideStore.ABCDE12345") != nil)
        #expect(reason("com.rileytestut.AltStore.ABCDE12345") != nil)
        #expect(reason("app.stik.store.ABCDE12345") != nil)
        #expect(reason("com.kdt.livecontainer.ABCDE12345") != nil)
        #expect(reason("com.kdt.livecontainer") != nil)
        #expect(reason("\(MadeiraPairingHandoff.bundleID).ABCDE12345") != nil)
    }

    @Test("Another version, an unknown one or a customized app is installed again")
    func reinstalls() {
        #expect(reason(ipa: "1.3") != nil)
        #expect(reason(installed: nil) != nil)
        #expect(reason(ipa: nil) != nil)
        #expect(reason(installed: "", ipa: "") != nil)
        #expect(reason(customized: true) != nil)
    }
}
