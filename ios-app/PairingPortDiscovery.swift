import Foundation
import SideInstallerFFI

/// Pairing-port discovery, gathered in one place (F-3, 0.9.204 — Seal's
/// `RemotePairingPortDiscovery` shape): the Bonjour advert lookup, the
/// single-port probe and the port knock. The retry policy (L1/L2) stays in
/// `DeviceConnection.connectRemotePairing`; this type only finds ports.
/// No behaviour change: same timeouts, same order, same FFI calls.
enum PairingPortDiscovery {

    /// How long the Bonjour browse waits for this iPhone's advertisement.
    static let browseTimeout: TimeInterval = 3
    /// How long one found service gets to resolve.
    static let resolveTimeout: TimeInterval = 2

    /// What a look for this iPhone's `_remotepairing._tcp` advertisement found.
    struct Advert {
        /// The port this iPhone advertises, nil when none was seen.
        let port: UInt16?
        /// What was seen, for the log.
        let summary: String
    }

    /// Looks for the `_remotepairing._tcp` service this iPhone advertises: the
    /// listener `tunnel_create_rppairing` dials. Its port is whatever the
    /// listener got when it started. That's 49152 (`DeviceConnection.rsdPort`),
    /// the first port iOS hands out, as long as nothing took it first, which
    /// can't be counted on: on a Mac it's rapportd's. Other iPhones on the
    /// network advertise the same service, so only one resolving to an address
    /// this iPhone holds counts.
    ///
    /// Blocks for up to `timeout`. The browse runs on the main run loop, so
    /// never call this on the main thread.
    static func advertisedPort(timeout: TimeInterval = browseTimeout) -> Advert {
        precondition(!Thread.isMainThread, "the browse needs the main run loop")
        let finder = RemotePairingAdvertFinder(ownAddresses: NetworkStatus.ownAddresses())
        DispatchQueue.main.async { finder.start() }
        let advert = finder.wait(timeout: timeout)
        DispatchQueue.main.async { finder.stop() }
        return advert
    }

    /// What asking one port for the RPPairing handshake found.
    struct Probe {
        enum Result {
            /// It answered as the listener.
            case answered
            /// It refused the connection.
            case refused
            /// Something took the connection and didn't answer as the
            /// listener.
            case took
            /// Nothing took or refused the connection in time.
            case silent
            /// The connection failed some other way, or the probe didn't run.
            case failed
        }
        let result: Result
        /// What the port did, for the log after "Port N".
        let summary: String
    }

    /// Asks `deviceIP:port` for the RPPairing handshake, as the tunnel's dial
    /// does first, with 8 s to connect and 10 s to answer
    /// (`si_probe_pairing_port`, siboot 0.19.1's probe). Milliseconds when
    /// the listener is there.
    static func probe(deviceIP: String, port: UInt16) -> Probe {
        var summary: UnsafeMutablePointer<CChar>?
        let code = deviceIP.withCString { ip in
            si_probe_pairing_port(ip, port, &summary)
        }
        defer { si_string_free(summary) }
        let said = summary.map { String(cString: $0) } ?? "wasn't probed (result \(code))"
        let result: Probe.Result
        switch code {
        case 0: result = .answered
        case 1: result = .refused
        case 2: result = .took
        case 3: result = .silent
        // 4, or -1 for an address that isn't one, which the dial says.
        default: result = .failed
        }
        return Probe(result: result, summary: said)
    }

    /// What knocking on this iPhone's other ports found.
    struct Knock {
        /// The port that answered as the remote-pairing listener, nil when
        /// none did.
        let port: UInt16?
        /// What happened, for the log.
        let summary: String
    }

    /// Knocks on `deviceIP`'s dynamic ports (49152–65535), other than
    /// lockdownd's and `tried`, 32 at a time, until one answers the RPPairing
    /// handshake (`si_find_pairing_port`, siboot 0.19.1's search). Through
    /// LocalDevVPN a closed port refuses at once, so it blocks for seconds.
    static func knock(deviceIP: String, skipping tried: [UInt16]) -> Knock {
        var port: UInt16 = 0
        var summary: UnsafeMutablePointer<CChar>?
        let result = tried.withUnsafeBufferPointer { ports in
            deviceIP.withCString { ip in
                si_find_pairing_port(ip, ports.baseAddress, ports.count, &port, &summary)
            }
        }
        defer { si_string_free(summary) }
        let said = summary.map { String(cString: $0) } ?? "no answer (result \(result))"
        return Knock(port: result == 0 && port != 0 ? port : nil, summary: said)
    }
}

/// Browses `_remotepairing._tcp` and resolves each service found until one
/// resolves to an address this iPhone holds. Used from the main thread, except
/// `wait`.
private final class RemotePairingAdvertFinder: NSObject, NetServiceBrowserDelegate, NetServiceDelegate {

    private let ownAddresses: Set<String>
    private let browser = NetServiceBrowser()
    /// Held while they resolve, or they'd go away.
    private var services: [NetService] = []
    private var othersResolved = 0
    private let lock = NSLock()
    private var found: PairingPortDiscovery.Advert?
    private let done = DispatchSemaphore(value: 0)

    init(ownAddresses: Set<String>) {
        self.ownAddresses = ownAddresses
    }

    func start() {
        browser.delegate = self
        // Common modes, so a scroll doesn't hold the callbacks back.
        browser.remove(from: .main, forMode: .default)
        browser.schedule(in: .main, forMode: .common)
        browser.searchForServices(ofType: "_remotepairing._tcp.", inDomain: "local.")
    }

    /// Their delegates are unretained, so they're cleared before this goes.
    func stop() {
        browser.delegate = nil
        browser.stop()
        for service in services {
            service.delegate = nil
            service.stop()
        }
        services.removeAll()
    }

    func wait(timeout: TimeInterval) -> PairingPortDiscovery.Advert {
        _ = done.wait(timeout: .now() + timeout)
        lock.lock()
        defer { lock.unlock() }
        if let found { return found }
        let others = othersResolved == 0 ? "" : " (\(othersResolved) from other devices)"
        return PairingPortDiscovery.Advert(
            port: nil, summary: "none from this iPhone in \(Int(timeout)) s\(others)")
    }

    private func finish(_ advert: PairingPortDiscovery.Advert) {
        lock.lock()
        let first = found == nil
        if first { found = advert }
        lock.unlock()
        if first { done.signal() }
    }

    func netServiceBrowser(_ browser: NetServiceBrowser, didFind service: NetService, moreComing: Bool) {
        services.append(service)
        service.delegate = self
        service.remove(from: .main, forMode: .default)
        service.schedule(in: .main, forMode: .common)
        service.resolve(withTimeout: PairingPortDiscovery.resolveTimeout)
    }

    func netServiceBrowser(_ browser: NetServiceBrowser, didNotSearch errorDict: [String: NSNumber]) {
        // Without Local Network permission, or without the type in NSBonjourServices.
        let code = errorDict[NetService.errorCode]?.intValue ?? 0
        finish(PairingPortDiscovery.Advert(port: nil, summary: "the browse failed (error \(code))"))
    }

    func netServiceDidResolveAddress(_ sender: NetService) {
        let addresses: [String] = (sender.addresses ?? []).compactMap { data in
            data.withUnsafeBytes { raw in
                guard let base = raw.baseAddress, raw.count >= MemoryLayout<sockaddr>.size else { return nil }
                return NetworkStatus.numericHost(base.assumingMemoryBound(to: sockaddr.self),
                                                 length: socklen_t(raw.count))
            }
        }
        guard sender.port > 0, addresses.contains(where: ownAddresses.contains) else {
            if !addresses.isEmpty { lock.lock(); othersResolved += 1; lock.unlock() }
            return
        }
        // Not the service's name, which can be the iPhone's.
        finish(PairingPortDiscovery.Advert(port: UInt16(sender.port),
                                           summary: "port \(sender.port)"))
    }
}
