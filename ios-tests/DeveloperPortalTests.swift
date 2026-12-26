import Foundation
import Testing
@testable import SideInstaller

/// The Developer portal page: what's sent to rust-core's `portal.rs`, and what
/// it answers with. Team, IDs and UDIDs are made up.
@Suite("Developer portal")
struct DeveloperPortalTests {

    private static let udid = "00008030-00AABBCCDDEE002E"

    private func sent(_ request: PortalRequest) throws -> NSDictionary {
        try #require(try JSONSerialization.jsonObject(with: request.json()) as? NSDictionary)
    }

    @Test("Requests are the ones portal.rs reads")
    func requests() throws {
        let group = PortalGroup(id: "G1", identifier: "group.com.example.one", name: "One")
        let device = try JSONDecoder().decode(PortalDevice.self, from: Data("""
            {"id": "D2", "udid": "\(Self.udid)", "name": "Old", "kind": "ipad", "status": "r", "disabled": true}
            """.utf8))
        #expect(try sent(.appIDs) == ["op": "app_ids"])
        #expect(try sent(.addAppID(identifier: "com.example.app", name: "App"))
                == ["op": "add_app_id", "identifier": "com.example.app", "name": "App"])
        #expect(try sent(.appGroups(ofAppID: "A1")) == ["op": "app_groups_of", "id": "A1"])
        #expect(try sent(.setGroups(appID: "A1", groupIDs: ["G1", "G2"], grouped: false))
                == ["op": "set_groups", "id": "A1", "groups": ["G1", "G2"], "grouped": false])
        #expect(try sent(.appProfileFile(appID: "A1")) == ["op": "app_profile", "id": "A1"])
        #expect(try sent(.profileFile(id: "P1")) == ["op": "profile", "id": "P1"])
        #expect(try sent(.renameGroup(group, name: "First"))
                == ["op": "rename_group", "id": "G1", "identifier": "group.com.example.one", "name": "First"])
        #expect(try sent(.addDevice(udid: Self.udid, name: "TV", tv: true))
                == ["op": "add_device", "udid": Self.udid, "name": "TV", "tv": true])
        // A device is changed by its UDID and Apple's id, its state sent back as it was.
        #expect(try sent(.renameDevice(device, name: "Older"))
                == ["op": "rename_device", "udid": Self.udid, "id": "D2", "name": "Older", "status": "r"])
        #expect(try sent(.deleteDevice(device)) == ["op": "delete_device", "udid": Self.udid, "id": "D2"])
    }

    @Test("Identifiers Apple would refuse aren't sent")
    func rules() {
        #expect(PortalRules.isBundleID("com.example.app"))
        #expect(PortalRules.isBundleID(" com.example-2.App1 "))
        for wrong in ["nodots", "com.example.*", "com..app", ".com.app", "com.app.", "com.exa mple.app", ""] {
            #expect(!PortalRules.isBundleID(wrong), "\(wrong)")
        }
        #expect(PortalRules.isGroupID("group.com.example.app"))
        for wrong in ["group", "group.", "com.example.app", "groups.com.example"] {
            #expect(!PortalRules.isGroupID(wrong), "\(wrong)")
        }
        #expect(PortalRules.isUDID(Self.udid))
        #expect(PortalRules.isUDID(String(repeating: "a1", count: 20)))
        for wrong in ["1234", "00008030-00AABBCCDDEE002", String(repeating: "g", count: 40), Self.udid + "0"] {
            #expect(!PortalRules.isUDID(wrong), "\(wrong)")
        }
    }

    @Test("This iPhone is found in the list however its UDID is written")
    func thisDevice() throws {
        let listed = try JSONDecoder().decode(PortalDevice.self, from: Data("""
            {"id": "", "udid": "0000803000aabbccddee002e", "name": "", "kind": "iphone", "status": "c", "disabled": false}
            """.utf8))
        #expect(listed.isDevice(Self.udid))
        #expect(!listed.isDevice("00008030-00AABBCCDDEE003F"))
        #expect(!listed.isDevice(nil))
        #expect(!listed.isDevice(""))
        #expect(listed.kindName == "iPhone")
    }

    @Test("Apple's refusals are told from what the next request would run into too")
    func refusals() {
        let refused = "An App ID with Identifier 'com.example.x' is not available. (Apple code 9400)"
        #expect(DeveloperPortalManager.isRefusal(.message(refused)))
        #expect(!DeveloperPortalManager.isRefusal(.message("error sending request for url")))
        #expect(CertManager.isEndedSession("Your session has expired. Please log in. (Apple code 1100)"))
        #expect(!CertManager.isEndedSession(refused))
    }

    @Test("A profile's name makes no path")
    func fileNames() {
        #expect(DeveloperPortalManager.fileName("iOS Team Provisioning Profile: com.example.app")
                == "iOS Team Provisioning Profile- com.example.app")
        #expect(DeveloperPortalManager.fileName("../a\\b") == "..-a-b")
        #expect(DeveloperPortalManager.fileName("  ") == "Profile")
    }
}
