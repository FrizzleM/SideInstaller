import Foundation
import Testing
@testable import SideInstaller

private let lillq = "https://anisette.lillq.me"
private let iLoader = "https://ani.iloader.app"
private let sideStoreNew = "https://new.ani.sidestore.io"
private let jkcoxsonMac = "https://mac-ani.jkcoxson.com"
private let jkcoxson = "https://ani.jkcoxson.com"
private let windows = "https://win.ani.sidestore.io"
private let android = "https://ani.npeg.us"
/// Names of the machine behind `sideStoreNew`.
private let sideStoreMain = ["https://ani.sidestore.io", "https://ani.sidestore.app", "https://ani.sidestore.zip"]

@Suite("Anisette servers")
struct AnisetteServerTests {
    private let servers = AnisetteServer.bundledDefaults

    @Test("The default is on the list, and on the macOS library")
    func theDefault() {
        #expect(AnisetteServer.fallback.address == iLoader)
        #expect(servers.filter { $0.address == iLoader }.count == 1)
        #expect(AnisetteServer.library(of: iLoader) == .mac)
    }

    @Test("lillq is still on the list, and its own library")
    func lillqIsItsOwnLibrary() {
        #expect(servers.filter { $0.address == lillq }.count == 1)
        #expect(AnisetteServer.library(of: lillq) == .pool)
        #expect(AnisetteServer.library(of: lillq + "/") == .pool)
        #expect(AnisetteServer.library(of: sideStoreNew) == .mac)
        // It reports the Mac the macOS servers report.
        #expect(AnisetteServer.ADILibrary.pool.client == .mac)
    }

    @Test("A first sign-in goes through the macOS servers, then lillq, then Windows")
    func firstSignIn() {
        let order = AnisetteServer.candidates(pick: AnisetteServer.fallback.address, servers: servers)
        #expect(order.first == iLoader)
        #expect(order.dropFirst().first == sideStoreNew)
        #expect(order.filter { $0 == iLoader }.count == 1)
        #expect(!order.contains(android))
        let kinds = order.filter { !sideStoreMain.contains($0) }.map { AnisetteServer.library(of: $0, in: servers) }
        #expect(kinds.firstIndex(of: .newerMac)! > kinds.lastIndex(of: .mac)!)
        #expect(kinds.firstIndex(of: .pool)! > kinds.lastIndex(of: .newerMac)!)
        #expect(kinds.firstIndex(of: .windows)! > kinds.lastIndex(of: .pool)!)
    }

    /// Its saved token only works with the identity it was issued to, which
    /// the servers on its library take and the others don't.
    @Test("A macOS pick keeps its library ahead of the rest")
    func macPick() {
        let order = AnisetteServer.candidates(pick: sideStoreNew, servers: servers)
        #expect(order.first == sideStoreNew)
        #expect(order.dropFirst().first == iLoader)
        let kinds = order.filter { !sideStoreMain.contains($0) }.map { AnisetteServer.library(of: $0, in: servers) }
        #expect(kinds.firstIndex { $0 != .mac }! == kinds.lastIndex(of: .mac)! + 1)
        #expect(order.contains(windows))
    }

    /// They take ani.iloader.app's identities, but are often busy (2027-01-01).
    @Test("SideStore's main servers are on the macOS library, tried after jkcoxson's")
    func sideStoreMainServers() {
        for pick in [iLoader, sideStoreNew, jkcoxson, android, lillq] {
            let order = AnisetteServer.candidates(pick: pick, servers: servers)
            let at = order.firstIndex(of: sideStoreMain[0])!
            #expect(Array(order[at..<(at + 3)]) == sideStoreMain, "\(pick)")
            #expect(at > order.firstIndex(of: jkcoxsonMac)! && at > order.firstIndex(of: "https://ani2.iloader.app")!)
            #expect(at < order.firstIndex(of: windows)!)
            #expect(Set(order).count == order.count)
        }
        for address in sideStoreMain {
            #expect(AnisetteServer.library(of: address) == .mac)
            // Picked, or the last that signed in, it goes first, and after the
            // other macOS servers once it has failed.
            let order = AnisetteServer.candidates(pick: address, servers: servers)
            #expect(order.prefix(2) == [address, iLoader])
            let failing = AnisetteServer.candidates(pick: address, servers: servers, failing: [address])
            #expect(failing.first == iLoader)
            #expect(failing.filter { $0 == address }.count == 1)
        }
        // Same machine, but its TLS handshake fails.
        #expect(!AnisetteServer.candidates(pick: iLoader, servers: servers).contains("https://ani.846969.xyz"))
    }

    /// Theirs aren't taken by the other macOS servers, nor the other way
    /// round, since December 2026.
    @Test("jkcoxson's two servers are a library of their own")
    func jkcoxsonServers() {
        #expect(AnisetteServer.library(of: jkcoxsonMac) == .newerMac)
        #expect(AnisetteServer.library(of: jkcoxson) == .newerMac)
        #expect(AnisetteServer.ADILibrary.newerMac.client == .mac)
        for pick in [jkcoxsonMac, jkcoxson] {
            let order = AnisetteServer.candidates(pick: pick, servers: servers)
            #expect(order.first == pick)
            #expect(Set(order.prefix(2)) == [jkcoxsonMac, jkcoxson])
            #expect(order.dropFirst(2).first == iLoader)
        }
        // The community list still calls one of them Windows.
        let listed = AnisetteServer(name: "jkcoxson (Windows ADI)", address: jkcoxson)
        #expect(AnisetteServer.relabeled(listed).name == "jkcoxson (Mac ADI)")
    }

    /// It took the identities of ani.iloader.app, and that one took its
    /// (2026-12-14).
    @Test("iLoader's second server is on the macOS library, last while it's down")
    func iLoaderSecondServer() {
        let ani2 = "https://ani2.iloader.app"
        #expect(servers.contains { $0.address == ani2 })
        #expect(AnisetteServer.library(of: ani2) == .mac)
        let order = AnisetteServer.candidates(pick: iLoader, servers: servers)
        let at = order.firstIndex(of: ani2)!
        #expect(at > order.firstIndex(of: "https://ani3.stikstore.app")!)
        #expect(at < order.firstIndex(of: jkcoxson)!)
    }

    @Test("Any other pick goes first, then the macOS servers")
    func otherPicks() {
        for pick in [android, windows, lillq] {
            let order = AnisetteServer.candidates(pick: pick, servers: servers)
            #expect(order.first == pick)
            let rest = order.dropFirst().filter { AnisetteServer.library(of: $0, in: servers) != .windows }
            #expect(rest.first == iLoader, "\(pick)")
        }
    }

    /// It was the default from 2.1.1 to 2.6.0, and it's offline.
    @Test("A lillq pick that failed lately waits behind the macOS servers")
    func failingLillq() {
        let order = AnisetteServer.candidates(pick: lillq, servers: servers, failing: [lillq])
        #expect(order.first == iLoader)
        #expect(order.filter { $0 == lillq }.count == 1)
        let kinds = order.map { AnisetteServer.library(of: $0, in: servers) }
        #expect(kinds.firstIndex(of: .pool)! > kinds.lastIndex(of: .mac)!)
        #expect(Set(kinds[..<kinds.firstIndex(of: .pool)!]) == [.mac, .newerMac])
        // A macOS server failing waits behind the others of its library.
        let order2 = AnisetteServer.candidates(pick: lillq, servers: servers, failing: [iLoader])
        #expect(order2.dropFirst().first == sideStoreNew)
        #expect(order2.contains(iLoader))
    }

    @Test("Apple refusing every identity on two servers ends it for that device")
    func mismatches() {
        var refusals = AnisetteServer.AppleRefusals(servers: servers)
        refusals.recordMismatch(iLoader)
        #expect(!refusals.rulesOut(sideStoreNew))
        refusals.recordMismatch(sideStoreNew)
        #expect(refusals.rulesOut(jkcoxsonMac))
        #expect(refusals.rulesOut(lillq))
        #expect(!refusals.rulesOut(windows))
        // It isn't one of Apple's 503s, whose message says something else.
        #expect(refusals.count == 0)
    }

    @Test("An identity is handed on with the servers that can use it")
    func handOffServers() {
        let fromLillq = AnisetteServer.sameLibrary(
            asFirstOf: AnisetteServer.candidates(pick: lillq, servers: servers), in: servers)
        #expect(fromLillq == [lillq])
        let fromMac = AnisetteServer.sameLibrary(
            asFirstOf: AnisetteServer.candidates(pick: sideStoreNew, servers: servers), in: servers)
        #expect(fromMac.first == sideStoreNew)
        #expect(fromMac.contains(iLoader))
        #expect(!fromMac.contains(lillq))
        #expect(!fromMac.contains(jkcoxsonMac))
        let fromJkcoxson = AnisetteServer.sameLibrary(
            asFirstOf: AnisetteServer.candidates(pick: jkcoxson, servers: servers), in: servers)
        #expect(fromJkcoxson == [jkcoxson, jkcoxsonMac])
    }

    @Test("A token Apple refuses through lillq rules out lillq, not the macOS servers")
    func tokenRefusal() {
        var refusals = AnisetteServer.AppleRefusals(servers: servers)
        refusals.recordTokenRefusal(lillq)
        #expect(refusals.rulesOut(lillq))
        #expect(!refusals.rulesOut(sideStoreNew))
        // 503s go by the device reported, which is the same Mac.
        var outdated = AnisetteServer.AppleRefusals(servers: servers)
        outdated.recordOutdated(lillq)
        #expect(outdated.rulesOut(sideStoreNew))
        #expect(!outdated.rulesOut(windows))
    }

    @Test("SideStore keeps a macOS server picked there, and no other")
    func sideStoreServer() {
        var prefs: [String: Any] = ["useOnDeviceAnisette": false, "disableAnisetteRotation": true,
                                    "menuAnisetteURL": jkcoxsonMac,
                                    "customAnisetteClientInfo": SideStoreAnisetteHandoff.clientInfo,
                                    "customAnisetteSerialNumber": SideStoreAnisetteHandoff.serialNumber]
        #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs).isEmpty)
        #expect(prefs["menuAnisetteURL"] as? String == jkcoxsonMac)
        // Legacy SideStore builds without SignInFailover still have
        // auto-rotation disabled so they don't rotate onto Android-ADI servers.
        // ani.846969.xyz moved too, but can't be reached over TLS.
        for replaced in [android, lillq, "https://ani.846969.xyz"] {
            prefs["menuAnisetteURL"] = replaced
            #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs).count == 1)
            #expect(prefs["menuAnisetteURL"] as? String == sideStoreNew)
        }
        // SideStore's main servers were upgraded to macOS ADI in December 2026
        // (kind: 2), so picking one of them is kept rather than overwritten.
        for upgraded in sideStoreMain {
            prefs["menuAnisetteURL"] = upgraded
            #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs).isEmpty, "\(upgraded)")
            #expect(prefs["menuAnisetteURL"] as? String == upgraded)
        }
    }

    @Test("SideStore builds with safe sign-in failover keep auto-rotation on")
    func sideStoreSafeFailoverRotation() throws {
        let handoff = SideStoreAnisetteHandoff.self
        let base: [String: Any] = [
            "useOnDeviceAnisette": false,
            "menuAnisetteURL": sideStoreNew,
            "customAnisetteClientInfo": handoff.clientInfo,
            "customAnisetteSerialNumber": handoff.serialNumber,
        ]
        // Older build: auto-rotation is turned off to avoid Android-ADI servers.
        var older = base
        #expect(handoff.applySettings(to: &older, hasSafeSignInFailover: false) == ["auto-rotation off"])
        #expect(older["disableAnisetteRotation"] as? Bool == true)

        // Newer build (SignInFailover): unset rotation stays on, and a prior
        // hand-off that disabled it is re-enabled so transient "server busy"
        // responses can fail over to another macOS-ADI server.
        var newerFresh = base
        #expect(handoff.applySettings(to: &newerFresh, hasSafeSignInFailover: true).isEmpty)
        #expect(newerFresh["disableAnisetteRotation"] == nil)

        var newerPreviouslyDisabled = base
        newerPreviouslyDisabled["disableAnisetteRotation"] = true
        #expect(handoff.applySettings(to: &newerPreviouslyDisabled, hasSafeSignInFailover: true)
                == ["auto-rotation on"])
        #expect(newerPreviouslyDisabled["disableAnisetteRotation"] as? Bool == false)

        // What the log says to turn off by hand doesn't undo that.
        #expect(!handoff.settingsToTurnOff(hasSafeSignInFailover: true).contains("Auto Rotation"))
        #expect(handoff.settingsToTurnOff(hasSafeSignInFailover: false).contains("Auto Rotation"))

        // Binary marker detection: true only when SignInFailover's key is present.
        let dir = FileManager.default.temporaryDirectory
            .appendingPathComponent("SideInstaller-failover-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: dir) }

        let oldBin = dir.appendingPathComponent("SideStore-old")
        try Data("some-sidestore-binary-without-failover".utf8).write(to: oldBin)
        #expect(!handoff.hasSafeSignInFailover(executablePath: oldBin.path))

        let newBin = dir.appendingPathComponent("SideStore-new")
        try (Data([0, 1, 2]) + handoff.safeSignInFailoverMarker + Data([0, 3])).write(to: newBin)
        #expect(handoff.hasSafeSignInFailover(executablePath: newBin.path))
    }

    @Test("SideStore is given a Mac that says “Mac OS X” unless it has a working one")
    func sideStoreClientInfo() {
        let handoff = SideStoreAnisetteHandoff.self
        #expect(handoff.clientInfo.contains("<Mac OS X;26.6;"))
        #expect(!handoff.clientInfo.contains("<macOS;"))
        let replaced = [
            nil,  // none saved: SideStore's default says “macOS”, which gets 503s
            "",
            "<MacBookPro18,3> <macOS;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
            "<MacBookPro13,3> <Mac OS X;10.12.6;16G29> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
            "<PC> <Windows;6.2(0,0);9200> <com.apple.AuthKit/1 (com.apple.iTunes/12.12.4.1)>",
            "<Pixel 7> <Android;14;UQ1A.240205.002> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
        ]
        for saved in replaced {
            var prefs: [String: Any] = ["useOnDeviceAnisette": false, "disableAnisetteRotation": true,
                                        "menuAnisetteURL": sideStoreNew,
                                        "customAnisetteSerialNumber": handoff.serialNumber]
            if let saved { prefs["customAnisetteClientInfo"] = saved }
            #expect(handoff.applySettings(to: &prefs).count == 1, "\(saved ?? "none")")
            #expect(prefs["customAnisetteClientInfo"] as? String == handoff.clientInfo)
            #expect(prefs["customAnisetteUserAgent"] as? String == handoff.userAgent)
        }
        // The SideStore users' own fix, and a High Sierra Mac, stay as they are.
        for kept in ["<MacBookPro13,3> <Mac OS X;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
                     "<MacBookPro14,1> <Mac OS X;10.13.6;17G66> <com.apple.AuthKit/1 (com.apple.akd/1.0)>",
                     handoff.clientInfo] {
            var prefs: [String: Any] = ["useOnDeviceAnisette": false, "disableAnisetteRotation": true,
                                        "menuAnisetteURL": sideStoreNew,
                                        "customAnisetteClientInfo": kept,
                                        "customAnisetteUserAgent": "akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0",
                                        "customAnisetteSerialNumber": handoff.serialNumber]
            #expect(handoff.applySettings(to: &prefs).isEmpty, "\(kept)")
            #expect(prefs["customAnisetteClientInfo"] as? String == kept)
            #expect(prefs["customAnisetteUserAgent"] as? String == "akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0")
        }
        #expect(!handoff.keepsClientInfo("<Mac15,7> <Mac OS X;10;x> <y>"))
        #expect(handoff.keepsClientInfo("<Mac15,7> <Mac OS X;27.2.1;26B131> <y>"))
    }

    @Test("SideStore signs in with the serial number its anisette identity was made with")
    func sideStoreSerialNumber() {
        let handoff = SideStoreAnisetteHandoff.self
        let key = "customAnisetteSerialNumber"
        #expect(key == AnisetteClientConfig.Field.customSerialNumber.sideStoreKey)
        // No real Mac's: the fourth of twelve characters is always a letter.
        #expect(handoff.serialNumber == "C02000010000")
        #expect(handoff.serialNumber.count == 12 && handoff.serialNumber.dropFirst(3).first == "0")

        /// What SideStore has saved afterwards, with nothing else to change.
        func after(saved: String? = nil, openedBefore: Bool = false, given accountConfig: String? = nil) -> String? {
            var prefs: [String: Any] = ["useOnDeviceAnisette": false, "disableAnisetteRotation": true,
                                        "menuAnisetteURL": sideStoreNew,
                                        "customAnisetteClientInfo": handoff.clientInfo]
            prefs[key] = saved
            if openedBefore { prefs["firstLaunch"] = Date() }
            let changes = handoff.applySettings(to: &prefs, accountConfig: accountConfig)
            let now = prefs[key] as? String
            #expect(changes == (now == saved ? [] : ["serial number \(now ?? "none")"]))
            return now
        }
        // SideInstaller's identity: made with one, or by 2.7.2 or older without.
        let with = #"{"version": "2.0", "anisetteSerialNumber": "MADE"}"#
        let without = [#"{"version": "2.0", "anisetteSerialNumber": null}"#, #"{"version": "2.0"}"#]
        for openedBefore in [false, true] {
            #expect(after(openedBefore: openedBefore, given: with) == "MADE")
            for config in without { #expect(after(openedBefore: openedBefore, given: config) == nil) }
        }
        // None given: a new SideStore makes its own, and one already in use may
        // be signed in with one made without.
        #expect(after() == handoff.serialNumber)
        #expect(after(saved: "") == handoff.serialNumber)
        #expect(after(openedBefore: true) == nil)
        // The one 2.7.3 and 2.7.4 used, which Apple refuses, neither stays in
        // SideStore nor is given to it, whether it's been opened or not.
        let old = handoff.retiredSerialNumber
        #expect(old == "C02000000000")
        let madeWithOld = #"{"version": "2.0", "anisetteSerialNumber": "C02000000000"}"#
        for openedBefore in [false, true] {
            #expect(after(saved: old, openedBefore: openedBefore) == handoff.serialNumber)
            #expect(after(saved: old, openedBefore: openedBefore, given: with) == "MADE")
            #expect(after(saved: old, openedBefore: openedBefore, given: madeWithOld) == handoff.serialNumber)
            #expect(after(openedBefore: openedBefore, given: madeWithOld) == handoff.serialNumber)
            for config in without { #expect(after(saved: old, openedBefore: openedBefore, given: config) == nil) }
        }
        // One saved in SideStore stays.
        for config in [nil, with] + without { #expect(after(saved: "MINE", given: config) == "MINE") }
    }
}
