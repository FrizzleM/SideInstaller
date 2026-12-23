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

@Suite("Wi-Fi")
struct WiFiTests {

    private let tunnel = NetworkStatus.Interface(name: "utun6", ipv4: "10.7.1.1", netmask: nil)
    private let wifi = NetworkStatus.Interface(name: "en0", ipv4: "192.168.1.42", netmask: nil)
    private let linkLocal = "fe80::1c2:3ff:fe4a:5b6c"
    private let global = "2607:fb90:1234:5678::9"

    @Test("A Wi-Fi that gave only IPv6 is Wi-Fi; a link-local address alone isn't")
    func joined() {
        #expect(NetworkStatus.wifiIsJoined(ipv4: [wifi, tunnel], wifiIPv6: []))
        // A network that runs IPv6 alone (NAT64): en0 has no IPv4 address.
        #expect(NetworkStatus.wifiIsJoined(ipv4: [tunnel], wifiIPv6: [linkLocal, global]))
        #expect(NetworkStatus.wifiIsJoined(ipv4: [tunnel], wifiIPv6: ["fd12:3456:789a::9"]))
        // An iPhone whose Wi-Fi isn't en0 (`isLAN`).
        let en2 = NetworkStatus.Interface(name: "en2", ipv4: "192.168.1.42", netmask: nil)
        #expect(NetworkStatus.wifiIsJoined(ipv4: [tunnel, en2], wifiIPv6: []))
        // Link-local needs no network; no address at all is no Wi-Fi.
        #expect(!NetworkStatus.wifiIsJoined(ipv4: [tunnel], wifiIPv6: [linkLocal]))
        let loopback = NetworkStatus.Interface(name: "lo0", ipv4: "127.0.0.1", netmask: nil)
        #expect(!NetworkStatus.wifiIsJoined(ipv4: [tunnel, loopback], wifiIPv6: []))
    }

    @Test("Only an address a network hands out counts")
    func routable() {
        #expect(NetworkStatus.isRoutableIPv6(global))
        #expect(NetworkStatus.isRoutableIPv6("2001:db8::1"))
        #expect(NetworkStatus.isRoutableIPv6("fd00::1"))
        #expect(!NetworkStatus.isRoutableIPv6(linkLocal))
        #expect(!NetworkStatus.isRoutableIPv6("::1"))
        #expect(!NetworkStatus.isRoutableIPv6("::"))
        #expect(!NetworkStatus.isRoutableIPv6("192.168.1.42"))
        #expect(!NetworkStatus.isRoutableIPv6(""))
    }

    @Test("The log names a Wi-Fi with only IPv6 without its address")
    func detail() {
        #expect(NetworkStatus.detail(ipv4: [tunnel], wifiIPv6: [linkLocal, global])
                == "utun6=10.7.1.1, en0=IPv6 only")
        #expect(NetworkStatus.detail(ipv4: [wifi, tunnel], wifiIPv6: [global])
                == "en0=192.168.1.42, utun6=10.7.1.1")
        #expect(NetworkStatus.detail(ipv4: [tunnel], wifiIPv6: [linkLocal]) == "utun6=10.7.1.1")
    }

    /// The simulator lists the Mac's interfaces.
    @Test("en0's IPv6 addresses are read without a scope suffix")
    func read() {
        for host in NetworkStatus.wifiIPv6Addresses() {
            var address = in6_addr()
            #expect(!host.contains("%"), "\(host)")
            #expect(inet_pton(AF_INET6, host, &address) == 1, "\(host)")
        }
    }
}
