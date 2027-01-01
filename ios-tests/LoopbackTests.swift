import Foundation
import Testing
@testable import SideInstaller

/// Loopback's rules that don't need an iPhone: which app a tunnel address
/// belongs to, Loopback.conf's text, and when the pages bring it up at all.
@Suite("Loopback")
@MainActor
struct LoopbackTests {

    @Test("The tunnel's own address tells WireGuard from LocalDevVPN")
    func appFromAddress() {
        #expect(Loopback.app(source: "10.7.0.10") == .wireGuard)
        #expect(Loopback.app(source: "10.7.0.0") == .localDevVPN)
        #expect(Loopback.app(source: "10.7.1.1") == .localDevVPN)
        // Another VPN that loops Device IP back: not told apart, still works.
        #expect(Loopback.app(source: "10.7.0.2") == nil)
        #expect(Loopback.app(source: nil) == nil)
        #expect(Loopback.App.wireGuard.name == "WireGuard")
        #expect(Loopback.app(source: "172.19.0.1") == .clashMi)
        // Which is why Mobile Data Mode isn't offered over it.
        #expect(!Loopback.App.wireGuard.worksInAirplaneMode)
        #expect(Loopback.App.localDevVPN.worksInAirplaneMode && Loopback.App.clashMi.worksInAirplaneMode)
    }

    @Test("Clash Mi's profile hands Device IP back, and has what Clash Mi wants in one")
    func clashMiProfile() {
        let text = Loopback.clashMiProfile(deviceIP: "10.7.0.1")
        #expect(text.contains("loopback-address:\n    - 10.7.0.1\n"))
        // Clash Mi takes no profile without this word.
        #expect(text.contains("proxies: []"))
        #expect(text.contains("- MATCH,DIRECT"))
        #expect(!text.contains("<"))
        #expect(Loopback.clashMiProfile(deviceIP: "10.8.0.1").contains("- 10.8.0.1"))
    }

    @Test("Clash Mi's link names the profile's address, all of it encoded")
    func clashMiLink() throws {
        let link = try #require(Loopback.clashMiLink(for: URL(string: "http://127.0.0.1:5000/share/ab/loopback.yaml")!))
        #expect(link.absoluteString == "clashmi://install-config?url=http%3A%2F%2F127%2E0%2E0%2E1%3A5000%2Fshare%2Fab%2Floopback%2Eyaml&name=SideInstaller")
    }

    @Test("With no Wi-Fi on mobile data, Clash Mi is named only where Personal Hotspot doesn't help")
    func mobileDataAdvice() {
        #expect(ConnectionHelp.noNetwork(hotspotHelps: false, onMobileData: true).contains("Clash Mi"))
        #expect(!ConnectionHelp.noNetwork(hotspotHelps: false).contains("Clash Mi"))
        #expect(!ConnectionHelp.noNetwork(hotspotHelps: true, onMobileData: true).contains("Clash Mi"))
    }

    @Test("Loopback.conf is SideStore.conf's tunnel, to SideInstaller's server")
    func config() {
        let text = WireGuardServer.config
        #expect(text.contains("[Interface]"))
        #expect(text.contains("Address = 10.7.0.10/24"))
        #expect(text.contains("[Peer]"))
        #expect(text.contains("AllowedIPs = 10.7.0.1/32"))
        #expect(text.contains("Endpoint = 127.0.0.1:51820"))
        #expect(Loopback.configName == "Loopback.conf")
        #expect(Loopback.wireGuardStore.absoluteString == "https://apps.apple.com/app/id1441195209")
    }

    @Test("Loopback.conf is written where the share sheet can take it")
    func configFile() throws {
        let url = try Loopback.configFile()
        #expect(url.lastPathComponent == "Loopback.conf")
        #expect(try String(contentsOf: url, encoding: .utf8) == WireGuardServer.config)
    }

    @Test("The backup's card has the other network first, then the setup, and names only WireGuard")
    func backupGuide() {
        let guide = Guides.backup
        #expect(guide.showsLoopbackSetup)
        #expect(guide.steps.first == ConnectionHelp.tryOtherNetwork)
        #expect(guide.steps.contains { $0.contains("WireGuard") })
        #expect(!guide.steps.contains { $0.lowercased().contains("sing-box") })
    }

    @Test("With no network, the card asks for Wi-Fi or Personal Hotspot and says nothing of a VPN")
    func networkGuide() {
        let guide = Guides.network(hotspotHelps: true)
        #expect(!guide.showsLoopbackSetup)
        for text in [guide.title, ConnectionHelp.noNetwork(hotspotHelps: true)] + guide.steps {
            for word in ["Loopback", "VPN", "WireGuard"] { #expect(!text.contains(word)) }
        }
    }

    @Test("Connecting by itself comes first, whether the backup is on or not")
    func reachDirect() {
        for backup in [false, true] {
            for wifi in [false, true] {
                #expect(Engine.reach(direct: true, directFailed: false, backup: backup, wifi: wifi,
                                     opensDirectly: true) == .direct)
            }
        }
    }

    @Test("The backup is only asked for once connecting directly failed, or on a Wi-Fi with no way to")
    func reachBackup() {
        #expect(Engine.reach(direct: true, directFailed: true, backup: false, wifi: true, opensDirectly: true) == .needsBackup)
        // Personal Hotspot, where it didn't open.
        #expect(Engine.reach(direct: true, directFailed: true, backup: false, wifi: false, opensDirectly: true) == .needsBackup)
        // A Wi-Fi with only IPv6.
        #expect(Engine.reach(direct: false, directFailed: false, backup: false, wifi: true, opensDirectly: true) == .needsBackup)
        #expect(Engine.reach(direct: true, directFailed: true, backup: true, wifi: true, opensDirectly: true) == .backup)
        #expect(Engine.reach(direct: false, directFailed: false, backup: true, wifi: false, opensDirectly: true) == .backup)
    }

    @Test("With neither Wi-Fi nor Personal Hotspot, a network is asked for, not the backup")
    func reachNeedsNetwork() {
        #expect(Engine.reach(direct: false, directFailed: false, backup: false, wifi: false, opensDirectly: true) == .needsNetwork)
    }

    @Test("Only a lockdown record connects directly; with no file yet, only where one will be imported")
    func opensDirectly() {
        func opens(remote: Bool, lockdown: Bool, canSelfPair: Bool) -> Bool {
            Engine.opensDirectly(PairingFileKind(hasRemotePairing: remote, hasLockdown: lockdown, udid: nil),
                                 canSelfPair: canSelfPair)
        }
        for canSelfPair in [false, true] {
            #expect(opens(remote: false, lockdown: true, canSelfPair: canSelfPair))
            #expect(opens(remote: true, lockdown: true, canSelfPair: canSelfPair))
            // What iOS 27 makes when an iPhone pairs itself.
            #expect(!opens(remote: true, lockdown: false, canSelfPair: canSelfPair))
        }
        #expect(!opens(remote: false, lockdown: false, canSelfPair: true))
        #expect(opens(remote: false, lockdown: false, canSelfPair: false))
    }

    @Test("A pairing file that can't connect directly has Loopback asked for before anything is tried")
    func reachNeedsLoopback() {
        #expect(Engine.reach(direct: false, directFailed: false, backup: false, wifi: true, opensDirectly: false) == .needsLoopback)
        #expect(Engine.reach(direct: false, directFailed: false, backup: true, wifi: true, opensDirectly: false) == .backup)
        #expect(Engine.reach(direct: false, directFailed: false, backup: false, wifi: false, opensDirectly: false) == .needsNetwork)
    }

    @Test("Loopback's own card says why and how, and never to try the other network or the hotspot")
    func loopbackGuide() {
        #expect(Guides.loopback.showsLoopbackSetup)
        #expect(Guides.loopback.steps.first == ConnectionHelp.whyLoopback)
        let texts = Guides.loopback.steps + Guides.network(hotspotHelps: false).steps
            + [ConnectionHelp.noNetwork(hotspotHelps: false), ConnectionHelp.couldNotConnect(opensDirectly: false)]
        #expect(!texts.contains { $0.contains("Hotspot") })
        #expect(ConnectionHelp.couldNotConnect(opensDirectly: false).contains("Loopback"))
    }

    @Test("A connect goes over the backup first only where the direct route failed and the backup can work")
    func backupFirst() {
        func first(failed: Bool = true, on: Bool = true, remote: Bool = true, lockdown: Bool = false) -> Bool {
            DeviceConnection.triesBackupFirst(directFailed: failed, backupOn: on,
                                              hasRemotePairing: remote, lockdownWorks: lockdown)
        }
        #expect(first())
        #expect(first(remote: false, lockdown: true))
        #expect(!first(failed: false))
        #expect(!first(on: false))
        // Only a lockdown record, from iOS 26.4 on: the backup can't use it.
        #expect(!first(remote: false, lockdown: false))
    }

    @Test("The backup check runs only after a direct failure and only for a usable pairing record")
    func backupCheckOrder() {
        var checks = 0
        func check() -> Bool {
            checks += 1
            return true
        }
        func first(failed: Bool, remote: Bool, lockdown: Bool) -> Bool {
            DeviceConnection.triesBackupFirst(directFailed: failed, backupOn: check(),
                                              hasRemotePairing: remote, lockdownWorks: lockdown)
        }
        #expect(!first(failed: false, remote: true, lockdown: true))
        #expect(!first(failed: true, remote: false, lockdown: false))
        #expect(checks == 0)
        #expect(first(failed: true, remote: true, lockdown: false))
        #expect(checks == 1)
        #expect(first(failed: true, remote: false, lockdown: true))
        #expect(checks == 2)
    }

    @Test("Over a router, only the iPhone that's known is used, and one that gives no UDID never is")
    func routerDevice() {
        let udid = "00008150-001A2B3C4D5E001C"
        func same(_ said: String?, _ known: String?) -> Bool { DeviceConnection.isThisIPhone(said: said, known: known) }
        #expect(same(udid, udid))
        #expect(same(udid, "00008150001a2b3c4d5e001c"))
        // The first tunnel over the saved network: none is known yet.
        #expect(same(udid, nil))
        #expect(same(udid, ""))
        #expect(!same("00008150-001A2B3C4D5E001D", udid))
        for known in [udid, nil] {
            #expect(!same(nil, known))
            #expect(!same("", known))
        }
    }
}
