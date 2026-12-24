import Foundation
import Darwin
import os

/// Opens a TCP socket to *this* iPhone's own `lockdownd` (port 62078) with no
/// VPN, on Wi-Fi or Personal Hotspot: how SideInstaller connects to this
/// iPhone when the pairing file holds a lockdown record. The loopback VPN is the
/// backup, for when this doesn't open, and the only way for a file without one.
///
/// ## Why this exists
///
/// From iOS 26.4 on, two separate walls stop an app reaching its own lockdownd
/// the plain way (see NOTES.md, "iOS 26.4+: lockdownd hangs up on loopback
/// connections"):
///
/// 1. The app sandbox refuses a direct `connect()` to `127.0.0.1:62078` or the
///    iPhone's own Wi-Fi address with `EPERM`.
/// 2. lockdownd itself resets any connection whose *source* address isn't a
///    locally deliverable, on-link address — which is exactly what a loopback
///    VPN peer (`10.7.0.1`) is. That is why the whole CoreDeviceProxy route
///    needed LocalDevVPN/WireGuard and still died on 26.4+.
///
/// ## The way through
///
/// A single dual-stack socket threads both walls at once:
///
/// - An `AF_INET6` socket with `IPV6_V6ONLY` off, so it carries IPv4 traffic as
///   IPv4-mapped IPv6 (`::ffff:a.b.c.d`).
/// - `IPV6_BOUND_IF = lo0`, so the kernel delivers the segment locally. The
///   sandbox rule that blocks port 62078 is scoped to off-interface delivery,
///   so a loopback-bound socket slips past it.
/// - The destination is `::ffff:<this iPhone's own en0 / bridge100 IPv4>`, so
///   the *source* lockdownd sees is a real on-link interface address, which its
///   26.4+ peer check accepts.
///
/// Personal Hotspot matters because, with it on, iOS brings up `bridge100`
/// (`172.20.10.1/28`) even with no tethered client, which gives a usable on-link
/// address on cellular with no Wi-Fi. Pure cellular without Hotspot
/// (`pdp_ip0` is point-to-point) and Airplane Mode have no such address and are
/// not reachable: the app asks for one of the two then.
///
/// Built for 26.4's peer check, and tried first on every iOS the app runs on.
/// Whether it opens below 26.4 isn't known; where it doesn't, the backup is
/// asked for, as the VPN was before.
///
/// ## What it needs
///
/// This only gets a request to lockdownd. Starting anything there takes a
/// session, and a session takes a classic lockdown pair record, which a computer
/// makes. An iPhone that paired with itself (iOS 27) has only an RPPairing
/// record: lockdownd has no use for it, and the listener that does, on port
/// 49152, resets every connection from one of the iPhone's own addresses. Both
/// measured on an iPhone 16 on iOS 27.3.1; see NOTES.md, "A VPN-free route to
/// lockdownd".
///
/// ## Provenance
///
/// The *technique* — which socket options reach lockdownd without a VPN — was
/// published as a research note and diagnostic PoC in zhosix/ldprobe. The
/// mechanism (a sequence of public BSD-socket calls and their documented
/// behaviour) is a fact, not an expression: this is an independent
/// reimplementation written against the Darwin headers, and **no code from
/// ldprobe is copied or vendored** (ldprobe is AGPL-3.0; SideInstaller is not).
/// ldprobe itself proves only the unauthenticated `QueryType`; the rest is
/// `DeviceConnection.connectDirectLockdown`.
enum DirectLockdownTransport {

    /// lockdownd's fixed TCP port.
    static let lockdownPort: UInt16 = DeviceConnection.lockdownPort

    /// Whether this route can be dialled here: there's an address to source
    /// from. Whether lockdownd takes the connection shows only then.
    static var isAvailable: Bool { !candidates().isEmpty }

    /// The addresses this iPhone was last dialled from in vain without a VPN;
    /// nil once it was reached that way.
    private static let failedFrom = OSAllocatedUnfairLock<[Candidate]?>(initialState: nil)

    /// `DeviceConnection.connect` says here whether a tunnel opened with no VPN.
    static func dialEnded(opened: Bool, from tried: [Candidate] = candidates()) {
        failedFrom.withLock { $0 = opened ? nil : tried }
    }

    /// True when none did the last time, from the addresses this iPhone still
    /// has. Another Wi-Fi, or the hotspot coming on, starts afresh. The pages
    /// offer the backup connection then, and `connect` goes over it first while
    /// it's on (`DeviceConnection.triesBackupFirst`).
    static func failedHere(_ now: [Candidate] = candidates()) -> Bool {
        failedFrom.withLock { $0 == now }
    }

    /// One of this iPhone's own on-link IPv4 interfaces that lockdownd's peer
    /// check will accept as a source.
    struct Candidate: Equatable {
        /// The interface name, e.g. `en0` or `bridge100`.
        let name: String
        /// Its IPv4 address, used as the mapped destination `::ffff:<ip>`.
        let ip: String
        /// Wi-Fi (`en*`) or the Personal Hotspot bridge, for the log and order.
        var role: String { name.hasPrefix("bridge") ? "hotspot" : "wifi" }
    }

    /// The interfaces worth trying, Wi-Fi first then the hotspot bridge.
    ///
    /// Only locally deliverable, non-point-to-point addresses qualify: Wi-Fi
    /// (`en*`, which also covers an iPhone that put its Wi-Fi address on `en2`)
    /// and the Hotspot bridge (`bridge*`). Loopback, link-local (`169.254.*`),
    /// cellular (`pdp*`, point-to-point), tunnels (`utun*`/`ipsec*`) and Apple's
    /// internal links (`awdl*`/`llw*`/`anpi*`/`ap*`) are left out: lockdownd
    /// either can't be reached from them or rejects them as a source.
    static func candidates(_ interfaces: [NetworkStatus.Interface] = NetworkStatus.interfaces()) -> [Candidate] {
        let usable = interfaces.filter { iface in
            guard isCandidateName(iface.name) else { return false }
            return !iface.ipv4.hasPrefix("127.") && !iface.ipv4.hasPrefix("169.254.")
        }
        let wifi = usable.filter { $0.name.hasPrefix("en") }
        let hotspot = usable.filter { $0.name.hasPrefix("bridge") }
        // `en0` ahead of any other Wi-Fi interface, then the hotspot bridge.
        let ordered = wifi.filter { $0.name == "en0" } + wifi.filter { $0.name != "en0" } + hotspot
        return ordered.map { Candidate(name: $0.name, ip: $0.ipv4) }
    }

    /// Whether `name` is an interface this transport may source from.
    static func isCandidateName(_ name: String) -> Bool {
        (name.hasPrefix("en") || name.hasPrefix("bridge"))
            && !name.hasPrefix("ap")   // `ap1` is the hotspot's AP side, not usable here.
    }

    /// Opens a connected socket to lockdownd sourced from `candidate`, or nil
    /// when it doesn't connect. The caller closes the returned descriptor
    /// (`SetupLimit`), also after `idevice_from_fd`, which works on a duplicate
    /// of its own. `refused` gets the errno of a connection that didn't open.
    static func openSocket(from candidate: Candidate,
                           port: UInt16 = lockdownPort,
                           timeoutMs: Int32 = 2500,
                           refused: (Int32) -> Void = { _ in }) -> Int32? {
        let fd = socket(AF_INET6, SOCK_STREAM, 0)
        guard fd >= 0 else { return nil }
        var ok = false
        defer { if !ok { close(fd) } }

        // Don't let a write to a closed peer raise SIGPIPE on this process.
        var noSigPipe: Int32 = 1
        setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &noSigPipe, socklen_t(MemoryLayout<Int32>.size))

        // Dual-stack, so the IPv4-mapped destination is carried as IPv4.
        var v6only: Int32 = 0
        guard setsockopt(fd, IPPROTO_IPV6, IPV6_V6ONLY, &v6only,
                         socklen_t(MemoryLayout<Int32>.size)) == 0 else { return nil }

        // Deliver over loopback, which is what gets past the sandbox's 62078 rule.
        var loIndex = if_nametoindex("lo0")
        guard loIndex != 0,
              setsockopt(fd, IPPROTO_IPV6, IPV6_BOUND_IF, &loIndex,
                         socklen_t(MemoryLayout<UInt32>.size)) == 0 else { return nil }

        var dest = sockaddr_in6()
        dest.sin6_len = UInt8(MemoryLayout<sockaddr_in6>.size)
        dest.sin6_family = sa_family_t(AF_INET6)
        dest.sin6_port = port.bigEndian
        let mapped = "::ffff:\(candidate.ip)"
        guard mapped.withCString({ inet_pton(AF_INET6, $0, &dest.sin6_addr) }) == 1 else { return nil }

        // Non-blocking connect with a bounded wait, so a black-holed address
        // can't stall the whole attempt.
        let fl = fcntl(fd, F_GETFL, 0)
        _ = fcntl(fd, F_SETFL, fl | O_NONBLOCK)

        let rc = withUnsafePointer(to: &dest) { p in
            p.withMemoryRebound(to: sockaddr.self, capacity: 1) {
                connect(fd, $0, socklen_t(MemoryLayout<sockaddr_in6>.size))
            }
        }
        if rc != 0 {
            let err = errno
            if err != EINPROGRESS && err != EWOULDBLOCK { refused(err); return nil }
            var pfd = pollfd(fd: fd, events: Int16(POLLOUT), revents: 0)
            if poll(&pfd, 1, timeoutMs) <= 0 { refused(ETIMEDOUT); return nil }
            var soErr: Int32 = 0
            var len = socklen_t(MemoryLayout<Int32>.size)
            guard getsockopt(fd, SOL_SOCKET, SO_ERROR, &soErr, &len) == 0, soErr == 0 else {
                refused(soErr)
                return nil
            }
        }

        // Back to blocking: idevice's FFI does blocking reads and writes.
        _ = fcntl(fd, F_SETFL, fl)
        ok = true
        return fd
    }

    /// Hangs up on a connection whose tunnel isn't up in time.
    ///
    /// Nothing in the handshakes gives up by itself: on a lockdownd that takes
    /// the connection and never answers, they'd hold the device queue, and with
    /// it everything that talks to this iPhone, for good, a VPN that's on
    /// included. The caller's descriptor shares the connection with idevice's
    /// duplicate, so shutting it down makes them fail instead.
    final class SetupLimit: @unchecked Sendable {
        private let lock = NSLock()
        /// Emptied once they're closed, so their numbers, reused by then, are
        /// left alone.
        private var fds: [Int32]
        private var isOver = false

        /// Takes over `fd`, which `end` closes.
        init(closing fd: Int32, after seconds: TimeInterval) {
            fds = [fd]
            DispatchQueue.global(qos: .userInitiated).asyncAfter(deadline: .now() + seconds) {
                self.lock.withLock {
                    self.isOver = true
                    for fd in self.fds { _ = shutdown(fd, SHUT_RDWR) }
                }
            }
        }

        /// Takes over another connection of the same setup, a service's, under
        /// the same limit.
        func add(_ fd: Int32) {
            lock.withLock {
                fds.append(fd)
                if isOver { _ = shutdown(fd, SHUT_RDWR) }
            }
        }

        /// The tunnel is up, or won't be.
        func end() {
            lock.withLock {
                for fd in fds { close(fd) }
                fds = []
            }
        }
    }

    /// `openSocket`, logging why when it doesn't connect.
    static func dial(_ candidate: Candidate, port: UInt16 = lockdownPort) -> Int32? {
        openSocket(from: candidate, port: port, refused: { error in
            Engine.shared.log("Direct lockdown: no connection to port \(port) over \(candidate.name) (\(candidate.role)): \(String(cString: strerror(error))) (errno \(error)).")
        })
    }
}
