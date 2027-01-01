import Foundation
import Testing
@testable import SideInstaller

/// Settings › Anisette Server › Client config: SideStore's fields, and what's
/// done with them. The values are made up.
@Suite("Anisette client config")
struct AnisetteClientConfigTests {

    private static let mac = "<iMac20,1> <Mac OS X;15.1;24B83> <com.apple.AuthKit/1 (com.apple.akd/1.0)>"
    private static let deviceID = "1B4E28BA-2FA1-11D2-883F-0016D3CCA427"

    private func config(_ values: [AnisetteClientConfig.Field: String]) -> AnisetteClientConfig {
        var config = AnisetteClientConfig()
        for (field, value) in values { config[field] = value }
        return config
    }

    @Test("SideInstaller's own values, and empty ones, count as not set")
    func ownValues() {
        #expect(AnisetteClientConfig().isEmpty)
        #expect(config([.clientInfo: SideStoreAnisetteHandoff.clientInfo, .customXcodeVersion: " 14.2 (14C18) ",
                        .customLocale: "  "]).isEmpty)
        let set = config([.customLocale: " it_IT "])
        #expect(!set.isEmpty)
        #expect(set.cleaned[.customLocale] == "it_IT")
        // A pasted value becomes the one line a header is.
        #expect(config([.clientInfo: "<iMac20,1>\n  <Mac OS X;15.1;24B83>\n"])[.clientInfo]
                == "<iMac20,1> <Mac OS X;15.1;24B83>")
    }

    @Test("What no header can hold is found")
    func unusable() {
        #expect(config([.customLocale: "it_IT"]).unusable == nil)
        #expect(config([.customSerialNumber: "naïve"]).unusable == .customSerialNumber)
        #expect(config([.customSerialNumber: "tab\there"]).unusable == .customSerialNumber)
    }

    @Test("Only the fields that name the device make another one")
    func anotherDevice() {
        let none = AnisetteClientConfig()
        #expect(!config([.customLocale: "it_IT", .userAgent: "mine/1.0"]).isAnotherDevice(than: none))
        for field in [AnisetteClientConfig.Field.clientInfo, .customDeviceID, .customLocalUserID, .customSerialNumber] {
            #expect(config([field: "x"]).isAnotherDevice(than: none), "\(field)")
            #expect(none.isAnotherDevice(than: config([field: "x"])), "\(field)")
        }
        #expect(!config([.clientInfo: SideStoreAnisetteHandoff.clientInfo]).isAnotherDevice(than: none))
    }

    @Test("Its file is SideStore's, read by any of the names SideStore takes")
    func files() throws {
        let mine = config([.clientInfo: Self.mac, .userAgent: "mine/1.0", .customDeviceID: Self.deviceID,
                           .customLocale: "it_IT"])
        #expect(try AnisetteClientConfig(file: mine.file()) == mine)
        // With none set it has SideInstaller's own client, which SideStore
        // needs; read back, that's none again.
        let none = try AnisetteClientConfig(file: AnisetteClientConfig().file())
        #expect(none[.clientInfo] == SideStoreAnisetteHandoff.clientInfo)
        #expect(none[.userAgent] == SideStoreAnisetteHandoff.userAgent)
        #expect(none.isEmpty)

        let other = try AnisetteClientConfig(file: Data(#"""
            {"client_info": "\#(Self.mac)", "deviceUniqueIdentifier": "\#(Self.deviceID)", "localUserID": "LU",
             "serial_number": "no", "routingInfo": 1, "xcodeVersion": "26.0", "customLocale": ""}
            """#.utf8))
        #expect(other == config([.clientInfo: Self.mac, .customDeviceID: Self.deviceID, .customLocalUserID: "LU",
                                 .customXcodeVersion: "26.0"]))
        for wrong in ["", "[1]", "\"text\"", "{}", #"{"clientInfo": 1}"#, #"{"a": "b"}"#] {
            #expect(throws: AnisetteClientConfig.NotAConfig.self, "\(wrong)") {
                try AnisetteClientConfig(file: Data(wrong.utf8))
            }
        }
    }

    @Test("SideStore gets it with the anisette identity it was made with")
    func sideStore() {
        var prefs: [String: Any] = ["useOnDeviceAnisette": false, "disableAnisetteRotation": true,
                                    "menuAnisetteURL": SideStoreAnisetteHandoff.server,
                                    "customAnisetteClientInfo": SideStoreAnisetteHandoff.clientInfo]
        let mine = config([.clientInfo: Self.mac, .customDeviceID: Self.deviceID, .customLocale: "it_IT"])
        #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs, config: mine)
                == ["serial number C02000010000", "SideInstaller's client config"])
        #expect(prefs["customAnisetteClientInfo"] as? String == Self.mac)
        #expect(prefs["customAnisetteUserAgent"] as? String == SideStoreAnisetteHandoff.userAgent)
        #expect(prefs["customAnisetteDeviceID"] as? String == Self.deviceID)
        #expect(prefs["customAnisetteLocale"] as? String == "it_IT")
        // One set by hand goes over the one a new SideStore gets.
        #expect(prefs["customAnisetteSerialNumber"] as? String == "C02000010000")
        let serial = config([.customSerialNumber: "MINE"])
        #expect(SideStoreAnisetteHandoff.applySettings(to: &prefs, config: serial) == ["SideInstaller's client config"])
        #expect(prefs["customAnisetteSerialNumber"] as? String == "MINE")
    }

    @Test("A client info set by hand is one device through every server")
    func refusals() {
        let mac = "https://ani.iloader.app", windows = "https://win.ani.sidestore.io"
        var own = AnisetteServer.AppleRefusals(servers: AnisetteServer.bundledDefaults,
                                               clientConfig: AnisetteClientConfig())
        var byHand = AnisetteServer.AppleRefusals(servers: AnisetteServer.bundledDefaults,
                                                  clientConfig: config([.clientInfo: Self.mac]))
        for _ in 0..<2 {
            own.record(mac)
            byHand.record(mac)
        }
        #expect(!own.rulesOut(windows))
        #expect(byHand.rulesOut(windows))
    }
}
