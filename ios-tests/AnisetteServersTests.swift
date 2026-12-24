import Foundation
import Testing
@testable import SideInstaller

private let lillq = "https://anisette.lillq.me"
private let iLoader = "https://ani.iloader.app"
private let sideStoreNew = "https://new.ani.sidestore.io"
private let jkcoxsonMac = "https://mac-ani.jkcoxson.com"
private let jkcoxson = "https://ani.jkcoxson.com"
private let windows = "https://win.ani.sidestore.io"
private let android = "https://ani.sidestore.io"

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
        let kinds = order.map { AnisetteServer.library(of: $0, in: servers) }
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
        let kinds = order.map { AnisetteServer.library(of: $0, in: servers) }
        #expect(kinds.firstIndex { $0 != .mac }! == kinds.lastIndex(of: .mac)! + 1)
        #expect(order.contains(windows))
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
                                    "customAnisetteClientInfo": SideStoreAnisetteHandoff.clientInfo]
        #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs).isEmpty)
        #expect(prefs["menuAnisetteURL"] as? String == jkcoxsonMac)
        for replaced in [android, lillq] {
            prefs["menuAnisetteURL"] = replaced
            #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs).count == 1)
            #expect(prefs["menuAnisetteURL"] as? String == sideStoreNew)
        }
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
                                        "menuAnisetteURL": sideStoreNew]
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
                                        "customAnisetteUserAgent": "akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0"]
            #expect(handoff.applySettings(to: &prefs).isEmpty, "\(kept)")
            #expect(prefs["customAnisetteClientInfo"] as? String == kept)
            #expect(prefs["customAnisetteUserAgent"] as? String == "akd/1.0 CFNetwork/811.5.4 Darwin/16.7.0")
        }
        #expect(!handoff.keepsClientInfo("<Mac15,7> <Mac OS X;10;x> <y>"))
        #expect(handoff.keepsClientInfo("<Mac15,7> <Mac OS X;27.2.1;26B131> <y>"))
    }
}
