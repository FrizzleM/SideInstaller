import Network
import os
import SideInstallerFFI
import SwiftUI

// MARK: - Settings › Proxy
//
// For a network that blocks Apple or GitHub, after BariStore: an HTTP or SOCKS5
// proxy for everything SideInstaller asks of the internet. The app's own requests
// go through it by way of `Web.session`, and the Rust core's (signing in, the
// anisette servers, the disk image's signature) by way of `si_proxy_set`. What
// goes to this iPhone or another device doesn't.

/// What asks the internet: with Settings' proxy where one is on, and as
/// `URLSession.shared` does otherwise.
enum Web {
    private static let current = OSAllocatedUnfairLock(uncheckedState: (proxy: WebProxy?.none, session: URLSession.shared))

    static var session: URLSession { current.withLockUnchecked { $0.session } }

    /// For a session with a delegate of its own.
    static var configuration: URLSessionConfiguration { configuration(through: current.withLockUnchecked { $0.proxy }) }

    static func configuration(through proxy: WebProxy?) -> URLSessionConfiguration {
        let configuration = URLSessionConfiguration.default
        if let proxy { configuration.proxyConfigurations = [proxy.configuration] }
        return configuration
    }

    /// Has everything asked from now on go through `proxy`; nil for none.
    static func use(_ proxy: WebProxy?) {
        let session = proxy.map { URLSession(configuration: configuration(through: $0)) } ?? .shared
        current.withLockUnchecked { $0 = (proxy, session) }
        si_proxy_set(proxy?.json)
    }
}

/// A proxy, and who to be there.
struct WebProxy: Codable, Equatable {
    enum Kind: String, Codable, CaseIterable, Identifiable {
        case http, socks5

        var id: Self { self }
        var name: String { rawValue.uppercased() }
    }

    let kind: Kind
    /// A name or an address, without brackets.
    let host: String
    let port: UInt16
    var user: String?
    var password: String?

    /// The proxy typed in Settings. A whole address in the server's field
    /// (`socks5://me:password@proxy.example:1080`) does too. The password of the
    /// one `before` stays while the rest does and none is typed. Nil when it
    /// isn't one.
    init?(kind: Kind, server: String, user: String, password: String, before: WebProxy? = nil) {
        let server = server.trimmingCharacters(in: .whitespacesAndNewlines)
        let user = user.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let typed = URLComponents(string: server.contains("://") ? server : "\(kind.rawValue)://\(server)"),
              let scheme = typed.scheme?.lowercased(),
              let kind = Kind(rawValue: scheme == "socks5h" ? "socks5" : scheme),
              let host = typed.host?.trimmingCharacters(in: CharacterSet(charactersIn: "[]")), !host.isEmpty,
              let port = typed.port.flatMap(UInt16.init(exactly:)), port > 0,
              ["", "/"].contains(typed.path), typed.query == nil else { return nil }
        (self.kind, self.host, self.port) = (kind, host, port)
        if !user.isEmpty || !password.isEmpty {
            (self.user, self.password) = (user, password)
        } else if let user = typed.user {
            (self.user, self.password) = (user, typed.password ?? "")
        }
        if self.password == "", let before, (before.kind, before.host, before.port) == (kind, host, port), before.user == self.user {
            self.password = before.password
        }
        // SOCKS5 takes no more.
        guard [self.user, self.password].allSatisfy({ ($0 ?? "").utf8.count <= 255 }) else { return nil }
    }

    /// Where it is, as it's typed.
    var server: String { "\(host.contains(":") ? "[\(host)]" : host):\(port)" }

    /// As the Rust core takes it.
    var json: String? { (try? JSONEncoder().encode(self)).map { String(decoding: $0, as: UTF8.self) } }

    var configuration: ProxyConfiguration {
        let end = NWEndpoint.hostPort(host: .init(host), port: .init(integerLiteral: port))
        let configuration = kind == .http ? ProxyConfiguration(httpCONNECTProxy: end) : ProxyConfiguration(socksv5Proxy: end)
        if let user { configuration.applyCredential(username: user, password: password ?? "") }
        return configuration
    }

    /// Why nothing got through one.
    enum Failure: Int32, Error {
        case unreachable = 1, notOne, login, closed, late

        var message: String {
            switch self {
            case .unreachable: L("The proxy can't be reached. Check its address and port.")
            case .notOne:      L("That isn't a proxy of this kind.")
            case .login:       L("The proxy refused the user name or password.")
            case .closed:      L("The proxy answers, but the internet can't be reached through it.")
            case .late:        L("The proxy didn't answer in time.")
            }
        }
    }

    /// Whether GitHub and Apple answer through it; throws a `Failure` when
    /// neither does. Blocks for 16 s at most.
    func answers() throws -> (github: Bool, apple: Bool) {
        var github: Int32 = 0, apple: Int32 = 0
        var error: UnsafeMutablePointer<CChar>?
        defer { error.map { si_string_free($0) } }
        let rc = si_proxy_try(json, &github, &apple, &error)
        guard rc != 0 else { return (github != 0, apple != 0) }
        Engine.shared.log("⛔️ Proxy: \(error.map { String(cString: $0) } ?? "error \(rc)")")
        throw Failure(rawValue: rc) ?? .closed
    }
}

/// The proxy that's saved, and whether it's used.
@MainActor
@Observable
final class ProxySettings {

    static let shared = ProxySettings()

    private(set) var proxy: WebProxy?
    private(set) var isOn: Bool
    /// True while it's tried.
    private(set) var isBusy = false
    /// How that went.
    private(set) var note: (text: String, failed: Bool)?
    /// How often the way to the internet changed: a sign-in goes on the way it
    /// began, so `RootView` drops them.
    private(set) var changes = 0

    /// All of it is in the keychain: its address may have a password too.
    @ObservationIgnored private let secrets: KeychainPasswords
    @ObservationIgnored private let defaults: UserDefaults

    private static let account = "proxy"
    private static let onKey = "usesProxy"

    init(secrets: KeychainPasswords = .init(service: "com.frizzle.SideInstaller.proxy"), defaults: UserDefaults = .standard) {
        (self.secrets, self.defaults) = (secrets, defaults)
        let saved = secrets.read(Self.account).flatMap { try? JSONDecoder().decode(WebProxy.self, from: Data($0.utf8)) }
        proxy = saved
        isOn = saved != nil && defaults.bool(forKey: Self.onKey)
    }

    func apply() { Web.use(isOn ? proxy : nil) }

    /// Saves `proxy` and turns it on, once the internet was reached through it.
    func connect(_ proxy: WebProxy) {
        guard !isBusy else { return }
        isBusy = true
        note = nil
        Task {
            defer { isBusy = false }
            do {
                let there = try await Task.detached(priority: .userInitiated) { try proxy.answers() }.value
                if let status = secrets.write(proxy.json ?? "", for: Self.account) {
                    Engine.shared.log("⚠️ Proxy: the keychain refused to keep it (error \(status)), so it's gone once SideInstaller quits.")
                }
                self.proxy = proxy
                turn(on: true)
                note = (there.github && there.apple ? L("The proxy is connected.")
                    : L("The proxy is connected, but %@ doesn't answer through it.", there.github ? "Apple" : "GitHub"), false)
                Engine.shared.log("Proxy: connected (\(proxy.kind.name)). GitHub \(there.github ? "answers" : "doesn't answer"), Apple \(there.apple ? "answers" : "doesn't answer").")
                SoundEffects.play(.success)
            } catch {
                note = ((error as? WebProxy.Failure)?.message ?? error.localizedDescription, true)
                SoundEffects.play(.error)
            }
        }
    }

    /// Off at once; on once it connects.
    func use(_ on: Bool) {
        guard on else {
            note = nil
            Engine.shared.log("Proxy: off.")
            return turn(on: false)
        }
        if let proxy { connect(proxy) }
    }

    func remove() {
        use(false)
        proxy = nil
        secrets.delete(Self.account)
    }

    private func turn(on: Bool) {
        isOn = on
        defaults.set(on, forKey: Self.onKey)
        apply()
        changes += 1
    }
}

/// Settings › Proxy.
struct ProxyView: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @State private var kind = WebProxy.Kind.http
    @State private var server = ""
    @State private var user = ""
    @State private var password = ""
    /// What's typed isn't the address of one.
    @State private var isNoAddress = false

    private var settings: ProxySettings { .shared }
    private var hasUser: Bool { settings.proxy?.user?.isEmpty == false }
    /// An app is being signed over the way there is now.
    private var isLocked: Bool { settings.isBusy || engine.savedAccountInUse }

    var body: some View {
        Form {
            Section {
                if settings.proxy != nil {
                    Toggle(L("Use the proxy"), isOn: Binding(get: { settings.isOn }, set: { settings.use($0) }))
                        .disabled(isLocked)
                }
            } footer: {
                Text(L("For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't."))
            }
            Section {
                Picker(L("Kind"), selection: $kind) {
                    ForEach(WebProxy.Kind.allCases) { Text(verbatim: $0.name).tag($0) }
                }
                .redrawsWithAppColor()
                field(L("Address and port"), $server)
                    .keyboardType(.URL)
                field(L("User name, if it has one"), $user)
                SecureField(hasUser ? L("Password (unchanged)") : L("Password, if it has one"), text: $password)
                    .startsWithLanguage()
                    .textContentType(.none)
                Button { connect() } label: {
                    HStack(spacing: 8) {
                        Text(settings.isBusy ? L("Connecting…") : L("Connect"))
                        if settings.isBusy { ProgressView().controlSize(.small) }
                    }
                }
                .disabled(isLocked || server.trimmingCharacters(in: .whitespaces).isEmpty)
            } footer: {
                if isNoAddress {
                    Text(L("Type its address and port, such as proxy.example.com:8080."))
                        .foregroundStyle(Theme.negative)
                } else if let note = settings.note {
                    Label(note.text, systemImage: note.failed ? "exclamationmark.triangle" : "checkmark.circle")
                        .foregroundStyle(note.failed ? AnyShapeStyle(Theme.negative) : AnyShapeStyle(.secondary))
                }
            }
            if settings.proxy != nil {
                Section {
                    Button(L("Remove the proxy"), role: .destructive) {
                        settings.remove()
                        fill()
                    }
                    .disabled(isLocked)
                }
            }
        }
        .navigationTitle(L("Proxy"))
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: fill)
    }

    private func field(_ title: String, _ text: Binding<String>) -> some View {
        TextField(title, text: text)
            .startsWithLanguage()
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
    }

    /// Shows the one that's saved, but for its password.
    private func fill() {
        kind = settings.proxy?.kind ?? .http
        server = settings.proxy?.server ?? ""
        user = settings.proxy?.user ?? ""
        password = ""
    }

    private func connect() {
        guard let proxy = WebProxy(kind: kind, server: server, user: user, password: password, before: settings.proxy) else {
            isNoAddress = true
            return SoundEffects.play(.error)
        }
        isNoAddress = false
        settings.connect(proxy)
        // A whole address typed in the server's field fills the others in.
        (kind, server, user) = (proxy.kind, proxy.server, proxy.user ?? "")
        password = ""
    }
}
