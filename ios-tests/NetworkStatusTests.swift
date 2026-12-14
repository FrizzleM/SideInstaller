import Foundation
import Testing
@testable import SideInstaller

/// Which interfaces count as this iPhone's Wi-Fi, from names and addresses
/// alone.
@Suite("Network status")
struct NetworkStatusTests {

    private func iface(_ name: String, _ ipv4: String) -> NetworkStatus.Interface {
        NetworkStatus.Interface(name: name, ipv4: ipv4, netmask: nil)
    }

    @Test("en0 counts as Wi-Fi, as it always did")
    func en0() {
        #expect(NetworkStatus.isLAN(name: "en0", ipv4: "192.168.1.20"))
        // Unchanged: en0 counted whatever its address.
        #expect(NetworkStatus.isLAN(name: "en0", ipv4: "169.254.3.4"))
    }

    @Test("Another en interface counts when its address isn't link-local")
    func otherEn() {
        // An iPhone14,5 had its Wi-Fi address on en2 and none on en0.
        #expect(NetworkStatus.isLAN(name: "en2", ipv4: "192.168.1.20"))
        #expect(NetworkStatus.isLAN(name: "en10", ipv4: "10.0.0.5"))
        // The USB link to a computer.
        #expect(!NetworkStatus.isLAN(name: "en2", ipv4: "169.254.20.1"))
    }

    @Test("Other interfaces never count")
    func notEn() {
        for name in ["pdp_ip0", "utun4", "lo0", "bridge100", "awdl0", "llw0", "ap1", "en", "enx0", "en0a"] {
            #expect(!NetworkStatus.isLAN(name: name, ipv4: "192.168.1.20"), "\(name)")
        }
    }

    @Test("Wi-Fi comes first, en0 ahead, the rest keep their order")
    func order() {
        let ifs = [iface("pdp_ip0", "10.1.2.3"), iface("en2", "192.168.1.20"),
                   iface("en3", "169.254.1.1"), iface("en0", "192.168.1.21"),
                   iface("bridge100", "172.20.10.1")]
        #expect(NetworkStatus.lanFirst(ifs).map(\.name) == ["en0", "en2", "pdp_ip0", "en3", "bridge100"])
        // Without en0, the other Wi-Fi interface leads.
        #expect(NetworkStatus.lanFirst(ifs.filter { $0.name != "en0" }).first?.name == "en2")
    }
}
