import Foundation
import Testing
@testable import SideInstaller

/// Which interfaces count as this iPhone's Wi-Fi, from names and addresses
/// alone.
@Suite("Network status")
struct NetworkStatusTests {

    private func iface(_ name: String, _ ipv4: String, _ mask: String? = nil) -> NetworkStatus.Interface {
        NetworkStatus.Interface(name: name, ipv4: ipv4, netmask: mask)
    }

    @Test("LAN loopback follows the route to Device IP and never targets this iPhone's own address")
    func lanRoute() {
        let ip = "10.7.0.1"
        let wifi = iface("en0", "192.168.1.2", "255.255.255.0")
        let tunnel = iface("utun4", "10.7.1.1", "255.255.255.255")
        let ifs = [tunnel, wifi]
        #expect(NetworkStatus.lanLoopbackTarget(deviceIP: ip, source: wifi.ipv4, in: ifs) != nil)
        for source in [nil, tunnel.ipv4, "192.168.1.3"] {
            #expect(NetworkStatus.lanLoopbackTarget(deviceIP: ip, source: source, in: ifs) == nil)
        }
        for own in [wifi.ipv4, tunnel.ipv4] {
            #expect(NetworkStatus.lanLoopbackTarget(deviceIP: own, source: wifi.ipv4, in: ifs) == nil)
        }
        let ambiguous = ifs + [iface("en2", wifi.ipv4, wifi.netmask)]
        #expect(NetworkStatus.lanLoopbackTarget(deviceIP: ip, source: wifi.ipv4, in: ambiguous) == nil)
    }

    @Test("LAN loopback needs a LAN address and a known subnet")
    func lanSubnet() {
        let mask = "255.255.255.0"
        let ip = "192.168.1.2"
        for link in [iface("en0", ip), iface("en0", ip, "0.0.0.0"), iface("en0", ip, "255.0.255.0"),
                     iface("en0", ip, "invalid"), iface("pdp_ip0", ip, mask), iface("en0", "169.254.1.2", mask)] {
            #expect(NetworkStatus.lanLoopbackTarget(deviceIP: "10.7.0.1", source: link.ipv4, in: [link]) == nil)
        }
    }

    @Test("A DHCP renewal can keep the setting but must invalidate the probe")
    func lanScope() throws {
        func target(_ name: String, _ ip: String, _ mask: String = "255.255.254.0") throws -> NetworkStatus.LANLoopbackTarget {
            try #require(NetworkStatus.lanLoopbackTarget(deviceIP: "10.7.0.1", source: ip, in: [iface(name, ip, mask)]))
        }
        let original = try target("en0", "192.168.2.3")
        let renewed = try target("en0", "192.168.3.4")
        #expect(original.network == renewed.network)
        #expect(original != renewed)
        let otherInterface = try target("en2", original.source)
        let otherSubnet = try target("en0", "192.168.4.3")
        let otherPrefix = try target("en0", original.source, "255.255.255.0")
        for other in [otherInterface, otherSubnet, otherPrefix] {
            #expect(original.network != other.network)
        }
    }

    @Test("With LAN checks enabled, a Wi-Fi route overrides a matching VPN subnet")
    func overlappingTunnelSubnet() {
        let wifi = iface("en0", "192.168.1.2", "255.255.255.0")
        let tunnel = iface("utun3", "10.7.0.10", "255.255.255.0")
        let target = NetworkStatus.lanLoopbackTarget(deviceIP: "10.7.0.1", source: wifi.ipv4, in: [tunnel, wifi])
        #expect(!NetworkStatus.tunnelIsUp(route: .other, fallbackMatch: true, probe: nil, viaLAN: target != nil))
        #expect(NetworkStatus.tunnelIsUp(route: .other, fallbackMatch: true, probe: nil, viaLAN: false))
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
