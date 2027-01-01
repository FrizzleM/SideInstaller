import SwiftUI

/// The JIT page: the apps a debugger can attach to, each opened with JIT on in
/// a tap, and the session while one runs. Pushed from Tools (relies on its
/// `NavigationStack`).
struct JITView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @Environment(Engine.self) private var engine
    @ObservedObject var manager: JITManager

    @State private var showSettings = false
    @State private var query = ""
    /// The app whose Home Screen icon is being asked about.
    @State private var iconApp: JITApp?
    @State private var importsScripts = false
    /// The script Remove asks about.
    @State private var removing: JITScript?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                if engine.showsConnectionNote {
                    PanelCard { ConnectionNote() }.cascadeItem(1)
                }
                sessionCard
                if let progress = manager.downloadProgress {
                    PanelCard { DiskImageDownloadRow(progress: progress) { manager.cancelDownload() } }
                        .transition(.cardAppear)
                }
                loadButton.cascadeItem(1)
                if isSearchable { searchField }
                // Errors show as a popup, which `RootView` lays over the app.
                appList
                guestList
                scriptsCard
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.scripts)
            .animation(.smooth(duration: 0.35), value: manager.apps)
            .animation(.smooth(duration: 0.35), value: manager.guests)
            .animation(.smooth(duration: 0.3), value: manager.isLoading)
            .animation(.smooth(duration: 0.35), value: manager.status)
            .animation(.smooth(duration: 0.3), value: manager.downloadProgress == nil)
            .animation(.smooth(duration: 0.3), value: engine.reach)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .sheet(isPresented: $importsScripts) {
            FileImporterRepresentableView(allowedContentTypes: [.javaScript, .text], allowsMultipleSelection: true) { files in
                importsScripts = false
                if !files.isEmpty { manager.addScripts(files) }
            }
            .ignoresSafeArea()
        }
        .fullScreenCover(item: Binding(get: { manager.homeScreenProfile },
                                       set: { if $0 == nil { manager.closeHomeScreenProfile() } })) { profile in
            SafariView(url: profile.share.url) { manager.closeHomeScreenProfile() }.ignoresSafeArea()
        }
        .alert(L("Add to the Home Screen"), isPresented: Binding(get: { iconApp != nil }, set: { if !$0 { iconApp = nil } }),
               presenting: iconApp) { app in
            Button(L("Open Safari")) { manager.makeHomeScreenIcon(for: app) }
            Button(L("Cancel"), role: .cancel) { }
        } message: { app in
            Text(L("An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.",
                   app.name))
        }
        .alert(L("Remove %@?", removing?.name ?? ""), isPresented: Binding(get: { removing != nil }, set: { if !$0 { removing = nil } }),
               presenting: removing) { script in
            Button(L("Remove"), role: .destructive) { manager.removeScript(script) }
            Button(L("Cancel"), role: .cancel) { }
        } message: { _ in
            Text(L("Apps that use it go back to Auto."))
        }
        .onAppear { manager.autoLoad() }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "bolt", image: "JITLogo", title: L("JIT")) {
            if let status = manager.status, status.phase == .attached {
                StatusDot(text: L("JIT on for %@", status.app.name), color: Theme.positive)
                    .transition(.opacity)
            } else if manager.hasLoaded {
                let count = manager.apps.count + (manager.guests?.count ?? 0)
                StatusDot(text: count == 1 ? L("%d app can use JIT", count) : L("%d apps can use JIT", count),
                          color: Theme.positive, idle: count == 0)
                    .transition(.opacity)
            }
        }
    }

    // MARK: Session

    /// The session while it runs: what it's doing, and the way to end it
    /// while the debugger stays attached.
    @ViewBuilder
    private var sessionCard: some View {
        if let status = manager.status {
            PanelCard {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        SectionTitle(title: status.app.name, systemImage: "bolt.fill")
                        Spacer(minLength: 8)
                        if status.phase != .attached {
                            ProgressView().controlSize(.small)
                        }
                    }
                    Text(phaseText(status))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .contentTransition(.opacity)
                    if status.preparedBytes > 0 {
                        Text(L("%@ of JIT memory prepared", Self.format(bytes: status.preparedBytes)))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(Theme.positive)
                            .contentTransition(.numericText())
                    }
                    if status.phase == .attached {
                        Button(role: .destructive) { manager.quit() } label: {
                            Text(L("Quit %@", status.app.name)).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    }
                }
            }
            .transition(.cardAppear)
        }
    }

    private func phaseText(_ status: JITManager.Status) -> String {
        switch status.phase {
        case .connecting: L("Connecting to this iPhone's debugger")
        case .launching: L("Opening %@", status.app.name)
        case .attaching: L("Attaching the debugger")
        case .attached, .ended:
            L("JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.",
              status.app.name)
        }
    }

    // MARK: Primary action

    private var loadButton: some View {
        Button {
            manager.load()
        } label: {
            HStack(spacing: 8) {
                if manager.isLoading {
                    ProgressView()
                    // A missing pairing file is generated first.
                    Text(manager.isPairing ? L("Pairing…") : L("Reading the device"))
                } else {
                    Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "list.bullet.rectangle")
                        .contentTransition(.symbolEffect(.replace))
                    Text(manager.hasLoaded ? L("Refresh") : L("Load apps"))
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isLoading)
    }

    // MARK: App list

    /// From this many apps on, the list can be searched.
    private static let searchableCount = 8

    private var searchField: some View {
        TextField(L("Search by name or bundle ID"), text: $query)
            .startsWithLanguage()
            .textFieldStyle(.plain)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.search)
            .fieldBackground()
    }

    private var isSearchable: Bool {
        manager.apps.count + (manager.guests?.count ?? 0) >= Self.searchableCount
    }

    /// The apps the search leaves, all of them without one.
    private func shown(_ apps: [JITApp]) -> [JITApp] {
        isSearchable ? apps.filter { $0.matches(query) } : apps
    }

    @ViewBuilder
    private var appList: some View {
        if manager.hasLoaded && manager.apps.isEmpty && !manager.isLoading {
            emptyState.transition(.cardAppear)
        } else if !manager.apps.isEmpty {
            VStack(spacing: 12) {
                // Enumerated so rows redraw on a language change.
                ForEach(Array(shown(manager.apps).enumerated()), id: \.element.id) { index, app in
                    appRow(app).cascadeItem(2 + index)
                }
                if shown(manager.apps).isEmpty, shown(manager.guests ?? []).isEmpty {
                    Text(L("Nothing found for “%@”.", query.trimmingCharacters(in: .whitespaces)))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.top, 8)
                }
            }
        }
    }

    /// The apps inside LiveContainer, each opened in it with JIT in the same
    /// tap. Not there without a LiveContainer to open them with.
    @ViewBuilder
    private var guestList: some View {
        if let guests = manager.guests, query.isEmpty || !shown(guests).isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    SectionTitle(title: L("In LiveContainer"), systemImage: "shippingbox")
                    Text(note(on: guests))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(Array(shown(guests).enumerated()), id: \.element.id) { _, app in
                    appRow(app)
                }
            }
            .padding(.top, 8)
            .transition(.cardAppear)
        }
    }

    private func note(on guests: [JITApp]) -> String {
        if let error = manager.guestsError {
            return L("LiveContainer's apps couldn't be read: %@", error)
        }
        return guests.isEmpty
            ? L("No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.")
            : L("Each opens straight in LiveContainer, with JIT on.")
    }

    private func appRow(_ app: JITApp) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .center, spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(app.name)
                            .font(.subheadline.weight(.medium))
                        Text(app.shownBundleID)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                    Spacer(minLength: 8)
                    enableButton(app)
                }
                HStack(spacing: 12) {
                    modeMenu(app)
                    Spacer(minLength: 8)
                    // Inside LiveContainer, iOS wouldn't open SideInstaller by
                    // the icon's link.
                    if !Engine.runsInLiveContainer { homeScreenButton(app) }
                }
            }
        }
    }

    /// Makes an icon that opens the app with JIT.
    private func homeScreenButton(_ app: JITApp) -> some View {
        Button { iconApp = app } label: {
            HStack(spacing: 4) {
                if manager.makingIconFor == app.id {
                    ProgressView().controlSize(.mini)
                } else {
                    Image(systemName: "plus.app")
                }
                Text(L("Home Screen icon"))
            }
            .font(.caption.weight(.medium))
            .foregroundStyle(Theme.accent)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
        }
        .buttonStyle(.plain, sound: .tap)
        .disabled(manager.makingIconFor != nil)
    }

    /// JIT scripts of the user's own, picked for an app from the menu under its
    /// name.
    private var scriptsCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    SectionTitle(title: L("Your own scripts"), systemImage: "scroll")
                    Text(L("JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(manager.scripts) { script in
                    HStack(spacing: 12) {
                        Text(script.name)
                            .font(.subheadline)
                            .lineLimit(1)
                            .truncationMode(.middle)
                        Spacer(minLength: 8)
                        Button(L("Remove"), role: .destructive) { removing = script }
                            .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .tap)
                            .controlSize(.small)
                    }
                }
                Button { importsScripts = true } label: {
                    Label(L("Import a script"), systemImage: "square.and.arrow.down").frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
        }
        .padding(.top, 8)
    }

    /// How JIT stays on for the app, and the menu to change it.
    private func modeMenu(_ app: JITApp) -> some View {
        let mode = manager.mode(for: app)
        let resolved = manager.jitProtocol(for: app)
        return Menu {
            Picker(selection: Binding(get: { manager.mode(for: app) },
                                      set: { manager.setMode($0, for: app) })) {
                ForEach(JITMode.builtIn + manager.scripts.map { .script($0.name) }) { choice in
                    Text(title(of: choice)).tag(choice)
                }
            } label: {
                EmptyView()
            }
        } label: {
            HStack(spacing: 4) {
                Image(systemName: resolved.staysAttached ? "link" : "bolt")
                Text(mode == .automatic ? L("Auto: %@", resolved.title) : resolved.title)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption2)
            }
            .font(.caption.weight(.medium))
            .foregroundStyle(Theme.accent)
        }
        .disabled(manager.isBusy)
    }

    private func title(of mode: JITMode) -> String {
        switch mode {
        case .automatic: L("Auto")
        case .detach: JITProtocol.detach.title
        case .universal: JITProtocol.universal.title
        case .legacy: JITProtocol.legacy(regions: 1).title
        case .geode: JITProtocol.geode.title
        case .script(let name): name
        }
    }

    private func enableButton(_ app: JITApp) -> some View {
        Button {
            manager.enable(app)
        } label: {
            HStack(spacing: 6) {
                if manager.startingID == app.id
                    || (manager.status?.app == app && manager.status?.phase != .attached) {
                    ProgressView().controlSize(.small)
                } else {
                    Image(systemName: "bolt.fill")
                }
                Text(L("Enable JIT"))
            }
        }
        .buttonStyle(SecondaryButtonStyle(tint: Theme.accent), sound: .tap)
        .controlSize(.small)
        .disabled(manager.isBusy)
    }

    private var emptyState: some View {
        PanelCard {
            VStack(spacing: 8) {
                Image(systemName: "bolt.slash")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.muted)
                Text(L("No apps can use JIT"))
                    .font(.headline)
                Text(L("No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
    }

    private static func format(bytes: UInt64) -> String {
        Int64(clamping: bytes).formatted(.byteCount(style: .memory).locale(Localizer.locale))
    }
}
