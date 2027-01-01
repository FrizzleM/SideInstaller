import SwiftUI

/// Tools › Apple TV: pair with an Apple TV on the same network, and install,
/// refresh and delete apps there. Pushed from Tools, or from My apps (relies on
/// their `NavigationStack`).
struct AppleTVView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @Environment(Engine.self) private var engine
    @ObservedObject var manager: AppleTVManager

    @State private var showSettings = false
    @State private var importsIPA = false
    @State private var customizing: CustomizeRequest?
    /// Shows how to pair while there's an Apple TV already.
    @State private var pairsAnother = false
    /// The Apple TV Forget asks about.
    @State private var forgetting: AppleTV?
    @State private var code = ""
    @FocusState private var codeFocused: Bool

    /// Scrolled to when something there wants the user.
    private static let top = "top"

    var body: some View {
        ScrollViewReader { scroller in
            ScrollView {
                VStack(spacing: 16) {
                    header.cascadeItem(0).id(Self.top)
                    if let prompt = manager.codePrompt {
                        codeCard(prompt).transition(.cardAppear)
                    } else if !manager.choice.isEmpty {
                        choiceCard.transition(.cardAppear)
                    } else if manager.isWorking {
                        workCard.transition(.cardAppear)
                    }
                    if manager.tvs.isEmpty {
                        // Its steps are done once there's a code.
                        if manager.codePrompt == nil { pairCard.cascadeItem(1) }
                    } else {
                        ForEach(Array(manager.tvs.enumerated()), id: \.element.id) { index, tv in
                            tvCard(tv).cascadeItem(1 + index)
                        }
                        installCard.cascadeItem(1 + manager.tvs.count)
                        if !pairsAnother {
                            pairAnotherButton.cascadeItem(2 + manager.tvs.count)
                        } else if manager.codePrompt == nil {
                            pairCard.transition(.cardAppear)
                        }
                    }
                }
                .padding(20)
                .pageColumn()
                .animation(.smooth(duration: 0.35), value: manager.tvs)
                .animation(.smooth(duration: 0.3), value: manager.job)
                .animation(.smooth(duration: 0.3), value: manager.codePrompt)
                .animation(.smooth(duration: 0.3), value: manager.choice)
                .animation(.smooth(duration: 0.3), value: manager.pick)
                .animation(.smooth(duration: 0.3), value: manager.refreshes)
                .animation(.smooth(duration: 0.3), value: pairsAnother)
            }
            .onChange(of: manager.codePrompt) { _, prompt in
                guard prompt != nil else { return }
                code = ""
                codeFocused = true
                withAnimation(.smooth(duration: 0.3)) { scroller.scrollTo(Self.top, anchor: .top) }
            }
            .onChange(of: manager.job) { _, job in
                guard job != nil else { return }
                withAnimation(.smooth(duration: 0.3)) { scroller.scrollTo(Self.top, anchor: .top) }
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .sheet(isPresented: $importsIPA) {
            FileImporterRepresentableView(allowedContentTypes: [.ipa]) { urls in
                guard let url = urls.first else { return }   // empty means cancelled
                manager.importIPA(from: url)
            }
            .ignoresSafeArea()
        }
        .sheet(item: $customizing, onDismiss: { manager.readPick() }) { CustomizeView(request: $0) }
        .alert(L("Forget %@?", forgetting?.name ?? ""),
               isPresented: Binding(get: { forgetting != nil }, set: { if !$0 { forgetting = nil } }),
               presenting: forgetting) { tv in
            Button(L("Forget"), role: .destructive) { manager.forget(tv.id) }
            Button(L("Cancel"), role: .cancel) { }
        } message: { tv in
            Text(tv.apps.isEmpty
                 ? L("To install apps there again, pair it again.")
                 : L("SideInstaller can't refresh its apps any more: each stops opening once its days run out."))
        }
        // An IPA picked on the Install tab, say, comes here.
        .onAppear { manager.readPick() }
        .onChange(of: manager.tvs.isEmpty) { _, isEmpty in if isEmpty { pairsAnother = false } }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "appletv", image: "AppleTVLogo", title: "Apple TV") {
            let count = manager.tvs.reduce(0) { $0 + $1.apps.count }, expiring = manager.expiringSoon
            if count > 0 {
                StatusDot(text: expiring > 0
                             ? (expiring == 1 ? L("%d app needs refreshing", expiring)
                                              : L("%d apps need refreshing", expiring))
                             : (count == 1 ? L("%d app", count) : L("%d apps", count)),
                          color: expiring > 0 ? Theme.warning : Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    // MARK: What's going on

    private var workCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    ProgressView().controlSize(.small)
                    Text(manager.status ?? L("Getting ready"))
                        .font(.subheadline.weight(.medium))
                        .fixedSize(horizontal: false, vertical: true)
                        .contentTransition(.opacity)
                    Spacer(minLength: 0)
                }
                // Only the install step reports progress.
                if engine.installProgress > 0, engine.installProgress < 1 {
                    ProgressView(value: engine.installProgress).tint(Theme.accent)
                }
                Button(role: .cancel) { manager.cancel() } label: {
                    Text(manager.isStopping ? L("Stopping after this step") : L("Cancel"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .disabled(manager.isStopping)
            }
        }
    }

    /// Where the code the Apple TV shows is typed.
    private func codeCard(_ prompt: AppleTVManager.CodePrompt) -> some View {
        let typed = code.trimmingCharacters(in: .whitespacesAndNewlines)
        return PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: prompt.name, systemImage: "appletv")
                Text(prompt.isAnother ? L("That wasn't the code. Type the new one the Apple TV shows.")
                                      : L("Type the code the Apple TV shows."))
                    .font(.subheadline)
                    .foregroundStyle(prompt.isAnother ? Theme.warning : .primary)
                    .fixedSize(horizontal: false, vertical: true)
                TextField(L("Code"), text: $code)
                    .font(.title2.monospacedDigit().weight(.medium))
                    .multilineTextAlignment(.center)
                    .keyboardType(.numbersAndPunctuation)
                    .textContentType(.oneTimeCode)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.go)
                    .focused($codeFocused)
                    .onSubmit { if !typed.isEmpty { manager.enter(typed) } }
                    .fieldBackground()
                Button { manager.enter(typed) } label: { Text(L("Pair")) }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(typed.isEmpty)
                Button(role: .cancel) { manager.cancel() } label: {
                    Text(L("Cancel")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
        }
    }

    private var choiceCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("Which Apple TV?"), systemImage: "appletv")
                ForEach(manager.choice) { device in
                    Button { manager.choose(device) } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(device.name).font(.subheadline.weight(.medium)).lineLimit(1)
                            Text(device.host).font(.caption.monospaced()).foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
                Button(role: .cancel) { manager.cancel() } label: {
                    Text(L("Cancel")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
        }
    }

    // MARK: Pairing

    private var pairCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                SectionTitle(title: manager.tvs.isEmpty ? L("Pair your Apple TV") : L("Pair another Apple TV"),
                             systemImage: "link")
                NumberedSteps(steps: [
                    L("Connect the Apple TV and this iPhone to the same network."),
                    L("On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page."),
                    L("Tap Pair here, then type the code the Apple TV shows."),
                ])
                Button { manager.pair() } label: {
                    Label(L("Pair"), systemImage: "link")
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(manager.isWorking)
                if manager.tvs.isEmpty {
                    note(L("Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one."))
                }
            }
        }
    }

    private var pairAnotherButton: some View {
        Button { pairsAnother = true } label: {
            Text(L("Pair another Apple TV"))
                .font(.footnote.weight(.medium))
                .foregroundStyle(Theme.accent)
                .padding(.vertical, 4)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tap)
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: An Apple TV and its apps

    private func tvCard(_ tv: AppleTV) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    SectionTitle(title: tv.name, systemImage: "appletv")
                    Spacer(minLength: 8)
                    if !tv.osVersion.isEmpty {
                        Text(verbatim: "tvOS \(tv.osVersion)")
                            .font(.caption)
                            .foregroundStyle(Theme.muted)
                    }
                }
                if tv.apps.isEmpty {
                    note(L("SideInstaller hasn't put an app there yet."))
                }
                ForEach(tv.soonestFirst) { app in
                    NavigationLink {
                        AppleTVAppDetail(manager: manager, id: tv.id, app: app)
                    } label: {
                        appRow(app, job: manager.refreshes[tv.id]?.first { $0.bundleID == app.bundleID })
                    }
                    .buttonStyle(.plain, sound: .tick)
                }
                HStack(spacing: 8) {
                    if !tv.apps.isEmpty {
                        Button { manager.refresh(tv.id) } label: {
                            Text(tv.apps.count == 1 ? L("My apps|Refresh") : L("Refresh all")).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    }
                    Button { forgetting = tv } label: {
                        Text(L("Forget")).frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
                .disabled(manager.isWorking)
                if let summary = manager.refreshSummary, !manager.isWorking, manager.refreshes[tv.id]?.isEmpty == false {
                    Text(summary)
                        .font(.caption)
                        .foregroundStyle(Theme.muted)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                }
            }
        }
    }

    private func appRow(_ app: AppleTV.App, job: RefreshJob?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text(app.name)
                            .font(.subheadline.weight(.medium))
                            .lineLimit(1)
                        if let version = app.version, !version.isEmpty {
                            Text(version)
                                .font(.caption)
                                .foregroundStyle(Theme.muted)
                                .lineLimit(1)
                        }
                    }
                    AppleTVExpiry(until: app.expires)
                }
                Spacer(minLength: 8)
                switch job?.state {
                case .pending? where manager.isWorking:
                    Text(L("Waiting"))
                        .font(.caption2.weight(.medium))
                        .foregroundStyle(.secondary)
                case .working? where manager.isWorking:
                    ProgressView().controlSize(.small)
                case .done?:
                    Image(systemName: "checkmark.circle")
                        .foregroundStyle(Theme.positive)
                        .accessibilityLabel(L("Done"))
                case .failed?:
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Theme.negative)
                        .accessibilityLabel(L("Failed"))
                default:
                    Image(systemName: "chevron.forward")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
            }
            if let problem = job?.problem {
                Text(problem)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .contentShape(Rectangle())
    }

    // MARK: Installing

    private var installCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("Install an app"), systemImage: "square.and.arrow.down")
                Button { importsIPA = true } label: { importLabel }
                    .buttonStyle(.plain, sound: .tap)
                    .disabled(manager.isImporting || manager.isWorking)
                if let pick = manager.pick {
                    customizeButton(pick)
                    ForEach(manager.tvs) { tv in
                        Button { manager.install(on: tv.id) } label: {
                            Text(L("Install on %@", tv.name)).lineLimit(1)
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(manager.isWorking || manager.isImporting)
                    }
                }
                note(L("Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too."))
            }
        }
    }

    private var importLabel: some View {
        HStack(spacing: 8) {
            if manager.isImporting {
                ProgressView().controlSize(.small)
            } else {
                Image(systemName: manager.pick == nil ? "square.and.arrow.down" : "checkmark.circle")
                    .contentTransition(.symbolEffect(.replace))
                    .foregroundStyle(manager.pick == nil ? Color.secondary : Theme.accent)
            }
            Text(manager.isImporting ? L("Importing…")
                 : manager.pick.map { [$0.name, $0.version].compactMap { $0 }.joined(separator: " ") } ?? L("Import .ipa"))
                .lineLimit(1)
                .truncationMode(.middle)
                .foregroundStyle(.primary)
            Spacer()
            if manager.pick != nil, !manager.isImporting {
                Text(L("Replace"))
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(Theme.accent)
            }
        }
        .fieldBackground()
        .contentShape(Rectangle())
    }

    /// Opens Customize for the picked IPA: what's changed before it's signed.
    private func customizeButton(_ pick: AppleTVManager.Pick) -> some View {
        Button { customizing = CustomizeRequest(ipa: pick.url, store: .appleTV, purpose: .save) } label: {
            HStack(spacing: 8) {
                Image(systemName: "slider.horizontal.3")
                    .foregroundStyle(Theme.accent)
                Text(L("Customize"))
                    .foregroundStyle(.primary)
                Spacer()
                if pick.isCustomized {
                    Text(L("Changed"))
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(Theme.accent)
                }
                Image(systemName: "chevron.forward")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .fieldBackground()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tap)
        .disabled(manager.isWorking)
    }
}

// MARK: - Pieces

/// How long an app on an Apple TV has left.
struct AppleTVExpiry: View {
    let until: Date?

    var body: some View {
        let urgency = ExpiryUrgency.of(until: until)
        HStack(spacing: 6) {
            Image(systemName: urgency.symbol)
            Text(ExpiryUrgency.text(until: until))
        }
        .font(.caption.weight(.medium))
        .foregroundStyle(urgency.color)
    }
}

/// One app on an Apple TV: what's known of it, and what can be done with it.
private struct AppleTVAppDetail: View {
    @ObservedObject var manager: AppleTVManager
    let id: AppleTV.ID
    let app: AppleTV.App

    @EnvironmentObject private var loc: Localizer
    @Environment(\.dismiss) private var dismiss
    @State private var confirmsDelete = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                PanelCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(app.name)
                            .font(.title3.weight(.semibold))
                        AppleTVExpiry(until: app.expires)
                        if let tv = manager.tvs.first(where: { $0.id == id }) {
                            field(L("Installed on"), tv.name)
                        }
                        field(L("Bundle identifier"), app.bundleID)
                        if let version = app.version { field(L("Version"), version) }
                        field(L("Team ID"), app.team)
                    }
                }
                .cascadeItem(0)
                Button { act { manager.refresh(id, only: app.bundleID) } } label: {
                    Label(L("My apps|Refresh"), systemImage: "arrow.triangle.2.circlepath")
                }
                .buttonStyle(PrimaryButtonStyle())
                .cascadeItem(1)
                Button { act { manager.refresh(id, only: app.bundleID, again: true) } } label: {
                    Text(L("Sign again")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .cascadeItem(2)
                Button(role: .destructive) { confirmsDelete = true } label: {
                    Label(L("Delete app"), systemImage: "trash").frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .cascadeItem(3)
            }
            .disabled(manager.isWorking)
            .padding(20)
            .pageColumn()
        }
        .background(AppBackground())
        .navigationTitle(app.name)
        .navigationBarTitleDisplayMode(.inline)
        .alert(L("Delete %@?", app.name), isPresented: $confirmsDelete) {
            Button(L("Delete"), role: .destructive) { act { manager.delete(app, on: id) } }
            Button(L("Cancel"), role: .cancel) { }
        } message: {
            Text(L("The app and its data are deleted from the Apple TV."))
        }
    }

    /// Does it, back on the page that shows how it goes.
    private func act(_ action: () -> Void) {
        action()
        dismiss()
    }

    private func field(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
            Text(value)
                .font(.caption.monospaced())
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// My apps' card for the Apple TVs with apps on them: how long the first of
/// those to run out has left. Opens the Apple TV page.
struct AppleTVSummary: View {
    @ObservedObject var manager: AppleTVManager

    var body: some View {
        let tvs = manager.tvs.filter { !$0.apps.isEmpty }
        if !tvs.isEmpty {
            NavigationLink { AppleTVView(manager: manager) } label: {
                PanelCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            SectionTitle(title: L("On Apple TV"), systemImage: "appletv")
                            Spacer(minLength: 8)
                            Image(systemName: "chevron.forward")
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                        ForEach(tvs) { tv in
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(alignment: .firstTextBaseline, spacing: 6) {
                                    Text(tv.name)
                                        .font(.subheadline.weight(.medium))
                                        .lineLimit(1)
                                    Text(tv.apps.count == 1 ? L("%d app", 1) : L("%d apps", tv.apps.count))
                                        .font(.caption)
                                        .foregroundStyle(Theme.muted)
                                }
                                AppleTVExpiry(until: tv.soonestFirst.first?.expires)
                            }
                        }
                    }
                }
            }
            .buttonStyle(.plain, sound: .tick)
        }
    }
}
