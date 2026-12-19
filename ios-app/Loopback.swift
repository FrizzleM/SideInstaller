import SideInstallerFFI
import SwiftUI
import UIKit

// MARK: - Loopback
//
// The loopback VPN hands this iPhone's connections to Device IP (10.7.0.1)
// back to it with their addresses swapped, so the iPhone takes them as a
// computer's: everything SideInstaller does with the iPhone runs over it.
// LocalDevVPN did that, and it's gone from the App Store. WireGuard does it
// now, with Loopback.conf: SideStore.conf's tunnel, which SideInstaller answers
// at 127.0.0.1:51820 (`WireGuardServer`, rust-core/src/wireguard.rs). Only
// while SideInstaller runs, and WireGuard pauses while the iPhone is offline,
// Airplane Mode included: no Mobile Data Mode with it. LocalDevVPN still works
// where it's installed.
//
// Which one is on shows in the tunnel's own address: 10.7.0.10 in
// Loopback.conf and SideStore.conf.

enum Loopback {

    /// What carries the loopback.
    enum App: String, Hashable {
        case wireGuard
        case localDevVPN

        /// The app's name, the same in every language.
        var name: String {
            switch self {
            case .wireGuard: "WireGuard"
            case .localDevVPN: "LocalDevVPN"
            }
        }
    }

    static let preferredAppKey = "multi.preferredLoopback"
    /// WireGuard is the upstream-supported default now that LocalDevVPN
    /// is no longer available for new installations.
    static var preferredApp: App {
        UserDefaults.standard.string(forKey: preferredAppKey)
            .flatMap(App.init(rawValue:)) ?? .wireGuard
    }

    /// The tunnel's own address in Loopback.conf and SideStore.conf.
    static let wireGuardAddress = "10.7.0.10"
    /// LocalDevVPN's own end of the tunnel, in the versions there were.
    static let localDevVPNAddresses: Set<String> = ["10.7.0.0", "10.7.1.1"]

    /// The app a tunnel address belongs to; nil for one this can't tell.
    static func app(source: String?) -> App? {
        guard let source else { return nil }
        if source == wireGuardAddress { return .wireGuard }
        if localDevVPNAddresses.contains(source) { return .localDevVPN }
        return nil
    }

    /// What carries the loopback to `deviceIP` now: told by the address of
    /// the tunnel the route goes through, or WireGuard when a packet came
    /// through it a moment ago. Nil when nothing does, or it can't tell.
    static func current(deviceIP: String) -> App? {
        if let app = app(source: NetworkStatus.tunnelSource(to: deviceIP)) { return app }
        if let seen = WireGuardServer.status().seen, seen < 15 { return .wireGuard }
        return nil
    }

    // MARK: Getting it

    static let wireGuardStore = URL(string: "https://apps.apple.com/app/id1441195209")!

    /// The tunnel's name in WireGuard.
    static let profileName = "Loopback"

    /// The file WireGuard imports; its name is the tunnel's.
    static let configName = "\(profileName).conf"

    /// Loopback.conf, written where the share sheet can hand it to WireGuard.
    static func configFile() throws -> URL {
        let folder = FileManager.default.temporaryDirectory
            .appendingPathComponent("Loopback", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let url = folder.appendingPathComponent(configName)
        try WireGuardServer.config.write(to: url, atomically: true, encoding: .utf8)
        return url
    }

    // MARK: Checking it

    /// Whether a connection to `deviceIP` comes back to this iPhone, as the
    /// loopback hands it back (`si_loopback_check`). Waits up to `wait`
    /// milliseconds, off the main thread.
    static func loopsBack(_ deviceIP: String, wait: Int32) async -> Bool {
        await withCheckedContinuation { continuation in
            DispatchQueue.global(qos: .userInitiated).async {
                continuation.resume(returning: si_loopback_check(deviceIP, wait) == 0)
            }
        }
    }

    /// Why something that needs the loopback can't go on: another app holds
    /// WireGuard's port, or it isn't on.
    static func notOnMessage(deviceIP: String) -> String {
        if WireGuardServer.status().state == .taken, current(deviceIP: deviceIP) == .wireGuard {
            return wireGuardTakenMessage
        }
        if RefreshRouting.noExternalVPNLaunch {
            return "Loopback is not connected. Connect the approved local VPN before refreshing. SideInstaller will not open another VPN app."
        }
        if preferredApp == .localDevVPN {
            return L("Loopback isn't on. Connect LocalDevVPN, then try again.")
        }
        return L("Loopback isn't on. Turn it on in WireGuard, then try again.")
    }

    static var wireGuardTakenMessage: String {
        L("WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.")
    }
}

// MARK: - WireGuard server

/// SideInstaller's WireGuard server at 127.0.0.1:51820 (rust-core's
/// `wireguard`): on while SideInstaller is in front or works in the background
/// (a run, the pairing, a location kept up), and off in the background
/// otherwise, so SideStore's em_proxy and siboot can have the port.
final class WireGuardServer {

    static let shared = WireGuardServer()

    enum State: Int32 {
        case stopped = 0
        case answering = 1
        /// Another app holds the port; the server tries again every 3 s.
        case taken = 2
    }

    struct Status {
        var state: State
        /// Seconds since a WireGuard packet last came in, if one has.
        var seen: TimeInterval?
    }

    static func status() -> Status {
        var seenMS: Int64 = -1
        let code = si_wireguard_status(&seenMS)
        return Status(state: State(rawValue: code) ?? .stopped,
                      seen: seenMS >= 0 ? TimeInterval(seenMS) / 1000 : nil)
    }

    /// Loopback.conf's text.
    static var config: String {
        guard let raw = si_wireguard_config() else { return "" }
        defer { si_string_free(raw) }
        return String(cString: raw)
    }

    private var observers: [NSObjectProtocol] = []

    private init() {}

    /// Runs the server from now on whenever SideInstaller is in use.
    @MainActor
    func begin() {
        guard observers.isEmpty else { return }
        let center = NotificationCenter.default
        observers.append(center.addObserver(forName: UIApplication.willEnterForegroundNotification,
                                            object: nil, queue: .main) { _ in
            WireGuardServer.shared.start()
        })
        observers.append(center.addObserver(forName: UIApplication.didEnterBackgroundNotification,
                                             object: nil, queue: .main) { _ in
            MainActor.assumeIsolated { WireGuardServer.shared.update() }
        })
        update()
    }

    /// Starts the server unless it's running. Returns at once.
    func start() {
        si_wireguard_start()
    }

    /// Starts the server and waits, half a second at most, until it answers or
    /// finds the port taken.
    func ready() async {
        start()
        for _ in 0..<10 where Self.status().state == .stopped {
            try? await Task.sleep(for: .milliseconds(50))
        }
    }

    /// `update`, from any thread.
    func keepUp() {
        if Thread.isMainThread {
            MainActor.assumeIsolated { update() }
        } else {
            DispatchQueue.main.async { MainActor.assumeIsolated { self.update() } }
        }
    }

    /// On while SideInstaller is in front or works in the background, off
    /// otherwise. Called as it goes to the background, and with each look at
    /// the network, which only runs while the app does.
    @MainActor
    func update() {
        if UIApplication.shared.applicationState != .background
            || Engine.shared.isRunning || SideloadedAppsManager.shared.isRefreshing
            || AutoRenewalManager.shared.isRunning || KeepAlive.isHolding {
            start()
            return
        }
        guard Self.status().state != .stopped else { return }
        // Up to a fifth of a second; iOS gives the app that long and more.
        let application = UIApplication.shared
        var task = UIBackgroundTaskIdentifier.invalid
        task = application.beginBackgroundTask(withName: "WireGuard port") {
            application.endBackgroundTask(task)
        }
        DispatchQueue.global(qos: .utility).async {
            si_wireguard_stop()
            DispatchQueue.main.async { application.endBackgroundTask(task) }
        }
    }
}

// MARK: - Setting it up

/// How to turn on Loopback in WireGuard, from the App Store to switched on.
/// Drawn in the Turn on Loopback popup, the install page's sheet and
/// Settings › Loopback.
struct LoopbackSetup: View {
    @Environment(\.openURL) private var openURL
    @AppStorage(Loopback.preferredAppKey) private var preferred = Loopback.App.wireGuard.rawValue
    @State private var configURL: URL?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if preferred == Loopback.App.localDevVPN.rawValue {
                Text(L("Connect LocalDevVPN using its existing, approved loopback configuration. It is no longer available for new App Store installations."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                NumberedSteps(steps: [
                    L("Open LocalDevVPN if it is already installed."),
                    L("Connect its loopback tunnel, then return to SideInstaller."),
                    L("Use the Device IP from LocalDevVPN in Settings › Advanced if you changed it.")
                ])
                note(L("Automatic refresh uses the connected tunnel and never opens another VPN app."))
            } else {
                Text(L("SideInstaller includes the WireGuard loopback server. WireGuard supplies the iOS VPN connection using its approved profile."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                NumberedSteps(steps: [
                    L("Get WireGuard from the App Store."),
                    L("Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration."),
                    L("Turn on Loopback in WireGuard, then come back here."),
                ])
                HStack(spacing: 8) {
                    link(L("App Store"), to: Loopback.wireGuardStore)
                    if let configURL {
                        ShareLink(item: configURL) {
                            Label(L("Share Loopback.conf"), systemImage: "square.and.arrow.up")
                        }
                        .buttonStyle(SecondaryButtonStyle())
                        .controlSize(.small)
                    }
                }
                VStack(alignment: .leading, spacing: 6) {
                    note(L("WireGuard works only while SideInstaller is open, and stops in Airplane Mode, so Mobile Data Mode can't use it."))
                    note(L("Automatic refresh uses the connected tunnel and never opens another VPN app."))
                }
            }
        }
        .task {
            if configURL == nil { configURL = try? Loopback.configFile() }
        }
    }

    private func link(_ title: String, to url: URL) -> some View {
        Button { openURL(url) } label: {
            Label(title, systemImage: "arrow.up.right")
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .controlSize(.small)
    }

    private func note(_ text: String) -> some View {
        Label {
            Text(text)
                .fixedSize(horizontal: false, vertical: true)
        } icon: {
            Image(systemName: "info.circle")
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
    }
}

/// `LoopbackSetup` as a sheet of its own.
struct LoopbackSetupSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LoopbackSetup()
                    .padding(20)
            }
            .navigationTitle(L("Turn on Loopback"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
    }
}
