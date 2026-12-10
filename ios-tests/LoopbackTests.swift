import Foundation
import Testing
@testable import SideInstaller

/// Loopback's rules that don't need an iPhone: which app a tunnel address
/// belongs to, Loopback.conf's text, and the card that shows how to turn it on.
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

    @Test("The Turn on Loopback card shows the setup and names only WireGuard")
    func guide() {
        let guide = Guides.vpn
        #expect(guide.showsLoopbackSetup)
        #expect(guide.steps.contains { $0.contains("WireGuard") })
        #expect(!guide.steps.contains { $0.lowercased().contains("sing-box") })
    }
}
