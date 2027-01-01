import SwiftUI
import UIKit

/// The settings sheet: occasional configuration and the activity log, kept out
/// of the main flow.
struct SettingsView: View {
    @Environment(Engine.self) private var engine
    /// Observed for the language picker, and to redraw on language change.
    @EnvironmentObject private var loc: Localizer
    /// The saved Apple IDs the Account section manages.
    @EnvironmentObject private var accounts: AccountStore
    @Environment(\.dismiss) private var dismiss

    /// Owned here; a new instance just rescans the disk.
    @StateObject private var downloadsManager = DownloadsManager()
    /// The IPA the user swiped to delete, pending confirmation.
    @State private var pendingDelete: DownloadedIPA?
    /// The Apple ID the user swiped to remove, pending confirmation.
    @State private var pendingRemove: SavedAccount?
    /// The Apple ID whose team the user swiped to pick again, pending
    /// confirmation.
    @State private var pendingTeamReset: SavedAccount?
    /// Set while the add/edit sheet is up, and for which account.
    @State private var editorTarget: AccountEditorTarget?

    /// True once "Custom…" is picked, revealing the free-form URL field.
    @State private var anisetteIsCustom = false

    /// What the anisette Server menu shows as picked.
    private enum AnisetteChoice: Hashable {
        case auto
        case server(String)
        case custom
    }

    /// Set while a Developer Mode request runs.
    @State private var developerModeBusy = false
    /// How the last Developer Mode request went.
    @State private var developerModeNote: DeveloperModeNote?
    /// Set while the restart warning is up, before Developer Mode is turned on.
    @State private var confirmEnableDeveloperMode = false
    /// Set while the Report a problem sheet is up.
    @State private var showReport = false
    /// Buttons, switches and messages make sounds; see `SoundEffects`.
    @AppStorage(SoundEffects.enabledKey) private var soundEffects = true

    private struct DeveloperModeNote {
        let text: String
        let failed: Bool
    }

    var body: some View {
        NavigationStack {
            Form {
                accountSection
                SigningSection()
                languageSection
                ColorSections()
                soundsSection
                connectionSection
                developerModeSection
                downloadsSection
                anisetteSection
                advancedSection
                logSection
            }
            .sheet(item: $editorTarget) { AccountEditor(target: $0) }
            .sheet(isPresented: $showReport) { ReportProblemView() }
            // Attached to the Form, apart from the download alert below, so the
            // two alerts don't conflict.
            .alert(L("Remove this Apple ID?"),
                   isPresented: Binding(get: { pendingRemove != nil },
                                        set: { if !$0 { pendingRemove = nil } })) {
                Button(L("Remove"), role: .destructive) {
                    if let account = pendingRemove, !engine.savedAccountInUse { accounts.remove(account) }
                    pendingRemove = nil
                }
                Button(L("Cancel"), role: .cancel) { pendingRemove = nil }
            } message: {
                if let account = pendingRemove {
                    Text(L("“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.",
                           account.appleID))
                }
            }
            .navigationTitle(L("Settings"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
        .onAppear {
            anisetteIsCustom = !engine.anisetteServers.contains { $0.address == engine.anisetteURL }
            downloadsManager.refresh()
        }
        .alert(L("Delete this download?"),
               isPresented: Binding(get: { pendingDelete != nil },
                                    set: { if !$0 { pendingDelete = nil } })) {
            Button(L("Delete"), role: .destructive) {
                if let item = pendingDelete { downloadsManager.delete(item) }
                pendingDelete = nil
            }
            Button(L("Cancel"), role: .cancel) { pendingDelete = nil }
        } message: {
            if let item = pendingDelete {
                Text(item.isImported
                     ? L("“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.",
                         item.fileName, item.sizeText)
                     : L("“%@” (%@) will be removed. You can download it again any time from the Install tab.",
                         item.fileName, item.sizeText))
            }
        }
    }

    // MARK: Account

    /// Saved Apple IDs: tap to make one active, swipe to edit or remove one or
    /// pick its team again, or add a new one. None of it while an app is being
    /// signed with one of them.
    private var accountSection: some View {
        let inUse = engine.savedAccountInUse
        return Section {
            ForEach(accounts.accounts) { account in
                Button { accounts.activate(account) } label: { accountRow(account) }
                    // `.plain` keeps the row text from using the accent color.
                    .buttonStyle(.plain, sound: .tick)
                    .disabled(inUse)
                    // Nor does it dim a disabled row.
                    .opacity(inUse ? 0.5 : 1)
                    .swipeActions(edge: .trailing) {
                        if !inUse { accountActions(account) }
                    }
            }
            if accounts.accounts.isEmpty {
                Text(L("No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Button { editorTarget = .new } label: {
                Label(L("Add Apple ID"), systemImage: "plus.circle")
            }
            .disabled(inUse)
            .opacity(inUse ? 0.5 : 1)
            if let warning = accounts.keychainWarning {
                Label(warning, systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(Theme.warning)
            }
        } header: {
            Text(L("Account"))
        } footer: {
            if inUse { Text(AccountEditor.inUseNote) }
        }
        // On the section, apart from the Form's alerts, so they don't conflict.
        .alert(L("Pick the team again?"),
               isPresented: Binding(get: { pendingTeamReset != nil },
                                    set: { if !$0 { pendingTeamReset = nil } })) {
            Button(L("Pick Again")) {
                if let account = pendingTeamReset, !engine.savedAccountInUse {
                    accounts.forgetTeam(for: account.normalized)
                }
                pendingTeamReset = nil
            }
            Button(L("Cancel"), role: .cancel) { pendingTeamReset = nil }
        } message: {
            if let account = pendingTeamReset {
                Text(L("The next sign-in with “%@” asks which developer team signs.", account.appleID))
            }
        }
    }

    /// What swiping a saved Apple ID offers.
    @ViewBuilder
    private func accountActions(_ account: SavedAccount) -> some View {
        Button(role: .destructive) {
            pendingRemove = account
        } label: {
            Label(L("Remove"), systemImage: "trash")
        }
        // Set explicitly: the row's `.plain` style removes the destructive red.
        .tint(Theme.negative)
        Button {
            editorTarget = .existing(account)
        } label: {
            Label(L("Edit"), systemImage: "pencil")
        }
        .tint(Theme.accent)
        // Only once a team was picked, which an Apple ID on more than one is
        // asked for.
        if accounts.team(for: account.normalized) != nil {
            Button {
                pendingTeamReset = account
            } label: {
                Label(L("Team"), systemImage: "person.2")
            }
            .tint(Theme.warning)
        }
    }

    /// One saved Apple ID, ticked when it is the one in use, with the
    /// developer team it signs with when one was picked.
    private func accountRow(_ account: SavedAccount) -> some View {
        let isActive = accounts.isActive(account)
        return HStack(spacing: 12) {
            Image(systemName: "person.crop.circle")
                .font(.title3)
                .foregroundStyle(.secondary)
            VStack(alignment: .leading, spacing: 2) {
                Text(account.appleID)
                    .font(.subheadline.weight(isActive ? .medium : .regular))
                    .lineLimit(1)
                    .truncationMode(.middle)
                if isActive {
                    Text(L("In use"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                if let team = accounts.team(for: account.normalized) {
                    Text(team.label)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            Spacer(minLength: 8)
            if isActive {
                Image(systemName: "checkmark")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.accent)
            }
        }
        .foregroundStyle(.primary)
        .contentShape(Rectangle())
    }

    // MARK: Language

    /// App-wide language, applied immediately since every screen observes it.
    private var languageSection: some View {
        Section {
            Picker(L("App language"), selection: $loc.language) {
                ForEach(AppLanguage.allCases) { language in
                    Text(language.displayName).tag(language)
                }
            }
            .redrawsWithAppColor()
        } header: {
            Text(L("Language"))
        }
    }

    // MARK: Sounds

    private var soundsSection: some View {
        Section {
            Toggle(L("Sound effects"), isOn: $soundEffects)
        } header: {
            Text(L("Sounds"))
        }
    }

    // MARK: Connection

    /// Whether SideInstaller can connect to this iPhone, and the way to the
    /// backup connection's page, for when it can't.
    private var connectionSection: some View {
        Section {
            LabeledContent(L("This iPhone"), value: ConnectionHelp.status(engine.reach, opensDirectly: engine.pairingOpensDirectly))
            NavigationLink {
                BackupConnectionView()
            } label: {
                Label(L("Backup connection"), systemImage: "arrow.triangle.branch")
            }
            NavigationLink {
                ProxyView()
            } label: {
                LabeledContent {
                    Text(ProxySettings.shared.isOn ? L("On") : "")
                } label: {
                    Label(L("Proxy"), systemImage: "network")
                }
            }
        } header: {
            Text(L("Connection"))
        } footer: {
            Text(engine.pairingOpensDirectly
                 ? L("SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.")
                 : L("SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN."))
        }
    }

    // MARK: Developer Mode

    /// Asks this iPhone to show Developer Mode in Settings, or to turn it on.
    /// Both need a link that already works, so they can't help where the link
    /// itself needs Developer Mode (iOS 27).
    private var developerModeSection: some View {
        Section {
            Button {
                runDeveloperMode(.reveal)
            } label: {
                Label(L("Show Developer Mode in Settings"), systemImage: "eye")
            }
            .disabled(developerModeBusy || engine.isRunning)
            Button {
                confirmEnableDeveloperMode = true
            } label: {
                Label(L("Turn on Developer Mode"), systemImage: "hammer")
            }
            .disabled(developerModeBusy || engine.isRunning)
            if developerModeBusy {
                HStack(spacing: 8) {
                    ProgressView().controlSize(.small)
                    Text(L("Asking this iPhone…"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            } else if let note = developerModeNote {
                Label(note.text, systemImage: note.failed ? "exclamationmark.triangle"
                                                          : "checkmark.circle")
                    .font(.caption)
                    .foregroundStyle(note.failed ? AnyShapeStyle(Theme.negative) : AnyShapeStyle(.secondary))
            }
        } header: {
            Text(L("Developer Mode"))
        }
        // On the section, apart from the Form's alerts, so they don't conflict.
        .alert(L("Turn on Developer Mode?"), isPresented: $confirmEnableDeveloperMode) {
            Button(L("Turn On and Restart"), role: .destructive) { runDeveloperMode(.enable) }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode."))
        }
    }

    private func runDeveloperMode(_ request: DeviceConnection.DeveloperModeRequest) {
        guard !developerModeBusy else { return }
        developerModeBusy = true
        developerModeNote = nil
        Task {
            do {
                let text: String
                let outcome = try await MobileDataMode.shared.run(.developerMode) {
                    try await engine.requestDeveloperMode(request)
                }
                switch outcome {
                case .alreadyOn:
                    text = L("Developer Mode is already on.")
                case .revealed:
                    text = L("Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.")
                case .enabling:
                    text = L("Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.")
                }
                developerModeNote = DeveloperModeNote(text: text, failed: false)
                SoundEffects.play(.success)
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                developerModeNote = DeveloperModeNote(
                    text: (error as? LocalizedError)?.errorDescription ?? String(describing: error),
                    failed: true)
                SoundEffects.play(.error)
            }
            developerModeBusy = false
        }
    }

    // MARK: Downloaded IPAs

    /// The cached IPAs with their size and age, and swipe-to-delete.
    private var downloadsSection: some View {
        Section {
            if let error = downloadsManager.lastError {
                Label(error, systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(Theme.negative)
            }
            if downloadsManager.hasLoaded && downloadsManager.downloads.isEmpty {
                Text(L("No downloaded IPAs. Ones you install from the Install tab are cached here."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                ForEach(downloadsManager.downloads) { item in
                    downloadRow(item)
                }
                .onDelete { offsets in
                    if let idx = offsets.first {
                        pendingDelete = downloadsManager.downloads[idx]
                    }
                }
            }
        } header: {
            HStack {
                Text(L("Downloaded IPAs"))
                Spacer()
                if !downloadsManager.downloads.isEmpty {
                    Text(L("%@ used", downloadsManager.totalSizeText))
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    private func downloadRow(_ item: DownloadedIPA) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "shippingbox")
                .font(.title3)
                .foregroundStyle(Theme.muted)
            VStack(alignment: .leading, spacing: 2) {
                Text(item.displayName)
                    .font(.subheadline.weight(.medium))
                if let modified = item.modified {
                    let when = modified.formatted(
                        Date.FormatStyle(date: .abbreviated, time: .shortened)
                            .locale(Localizer.locale))
                    // An imported file's timestamp is when it arrived.
                    Text(item.isImported ? L("Added %@", when) : L("Downloaded %@", when))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Text(item.sizeText)
                .font(.caption.monospacedDigit())
                .foregroundStyle(Theme.muted)
        }
    }

    // MARK: Anisette server

    private var anisetteSection: some View {
        Section {
            Picker(L("Server"), selection: anisetteSelection) {
                Text(L("Auto")).tag(AnisetteChoice.auto)
                Divider()
                ForEach(engine.anisetteServers) { server in
                    Text(server.name).tag(AnisetteChoice.server(server.address))
                }
                Divider()
                Text(L("Custom…")).tag(AnisetteChoice.custom)
            }
            .redrawsWithAppColor()
            if engine.anisetteAuto {
                Text(L("Starts with %@", anisetteName))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)
            } else if anisetteIsCustom {
                TextField(L("Server URL"), text: Bindable(engine).anisetteURL)
                    .startsWithLanguage()
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.URL)
            } else {
                Text(engine.anisetteURL)
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            NavigationLink {
                AnisetteClientConfigView()
            } label: {
                LabeledContent(L("Client config"), value: engine.clientConfig.isEmpty ? "" : L("Set by hand"))
            }
        } header: {
            Text(L("Anisette Server"))
        } footer: {
            Text(engine.anisetteAuto
                 ? L("Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.")
                 : L("Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others."))
        }
    }

    /// The server Auto starts with, by its name on the list if it has one.
    private var anisetteName: String {
        engine.anisetteServers.first { $0.address == engine.anisetteURL }?.name ?? engine.anisetteURL
    }

    /// The menu's selection. Picking a server or "Custom…" turns Auto off;
    /// picking Auto keeps the server in use, as the one it starts with.
    private var anisetteSelection: Binding<AnisetteChoice> {
        Binding(
            get: {
                if engine.anisetteAuto { return .auto }
                return anisetteIsCustom ? .custom : .server(engine.anisetteURL)
            },
            set: { choice in
                switch choice {
                case .auto:
                    engine.anisetteAuto = true
                case .server(let address):
                    engine.anisetteAuto = false
                    anisetteIsCustom = false
                    engine.anisetteURL = address
                case .custom:
                    engine.anisetteAuto = false
                    anisetteIsCustom = true
                }
            }
        )
    }

    // MARK: Advanced

    @ViewBuilder
    private var advancedSection: some View {
        Section {
            Toggle(isOn: Bindable(engine).profileOnlyRefresh) {
                HStack(spacing: 8) {
                    Text(L("Refresh with profiles only"))
                    BetaBadge()
                }
            }
        } header: {
            Text(L("Advanced"))
        } footer: {
            Text(L("A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual."))
        }
        Section {
            Toggle(L("Refresh links run without asking"), isOn: Bindable(engine).refreshLinksRunUnasked)
        } footer: {
            Text(L("A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first."))
        }
    }

    // MARK: Activity log

    // The lines are read only in `LogConsole` and `LogHeader`, so a new one
    // redraws those two and not the rest of Settings.
    private var logSection: some View {
        Section {
            LogConsole()
            HStack {
                Button {
                    UIPasteboard.general.string = LogStore.shared.text
                } label: {
                    Label(L("Copy"), systemImage: "doc.on.doc")
                }
                Spacer()
                Button(role: .destructive) {
                    LogStore.shared.clear()
                } label: {
                    Label(L("Clear"), systemImage: "trash")
                }
            }
            .font(.subheadline)
            Button { showReport = true } label: {
                Label(L("Report a problem"), systemImage: "exclamationmark.bubble")
            }
            .font(.subheadline)
            Toggle(L("Verbose logging"), isOn: Bindable(engine).verboseLogging)
        } header: {
            LogHeader()
        } footer: {
            Text(L("Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log."))
        }
    }
}

/// The activity log's lines, following the newest.
private struct LogConsole: View {
    private var log: LogStore { .shared }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 2) {
                    ForEach(log.lines) { line in
                        Text("\(line.stamp)  \(line.text)")
                            .font(.system(.caption2, design: .monospaced))
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .id(line.id)
                    }
                }
                .padding(.vertical, 4)
            }
            .frame(height: 240)
            // Its lines are in English in every language.
            .alwaysLeftToRight()
            // The last line, not the count, which stops changing once the log is full.
            .onChange(of: log.lines.last?.id) { _, last in
                if let last { proxy.scrollTo(last, anchor: .bottom) }
            }
        }
    }
}

/// “Activity Log (n)”.
private struct LogHeader: View {
    /// Observed to redraw on language change.
    @EnvironmentObject private var loc: Localizer

    var body: some View {
        Text(L("Activity Log (%d)", LogStore.shared.lines.count))
    }
}

// MARK: - Backup connection

/// Settings › Backup connection: the loopback VPN, for when SideInstaller can't
/// connect to this iPhone by itself. How to set it up in WireGuard, LocalDevVPN's
/// controls where it's still installed (they use its `localdevvpn://enable` URL,
/// which connects and returns here), and the settings only it uses.
private struct BackupConnectionView: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// Set when “Start LocalDevVPN now” opened nothing: how a missing
    /// LocalDevVPN shows inside LiveContainer, where `canOpenURL` can't tell.
    /// Its controls go then.
    @State private var localDevVPNDidntOpen = false

    var body: some View {
        Form {
            Section {
                LabeledContent(L("Backup connection"), value: status)
            } footer: {
                if engine.wireGuardTaken {
                    Text(Loopback.wireGuardTakenMessage)
                }
            }
            Section {
                LoopbackSetup()
                    .padding(.vertical, 8)
            }
            if engine.localDevVPNInstalled || localDevVPNDidntOpen {
                localDevVPNSection
            }
            Section(L("On mobile data")) {
                ClashMiSetup()
                    .padding(.vertical, 8)
            }
            Section {
                Toggle(L("Pause to switch VPNs"), isOn: Bindable(engine).pausesForVPNSwitch)
            } footer: {
                Text(L("For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install."))
            }
            Section {
                Toggle(L("Check for loopback even without a VPN"), isOn: Bindable(engine).checkLANLoopback)
                    .disabled(engine.currentLAN == nil && !engine.checkLANLoopback)
            } footer: {
                Text(L("Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting."))
            }
            Section {
                HStack {
                    Text(L("Device IP"))
                    Spacer()
                    TextField("10.7.0.1", text: Bindable(engine).deviceIP)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .keyboardType(.numbersAndPunctuation)
                        .multilineTextAlignment(.trailing)
                        .foregroundStyle(.secondary)
                }
            } footer: {
                Text(L("Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses."))
            }
        }
        .navigationTitle(L("Backup connection"))
        .navigationBarTitleDisplayMode(.inline)
    }

    private var localDevVPNSection: some View {
        Section {
            if !localDevVPNDidntOpen {
                Toggle(L("Start LocalDevVPN when needed"), isOn: Bindable(engine).autoStartVPN)
                Button {
                    Task { localDevVPNDidntOpen = await !engine.startLocalDevVPN() }
                } label: {
                    Label(L("Start LocalDevVPN now"), systemImage: "bolt.horizontal.circle")
                }
            }
        } header: {
            Text(verbatim: Loopback.App.localDevVPN.name)
        } footer: {
            Text(localDevVPNDidntOpen
                 ? L("LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.")
                 : L("Started only when SideInstaller can't connect to this iPhone by itself."))
        }
    }

    /// Off, on, or on through the app that carries it.
    private var status: String {
        guard engine.backupConnected else { return L("Off") }
        guard let app = engine.loopbackApp else { return L("On") }
        return L("On · %@", app.name)
    }
}
