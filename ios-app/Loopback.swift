import SideInstallerFFI
import SwiftUI
import UIKit

// MARK: - Loopback
//
// With a pairing file that holds a lockdown record, SideInstaller connects to
// this iPhone directly, on Wi-Fi or Personal Hotspot (`DirectLockdownTransport`).
// This is the backup connection then, for where that doesn't open, and the pages
// only bring it up when it didn't. An iPhone that paired itself (iOS 27) has no
// such record, and this is the only way to it, so there the pages ask for it
// first (`Engine.Reach`).
//
// The loopback VPN hands this iPhone's connections to Device IP (10.7.0.1)
// back to it with their addresses swapped, so the iPhone takes them as a
// computer's. LocalDevVPN did that, and it's gone from the App Store. WireGuard
// does it now, with Loopback.conf: SideStore.conf's tunnel, which SideInstaller
// answers at 127.0.0.1:51820 (`WireGuardServer`, rust-core/src/wireguard.rs).
// Only while SideInstaller runs, and WireGuard pauses while the iPhone is
// offline, Airplane Mode included: no Mobile Data Mode with it. LocalDevVPN
// still works where it's installed.
//
// Which one is on shows in the tunnel's own address: 10.7.0.10 in
// Loopback.conf and SideStore.conf.

enum Loopback {

    /// What carries the loopback.
    enum App: Equatable {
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

    /// Why something can't go on over the loopback: another app holds
    /// WireGuard's port, nothing comes back through WireGuard, or it isn't on.
    /// `opensDirectly` is whether the pairing file connects without it.
    static func notOnMessage(deviceIP: String, opensDirectly: Bool) -> String {
        guard current(deviceIP: deviceIP) == .wireGuard else {
            return ConnectionHelp.couldNotConnect(opensDirectly: opensDirectly)
        }
        if WireGuardServer.status().state == .taken { return wireGuardTakenMessage }
        return ErrorHelp.explained(L("WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again."))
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
            || Engine.shared.isRunning || KeepAlive.isHolding {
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

// MARK: - What the pages say

/// How SideInstaller gets to this iPhone, in the words every page uses. Where the
/// pairing file connects directly (`opensDirectly`): over Wi-Fi or Personal
/// Hotspot, and over the backup connection only when that didn't work. Where it
/// doesn't: over Wi-Fi with Loopback on.
enum ConnectionHelp {
    /// The state in a few words, for the status dot and Settings.
    static func status(_ reach: Engine.Reach, opensDirectly: Bool) -> String {
        switch reach {
        case .direct:        L("Ready")
        case .backup:        opensDirectly ? L("Backup connection on") : L("Ready")
        case .needsNetwork:  opensDirectly ? L("No Wi-Fi or hotspot") : L("Wi-Fi off")
        case .needsLoopback: L("Loopback is off")
        case .needsBackup:   L("Couldn't connect")
        }
    }

    /// Why Loopback is asked for before anything was tried.
    static var whyLoopback: String {
        L("iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.")
    }

    /// Why something can't start: there's nothing to connect over.
    static func noNetwork(hotspotHelps: Bool) -> String {
        ErrorHelp.explained(hotspotHelps
            ? L("SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.")
            : L("SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again."))
    }

    /// What to try before the backup connection.
    static var tryOtherNetwork: String {
        L("Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.")
    }

    /// Why something that was tried didn't get through, and what's left.
    static func couldNotConnect(opensDirectly: Bool) -> String {
        guard opensDirectly else {
            return ErrorHelp.explained(L("Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection."))
        }
        return ErrorHelp.explained(L("SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection."))
    }
}

/// What a page shows while it can't connect to this iPhone: the network to
/// join, Loopback where the pairing file needs it, or once the direct connection
/// didn't open here, the other network to try and the backup connection. Nothing
/// while `Engine.showsConnectionNote` is off.
struct ConnectionNote: View {
    @Environment(Engine.self) private var engine
    @State private var showBackup = false

    var body: some View {
        if engine.reach == .needsNetwork {
            note(L("Join Wi-Fi"), systemImage: "wifi", tint: Theme.warning,
                 text: engine.pairingOpensDirectly
                    ? L("SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.")
                    : L("SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.")) {
                StartLocalDevVPNButton()
            }
        } else if engine.reach == .needsLoopback, engine.asksForBackup {
            note(L("Turn on Loopback"), systemImage: "arrow.triangle.branch", tint: Theme.warning,
                 text: ConnectionHelp.whyLoopback) {
                Button { showBackup = true } label: {
                    Label(L("Set up Loopback"), systemImage: "arrow.triangle.branch")
                        .font(.footnote.weight(.medium))
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.small)
            }
            .sheet(isPresented: $showBackup) { LoopbackSetupSheet() }
        } else if engine.asksForBackup {
            note(L("Couldn't connect to this iPhone"), systemImage: "exclamationmark.triangle",
                 tint: Theme.negative, text: ConnectionHelp.tryOtherNetwork) {
                Button { showBackup = true } label: {
                    Label(L("Use the backup connection"), systemImage: "arrow.triangle.branch")
                        .font(.footnote.weight(.medium))
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.small)
            }
            .sheet(isPresented: $showBackup) { LoopbackSetupSheet() }
        }
    }

    private func note(_ title: String, systemImage: String, tint: Color, text: String,
                      @ViewBuilder action: () -> some View) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(tint)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                Text(text)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                action()
                    .padding(.top, 8)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// Connects LocalDevVPN, where it's still installed: the way on without Wi-Fi
/// or Personal Hotspot, through Mobile Data Mode. Not inside LiveContainer,
/// where nothing says whether it's there.
struct StartLocalDevVPNButton: View {
    @Environment(Engine.self) private var engine

    var body: some View {
        if engine.localDevVPNInstalled, !Engine.runsInLiveContainer {
            Button { Task { await engine.startLocalDevVPN() } } label: {
                Label(L("Start LocalDevVPN now"), systemImage: "bolt.horizontal.circle")
                    .font(.footnote.weight(.medium))
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.small)
        }
    }
}

// MARK: - Setting it up

/// How to turn on Loopback in WireGuard, from the App Store to switched on.
/// Drawn in the popup of a run that couldn't connect, the pages' sheet and
/// Settings › Backup connection.
struct LoopbackSetup: View {
    /// True right after the direct connection didn't open, which has the other
    /// network to try first.
    var afterFailure = false

    @Environment(Engine.self) private var engine
    @Environment(\.openURL) private var openURL
    /// Loopback.conf, once written for the share sheet.
    @State private var configURL: URL?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if !engine.pairingOpensDirectly {
                paragraph(ConnectionHelp.whyLoopback)
            } else if afterFailure {
                paragraph(ConnectionHelp.tryOtherNetwork)
                Text(L("Still not connecting? Use the backup connection:"))
                    .font(.subheadline.weight(.medium))
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                paragraph(L("You only need this when SideInstaller can't connect to this iPhone by itself."))
            }
            paragraph(engine.pairingOpensDirectly
                ? L("It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.")
                : L("Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic."),
                      secondary: true)

            NumberedSteps(steps: [
                L("Get WireGuard from the App Store."),
                L("Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration."),
                L("Turn on Loopback in WireGuard, then come back here."),
            ])
            // One under the other where a language's words don't fit side by side.
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) { buttons }
                VStack(alignment: .leading, spacing: 12) { buttons }
            }

            VStack(alignment: .leading, spacing: 6) {
                note(L("Loopback works only on Wi-Fi, and only while SideInstaller is open."))
                note(L("iOS runs one VPN at a time, so turning on Loopback turns off any other."))
                if engine.localDevVPNInstalled, !Engine.runsInLiveContainer {
                    note(L("Still have LocalDevVPN? Connecting it works too."))
                }
            }
        }
        // A form widens the space after a label's icon to line its rows up.
        .labelStyle(SnugLabelStyle())
        .task {
            if configURL == nil { configURL = try? Loopback.configFile() }
        }
    }

    /// WireGuard in the App Store, and Loopback.conf to share with it.
    @ViewBuilder
    private var buttons: some View {
        link(L("App Store"), to: Loopback.wireGuardStore)
        if let configURL {
            ShareLink(item: configURL) {
                Label(L("Share Loopback.conf"), systemImage: "square.and.arrow.up")
            }
            .buttonStyle(SecondaryButtonStyle())
            .controlSize(.small)
        }
    }

    private struct SnugLabelStyle: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                configuration.icon
                configuration.title
            }
        }
    }

    private func paragraph(_ text: String, secondary: Bool = false) -> some View {
        Text(text)
            .font(.subheadline)
            .foregroundStyle(secondary ? AnyShapeStyle(.secondary) : AnyShapeStyle(.primary))
            .fixedSize(horizontal: false, vertical: true)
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
    @Environment(Engine.self) private var engine
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LoopbackSetup()
                    .padding(20)
            }
            .navigationTitle(engine.pairingOpensDirectly ? L("Backup connection") : L("Turn on Loopback"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
    }
}
