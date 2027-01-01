import Foundation
import Testing
@testable import SideInstaller

/// What an app is signed as, which App IDs are free for another, and which
/// Apple ID refreshes what. Bundle IDs, teams and Apple IDs are made up.
@Suite("App IDs")
@MainActor
struct AppSigningTests {

    private nonisolated static let team = "ABCDE12345"
    /// An app that took the App ID of one that's gone.
    private static let taken = "com.example.Gone.ABCDE12345"
    private static let signing = AppSigning(original: "com.example.New", bundleID: "com.example.New")

    private func listed(_ identifier: String) -> TeamAppID {
        TeamAppID(identifier: identifier, name: identifier, expires: nil)
    }

    private func app(_ bundleID: String, team: String? = AppSigningTests.team) -> DeviceApp {
        DeviceApp(bundleID: bundleID, name: bundleID, team: team)
    }

    @Test("The usual way sends the signer nothing, another way says so")
    func options() throws {
        #expect(SignAs().json == nil)
        var signAs = SignAs()
        signAs.appID = Self.taken
        signAs.extensionIDs = true
        let json = try #require(signAs.json)
        let sent = try #require(JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any])
        #expect(sent["app_id"] as? String == Self.taken)
        #expect(sent["extension_ids"] as? Bool == true)
    }

    @Test("The signer's answer is read")
    func answer() throws {
        let json = #"{"path": "/tmp/App.app", "bundle_id": "com.example.New.ABCDE12345", "own_ids": {"PlugIns/W.appex": "a.b"}, "sharing": 2, "app_groups": ["group.a"], "expires": 1800000000}"#
        let app = try JSONDecoder().decode(SignedApp.self, from: Data(json.utf8))
        #expect(app.path == "/tmp/App.app")
        #expect(app.ownIDs == ["PlugIns/W.appex": "a.b"])
        #expect(app.sharing == 2)
        #expect(app.expires == Date(timeIntervalSince1970: 1_800_000_000))
    }

    @Test("An app under another's App ID is signed under that one again, others under their own")
    func again() {
        #expect(Self.signing.isUnderAnother(Self.taken))
        #expect(Self.signing.again(Self.taken).appID == Self.taken)
        #expect(!Self.signing.isUnderAnother("com.example.New.ABCDE12345"))
        #expect(Self.signing.again("com.example.New.ABCDE12345") == SignAs())
        var own = Self.signing
        own.ownIDs = ["PlugIns/W.appex": "com.example.New.ABCDE12345.W", "Watch/W.app": "com.example.New.ABCDE12345.watch"]
        #expect(own.extensionIDs == ["com.example.New.ABCDE12345.W"])
        #expect(own.again("com.example.New.ABCDE12345").extensionIDs)
    }

    @Test("The record finds an app under another's App ID, unless its own is installed too")
    func record() throws {
        let name = "AppSigningTests"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        defer { defaults.removePersistentDomain(forName: name) }
        let facts = BuildFacts(plist: ["CFBundleShortVersionString": "1.0", "CFBundleVersion": "1"])
        let build = InstalledBuild(ipa: nil, line: nil, facts: facts, signing: Self.signing)
        InstalledBuildLedger.record(Self.taken, build, defaults: defaults)
        #expect(InstalledBuildLedger.ownID(of: Self.taken, defaults: defaults) == "com.example.New")
        #expect(InstalledBuildLedger.ownID(of: "com.example.Else", defaults: defaults) == "com.example.Else")
        func found(_ onDevice: Set<String>) -> String? {
            InstalledBuildLedger.underAnother("com.example.New", onDevice: onDevice, team: Self.team,
                                              defaults: defaults)?.bundleID
        }
        #expect(found([Self.taken]) == Self.taken)
        #expect(found([Self.taken, "com.example.New.ABCDE12345"]) == nil)
        #expect(found([]) == nil)
        // Another build is there now, so how the old one was signed says nothing.
        #expect(build.signing(of: facts) == Self.signing)
        let other = BuildFacts(plist: ["CFBundleShortVersionString": "2.0", "CFBundleVersion": "9"])
        #expect(build.signing(of: other) == nil)
    }

    @Test("An App ID is free when no app of its team, nor an extension of one, uses it")
    func free() {
        let ids = ["com.example.App.ABCDE12345", "com.example.App.ABCDE12345.widget", Self.taken, "com.example.*"]
            .map(listed)
        let apps = [app("com.example.App.ABCDE12345"), app(Self.taken, team: "ZZZZZ99999")]
        #expect(AppIDUse.free(ids, apps: apps, team: Self.team).map(\.identifier) == [Self.taken])
        #expect(AppIDUse.user(of: "com.example.App.ABCDE12345.widget", among: apps.map(\.bundleID))
                == "com.example.App.ABCDE12345")
        #expect(AppIDUse.user(of: "com.example.Apple", among: ["com.example.App"]) == nil)
    }

    @Test("Left over App IDs under the app's own count for its extensions, and free ones can be taken")
    func cost() {
        let own = "com.example.New.ABCDE12345"
        var cost = AppIDCost(newIDs: [own, own + ".a"], available: 1, limit: 10, nextExpiry: nil,
                             appID: own, extensions: 1)
        #expect(!cost.isAffordable)
        cost.listed = [listed(own + ".old"), listed(Self.taken)]
        cost.free = cost.listed
        #expect(cost.isAffordable)
        #expect(cost.takeable == [listed(Self.taken)])
        // The one there is for the extension it keeps, not for the new one.
        cost.extensions = 2
        #expect(!cost.isAffordable)
        // It has its own App ID, so it takes no other.
        #expect(AppIDCost(newIDs: [own + ".a"], available: 1, limit: 10, nextExpiry: nil, appID: own, extensions: 1,
                          listed: [listed(own)], free: [listed(Self.taken)]).takeable.isEmpty)
    }

    @Test("The developer portal names the app that uses an App ID, and says it's free only when it's sure")
    func users() {
        let users = AppIDUsers(apps: [DeviceApp(bundleID: "com.example.App.ABCDE12345", name: "App", team: Self.team)],
                               isComplete: true)
        #expect(users.user(of: "com.example.App.ABCDE12345.widget") == .app("App"))
        #expect(users.user(of: Self.taken) == .nobody)
        #expect(users.user(of: "com.example.*") == nil)
        #expect(AppIDUsers(apps: users.apps, isComplete: false).user(of: Self.taken) == nil)
    }

    @Test("Each app is refreshed by its team's Apple ID, the one with the last app last")
    func signers() {
        let mine = SavedAccount(appleID: "mine@example.com")
        let other = SavedAccount(appleID: "other@example.com")
        let teams = ["TEAMA12345": mine, "TEAMB12345": other]
        let jobs = ["TEAMB12345", "TEAMA12345", "TEAMC12345", nil, "TEAMB12345"].enumerated().map { index, team in
            RefreshJob(bundleID: "app\(index)", name: "App", ipa: nil, teamID: team)
        }
        let groups = SideloadedAppsManager.signers(of: jobs, active: mine) { teams[$0] }
        #expect(groups.map(\.account) == [nil, other])
        #expect(groups.map(\.jobs) == [[1, 2, 3], [0, 4]])
    }

    @Test("Of two Apple IDs in one team, the one in use signs")
    func accountOfTeam() {
        let first = SavedAccount(appleID: "First@example.com")
        let second = SavedAccount(appleID: "second@example.com")
        let teams = Dictionary(uniqueKeysWithValues: [first, second].map { ($0.normalized.lowercased(), Self.team) })
        func account(_ team: String, active: SavedAccount?) -> SavedAccount? {
            AccountStore.account(forTeam: team, among: [first, second], active: active, lastTeams: teams)
        }
        #expect(account(Self.team, active: second) == second)
        #expect(account(Self.team, active: nil) == first)
        #expect(account("ZZZZZ99999", active: first) == nil)
    }

    @Test("What an app is signed as doesn't count as changing it")
    func customization() throws {
        var choices = IPACustomization()
        choices.extensionIDs = true
        choices.installsOnWatch = true
        #expect(!choices.changesNothing)
        #expect(!choices.changesApp)
        let read = try JSONDecoder().decode(IPACustomization.self, from: JSONEncoder().encode(choices))
        #expect(read == choices)
    }

    @Test("Only a refusal that extensions can cause offers them App IDs")
    func refusal() {
        #expect(Engine.mayBeSharedProfiles("ApplicationVerificationFailed: Failed to verify code signature"))
        #expect(!Engine.mayBeSharedProfiles("DeviceOSVersionTooLow"))
    }
}
