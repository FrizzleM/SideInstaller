import Darwin
import Foundation
import os
import SideInstallerFFI
import Testing
@testable import SideInstaller

/// The VPN-free direct lockdown route: which of this iPhone's interfaces it
/// sources from and in what order, its socket, and what counts on the route.
/// Whether lockdownd takes the connection needs a device; a listener on
/// 127.0.0.1 stands in for it here.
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

    // MARK: The socket

    private let thisMachine = DirectLockdownTransport.Candidate(name: "lo0", ip: "127.0.0.1")

    @Test("idevice works on a connection of its own: ours is closed without ending it, and freeing it does")
    func descriptorOwnership() throws {
        let listener = try listen()
        defer { close(listener.fd) }
        let fd = try #require(DirectLockdownTransport.openSocket(from: thisMachine, port: listener.port))
        let peer = accept(listener.fd, nil, nil)
        try #require(peer >= 0)
        defer { close(peer) }

        var device: OpaquePointer?
        let error = "test".withCString { idevice_from_fd(fd, $0, &device) }
        close(fd)
        if let error { idevice_error_free(error) }
        let handle = try #require(device)
        #expect(!hangsUp(peer, withinMs: 300))
        // Nothing of ours keeps the connection up once idevice is done with it.
        idevice_free(handle)
        #expect(hangsUp(peer, withinMs: 5000))
    }

    @Test("A handshake nobody answers is cut off, not waited on for good")
    func unansweredHandshake() throws {
        // Takes the connection, as listening does by itself, and never reads.
        let listener = try listen()
        defer { close(listener.fd) }
        let fd = try #require(DirectLockdownTransport.openSocket(from: thisMachine, port: listener.port))
        let limit = DirectLockdownTransport.SetupLimit(closing: fd, after: 0.5)
        defer { limit.end() }

        var device: OpaquePointer?
        if let error = "test".withCString({ idevice_from_fd(fd, $0, &device) }) { idevice_error_free(error) }
        let handle = try #require(device)
        var proxy: OpaquePointer?
        // Returns only because it's cut off; it takes the handle with it.
        let failure = core_device_proxy_new(handle, &proxy)
        #expect(failure != nil)
        #expect(proxy == nil)
        if let failure { idevice_error_free(failure) }
    }

    @Test("A tunnel that came up in time is left alone")
    func limitEndsWithSetup() throws {
        let listener = try listen()
        defer { close(listener.fd) }
        let fd = try #require(DirectLockdownTransport.openSocket(from: thisMachine, port: listener.port))
        let peer = accept(listener.fd, nil, nil)
        try #require(peer >= 0)
        defer { close(peer) }
        // Stands in for idevice's own.
        let duplicate = dup(fd)
        defer { close(duplicate) }

        DirectLockdownTransport.SetupLimit(closing: fd, after: 0.2).end()
        #expect(!hangsUp(peer, withinMs: 600))
    }

    @Test("A port nothing listens on gives no socket, and says it was refused")
    func refusedSocket() throws {
        let listener = try listen()
        close(listener.fd)
        var error: Int32?
        #expect(DirectLockdownTransport.openSocket(from: thisMachine, port: listener.port,
                                                   refused: { error = $0 }) == nil)
        #expect(error == ECONNREFUSED)
    }

    @Test("lockdownd is asked for a session under the pair record, and a refused record is told apart")
    func speaksLockdown() throws {
        let listener = try listen()
        defer { close(listener.fd) }
        let fd = try #require(DirectLockdownTransport.openSocket(from: thisMachine, port: listener.port))
        let peer = accept(listener.fd, nil, nil)
        try #require(peer >= 0)

        // Stands in for lockdownd: answers `GetValue`, then turns the record down
        // as it does one from a computer this iPhone doesn't trust.
        let requests = OSAllocatedUnfairLock<[[String: String]]>(initialState: [])
        let served = DispatchSemaphore(value: 0)
        Thread.detachNewThread {
            defer { close(peer); served.signal() }
            while let request = Self.readRequest(peer) {
                requests.withLock { $0.append(request) }
                let name = request["Request"] ?? ""
                Self.reply(peer, name == "GetValue"
                    ? ["Request": name, "Key": request["Key"] ?? "", "Value": "27.3.1"]
                    : ["Request": name, "Error": "InvalidHostID"])
            }
        }

        let record = try pairRecord(hostID: "TEST-HOST")
        defer { idevice_pairing_file_free(record) }
        let failure = #expect(throws: DeviceConnection.FFIError.self) {
            try DeviceConnection().openDirectTunnel(over: thisMachine, lockdown: fd, pairRecord: record, hostname: "test")
        }
        served.wait()
        let seen = requests.withLock { $0 }
        #expect(seen.map { $0["Request"] } == ["GetValue", "StartSession"])
        #expect(seen.last?["HostID"] == "TEST-HOST")
        #expect(DeviceConnection.recordWasRefused(try #require(failure)))
    }

    @Test("lockdownd hanging up isn't taken for a refused record")
    func hangUpIsNotARefusal() {
        for message in ["Socket(Custom { kind: UnexpectedEof, error: \"early eof\" })",
                        "Socket(Os { code: 54, kind: ConnectionReset, message: \"Connection reset by peer\" })"] {
            #expect(!DeviceConnection.recordWasRefused(DeviceConnection.FFIError(code: 1, subCode: 0, message: message)))
        }
    }

    /// A pair record of the right shape, whose certificates are never used.
    private func pairRecord(hostID: String) throws -> OpaquePointer {
        let certificate = Data("-----BEGIN CERTIFICATE-----\nAAAA\n-----END CERTIFICATE-----\n".utf8)
        let data = try PropertyListSerialization.data(fromPropertyList: [
            "DeviceCertificate": certificate, "HostCertificate": certificate, "RootCertificate": certificate,
            "HostPrivateKey": Data("host".utf8), "RootPrivateKey": Data("root".utf8),
            "SystemBUID": "TEST-BUID", "HostID": hostID, "WiFiMACAddress": "00:00:00:00:00:00",
        ] as [String: Any], format: .xml, options: 0)
        var record: OpaquePointer?
        let error = data.withUnsafeBytes {
            idevice_pairing_file_from_bytes($0.bindMemory(to: UInt8.self).baseAddress, UInt(data.count), &record)
        }
        if let error { idevice_error_free(error) }
        return try #require(record)
    }

    /// One lockdown message: a length, big-endian, and a property list. Nil when
    /// what comes isn't one, or the connection is over.
    private static func readRequest(_ fd: Int32) -> [String: String]? {
        func read(_ count: Int) -> [UInt8]? {
            var bytes = [UInt8](repeating: 0, count: count)
            return recv(fd, &bytes, count, MSG_WAITALL) == count ? bytes : nil
        }
        guard let head = read(4) else { return nil }
        let length = head.reduce(0) { $0 << 8 | Int($1) }
        guard length < 1 << 16, let body = read(length),
              let message = try? PropertyListSerialization.propertyList(from: Data(body), format: nil) as? [String: Any]
        else { return nil }
        return message.compactMapValues { $0 as? String }
    }

    private static func reply(_ fd: Int32, _ message: [String: String]) {
        guard let body = try? PropertyListSerialization.data(fromPropertyList: message, format: .xml, options: 0) else { return }
        var length = UInt32(body.count).bigEndian
        let frame = Data(bytes: &length, count: 4) + body
        _ = frame.withUnsafeBytes { send(fd, $0.baseAddress, $0.count, 0) }
    }

    /// A TCP listener on 127.0.0.1, on a port of the system's choosing.
    private func listen() throws -> (fd: Int32, port: UInt16) {
        let fd = socket(AF_INET, SOCK_STREAM, 0)
        try #require(fd >= 0)
        var address = sockaddr_in()
        var length = socklen_t(MemoryLayout<sockaddr_in>.size)
        address.sin_len = UInt8(length)
        address.sin_family = sa_family_t(AF_INET)
        address.sin_addr.s_addr = inet_addr("127.0.0.1")
        let listening = withUnsafeMutablePointer(to: &address) { pointer in
            pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                bind(fd, $0, length) == 0 && Darwin.listen(fd, 1) == 0 && getsockname(fd, $0, &length) == 0
            }
        }
        if !listening { close(fd) }
        try #require(listening)
        return (fd, UInt16(bigEndian: address.sin_port))
    }

    /// Whether the other end of `fd` closes the connection in that time.
    private func hangsUp(_ fd: Int32, withinMs timeout: Int32) -> Bool {
        var event = pollfd(fd: fd, events: Int16(POLLIN), revents: 0)
        guard poll(&event, 1, timeout) > 0 else { return false }
        var byte: UInt8 = 0
        return recv(fd, &byte, 1, MSG_PEEK) <= 0
    }

    // MARK: What counts on it

    @Test("A failed dial counts only for the addresses it was made from, until one opens")
    func failureIsPerNetwork() {
        let home = [DirectLockdownTransport.Candidate(name: "en0", ip: "192.168.1.21")]
        let away = [DirectLockdownTransport.Candidate(name: "en0", ip: "10.20.30.40")]
        DirectLockdownTransport.dialEnded(opened: false, from: home)
        #expect(DirectLockdownTransport.failedHere(home))
        #expect(!DirectLockdownTransport.failedHere(away))
        #expect(!DirectLockdownTransport.failedHere([]))
        DirectLockdownTransport.dialEnded(opened: true, from: home)
        #expect(!DirectLockdownTransport.failedHere(home))
    }

    @Test("A page reads this iPhone by itself over the direct route, whatever the VPN and the network")
    func quietReadsOverDirectRoute() {
        for tunnel in [false, true] {
            for mobileDataOnly in [false, true] {
                for keptTunnel in [false, true] {
                    #expect(Engine.readsDeviceQuietly(direct: true, tunnel: tunnel,
                                                      mobileDataOnly: mobileDataOnly, keptTunnel: keptTunnel))
                }
            }
        }
    }

    @Test("Without it, only over a loopback that's on, and on mobile data alone only over a tunnel kept open")
    func quietReadsOverLoopback() {
        #expect(Engine.readsDeviceQuietly(direct: false, tunnel: true, mobileDataOnly: false, keptTunnel: false))
        #expect(Engine.readsDeviceQuietly(direct: false, tunnel: true, mobileDataOnly: true, keptTunnel: true))
        #expect(!Engine.readsDeviceQuietly(direct: false, tunnel: true, mobileDataOnly: true, keptTunnel: false))
        for mobileDataOnly in [false, true] {
            for keptTunnel in [false, true] {
                #expect(!Engine.readsDeviceQuietly(direct: false, tunnel: false,
                                                   mobileDataOnly: mobileDataOnly, keptTunnel: keptTunnel))
            }
        }
    }

    @Test("Only a failure before the iPhone answered is about the way there, and never about the pairing file")
    func neverReachedDevice() {
        func failure(_ kind: TunnelFailureKind) -> DeviceConnection.TunnelError {
            DeviceConnection.TunnelError(kind: kind, advice: "",
                                         underlying: DeviceConnection.FFIError(code: -1, subCode: 0, message: ""))
        }
        for kind in [TunnelFailureHostsRefused, TunnelFailureTimeout, TunnelFailureRsdUnreachable] {
            #expect(failure(kind).neverReachedDevice)
            #expect(!failure(kind).repairingCouldHelp)
        }
        for kind in [TunnelFailurePairVerify, TunnelFailureTlsHandshake, TunnelFailureOther] {
            #expect(!failure(kind).neverReachedDevice)
            #expect(failure(kind).repairingCouldHelp)
        }
    }
}
