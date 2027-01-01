import Foundation

/// One server from the community list, serving the device-attestation data
/// Apple's auth endpoints require.
struct AnisetteServer: Identifiable, Hashable, Decodable {
    let name: String
    let address: String

    /// Identified by address.
    var id: String { address }
}

extension AnisetteServer {
    /// The public list SideStore and iLoader read from.
    private static let listURL = URL(string: "https://servers.sidestore.io/servers.json")!

    private struct ServerList: Decodable {
        let servers: [AnisetteServer]
    }

    /// The default server for a first sign-in, and the fallback when a saved
    /// one can't be honoured: iLoader's, since 2.7.0.
    ///
    /// Since 2026-10-21 Apple refuses the sign-in token for anisette from its
    /// Android library (-80046), so the servers on its macOS library are the
    /// ones left. Until 2.1.0 the default was "SideStore (New)"
    /// (new.ani.sidestore.io), one of them, and from 2.1.1 to 2.6.0 lillq's
    /// pool (`ADILibrary.pool`), which has gone offline "indefinitely" (its own
    /// page, 2026-12-24). iLoader's is what isideload itself defaults to, and
    /// it provisioned and answered every time when measured that day.
    static let fallback = AnisetteServer(name: "iLoader (Mac ADI)", address: "https://ani.iloader.app")

    /// lillq's pool, on the list for when it comes back.
    static let lillq = AnisetteServer(name: "lillq", address: "https://anisette.lillq.me")

    /// The default until 1.5.2, on Apple's Android ADI library then
    /// (`sideStoreADIOrder`). It wasn't saved while it stayed the default, so
    /// it's what anyone who signed in with an unsaved pick signed in through
    /// (see `Engine.savedAnisetteURL`).
    static let legacyDefault = AnisetteServer(name: "SideStore", address: "https://ani.sidestore.io")

    /// Servers on Apple's macOS ADI library that aren't on the community list,
    /// added to it. iLoader's comes first, as the default (isideload's too,
    /// since 2026-10-22), and it added its second one in 2.4.4 (2026-12-03);
    /// it lists StikStore's next to jkcoxson's.
    static let extras: [AnisetteServer] = [
        fallback,
        AnisetteServer(name: "iLoader 2 (Mac ADI)", address: "https://ani2.iloader.app"),
        AnisetteServer(name: "StikStore (Mac ADI)", address: "https://ani3.stikstore.app"),
        AnisetteServer(name: "StikStore 2 (Mac ADI)", address: "https://ani2.stikstore.app"),
        lillq,
    ]

    /// Snapshot of the community list, shown on launch and used when the live
    /// list can't be fetched.
    static let bundledDefaults: [AnisetteServer] = [
        AnisetteServer(name: "SideStore",                 address: "https://ani.sidestore.io"),
        AnisetteServer(name: "SideStore (.app)",          address: "https://ani.sidestore.app"),
        AnisetteServer(name: "SideStore (.zip)",          address: "https://ani.sidestore.zip"),
        AnisetteServer(name: "SideStore (.xyz)",          address: "https://ani.846969.xyz"),
        AnisetteServer(name: "SideStore (New)",           address: "https://new.ani.sidestore.io"),
        AnisetteServer(name: "SideStore (Windows ADI)",   address: "https://win.ani.sidestore.io"),
        AnisetteServer(name: "jkcoxson",                  address: "https://mac-ani.jkcoxson.com"),
        // Listed as "jkcoxson (Windows ADI)"; on the macOS library now (`relabeled`).
        AnisetteServer(name: "jkcoxson (Mac ADI)",        address: "https://ani.jkcoxson.com"),
        AnisetteServer(name: "nythepegasus",              address: "https://ani.npeg.us"),
        AnisetteServer(name: "Macley",                    address: "http://5.249.163.88:6969"),
        AnisetteServer(name: "WE. Studio",                address: "https://anisette.wedotstud.io"),
        AnisetteServer(name: "SteX",                      address: "https://ani.xu30.top"),
        AnisetteServer(name: "owoellen",                  address: "https://ani.owoellen.rocks"),
        AnisetteServer(name: "iDH Server",                address: "https://ani.idevicehacked.com"),
        AnisetteServer(name: "neoarz",                    address: "https://ani.neoarz.com"),
        AnisetteServer(name: "pythonplayer123",           address: "https://ani3server.fly.dev"),
        AnisetteServer(name: "Jayden's Server",           address: "https://ani.jaydenha.uk"),
        AnisetteServer(name: "crystall1nedev's server",   address: "https://anisette.crystall1ne.dev"),
        AnisetteServer(name: "ethxn's omnisette server :3", address: "https://omni.ethxn.xyz"),
    ] + extras

    /// Fetch the live list, throwing so the caller can keep the bundled one.
    static func fetchList() async throws -> [AnisetteServer] {
        var req = URLRequest(url: listURL)
        req.setValue("SideInstaller", forHTTPHeaderField: "User-Agent")
        let (data, _) = try await Web.session.data(for: req)
        let servers = try JSONDecoder().decode(ServerList.self, from: data).servers.map(relabeled)
        return servers + extras.filter { extra in
            !servers.contains { normalized($0.address) == normalized(extra.address) }
        }
    }

    /// `server` named for the library it runs now: the community list still
    /// calls jkcoxson's moved server "jkcoxson (Windows ADI)".
    static func relabeled(_ server: AnisetteServer) -> AnisetteServer {
        guard library(of: server.address).isMacOS, server.name.contains("Windows ADI") else { return server }
        return AnisetteServer(name: server.name.replacingOccurrences(of: "Windows ADI", with: "Mac ADI"),
                              address: server.address)
    }

    // MARK: - ADI libraries

    /// The Apple ADI library a server makes its anisette data with. An
    /// anisette identity provisioned through one server works with every
    /// server on the same library, and the others refuse it (-45061), so
    /// isideload keeps one per library (`anisette_slots.json`).
    enum ADILibrary {
        /// macOS's, the one Xcode signs in with. Most of these servers name a
        /// Mac on macOS 10.12.6, which Apple calls too old for some accounts
        /// and sends others' codes by a text it then won't send, and
        /// jkcoxson's one spelled "macOS", which Apple's edge has answered
        /// with HTTP 503 since 2026-11-20. Sign-in reports the same current
        /// Mac through all of them instead: macOS 26.6, with its OS spelled
        /// "Mac OS X" as Apple's own frameworks spell it (isideload's
        /// `client_info_to_use`).
        case mac
        /// macOS's as well, on jkcoxson's servers (`newerMacADIHosts`), which
        /// name a Mac on macOS 27 since December 2026. They take each other's
        /// identities, but no longer the other macOS servers', which don't
        /// take theirs either (-45061 both ways, measured 2026-12-24).
        case newerMac
        /// Windows's, as iTunes and iCloud for Windows use it. These servers
        /// name a Windows PC, and sign-in reports it.
        case windows
        /// Android's, which most older community servers run. Since
        /// 2026-10-21 Apple takes the password and the code through them and
        /// then refuses the sign-in token (-80046), so sign-in only reuses a
        /// saved token through one and never logs in (isideload's
        /// `android_adi`); Auto leaves them out.
        case android
        /// lillq's pool (`poolHosts`), offline "indefinitely" since December
        /// 2026: servers of its own that pick the library
        /// by what Apple lets through (macOS's since 2026-11-20, Android's for
        /// most of that day), with identities that work nowhere else. The
        /// macOS servers answer them "adi_pb too large" and lillq answers
        /// theirs -45061 (2026-11-21), so moving between the two makes a new
        /// identity, and a token Apple refuses through it says nothing about
        /// them. It hands out the servers' Sierra Mac, so sign-in reports the
        /// same Mac as through them.
        case pool

        /// The device sign-in reports to Apple through a server on this
        /// library. Apple's HTTP 503 refusals have gone by it, whatever the
        /// server.
        var client: Client {
            switch self {
            case .mac, .newerMac, .pool: return .mac
            case .windows, .android: return .windows
            }
        }

        /// Whether it's Apple's macOS library, on servers anyone's app can use.
        var isMacOS: Bool { self == .mac || self == .newerMac }

        enum Client { case mac, windows }
    }

    /// Hosts of the servers known to run Apple's macOS ADI library, in the
    /// order Auto tries them (`candidates`). They take each other's identities
    /// (all but ani2.iloader.app, which was down, checked again 2026-12-24).
    static let macADIOrder = ["ani.iloader.app", "new.ani.sidestore.io", "ani3.stikstore.app",
                              "ani2.stikstore.app", "ani2.iloader.app"]
    /// jkcoxson's, in the same order (`ADILibrary.newerMac`). Until December
    /// 2026 they were on the list above.
    static let newerMacADIOrder = ["mac-ani.jkcoxson.com", "ani.jkcoxson.com"]
    /// SideStore's main servers, moved from Android's library to macOS's in
    /// December 2026 (`SideStore/anisette-servers` `9a820e1`, `kind: 2`). On
    /// 2027-01-01 each took an identity made through ani.iloader.app, as the
    /// same machine. All three are the machine behind new.ani.sidestore.io,
    /// which answered most requests "server busy" that day, so Auto tries them
    /// after jkcoxson's. ani.846969.xyz is that machine too, but its TLS
    /// handshake fails, so it isn't here.
    static let sideStoreADIOrder = ["ani.sidestore.io", "ani.sidestore.app", "ani.sidestore.zip"]
    static let macADIHosts = Set(macADIOrder + sideStoreADIOrder)
    static let newerMacADIHosts = Set(newerMacADIOrder)

    /// Hosts of the servers known to run Apple's Windows ADI library.
    static let windowsADIHosts: Set<String> = ["win.ani.sidestore.io"]

    /// Hosts of lillq's pool (`ADILibrary.pool`).
    static let poolHosts: Set<String> = ["anisette.lillq.me"]

    /// The library `address` runs: a known host's, else what the list's name
    /// for it says ("… (Windows ADI)", "… (Mac ADI)"), else Android's.
    static func library(of address: String, in servers: [AnisetteServer] = bundledDefaults) -> ADILibrary {
        let key = normalized(address)
        if let host = URL(string: key)?.host?.lowercased() {
            if poolHosts.contains(host) { return .pool }
            if macADIHosts.contains(host) { return .mac }
            if newerMacADIHosts.contains(host) { return .newerMac }
            if windowsADIHosts.contains(host) { return .windows }
        }
        let name = servers.first { normalized($0.address) == key }?.name.lowercased() ?? ""
        if name.contains("mac adi") { return .mac }
        if name.contains("windows") { return .windows }
        return .android
    }

    // MARK: - Order of servers to sign in through

    /// Addresses to sign in through with Auto on, de-duplicated and most likely
    /// to work first: `pick` (the last one that signed in) first with the rest
    /// of its library, then the macOS-ADI servers (`macADIOrder`, then any
    /// other in list order), jkcoxson's (`newerMacADIOrder`), SideStore's main
    /// ones (`sideStoreADIOrder`), lillq's pool (`poolHosts`), and the
    /// Windows-ADI ones. Within each of those groups, the servers in `failing`
    /// (`RecentFailures`) go last.
    ///
    /// The pick keeps its anisette identity, and with it the saved developer
    /// token and Apple's trust in that machine, and so do the servers on its
    /// library (SideStore's main ones wait behind jkcoxson's all the same: they
    /// are as busy as new.ani.sidestore.io, which has failed by then). lillq's
    /// identities work nowhere else, so a lillq pick is alone in its group. It
    /// was the default from 2.1.1 to 2.6.0, so it's the pick on many iPhones,
    /// and it's offline (2026-12-24): once it has failed, it waits for its
    /// place after the macOS servers like any other server, rather than
    /// starting every sign-in with an attempt that can't work.
    /// The Android-ADI servers are left out: since 2026-10-21 Apple
    /// takes the password and the code through them and then refuses the
    /// sign-in token (-80046). An Android pick is still tried first, on its
    /// own, for its saved token; isideload doesn't log in through it
    /// (`AppleRefusals` then skips the rest of its kind). The macOS servers are
    /// what iLoader, xtool and SideStore's users sign in through now, and
    /// SideInstaller reports a newer Mac through them; the Windows servers
    /// come after, since jkcoxson's and StikStore's moved to the macOS library
    /// and win.ani.sidestore.io, the one left, was down on 2026-10-23.
    ///
    /// A server that just failed by itself is most often down, and the others
    /// of its group are as likely as it was otherwise, so it waits behind them.
    /// It stays in its group: moving to another library makes a new identity,
    /// which costs a second factor.
    static func candidates(pick: String, servers: [AnisetteServer],
                           failing: Set<String> = []) -> [String] {
        var seen = Set<String>()
        var out: [String] = []
        func add(_ group: [String]) {
            var failed: [String] = []
            for address in group {
                let a = address.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !a.isEmpty, seen.insert(normalized(a)).inserted else { continue }
                if failing.contains(normalized(a)) { failed.append(a) } else { out.append(a) }
            }
            out += failed
        }
        let addresses = servers.map(\.address)
        func onLibrary(_ kind: ADILibrary, order: [String]) -> [String] {
            let all = addresses.filter { library(of: $0, in: servers) == kind }
            return order.compactMap { host in
                all.first { URL(string: normalized($0))?.host?.lowercased() == host }
            } + all
        }
        let sideStore = sideStoreADIOrder.compactMap { host in
            addresses.first { URL(string: normalized($0))?.host?.lowercased() == host }
        }
        let mac = onLibrary(.mac, order: macADIOrder).filter { !sideStore.contains($0) }
        let newerMac = onLibrary(.newerMac, order: newerMacADIOrder)
        let windows = addresses.filter { library(of: $0, in: servers) == .windows }
        let pool = addresses.filter { library(of: $0, in: servers) == .pool }
        switch library(of: pick, in: servers) {
        case .mac:            add([pick] + mac)
        case .newerMac:       add([pick] + newerMac)
        case .windows:        add([pick] + windows)
        case .android:        add([pick])
        case .pool:           if !failing.contains(normalized(pick)) { add([pick]) }
        }
        add(mac)
        add(newerMac)
        add(sideStore)
        add(pool)
        add(windows)
        return out
    }

    /// Servers that failed a sign-in by themselves lately, kept across launches
    /// so Auto tries them after the others of their group (`candidates`).
    /// A failure is forgotten when the server next signs in, or after `window`.
    enum RecentFailures {
        private static let key = "anisetteServerFailures"
        /// How long a failure keeps a server back. Servers that go down often
        /// come back within hours.
        static let window: TimeInterval = 12 * 60 * 60

        /// The normalized addresses of the servers still held back.
        static func addresses(now: Date = Date()) -> Set<String> {
            Set(stored().filter { now.timeIntervalSince1970 - $0.value < window }.keys)
        }

        /// Notes that a sign-in through `address` failed with `error`, if the
        /// error came from the server: Apple refusing, limiting or not being
        /// reached would have failed through any server.
        static func record(_ address: String, error: String, now: Date = Date()) {
            guard isServerFault(error) else { return }
            var failures = stored().filter { now.timeIntervalSince1970 - $0.value < window }
            failures[AnisetteServer.normalized(address)] = now.timeIntervalSince1970
            UserDefaults.standard.set(failures, forKey: key)
        }

        /// Forgets a failure of `address`, once it has signed in.
        static func clear(_ address: String) {
            var failures = stored()
            guard failures.removeValue(forKey: AnisetteServer.normalized(address)) != nil else { return }
            UserDefaults.standard.set(failures, forKey: key)
        }

        /// Whether a sign-in error is the anisette server's own: isideload names
        /// the server in every error about it ("Failed to get anisette headers",
        /// "The anisette server refused …", "Anisette provisioning timed out").
        static func isServerFault(_ error: String) -> Bool {
            error.lowercased().contains("anisette")
                && !Engine.isAppleServiceRefusal(error)
                && !Engine.isAppleOutdatedMacRefusal(error)
                && !Engine.isAppleTokenRefusal(error)
                && !Engine.isAppleRateLimit(error)
                && !Engine.isAppleUnreachable(error)
        }

        private static func stored() -> [String: Double] {
            UserDefaults.standard.dictionary(forKey: key) as? [String: Double] ?? [:]
        }
    }

    /// `addresses` on the same ADI library as the first of them, in order:
    /// the servers that can use the anisette identity the first one used.
    static func sameLibrary(asFirstOf addresses: [String], in servers: [AnisetteServer]) -> [String] {
        guard let first = addresses.first else { return [] }
        let kind = library(of: first, in: servers)
        return addresses.filter { library(of: $0, in: servers) == kind }
    }

    /// Apple refusing the device sign-in reported (`ADILibrary.client`) during
    /// one sign-in loop: its HTTP 503s, counted by device, the devices it
    /// called too old (`Engine.isAppleOutdatedMacRefusal`), the servers it
    /// refused every identity through (`Engine.isAppleEnvironmentMismatch`),
    /// also by device, and the libraries whose anisette it refused the sign-in
    /// token for (`Engine.isAppleTokenRefusal`).
    ///
    /// Apple refuses a reported device the same through every server, so once
    /// it has refused one twice with a 503 the servers left that report it are
    /// skipped. One 503 only moves on to the next server, since Apple has also
    /// sent a 503 that passed on retry. A device Apple called too old is
    /// skipped from the first time: the macOS-ADI servers all report the same
    /// Mac, and that answer is no blip. So is a library whose token Apple refused, which it does after the password and the code: its
    /// servers share the identity Apple turned down. The loop stops when every
    /// server left is ruled out.
    ///
    /// -29004 is a refusal of one anisette identity. Since December 2026 Apple
    /// refuses most made without a serial number, so isideload makes them with
    /// one, and it has offered twenty (the first two with, the rest without)
    /// before the error gets here. After a second server's twenty it's hardly
    /// luck any more: going on would only make dozens of identities on servers
    /// people run for free.
    ///
    /// With a client info set by hand, every server reports that one device.
    struct AppleRefusals {
        private let servers: [AnisetteServer]
        private let oneDevice: Bool
        private var byClient: [ADILibrary.Client: Int] = [:]
        private var mismatches: [ADILibrary.Client: Int] = [:]
        private var outdated: Set<ADILibrary.Client> = []
        private var tokenRefused: Set<ADILibrary> = []
        /// HTTP 503 refusals so far.
        private(set) var count = 0

        init(servers: [AnisetteServer], clientConfig: AnisetteClientConfig = .saved) {
            self.servers = servers
            oneDevice = !clientConfig[.clientInfo].isEmpty
        }

        /// Counts a 503 refusal of the attempt through `address`.
        mutating func record(_ address: String) {
            count += 1
            byClient[client(of: address), default: 0] += 1
        }

        /// Counts an attempt through `address` in which Apple refused every
        /// anisette identity (-29004).
        mutating func recordMismatch(_ address: String) {
            mismatches[client(of: address), default: 0] += 1
        }

        /// Notes that Apple called the device the attempt through `address`
        /// reported too old to sign in with.
        mutating func recordOutdated(_ address: String) {
            outdated.insert(client(of: address))
        }

        /// Notes that Apple refused the sign-in token for the anisette the
        /// attempt through `address` used, or that isideload didn't log in
        /// through it for that reason.
        mutating func recordTokenRefusal(_ address: String) {
            tokenRefused.insert(AnisetteServer.library(of: address, in: servers))
        }

        /// Whether a sign-in through `address` would report a device Apple
        /// has refused twice already, with a 503 or by turning down all its
        /// identities, or called too old, or use anisette whose token Apple
        /// refused.
        func rulesOut(_ address: String) -> Bool {
            let client = client(of: address)
            return outdated.contains(client) || byClient[client, default: 0] >= 2
                || mismatches[client, default: 0] >= 2
                || tokenRefused.contains(AnisetteServer.library(of: address, in: servers))
        }

        /// Whether no server in `remaining` is worth trying.
        func rulesOutAll(_ remaining: ArraySlice<String>) -> Bool {
            remaining.allSatisfy(rulesOut)
        }

        private func client(of address: String) -> ADILibrary.Client {
            oneDevice ? .mac : AnisetteServer.library(of: address, in: servers).client
        }

        /// Whether, after a 503 refusal, the sign-in should stop: at least two
        /// of them, and none of `remaining` worth trying.
        func endsSignIn(remaining: ArraySlice<String>) -> Bool {
            count >= 2 && remaining.allSatisfy(rulesOut)
        }
    }

    /// The failed attempts of one sign-in loop, for the error it ends with
    /// (`Engine.anisetteSignInFailure`).
    struct SignInFailures {
        /// Servers a sign-in was attempted through.
        private(set) var tried = 0
        /// Servers passed over because Apple had refused the device they
        /// report (`AppleRefusals`).
        private(set) var skipped = 0
        /// The error to show, and the server it came through: of the errors
        /// saying most about why sign-in failed (`weight`), the first, since
        /// servers are tried most likely to work first.
        private(set) var shown: (server: String, error: String)?
        private var shownWeight = -1

        /// Notes that the attempt through `address` failed with `error`.
        mutating func failed(_ address: String, error: String) {
            tried += 1
            let weight = Self.weight(of: error)
            if weight > shownWeight {
                shown = (address, error)
                shownWeight = weight
            }
        }

        /// Notes that a server was passed over.
        mutating func skip() { skipped += 1 }

        /// How much an attempt's error says about why sign-in failed:
        /// 2, Apple's answer about this account (anything not below);
        /// 1, Apple refusing the device sign-in reported (HTTP 503, or too
        /// old) or the anisette it used (the token, -80046, or the environment
        /// mismatch, -29004), which servers of another kind may get past;
        /// 0, no answer from Apple at all, since the anisette server failed or
        /// Apple couldn't be reached.
        static func weight(of error: String) -> Int {
            if RecentFailures.isServerFault(error) || Engine.isAppleUnreachable(error) { return 0 }
            if Engine.isAppleServiceRefusal(error) || Engine.isAppleOutdatedMacRefusal(error)
                || Engine.isAppleTokenRefusal(error)
                || Engine.isAppleEnvironmentMismatch(error) { return 1 }
            return 2
        }
    }

    private static func normalized(_ address: String) -> String {
        var a = address.trimmingCharacters(in: .whitespacesAndNewlines)
        while a.hasSuffix("/") { a.removeLast() }
        return a.lowercased()
    }
}
