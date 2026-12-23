import Foundation
import Testing
@testable import SideInstaller

/// Which of this iPhone's interfaces the VPN-free direct lockdown route will
/// source from, and in what order. The socket itself needs a device; only the
/// interface selection is checked here.
@Suite("Direct lockdown transport")
struct DirectLockdownTransportTests {

    private func iface(_ name: String, _ ipv4: String) -> NetworkStatus.Interface {
        NetworkStatus.Interface(name: name, ipv4: ipv4, netmask: nil)
    }

    @Test("Wi-Fi and the hotspot bridge are candidate interfaces")
    func candidateNames() {
        #expect(DirectLockdownTransport.isCandidateName("en0"))
        #expect(DirectLockdownTransport.isCandidateName("en2"))
        #expect(DirectLockdownTransport.isCandidateName("bridge100"))
    }

    @Test("Loopback, cellular, tunnels and internal links are never candidates")
    func nonCandidateNames() {
        for name in ["lo0", "pdp_ip0", "utun4", "ipsec0", "awdl0", "llw0", "anpi0", "ap1"] {
            #expect(!DirectLockdownTransport.isCandidateName(name), "\(name)")
        }
    }

    @Test("Candidates: Wi-Fi first with en0 ahead, then the hotspot bridge")
    func order() {
        let ifs = [iface("lo0", "127.0.0.1"),
                   iface("pdp_ip0", "10.1.2.3"),
                   iface("bridge100", "172.20.10.1"),
                   iface("en2", "192.168.1.20"),
                   iface("en0", "192.168.1.21"),
                   iface("utun3", "10.7.1.1")]
        #expect(DirectLockdownTransport.candidates(ifs).map(\.name) == ["en0", "en2", "bridge100"])
    }

    @Test("Link-local and loopback addresses are dropped even on an en interface")
    func dropsUnusableAddresses() {
        let ifs = [iface("en0", "169.254.3.4"),   // USB link to a computer.
                   iface("en2", "127.0.0.1"),     // never a real Wi-Fi address.
                   iface("en3", "192.168.1.50")]
        #expect(DirectLockdownTransport.candidates(ifs).map(\.name) == ["en3"])
    }

    @Test("Hotspot-only: the bridge is used when there's no Wi-Fi")
    func hotspotOnly() {
        let ifs = [iface("pdp_ip0", "10.1.2.3"), iface("bridge100", "172.20.10.1")]
        let candidates = DirectLockdownTransport.candidates(ifs)
        #expect(candidates.map(\.name) == ["bridge100"])
        #expect(candidates.first?.role == "hotspot")
    }

    @Test("No on-link address: no direct path")
    func noPath() {
        let ifs = [iface("lo0", "127.0.0.1"), iface("pdp_ip0", "10.1.2.3"), iface("utun4", "10.7.1.1")]
        #expect(DirectLockdownTransport.candidates(ifs).isEmpty)
    }

    @Test("en0's role is Wi-Fi")
    func wifiRole() {
        let candidates = DirectLockdownTransport.candidates([iface("en0", "192.168.1.21")])
        #expect(candidates.first?.role == "wifi")
    }
}
