import SwiftUI
import UIKit
import UniformTypeIdentifiers

/// The Install screen: an Apple ID, a build, and a step timeline while it runs.
struct ContentView: View {
    @Environment(Engine.self) private var engine
    @EnvironmentObject private var updateChecker: UpdateChecker
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @Environment(\.openURL) private var openURL
    @State private var showSettings = false
    /// The version log, opened from the update banner's "What's new".
    @State private var showReleaseNotes = false
    @State private var showImporter = false
    /// True while the pairing-file picker is up.
    @State private var showPairingImporter = false
    /// When false, the Advanced section under the Install button shows only its
    /// title.
    @State private var advancedExpanded = false
    /// Bumped when the Customize sheet closes, so Advanced reads its choices again.
    @State private var customizeRevision = 0
    /// When false, the timeline shows only the current step.
    @State private var stepsExpanded = false
    /// True while the Install button is held down. Its surface is drawn outside
    /// the button, so the press is passed out to it.
    @State private var installPressed = false
    /// Shows the "are you sure" alert before the progress card's X stops a run.
    @State private var confirmingCancel = false
    /// Text in the IPA download-link field.
    @State private var ipaLink = ""
    @FocusState private var linkFieldFocused: Bool

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header.cascadeItem(0)
                    if updateChecker.showBanner {
                        updateBanner.transition(.cardAppear)
                    }
                    appCard.cascadeItem(1)
                    // SideInstaller on a free Apple ID's seven days, with a
                    // paid certificate imported to sign it with for longer.
                    if !engine.isRunning, let expiry = SelfResign.freeSignatureExpiry,
                       let certificate = engine.selfResignCertificate {
                        selfResignCard(certificate, expiry: expiry).cascadeItem(1)
                    }
                    // Below iOS 27 a pairing file must be imported, so show the
                    // import card.
                    if showsPairingCard {
                        pairingFileCard.cascadeItem(2)
                    }
                    // Most-blocking requirement first: an unsupported iOS, then
                    // the missing tunnel, where the direct route doesn't do
                    // without one. No Wi-Fi card: without Wi-Fi, Mobile Data
                    // Mode (beta) offers Airplane Mode instead.
                    if !engine.isRunning {
                        if !engine.osSupported {
                            osRequirement.cascadeItem(cascade(2))
                        // What to join or turn on, once there's a need to.
                        } else if engine.showsConnectionNote {
                            PanelCard { ConnectionNote() }.cascadeItem(cascade(2))
                        }
                    }
                    // The Install button, which grows into the run's progress.
                    // Drawn over what follows, so the button below tucks in
                    // under it.
                    installSurface
                        .cascadeItem(cascade(3))
                        .zIndex(1)
                    // The progress outlives its run, so the button comes back
                    // under it. The cascade handles its entrance (including
                    // on a tab switch), so the transition only covers removal.
                    if showProgress && !engine.isRunning {
                        installButton
                            .cascadeItem(cascade(4))
                            .transition(.asymmetric(insertion: .identity, removal: .tuckUnder))
                    }
                    // The build's version, and from iOS 27 (which pairs itself)
                    // the optional pairing-file import, folded away. Like the
                    // button above, the cascade brings it back after a run.
                    if showsAdvanced {
                        advancedSection
                            .cascadeItem(cascade(5))
                            .transition(.asymmetric(insertion: .identity, removal: .quickFade))
                    }
                    // Guides, the pairing code, errors and success show as
                    // `InstallPopup`, which `RootView` lays over the app.
                    footer.cascadeItem(cascade(6))
                }
                .padding(20)
                .pageColumn()
                // One modifier per piece of state, so only its own card animates.
                .animation(.smooth(duration: 0.35), value: updateChecker.showBanner)
                .animation(.smooth(duration: 0.35), value: engine.reach)
                // The surface's change of shape, and what it pushes along.
                .animation(.smooth(duration: 0.45), value: showProgress)
                .animation(.smooth(duration: 0.4), value: engine.finished)
                .animation(.smooth(duration: 0.35), value: engine.deviceSummary)
                .animation(.smooth(duration: 0.3), value: engine.isRunning)
                .animation(.smooth(duration: 0.35), value: engine.importedPairingName)
                .animation(.smooth(duration: 0.35), value: advancedExpanded)
                .animation(.smooth(duration: 0.35), value: showsAdvanced)
            }
            .background(AppBackground())
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
            .sheet(isPresented: $showReleaseNotes) { ReleaseNotesView() }
            .sheet(isPresented: $showImporter) {
                FileImporterRepresentableView(allowedContentTypes: [.ipa]) { urls in
                    guard let url = urls.first else { return }   // empty means cancelled
                    Task { await engine.importCustomIPA(from: url) }
                }
                .ignoresSafeArea()
            }
            .sheet(item: Bindable(engine).customizeRequest, onDismiss: { customizeRevision += 1 }) { request in
                CustomizeView(request: request)
            }
            .sheet(isPresented: $showPairingImporter) {
                FileImporterRepresentableView(allowedContentTypes: UTType.pairingFileTypes) { urls in
                    guard let url = urls.first else { return }   // empty means cancelled
                    Task { await engine.importPairingFile(from: url) }
                }
                .ignoresSafeArea()
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }

    // MARK: Derived visibility

    private var showProgress: Bool {
        engine.isRunning || engine.overallProgress > 0 || engine.finished
    }

    /// True on an iPhone new enough to install but too old to pair itself.
    private var showsPairingCard: Bool {
        engine.osSupported && !engine.canSelfPair
    }

    /// True when Advanced has something to hold: a version to pick (not for a
    /// custom IPA), or the optional pairing file (iOS 27 and above). A run
    /// can't take a change to either, so it's away while one goes.
    private var showsAdvanced: Bool {
        !engine.isRunning && (engine.installSource != .custom || engine.canSelfPair)
    }

    /// Cascade index for items below the pairing-file card, shifted by one when
    /// that card is shown.
    private func cascade(_ position: Int) -> Int {
        showsPairingCard ? position + 1 : position
    }

    /// True once a step has failed; turns the progress card red.
    private var runFailed: Bool {
        engine.stepStates.values.contains(.failed)
    }

    /// The active, waiting or failed step; otherwise the last completed one.
    private var currentStep: Step {
        if let live = Step.allCases.first(where: {
            let state = engine.stepStates[$0]
            return state == .active || state == .waiting || state == .failed
        }) {
            return live
        }
        return Step.allCases.last { engine.stepStates[$0] == .done } ?? .network
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "arrow.down.app", image: "AppLogo", title: "SideInstaller") {
            statusDot
                .transition(.opacity)
                .id(statusDotID)
        }
    }

    /// A stable identity so the dot cross-fades when its meaning changes.
    private var statusDotID: String {
        engine.deviceSummary ?? "\(engine.reach)"
    }

    @ViewBuilder
    private var statusDot: some View {
        if let summary = engine.deviceSummary {
            StatusDot(text: summary, color: Theme.positive)
        } else {
            let text = ConnectionHelp.status(engine.reach, opensDirectly: engine.pairingOpensDirectly)
            switch engine.reach {
            case .direct, .backup:
                StatusDot(text: text, color: Theme.positive)
            case .needsNetwork:
                StatusDot(text: text, color: Theme.warning)
            case .needsLoopback:
                StatusDot(text: text, color: Theme.warning, idle: engine.startsVPNWhenNeeded)
            case .needsBackup:
                // Install starts LocalDevVPN when that's set, so then this
                // isn't a problem to flag.
                StatusDot(text: text, color: Theme.negative, idle: engine.startsVPNWhenNeeded)
            }
        }
    }

    // MARK: Footer

    /// A quiet brand credit at the foot of the screen.
    private var footer: some View {
        Text(L("an app by Frizzle"))
            .font(.caption)
            .foregroundStyle(Theme.muted)
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
    }

    // MARK: Update banner

    /// Notice shown when GitHub advertises a newer version than this build.
    private var updateBanner: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "arrow.up.circle")
                        .font(.title3)
                        .foregroundStyle(Theme.accent)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(L("Update available"))
                            .font(.subheadline.weight(.medium))
                        Text(L("SideInstaller %@ is available — you're on %@.",
                               updateChecker.latestVersion ?? "", updateChecker.currentVersion))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 4)
                    Button {
                        updateChecker.dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .frame(width: 28, height: 28)
                            .background(Circle().fill(Theme.control))
                            .contentShape(Circle())
                    }
                    .buttonStyle(.plain, sound: .dismiss)
                }
                HStack(spacing: 20) {
                    Menu {
                        updateOptions
                    } label: {
                        HStack(spacing: 4) {
                            Text(L("Get the latest version"))
                            Image(systemName: "chevron.down")
                        }
                    }
                    // The new version's notes, and the ones before it.
                    Button(L("What's new")) { showReleaseNotes = true }
                        .buttonStyle(.plain, sound: .tick)
                }
                .font(.footnote.weight(.medium))
                .foregroundStyle(Theme.accent)
            }
        }
    }

    /// The ways to get the new version: the website's signed build, the
    /// release signed and installed here with the Apple ID's certificate, or,
    /// with LiveContainer on this iPhone, the release installed inside it.
    @ViewBuilder
    private var updateOptions: some View {
        Button {
            if let url = URL(string: UpdateChecker.installPageURL) { openURL(url) }
        } label: {
            Label(L("From the website"), systemImage: "safari")
        }
        // A certificate picked under Settings › Signing signs it in place of
        // the Apple ID, as this copy's update or, from another team, beside it.
        Button {
            if let url = URL(string: UpdateChecker.releaseIPAURL) { engine.installLinkedIPA(url, customize: false) }
        } label: {
            Label(SigningIdentityStore.shared.selected == nil ? L("Sign it with your Apple ID")
                                                              : L("Sign it with your certificate"),
                  systemImage: "signature")
        }
        .disabled(engine.isRunning || engine.isImportingIPA)
        if engine.liveContainerInstalled {
            Button {
                if let url = URL(string: UpdateChecker.releaseIPAURL) { engine.installInLiveContainer(url) }
            } label: {
                Label(L("Install it in LiveContainer"), systemImage: "shippingbox")
            }
        }
    }

    // MARK: App picker

    private var appCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle(L("Install"), systemImage: "square.and.arrow.down")
                // Each app with its own icon, in the menu and in the field.
                Menu {
                    Picker(L("Install"), selection: Bindable(engine).installSource) {
                        ForEach(InstallSource.allCases) { src in
                            Label {
                                Text(src.displayName)
                            } icon: {
                                Image(uiImage: AppIconMenuImage.image(for: src))
                            }
                            .tag(src)
                        }
                    }
                } label: {
                    HStack(spacing: 12) {
                        AppIconTile(source: engine.installSource, side: 28)
                            .id(engine.installSource)
                            .transition(.opacity)
                        Text(engine.installSource.displayName)
                            .foregroundStyle(.primary)
                            .lineLimit(1)
                        Spacer()
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(.secondary)
                    }
                    // Kept to a plain field's height, the icon included.
                    .padding(.vertical, -4)
                    .padding(.leading, -6)
                    .fieldBackground()
                    .contentShape(Rectangle())
                }
                // A value, not a link: the menu's label keeps the text colour.
                .tint(.primary)

                // A custom IPA has no release, so the importer takes that slot;
                // a build with one channel has nothing to pick and no slot.
                if engine.installSource == .custom || engine.channels(for: engine.installSource).count > 1 {
                    ZStack {
                        if engine.installSource == .custom {
                            importControl.transition(.opacity)
                        } else {
                            Picker(L("Release"), selection: Bindable(engine).releaseChannel) {
                                ForEach(ReleaseChannel.allCases) { channel in
                                    Text(channel.displayName).tag(channel)
                                }
                            }
                            .pickerStyle(.segmented)
                            .transition(.opacity)
                        }
                    }
                    .transition(.opacity)
                }
                if let imported = SigningIdentityStore.shared.selected {
                    Label(L("Signs with your certificate “%@”", imported.info.displayName),
                          systemImage: "checkmark.seal")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }
            // On the whole card, so it also resizes smoothly when the slot goes.
            .animation(.smooth(duration: 0.28), value: engine.installSource)
            .animation(.smooth(duration: 0.28), value: engine.stableReleased)
        }
        .disabled(engine.isRunning)
        // Madeira offers Stable only once its first stable release is out.
        .task(id: engine.installSource) { await engine.checkStableRelease(for: engine.installSource) }
    }

    /// The two ways in for a custom build: pick a file, or paste a link.
    private var importControl: some View {
        VStack(spacing: 12) {
            filePickerButton
            if let build = engine.customIPABuild, !engine.isImportingIPA {
                recognizedNote(build)
            }
            if engine.customIPAName != nil, !engine.isImportingIPA, engine.liveContainerInstalled, !Engine.runsInLiveContainer {
                liveContainerButton
            }
            orDivider
            linkField
        }
        .animation(.smooth(duration: 0.25), value: engine.customIPABuild)
    }

    /// Says the imported IPA is one of SideInstaller's own builds, which the
    /// install sets up just like its download: a LiveContainer + SideStore
    /// brought from elsewhere gets its pairing file where SideStore reads it.
    private func recognizedNote(_ build: InstallSource) -> some View {
        Text(L("SideInstaller recognizes this as %@ and sets it up just like its own download.",
               build.displayName))
            .font(.footnote)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .transition(.opacity)
    }

    /// Installs the imported IPA inside LiveContainer in place of on this
    /// iPhone, and says how far that is.
    private var liveContainerButton: some View {
        let install = LiveContainerInstall.shared
        return VStack(alignment: .leading, spacing: 8) {
            if let status = install.status {
                HStack(spacing: 8) {
                    ProgressView().controlSize(.small)
                    Text(status)
                        .font(.footnote.weight(.medium))
                        .lineLimit(2)
                    Spacer(minLength: 8)
                    Button(L("Cancel")) { install.cancel() }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                        .controlSize(.small)
                }
                if install.progress > 0 { ProgressView(value: min(install.progress, 1)).tint(Theme.accent) }
            } else {
                Button {
                    if let ipa = IPALibrary.customImport()?.url { install.give(ipa) }
                } label: {
                    Label(L("Install it in LiveContainer"), systemImage: "shippingbox").frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .font(.subheadline.weight(.medium))
                .disabled(engine.isRunning)
                Text(install.result ?? L("It takes no App ID there, and isn't one of a free Apple ID's 3 apps."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .animation(.smooth(duration: 0.25), value: install.status)
    }

    /// "or" divider between the file picker and the link field.
    private var orDivider: some View {
        HStack(spacing: 12) {
            hairline
            Text(L("or"))
                .font(.caption)
                .foregroundStyle(Theme.muted)
            hairline
        }
        .padding(.vertical, 4)
    }

    private var hairline: some View {
        Rectangle()
            .fill(Theme.hairline)
            .frame(height: 1)
    }

    /// Import button showing the loaded file's name, or progress while importing.
    private var filePickerButton: some View {
        Button {
            linkFieldFocused = false
            showImporter = true
        } label: {
            HStack(spacing: 8) {
                if engine.isImportingIPA {
                    ProgressView().controlSize(.small)
                } else {
                    Image(systemName: engine.customIPAName == nil
                          ? "square.and.arrow.down" : "checkmark.circle")
                        .contentTransition(.symbolEffect(.replace))
                        .foregroundStyle(engine.customIPAName == nil ? Color.secondary : Theme.accent)
                }
                Text(importLabel)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .foregroundStyle(.primary)
                Spacer()
                if engine.customIPAName != nil, !engine.isImportingIPA {
                    Text(L("Replace"))
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(Theme.accent)
                }
            }
            .fieldBackground()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tap)
        .disabled(engine.isImportingIPA)
    }

    /// The button's caption: what an import is doing, or what is loaded.
    private var importLabel: String {
        guard engine.isImportingIPA else { return engine.customIPAName ?? L("Import .ipa") }
        // A file copy reports nothing; a link download does.
        switch engine.importProgress {
        case .fraction(let done)?: return L("Downloading… %d%%", Int(done * 100))
        case .bytes(let count)?:
            return L("Downloading… %@", Localizer.size(count))
        case nil:                  return L("Importing…")
        }
    }

    /// Text field for importing an IPA from a direct download link. Its button
    /// stops a link's download while one goes, wherever the link came from.
    private var linkField: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "link")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(.secondary)
                TextField(L("Paste a download link"), text: $ipaLink)
                    .startsWithLanguage()
                    .textFieldStyle(.plain)
                    .focused($linkFieldFocused)
                    .keyboardType(.URL)
                    .textContentType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.go)
                    .lineLimit(1)
                    .onSubmit(downloadFromLink)
                if !ipaLink.isEmpty, !isDownloadingLink {
                    Button { ipaLink = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.tertiary)
                    }
                    .buttonStyle(.plain, sound: .tick)
                }
                Button(action: isDownloadingLink ? engine.cancelLinkImport : downloadFromLink) {
                    Image(systemName: isDownloadingLink ? "stop.circle.fill" : "arrow.down.circle.fill")
                        .contentTransition(.symbolEffect(.replace))
                        .font(.title3)
                        .foregroundStyle(isDownloadingLink || linkIsUsable ? Theme.accent
                                                                          : Color.secondary.opacity(0.5))
                }
                .buttonStyle(.plain, sound: .tap)
                .disabled(!isDownloadingLink && !linkIsUsable)
                .accessibilityLabel(isDownloadingLink ? L("Cancel") : L("Import .ipa"))
            }
            .fieldBackground()
            // Progress bar for link downloads, when the server says how big the
            // file is (file copies report no progress).
            if engine.isImportingIPA, case .fraction(let done)? = engine.importProgress {
                ProgressView(value: done)
                    .tint(Theme.accent)
            }
        }
        .animation(.smooth(duration: 0.25), value: isDownloadingLink)
    }

    /// True while a link's download goes, which the field's button stops.
    private var isDownloadingLink: Bool { engine.importProgress != nil }

    /// True once the field holds something worth trying to download.
    private var linkIsUsable: Bool {
        !engine.isImportingIPA && Engine.downloadLink(ipaLink) != nil
    }

    private func downloadFromLink() {
        guard linkIsUsable else { return }
        linkFieldFocused = false
        let link = ipaLink
        Task { await engine.importCustomIPA(fromLink: link) }
    }

    // MARK: Primary action

    /// The Install button and the progress card it turns into, as one surface:
    /// starting a run reshapes the button instead of swapping it for a card.
    /// Only the two sets of content cross-fade; the surface itself changes
    /// size and corners, and the button's fill gives way to the card's fill.
    private var installSurface: some View {
        let shape = RoundedRectangle(cornerRadius: showProgress ? Theme.cardRadius : Theme.controlRadius,
                                     style: .continuous)
        return ZStack(alignment: .top) {
            if showProgress {
                progressContent
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .transition(.surfaceSwap)
            } else {
                Button(action: startInstall) {
                    installLabel
                        .font(.headline)
                        .foregroundStyle(Theme.onFill)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .contentShape(Rectangle())
                }
                .buttonStyle(PressReportingButtonStyle(isPressed: $installPressed), sound: .press)
                .transition(.surfaceSwap)
            }
        }
        .frame(maxWidth: .infinity)
        // Clips the incoming content to the surface while it's still growing.
        .clipShape(shape)
        // The button's fill, which gives way to the card's fill.
        .background(
            shape
                .fill(Theme.fill)
                .opacity(showProgress ? 0 : 1)
        )
        .cardSurface(in: shape, shown: showProgress)
        // The press `PrimaryButtonStyle` draws, kept apart from the reshaping.
        .animation(.smooth(duration: 0.15)) { surface in
            surface
                .scaleEffect(surfacePressed ? 0.98 : 1)
                .opacity(surfacePressed ? 0.85 : 1)
        }
        .alert(L("Cancel the install?"), isPresented: $confirmingCancel) {
            Button(L("Yes"), role: .destructive) { engine.cancelOneClick() }
            Button(L("No"), role: .cancel) { }
        }
        .onChange(of: engine.isRunning) { _, running in
            // A run that ended by itself leaves nothing to cancel.
            if !running { confirmingCancel = false }
        }
    }

    /// True while the surface is the button and is held down.
    private var surfacePressed: Bool {
        installPressed && !showProgress
    }

    /// Starts the run straight from the tap. The surface reshapes because the
    /// run is going, so nothing waits on the animation.
    private func startInstall() {
        installPressed = false
        engine.runOneClick(customize: true)
    }

    /// The button under a run's progress once it has ended.
    private var installButton: some View {
        Button(action: startInstall) { installLabel }
            .buttonStyle(PrimaryButtonStyle())
    }

    private var installLabel: some View {
        HStack(spacing: 8) {
            Image(systemName: engine.finished ? "arrow.clockwise" : "square.and.arrow.down")
                .contentTransition(.symbolEffect(.replace))
            Text(engine.finished ? L("Reinstall") : L("Install %@", installTargetName))
        }
    }

    /// The build the Install button names, with its version when one is picked.
    private var installTargetName: String {
        let name = engine.installSource.shortName
        return engine.selectedVersion.map { "\(name) \($0.title)" } ?? name
    }

    // MARK: iOS version requirement

    /// Shown when iOS is below the minimum supported version.
    private var osRequirement: some View {
        PanelCard {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "iphone.gen3.slash")
                    .font(.title3)
                    .foregroundStyle(Theme.negative)
                    .frame(width: 28)
                VStack(alignment: .leading, spacing: 4) {
                    Text(L("iOS %@ required", Engine.minimumTunnelOSText))
                        .font(.subheadline.weight(.medium))
                    Text(L("This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.",
                           engine.osVersionText, Engine.minimumTunnelOSText))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    // MARK: Pairing file

    /// SideStore's guide to creating a pairing file on a computer.
    private static let pairingDocsURL =
        "https://docs.sidestore.io/docs/advanced/alternative#pairing"

    /// Pairing-file import card, shown when this iPhone can't pair with itself
    /// (below iOS 27).
    private var pairingFileCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    sectionTitle(L("Pairing file"), systemImage: "lock.doc")
                    Spacer(minLength: 4)
                    if engine.importedPairingName != nil {
                        Image(systemName: "checkmark.circle")
                            .foregroundStyle(Theme.positive)
                    }
                }

                pairingImportButton
                if engine.canGetSideStorePairing {
                    orDivider
                    sideStorePairingButton
                }
                pairingDocsLink
            }
        }
        .disabled(engine.isRunning)
    }

    /// Asks SideStore for the pairing file it already has. SideStore opens and
    /// sends it back, and the import asks before replacing anything. Inside
    /// LiveContainer nothing opens: the built-in SideStore's file is read.
    private var sideStorePairingButton: some View {
        let insideLiveContainer = Engine.runsInLiveContainer
        return VStack(alignment: .leading, spacing: 4) {
            Button { engine.requestSideStorePairing() } label: {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.uturn.backward.circle")
                        .foregroundStyle(.secondary)
                    Text(L("Get it from SideStore"))
                        .foregroundStyle(.primary)
                    Spacer()
                    if !insideLiveContainer {
                        Image(systemName: "arrow.up.forward.app")
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(Theme.accent)
                    }
                }
                .fieldBackground()
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain, sound: .tap)
            .disabled(engine.isImportingPairing)
            Text(insideLiveContainer
                 ? L("SideInstaller takes the pairing file LiveContainer's built-in SideStore has.")
                 : L("SideStore opens and sends back the pairing file it has."))
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    /// Link to SideStore's guide to making a pairing file.
    private var pairingDocsLink: some View {
        Button {
            if let url = URL(string: Self.pairingDocsURL) { openURL(url) }
        } label: {
            HStack(spacing: 4) {
                Text(L("How do I make one?"))
                Image(systemName: "arrow.up.forward")
            }
            .font(.footnote.weight(.medium))
            .foregroundStyle(Theme.accent)
        }
        .buttonStyle(.plain, sound: .tick)
    }

    /// Import button, labelled with the imported file's name once one is in.
    private var pairingImportButton: some View {
        Button { showPairingImporter = true } label: {
            HStack(spacing: 8) {
                if engine.isImportingPairing {
                    ProgressView().controlSize(.small)
                } else {
                    Image(systemName: engine.importedPairingName == nil
                          ? "square.and.arrow.down" : "checkmark.circle")
                        .contentTransition(.symbolEffect(.replace))
                        .foregroundStyle(engine.importedPairingName == nil ? Color.secondary : Theme.accent)
                }
                Text(engine.importedPairingName ?? L("Import pairing file"))
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .foregroundStyle(.primary)
                Spacer()
                if engine.importedPairingName != nil, !engine.isImportingPairing {
                    Text(L("Replace"))
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(Theme.accent)
                }
            }
            .fieldBackground()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tap)
        .disabled(engine.isImportingPairing)
    }

    // MARK: Advanced

    /// Advanced section under the Install button, collapsed until its title is
    /// tapped. Holds the build's version and, from iOS 27, the optional
    /// pairing-file import.
    private var advancedSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Button { advancedExpanded.toggle() } label: {
                HStack(spacing: 8) {
                    sectionTitle(L("Advanced"), systemImage: "slider.horizontal.3")
                    Spacer(minLength: 4)
                    // Collapsed, this is the only sign an imported file is in use.
                    if engine.canSelfPair, engine.importedPairingName != nil {
                        Image(systemName: "checkmark.circle")
                            .foregroundStyle(Theme.positive)
                            .transition(.opacity)
                    }
                    disclosureChevron(expanded: advancedExpanded)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain, sound: .tick)

            if advancedExpanded {
                VStack(alignment: .leading, spacing: 24) {
                    if engine.installSource != .custom {
                        versionOption
                        customizeOption
                    }
                    if engine.canSelfPair {
                        pairingFileOption
                    }
                }
                .transition(.opacity.combined(with: .offset(y: -6)))
            }
        }
        // No card behind it; inset to line up with the card contents above.
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
    }

    /// Which release of the selected build to install. The list follows the
    /// channel picked above; "Latest" is the default.
    private var versionOption: some View {
        let source = engine.installSource
        let catalog = engine.releaseCatalogs[source]
        let latest = catalog?.latest[engine.selectedChannel]
        let shown = engine.selectedVersion ?? latest
        return VStack(alignment: .leading, spacing: 12) {
            Label(L("%@ version", source.shortName), systemImage: "clock.arrow.circlepath")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)
            Menu {
                Picker(L("Version"), selection: Bindable(engine).selectedVersion) {
                    Text(latestLabel(latest)).tag(ReleaseVersion?.none)
                    ForEach(catalog?.others[engine.selectedChannel] ?? []) { version in
                        Text(version.menuTitle).tag(Optional(version))
                    }
                }
            } label: {
                HStack {
                    Text(engine.selectedVersion?.title ?? latestLabel(latest))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Spacer()
                    if engine.loadingCatalog == source {
                        ProgressView().controlSize(.small)
                    } else {
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(.secondary)
                    }
                }
                .fieldBackground()
                .contentShape(Rectangle())
            }
            // A release's title can carry the maintainers' warning ("DO NOT USE").
            if let shown, shown.hasRemark {
                Label(shown.menuTitle, systemImage: "info.circle")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let error = engine.catalogErrors[source] {
                VStack(alignment: .leading, spacing: 4) {
                    Text(L("Couldn't load the other versions: %@", error))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Button(L("Try again")) {
                        Task { await engine.loadReleaseCatalog(for: source, force: true) }
                    }
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(Theme.accent)
                    .buttonStyle(.plain, sound: .tap)
                }
            }
        }
        // Fetched when the section opens, and again for another build.
        .task(id: source) { await engine.loadReleaseCatalog(for: source) }
    }

    /// "Latest", naming the release it stands for when that has a version.
    private func latestLabel(_ latest: ReleaseVersion?) -> String {
        // The nightly tag names no version, so it isn't repeated.
        guard let latest, latest.tag != "nightly" else { return L("Latest") }
        return L("Latest (%@)", latest.title)
    }

    /// The optional pairing-file import (iOS 27 and above).
    /// Customize for SideStore, LiveContainer + SideStore, Madeira and AltStore:
    /// the same changes as a custom IPA's sheet, saved for the build and
    /// applied when it's signed. A custom IPA gets the sheet when it's installed.
    private var customizeOption: some View {
        let source = engine.installSource
        let changed = engine.hasBuildCustomization(for: source)
        return VStack(alignment: .leading, spacing: 12) {
            Label(L("Customize %@", source.shortName), systemImage: "paintbrush")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)
            Button {
                Task { await engine.customizeSelectedBuild() }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "slider.horizontal.3")
                        .foregroundStyle(Theme.accent)
                    Text(L("Customize"))
                        .foregroundStyle(.primary)
                    Spacer()
                    if engine.isPreparingBuildCustomize {
                        ProgressView().controlSize(.small)
                    } else {
                        if changed {
                            Text(L("Changed"))
                                .font(.footnote.weight(.medium))
                                .foregroundStyle(Theme.accent)
                        }
                        Image(systemName: "chevron.forward")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.tertiary)
                    }
                }
                .fieldBackground()
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain, sound: .tap)
            .disabled(engine.isRunning || engine.isPreparingBuildCustomize)
            .id(customizeRevision)
            Text(changed
                 ? L("Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.")
                 : L("Change its name, icon or identifier, inject tweaks or add entitlements before it's signed."))
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .id(customizeRevision)
            if let error = engine.buildCustomizeError {
                Label(error, systemImage: "exclamationmark.triangle")
                    .font(.footnote)
                    .foregroundStyle(Theme.warning)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var pairingFileOption: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(L("Pairing file"), systemImage: "lock.doc")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.secondary)
            Text(L("(Optional)"))
                .font(.footnote)
                .foregroundStyle(.secondary)
            pairingImportButton
            pairingDocsLink
        }
    }

    // MARK: Re-signing SideInstaller

    /// Re-signing SideInstaller itself with the imported certificate, or,
    /// once that's done, where the new copy is.
    private func selfResignCard(_ certificate: ImportedCertificate, expiry: Date) -> some View {
        let done = engine.selfResignedBundleID != nil
        let days = max(0, Calendar.current.dateComponents([.day], from: Date(), to: expiry).day ?? 0)
        let until = certificate.info.expires.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
            .locale(Localizer.locale))
        return PanelCard {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: done ? "arrow.left.arrow.right" : "clock.badge.exclamationmark")
                    .font(.title3)
                    .foregroundStyle(done ? Theme.accent : Theme.warning)
                    .frame(width: 28)
                VStack(alignment: .leading, spacing: 4) {
                    Text(done ? L("Switch to the new SideInstaller")
                              : days == 1 ? L("SideInstaller stops opening tomorrow")
                                          : L("SideInstaller stops opening in %d days", days))
                        .font(.subheadline.weight(.medium))
                    Text(done
                         ? L("The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.",
                             certificate.info.displayName)
                         : L("It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.",
                             certificate.info.displayName, until))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Button { engine.resignItself() } label: {
                        Label(done ? L("Re-sign again") : L("Re-sign SideInstaller"), systemImage: "signature")
                            .font(.footnote.weight(.medium))
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .controlSize(.small)
                    .padding(.top, 8)
                }
            }
        }
    }

    // MARK: Progress + step timeline

    /// What the install surface holds as a card; `installSurface` draws the
    /// card itself.
    private var progressContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Text(progressTitle)
                    .font(.headline)
                    .contentTransition(.opacity)
                Spacer(minLength: 4)
                Text("\(Int(engine.overallProgress * 100))%")
                    .font(.headline.monospacedDigit())
                    .foregroundStyle(progressTint)
                    .contentTransition(.numericText(value: engine.overallProgress))
                    .animation(.smooth(duration: 0.3), value: engine.overallProgress)
                stepsDisclosure
                // Only a run in flight can be cancelled.
                if engine.isRunning {
                    cancelButton
                        .transition(.opacity)
                }
            }

            InstallProgressBar(progress: engine.overallProgress, tint: progressTint)

            if engine.isRunning { SelfReplacementNotice() }

            stepSection
        }
    }

    private var progressTitle: String {
        if engine.finished { return L("Installed") }
        if engine.resignedItself && !engine.isCancelling { return L("Re-signing SideInstaller") }
        return engine.isCancelling ? L("Cancelling") : L("Installing")
    }

    /// The X in the card's corner, which stops the run after asking. It dims
    /// once the run is stopping, which waits for the step in flight.
    private var cancelButton: some View {
        Button {
            confirmingCancel = true
        } label: {
            Image(systemName: "xmark")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
                .frame(width: 28, height: 28)
                .background(Circle().fill(Theme.control))
                .contentShape(Circle())
        }
        .buttonStyle(.plain, sound: .tap)
        .disabled(engine.isCancelling)
        .opacity(engine.isCancelling ? 0.4 : 1)
        .accessibilityLabel(L("Cancel"))
    }

    /// Progress color: red on failure, green when finished, the accent while
    /// running.
    private var progressTint: Color {
        if runFailed { return Theme.negative }
        return engine.finished ? Theme.positive : Theme.accent
    }

    /// Chevron that expands/collapses the step timeline. Placed in the header so
    /// it stays put in both states.
    private var stepsDisclosure: some View {
        Button {
            stepsExpanded.toggle()
        } label: {
            disclosureChevron(expanded: stepsExpanded)
                .contentShape(Circle())
        }
        .buttonStyle(.plain, sound: .tick)
        .accessibilityLabel(stepsExpanded ? L("Show fewer steps") : L("Show all steps"))
    }

    /// Circled chevron that flips to point up while its section is open.
    private func disclosureChevron(expanded: Bool) -> some View {
        Image(systemName: "chevron.down")
            .font(.footnote.weight(.semibold))
            .foregroundStyle(.secondary)
            .rotationEffect(.degrees(expanded ? 180 : 0))
            .frame(width: 28, height: 28)
            .background(Circle().fill(Theme.control))
    }

    // MARK: Step timeline

    /// The checklist, collapsed to the step in flight until it is opened.
    private var stepSection: some View {
        VStack(spacing: 0) {
            if stepsExpanded {
                ForEach(Array(Step.allCases.enumerated()), id: \.element) { idx, step in
                    // Resolved here so the row redraws on a language change.
                    StepRow(step: step,
                            title: engine.stepTitle(step),
                            state: engine.stepStates[step] ?? .pending,
                            progress: engine.progress(of: step),
                            isLast: idx == Step.allCases.count - 1)
                        // Staggered, so opening the list reads as it unrolling.
                        .cascadeItem(idx)
                }
            } else {
                collapsedStepRow
            }
        }
        .animation(.smooth(duration: 0.38), value: stepsExpanded)
    }

    /// Collapsed timeline: the current step, pushed out when the next one starts.
    /// Tap to expand.
    private var collapsedStepRow: some View {
        let step = currentStep
        return ZStack {
            CurrentStepRow(step: step,
                           title: engine.stepTitle(step),
                           state: engine.stepStates[step] ?? .pending,
                           progress: engine.progress(of: step),
                           index: (Step.allCases.firstIndex(of: step) ?? 0) + 1,
                           total: Step.allCases.count)
                .id(step)
                .transition(.push(from: .bottom))
        }
        // Fixed, so the card doesn't breathe as one row replaces another.
        .frame(height: 44)
        // Clipped for the push transition.
        .clipped()
        .contentShape(Rectangle())
        .onTapGesture { stepsExpanded = true }
        .animation(.smooth(duration: 0.35), value: step)
    }

    // MARK: Helpers

    private func sectionTitle(_ title: String, systemImage: String) -> some View {
        SectionTitle(title: title, systemImage: systemImage)
    }
}

// MARK: - Popup

/// One of the Install tab's popups, which `RootView` stacks over the whole app:
/// what a waiting step needs (Wi-Fi, the backup connection, the pairing code), a guide for
/// a run that couldn't start, why one stopped, or the steps left after one
/// that finished. See `Engine.Popup`.
struct InstallPopup: View {
    let popup: Engine.Popup

    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// Shared with the Certificates page; revoke-and-retry runs through it.
    @EnvironmentObject private var certManager: CertManager
    @Environment(\.openURL) private var openURL
    /// Shows the dialog for choosing which certificate to revoke.
    @State private var showRevokeChooser = false
    /// Shows the Report a problem sheet from the error popup.
    @State private var showReport = false
    /// Lists the App IDs that are free, where there's room for a new one too.
    @State private var showsFreeAppIDs = false

    var body: some View {
        switch popup {
        case .pairingCode(let pin):
            PairingCodePopup(pin: pin, caption: L("Type this into the prompt in Settings."),
                             onClose: close)
        case .certConflict:
            certConflictPopup
        case .guide(let guide):
            guidePopup(guide)
        case .error(let message, let stoppedRun):
            PopupCard(title: Self.errorTitle(stoppedRun: stoppedRun),
                      systemImage: "exclamationmark.triangle",
                      tint: Theme.negative,
                      onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    Text(message)
                        .font(.subheadline)
                        .fixedSize(horizontal: false, vertical: true)
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 8) { errorButtons(message) }
                        VStack(alignment: .leading, spacing: 12) { errorButtons(message) }
                    }
                }
            }
            .sheet(isPresented: $showReport) { ReportProblemView() }
        case .liveContainerImport:
            guidePopup(Guides.liveContainerImport)
        case .appIDCost(let cost):
            appIDCostPopup(cost)
        case .question(let question):
            questionPopup(question)
        case .watchTrust:
            watchTrustPopup
        case .watchNote(let note):
            PopupCard(title: "Apple Watch", systemImage: "applewatch", tint: Theme.warning, onClose: close) {
                Text(note)
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }
        case .vpnSwitch:
            vpnSwitchPopup
        case .link(let link):
            linkPopup(link)
        case .oldCopy(let arrival):
            oldCopyPopup(arrival)
        case .newCopy:
            PopupCard(title: L("Installed"), systemImage: "checkmark.circle", tint: Theme.positive, onClose: close) {
                Text(L("This is the new SideInstaller, version %@. iOS closed the old one to put it in place.",
                       SelfReplacement.version))
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }
        case .storeOrder:
            PopupCard(title: L("Getting your certificate"), systemImage: "arrow.down.circle",
                      tint: Theme.accent, onClose: close) {
                HStack(spacing: 12) {
                    ProgressView().controlSize(.small)
                    Text(L("Downloading your certificate from sideinstaller.net…"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    private func close() { engine.closePopup(popup) }

    /// The error popup's buttons. Copy logs shows only when nothing explains
    /// the fix: no guide or revoke-and-retry popup beside it, and a message
    /// that doesn't say what to do itself.
    @ViewBuilder
    private func errorButtons(_ message: String) -> some View {
        Button { showReport = true } label: {
            Label(L("Report this problem"), systemImage: "exclamationmark.bubble")
                .font(.subheadline.weight(.medium))
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        if engine.guide == nil, !engine.certConflict, !ErrorHelp.isExplained(message) {
            CopyLogsButton()
        }
    }

    /// The error popup's title, which also titles the group it's in.
    static func errorTitle(stoppedRun: Bool) -> String {
        stoppedRun ? L("Install stopped") : L("Something went wrong")
    }

    // MARK: Guides

    /// A guide's steps, and its link out when it has one.
    private func guidePopup(_ guide: Guide) -> some View {
        PopupCard(title: guide.title, systemImage: guide.systemImage, tint: Theme.accent,
                  onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                if guide.showsLoopbackSetup {
                    LoopbackSetup(afterFailure: true)
                } else {
                    NumberedSteps(steps: guide.steps)
                    if guide.offersLocalDevVPN {
                        StartLocalDevVPNButton()
                    }
                    if let label = guide.actionLabel, let url = guide.actionURL {
                        Button { openURL(url) } label: {
                            Label(label, systemImage: "arrow.up.forward")
                                .font(.subheadline.weight(.medium))
                        }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    }
                }
            }
        }
    }

    // MARK: App ID cost

    /// What signing an imported IPA costs in App IDs and how many are left,
    /// before the run signs it. With too few left, it can only be cancelled.
    private func appIDCostPopup(_ cost: AppIDCost) -> some View {
        PopupCard(title: L("App IDs for this app"), systemImage: "number.square",
                  tint: cost.isAffordable ? Theme.accent : Theme.warning,
                  onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 8) {
                    appIDTile(L("Cost"), "\(cost.cost)", tint: cost.isAffordable ? .primary : Theme.warning)
                    appIDTile(L("Left now"), cost.available.map { "\($0)" } ?? "–", tint: .primary)
                    appIDTile(L("Left after"),
                              cost.isAffordable ? cost.remainingAfter.map { "\($0)" } ?? "–" : "–",
                              tint: .primary)
                }
                Text(appIDCostMessage(cost))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                if !cost.takeable.isEmpty, showsFreeAppIDs || !cost.isAffordable {
                    takeableAppIDs(cost)
                } else if !cost.newIDs.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(L("New App IDs"))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(.secondary)
                        ForEach(cost.newIDs, id: \.self) { id in
                            Text(id)
                                .font(.caption.monospaced())
                                .lineLimit(1)
                                .truncationMode(.middle)
                        }
                    }
                }
                VStack(spacing: 12) {
                    if cost.isAffordable {
                        Button { engine.answerAppIDCost(.goAhead) } label: {
                            Label(L("Install"), systemImage: "arrow.down.app")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        if !cost.takeable.isEmpty, !showsFreeAppIDs {
                            Button { withAnimation(.smooth(duration: 0.25)) { showsFreeAppIDs = true } } label: {
                                Text(L("Use one that's free"))
                                    .font(.subheadline.weight(.medium))
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                        }
                    }
                    Button(role: .cancel) { engine.answerAppIDCost(.stop) } label: {
                        Text(L("Cancel"))
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(tint: cost.isAffordable ? nil : Theme.warning),
                                 sound: .tap)
                }
            }
        }
    }

    /// The App IDs no app uses any more, one of which this app can take.
    private func takeableAppIDs(_ cost: AppIDCost) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(L("Or use one that's free"))
                .font(.subheadline.weight(.medium))
            Text(L("These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it."))
                .font(.caption)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            ForEach(cost.takeable) { appID in
                Button { engine.answerAppIDCost(.take(appID.identifier)) } label: {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(appID.name)
                            .font(.subheadline.weight(.medium))
                        Text(appID.identifier)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
        }
    }

    // MARK: Questions

    /// What a run asks on its way, with a button for each answer.
    private func questionPopup(_ question: RunQuestion) -> some View {
        PopupCard(title: question.title, systemImage: question.systemImage, tint: Theme.accent, onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                Text(question.message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                VStack(spacing: 12) {
                    ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
                        Button { engine.answerRunQuestion(index) } label: { Text(option) }
                            .buttonStyle(PrimaryButtonStyle())
                    }
                    Button(role: .cancel) { engine.answerRunQuestion(nil) } label: {
                        Text(L("Cancel"))
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
            }
        }
    }

    /// The wait for Trust on the Apple Watch, which gets the app's Watch app.
    private var watchTrustPopup: some View {
        PopupCard(title: L("Tap Trust on your Apple Watch"), systemImage: "applewatch", tint: Theme.accent,
                  onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                Text(L("Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button { engine.skipWatchApp() } label: {
                    Text(L("Skip the Apple Watch app"))
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            }
        }
    }

    // MARK: Switching VPNs

    /// The wait for the user's own VPN, with "Pause to switch VPNs" on: what
    /// to turn on, and the Continue that takes the run to Apple.
    private var vpnSwitchPopup: some View {
        PopupCard(title: L("Switch to your VPN"), systemImage: "arrow.left.arrow.right",
                  tint: Theme.accent, onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                NumberedSteps(steps: [
                    L("SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it."),
                    L("Turn on the VPN you reach Apple with. iOS turns Loopback off by itself."),
                    engine.connectsDirectly
                        ? L("Come back here and tap Continue.")
                        : L("Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install."),
                ])
                VStack(spacing: 12) {
                    Button { engine.answerVPNSwitch(true) } label: {
                        Label(L("Continue"), systemImage: "arrow.forward")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    Button(role: .cancel) { engine.answerVPNSwitch(false) } label: {
                        Text(L("Cancel"))
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
            }
        }
    }

    /// One number in the App ID cost popup, with what it counts.
    private func appIDTile(_ label: String, _ value: String, tint: Color) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2.weight(.medium).monospacedDigit())
                .foregroundStyle(tint)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: Theme.controlRadius, style: .continuous)
            .fill(Theme.control))
        .overlay(RoundedRectangle(cornerRadius: Theme.controlRadius, style: .continuous)
            .strokeBorder(Theme.hairline, lineWidth: 1))
    }

    private func appIDCostMessage(_ cost: AppIDCost) -> String {
        guard cost.isAffordable else {
            var text = L("This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.",
                         cost.cost, cost.available ?? 0)
            if let next = cost.nextExpiry {
                let when = next.formatted(Date.FormatStyle(date: .abbreviated, time: .shortened)
                    .locale(Localizer.locale))
                text += " " + L("The next one frees up on %@.", when)
            }
            return text
        }
        if cost.cost == 0 {
            return L("Your Apple ID already has every App ID this app needs, so installing it uses none.")
        }
        let base = cost.extensions == 0
            ? L("Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.")
            : L("Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.", cost.cost)
        guard let limit = cost.limit else { return base }
        return base + " " + L("This Apple ID can register %d a week.", limit)
    }

    // MARK: Links

    /// A `sideinstaller://` link, with what it would do, waiting for a yes.
    @ViewBuilder
    private func linkPopup(_ link: DeepLink) -> some View {
        switch link {
        case .install(let url):
            PopupCard(title: L("Install from a link?"), systemImage: "link",
                      tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(url.host ?? url.absoluteString)
                            .font(.headline)
                            .lineLimit(1)
                            .truncationMode(.middle)
                        Text(url.absoluteString)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(3)
                            .truncationMode(.middle)
                            .textSelection(.enabled)
                    }
                    Text(installLinkMessage)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Download and install"), systemImage: "arrow.down.app")
                }
            }
        case .source(let url):
            PopupCard(title: L("Add this source?"), systemImage: "square.stack.3d.up",
                      tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(url.host ?? url.absoluteString)
                            .font(.headline)
                            .lineLimit(1)
                            .truncationMode(.middle)
                        Text(url.absoluteString)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(3)
                            .truncationMode(.middle)
                            .textSelection(.enabled)
                    }
                    Text(L("Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Add"), systemImage: "plus")
                }
            }
        case .pairingFile(let file):
            PopupCard(title: file.fromSideStore ? L("Use SideStore's pairing file?")
                                                : L("Import this pairing file?"),
                      systemImage: "lock.doc", tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    if let udid = file.kind.udid {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("UDID")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(.secondary)
                            Text(udid)
                                .font(.caption.monospaced())
                                .lineLimit(1)
                                .truncationMode(.middle)
                        }
                    }
                    Text(pairingLinkMessage(file))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Import"), systemImage: "square.and.arrow.down")
                }
            }
        case .certificate:
            // Only an unasked-for one asks here; SideStore's reply is imported
            // straight away.
            PopupCard(title: L("Sign with this certificate?"), systemImage: "checkmark.seal",
                      tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    Text(L("A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Use it"), systemImage: "checkmark.seal")
                }
            }
        // Opens without asking (`Engine.receiveLink`).
        case .openWithJIT:
            EmptyView()
        case .signingIdentity(let pair):
            PopupCard(title: pair.fromStore ? L("Use your sideinstaller.net certificate?")
                                            : L("Sign with this certificate?"),
                      systemImage: "checkmark.seal", tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    if let info = pair.info {
                        SigningIdentitySummary(info: info, udid: engine.deviceUDID, emphasized: true)
                    }
                    Text(pair.fromStore
                         ? L("Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.")
                         : L("A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Import"), systemImage: "square.and.arrow.down")
                }
            }
        case .refresh:
            PopupCard(title: L("Refresh all apps?"), systemImage: "arrow.triangle.2.circlepath",
                      tint: Theme.accent, onClose: close) {
                VStack(alignment: .leading, spacing: 16) {
                    Text(L("A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    linkButtons(L("Refresh all"), systemImage: "arrow.triangle.2.circlepath")
                }
            }
        }
    }

    /// The link popup's go-ahead and Cancel.
    /// The re-signed SideInstaller's first launch: what it signs with now,
    /// and removing the copy it came from.
    private func oldCopyPopup(_ arrival: SelfResign.Arrival) -> some View {
        let until = arrival.until.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
            .locale(Localizer.locale))
        return PopupCard(title: L("This is your new SideInstaller"), systemImage: "checkmark.seal",
                         tint: Theme.positive, onClose: { engine.closePopup(.oldCopy(arrival)) }) {
            VStack(alignment: .leading, spacing: 16) {
                Text(arrival.oldCopyWasFree
                     ? L("It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.",
                         arrival.certificateName, until)
                     : L("It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.",
                         arrival.certificateName, until))
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
                if let error = engine.oldCopyError {
                    Text(error)
                        .font(.footnote)
                        .foregroundStyle(Theme.negative)
                        .fixedSize(horizontal: false, vertical: true)
                }
                VStack(spacing: 12) {
                    Button { engine.removeOldCopy() } label: {
                        if engine.isRemovingOldCopy {
                            ProgressView().controlSize(.small)
                        } else {
                            Label(L("Remove the old copy"), systemImage: "trash")
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(engine.isRemovingOldCopy)
                    Button(role: .cancel) { engine.closePopup(.oldCopy(arrival)) } label: {
                        Text(L("Keep it for now"))
                            .font(.subheadline.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
            }
        }
    }

    private func linkButtons(_ title: String, systemImage: String) -> some View {
        VStack(spacing: 12) {
            Button { engine.answerLink(true) } label: {
                Label(title, systemImage: systemImage)
            }
            .buttonStyle(PrimaryButtonStyle())
            Button(role: .cancel) { engine.answerLink(false) } label: {
                Text(L("Cancel"))
                    .font(.subheadline.weight(.medium))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        }
    }

    private var installLinkMessage: String {
        let base = L("SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.")
        guard let current = engine.customIPAName else { return base }
        return base + " " + L("It replaces %@, the custom .ipa you have now.", current)
    }

    private func pairingLinkMessage(_ file: LinkedPairingFile) -> String {
        let base: String
        if !file.fromSideStore {
            base = L("A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.")
        } else if Engine.runsInLiveContainer {
            // SideStore's reply can't get there, so it's the file read from
            // the built-in SideStore.
            base = L("This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.")
        } else {
            base = L("SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.")
        }
        if let current = engine.importedPairingName {
            return base + " " + L("It replaces %@.", current)
        }
        return engine.hasPairingFile ? base + " " + L("It replaces the pairing file in use now.") : base
    }

    // MARK: Certificate conflict (Apple error 7460)

    /// Shown on error 7460. With SideStore's certificate to be had, the first
    /// button gets it (from SideStore, or inside LiveContainer from
    /// LiveContainer), signs with that and retries the install. The other
    /// loads the certificates; the dialog asks which one to revoke, then
    /// retries the install. What either runs into comes up as the Certificates
    /// popup, above this one.
    ///
    /// Also shown when iOS refused the certificate the app was signed with
    /// (`Engine.certRefused`): revoking that is how to get a new one.
    private var certConflictPopup: some View {
        let refused = engine.certRefused
        let sideStoreCertificate = !refused && engine.canUseSideStoreCertificate
        return PopupCard(title: refused ? L("iOS refused your certificate") : L("A certificate already exists"),
                         systemImage: "exclamationmark.shield",
                         tint: Theme.warning,
                         onClose: close) {
            VStack(alignment: .leading, spacing: 16) {
                Text(refused
                     ? L("iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.")
                     : sideStoreCertificate
                     ? L("Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.")
                     : L("Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone."))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                if sideStoreCertificate {
                    sideStoreCertificateButton
                }
                Button {
                    if refused {
                        revokeRefusedCertificate()
                    } else {
                        // Load first, so the chooser can name the certificates.
                        certManager.ensureLoaded { showRevokeChooser = true }
                    }
                } label: {
                    HStack(spacing: 8) {
                        if certManager.isWorking {
                            ProgressView().controlSize(.small)
                            Text(L("Loading certificates"))
                        } else {
                            Image(systemName: "arrow.clockwise.circle")
                            Text(L("Revoke and retry"))
                        }
                    }
                    .font(.subheadline.weight(.medium))
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(tint: Theme.warning), sound: .tap)
                .disabled(certManager.isBusy)
            }
            .animation(.smooth(duration: 0.3), value: certManager.isWorking)
            .animation(.smooth(duration: 0.3), value: certManager.isImporting)
        }
        .confirmationDialog(L("Which certificate should be revoked?"),
                            isPresented: $showRevokeChooser,
                            titleVisibility: .visible) {
            ForEach(revokeChoices) { cert in
                Button(revokeButtonLabel(for: cert), role: .destructive) {
                    certManager.revoke(cert) {
                        engine.log("Retrying the install after revoking \(cert.displayName).")
                        engine.runOneClick()
                    }
                }
            }
            Button(L("Cancel"), role: .cancel) { }
        } message: {
            Text(certManager.certs.isEmpty
                 ? L("Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.")
                 : L("Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.")
                    + (certManager.certs.contains(where: \.signedSideInstaller)
                       ? " " + L("Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.")
                       : ""))
        }
    }

    /// Asks for SideStore's certificate and retries the install with it: the
    /// popup's main button, until SideStore turns out to have none.
    @ViewBuilder
    private var sideStoreCertificateButton: some View {
        let recommended = !engine.sideStoreSentNoCertificate
        let button = Button {
            certManager.requestSideStoreCertificate(retryInstall: true)
        } label: {
            HStack(spacing: 8) {
                if certManager.isImporting {
                    ProgressView().controlSize(recommended ? .regular : .small)
                    Text(L("Checking the certificate"))
                } else {
                    Image(systemName: "checkmark.seal")
                    Text(L("Use SideStore's certificate"))
                }
            }
            .frame(maxWidth: recommended ? nil : .infinity)
        }
        .disabled(certManager.isBusy)
        if recommended {
            button.buttonStyle(PrimaryButtonStyle())
        } else {
            button.buttonStyle(SecondaryButtonStyle(), sound: .tap)
        }
    }

    /// Asks before revoking the certificate iOS refused. The list is read anew,
    /// since what's in it may be that very one, revoked meanwhile: with it gone,
    /// installing again is enough to get a new one.
    private func revokeRefusedCertificate() {
        certManager.loadCerts {
            guard revokeChoices.isEmpty else { return showRevokeChooser = true }
            engine.log("Apple doesn't list the refused certificate any more: installing again gets a new one.")
            engine.runOneClick()
        }
    }

    /// The chooser's certificates, the one SideInstaller was signed with last.
    /// After iOS refused one, only that: the one SideInstaller signs with.
    private var revokeChoices: [DevCert] {
        if engine.certRefused { return certManager.certs.filter(\.isSigning) }
        return certManager.certs.filter { !$0.signedSideInstaller } + certManager.certs.filter(\.signedSideInstaller)
    }

    /// Names a certificate in the chooser, with its machine and expiry, and
    /// marks the one SideInstaller was signed with.
    private func revokeButtonLabel(for cert: DevCert) -> String {
        var label = cert.displayName
        if let machine = cert.machineLabel { label += " — \(machine)" }
        if cert.isExpired { label += L(" (expired)") }
        if cert.signedSideInstaller { label += L(" (signed SideInstaller)") }
        return label
    }
}

// MARK: - Toolbar

extension View {
    /// The gear button that opens Settings, shared by every screen.
    func settingsToolbarItem(isPresented: Binding<Bool>) -> some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button { isPresented.wrappedValue = true } label: {
                Image(systemName: "gearshape")
            }
            .tint(.primary)
        }
    }
}

// MARK: - Install surface

/// A button that draws nothing of its own and reports its press, for a surface
/// drawn outside the button to show.
private struct PressReportingButtonStyle: ButtonStyle {
    @Binding var isPressed: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .onChange(of: configuration.isPressed) { _, pressed in isPressed = pressed }
    }
}

private extension AnyTransition {
    /// Content changing places inside a surface that is changing shape: the old
    /// is all but gone before the new comes in, so the two don't show through
    /// each other.
    static var surfaceSwap: AnyTransition {
        .asymmetric(insertion: .opacity.animation(.easeIn(duration: 0.28).delay(0.1)),
                    removal: .opacity.animation(.easeOut(duration: 0.15)))
    }

    /// A fade that's over before what's below has moved up into its place.
    static var quickFade: AnyTransition {
        .opacity.animation(.easeOut(duration: 0.12))
    }

    /// The Install button leaving as a run starts: up and under the progress
    /// card above it.
    static var tuckUnder: AnyTransition {
        .opacity
            .combined(with: .scale(scale: 0.94, anchor: .top))
            .combined(with: .offset(y: -28))
            // Gone before what's below has moved up into its place.
            .animation(.easeOut(duration: 0.22))
    }
}

// MARK: - Progress bar

/// Install progress bar: one solid fill on a quiet track, growing as the run
/// goes. Side by Side shows its runs with it too.
struct InstallProgressBar: View {
    let progress: Double
    let tint: Color

    var body: some View {
        GeometryReader { geo in
            let full = geo.size.width
            // Minimum width so the bar is visible at 0%.
            let filled = max(8, full * min(max(progress, 0), 1))
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Theme.control)
                Capsule()
                    .fill(tint)
                    .frame(width: filled)
                    .animation(.smooth(duration: 0.45), value: filled)
            }
        }
        .frame(height: 8)
    }
}

// MARK: - Step row

/// One row of the install timeline: a status node, the title, and a badge.
private struct StepRow: View {
    let step: Step
    let title: String
    let state: StepState
    let progress: Double?
    let isLast: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            timelineColumn
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text(title)
                        .font(.subheadline)
                        .foregroundStyle(state == .pending ? .secondary : .primary)
                    Spacer()
                    StepBadge(state: state, progress: progress)
                }
                .frame(minHeight: 24)
                if !isLast { Spacer(minLength: 12) }
            }
        }
        .animation(.smooth(duration: 0.3), value: state)
    }

    /// The node plus the line that runs down to the next node.
    private var timelineColumn: some View {
        VStack(spacing: 0) {
            StepNode(state: state)
            if !isLast {
                Rectangle()
                    .fill(Theme.hairline)
                    .frame(width: 1)
                    .frame(maxHeight: .infinity)
            }
        }
        .frame(width: 24)
    }
}

// MARK: - Collapsed step row

/// What the timeline shows when it is closed: the step in flight, its place in
/// the run, and the same badge the full row would carry.
private struct CurrentStepRow: View {
    let step: Step
    let title: String
    let state: StepState
    let progress: Double?
    let index: Int
    let total: Int

    var body: some View {
        HStack(spacing: 12) {
            StepNode(state: state)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .lineLimit(1)
                Text(L("Step %@ of %@", "\(index)", "\(total)"))
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(Theme.muted)
            }
            Spacer(minLength: 8)
            StepBadge(state: state, progress: progress)
        }
        .animation(.smooth(duration: 0.3), value: state)
    }
}

// MARK: - Step parts

/// Status mark for a step, used by both timelines and by Side by Side's: an
/// empty ring while it waits its turn, the system spinner while it runs, and
/// a check, a cross or a hand once it has an outcome.
struct StepNode: View {
    let state: StepState

    var body: some View {
        ZStack {
            Circle().fill(fill)
            Circle().strokeBorder(stroke, lineWidth: 1)
            icon
        }
        .frame(width: 24, height: 24)
    }

    @ViewBuilder
    private var icon: some View {
        switch state {
        case .active:
            ProgressView()
                .controlSize(.small)
                .scaleEffect(0.8)
                .transition(.opacity)
        case .pending:
            EmptyView()
        default:
            Image(systemName: iconName)
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(color)
                .contentTransition(.symbolEffect(.replace))
                .transition(.opacity)
        }
    }

    private var iconName: String {
        switch state {
        case .waiting: "hand.tap"
        case .failed:  "xmark"
        default:       "checkmark"
        }
    }

    /// The mark's colour. A finished step is quiet, so the one in flight and
    /// one that needs the user stand out.
    private var color: Color {
        switch state {
        case .failed:  Theme.negative
        case .waiting: Theme.warning
        default:       .secondary
        }
    }

    private var fill: Color {
        switch state {
        case .done:            Theme.control
        case .failed, .waiting: color.opacity(0.14)
        default:               .clear
        }
    }

    private var stroke: Color {
        switch state {
        case .pending: Theme.ice.opacity(0.18)
        case .active:  Theme.accent
        case .done:    Theme.hairline
        default:       color.opacity(0.4)
        }
    }
}

/// The right-hand side of a step: how far the download or the install has got,
/// or a call for the user to do something.
private struct StepBadge: View {
    let state: StepState
    let progress: Double?

    var body: some View {
        if state == .active, let progress {
            Text("\(Int(progress * 100))%")
                .font(.caption.monospacedDigit())
                .foregroundStyle(Theme.accent)
                .contentTransition(.numericText(value: progress))
                .animation(.smooth(duration: 0.3), value: progress)
                .transition(.opacity)
        } else if state == .waiting {
            Text(L("Action needed"))
                .font(.caption.weight(.medium))
                .foregroundStyle(Theme.warning)
                .transition(.opacity)
        }
    }
}

// MARK: - File picker

extension UTType {
    /// The `.ipa` type exported in Info.plist. Without that declaration the
    /// picker shows .ipa files but won't let them be selected.
    static let ipa: UTType = UTType(filenameExtension: "ipa") ?? .data

    /// The `.mobiledevicepairing` type written by jitterbugpair, declared the
    /// same way.
    static let mobileDevicePairing: UTType = UTType(filenameExtension: "mobiledevicepairing") ?? .data

    /// What the pairing-file picker accepts: jitterbugpair's extension, and the
    /// plain `.plist` pymobiledevice3 and idevicepair write.
    static var pairingFileTypes: [UTType] { [mobileDevicePairing, .propertyList, .xml] }
}

/// `UIDocumentPickerViewController` wrapped for SwiftUI and shown as a sheet
/// (as Feather does). Used instead of `.fileImporter`, whose rows can't be
/// tapped on iOS 27.
///
/// `asCopy: true` makes iOS hand over a temporary copy of the file instead of a
/// security-scoped URL to the original.
struct FileImporterRepresentableView: UIViewControllerRepresentable {
    var allowedContentTypes: [UTType]
    var allowsMultipleSelection = false
    var onDocumentsPicked: ([URL]) -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onDocumentsPicked: onDocumentsPicked)
    }

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: allowedContentTypes,
                                                    asCopy: true)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = allowsMultipleSelection
        // An `.ipa` is told apart by its extension, so show it.
        picker.shouldShowFileExtensions = true
        return picker
    }

    func updateUIViewController(_ controller: UIDocumentPickerViewController, context: Context) {}

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        private let onDocumentsPicked: ([URL]) -> Void

        init(onDocumentsPicked: @escaping ([URL]) -> Void) {
            self.onDocumentsPicked = onDocumentsPicked
        }

        func documentPicker(_ controller: UIDocumentPickerViewController,
                            didPickDocumentsAt urls: [URL]) {
            onDocumentsPicked(urls)
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            onDocumentsPicked([])
        }
    }
}

// MARK: - App icons

extension InstallSource {
    /// The app's own icon in the asset catalog: the official SideStore,
    /// LiveContainer, Madeira and AltStore icons from their repositories
    /// (AGPL-3.0 and GPL-3.0), at 256 px. Nil for a custom IPA.
    var iconImage: String? {
        switch self {
        case .sideStore:     return "SideStoreLogo"
        case .liveContainer: return "LiveContainerLogo"
        case .madeira:       return "MadeiraLogo"
        case .altStore:      return "AltStoreLogo"
        case .custom:        return nil
        }
    }

    /// The symbol on a custom IPA's plain tile, which has no icon to show.
    var iconSymbol: String { "app.dashed" }
}

/// An app's tile on the Install tab: its own icon, in its own colours so each
/// app is easy to tell apart, or a symbol on a plain tile for a custom IPA.
struct AppIconTile: View {
    let source: InstallSource
    var side: CGFloat = 28

    var body: some View {
        let tile = RoundedRectangle(cornerRadius: side * 23 / 86, style: .continuous)
        Group {
            if let image = source.iconImage {
                Image(image)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Rectangle().fill(Theme.raised)
                    Image(systemName: source.iconSymbol)
                        .font(.system(size: side * 0.5, weight: .medium))
                        .foregroundStyle(Theme.muted)
                }
            }
        }
        .frame(width: side, height: side)
        .clipShape(tile)
        // A dark icon would melt into the field without it.
        .overlay(tile.strokeBorder(Theme.hairline, lineWidth: 1))
        .accessibilityHidden(true)
    }
}

/// An app's tile drawn into an image for its row in a menu. A menu draws a
/// plain image as a template, in the text colour; this one keeps its own
/// colours and corners.
@MainActor
enum AppIconMenuImage {
    private static var drawn: [InstallSource: UIImage] = [:]

    static func image(for source: InstallSource) -> UIImage {
        if let image = drawn[source] { return image }
        let renderer = ImageRenderer(content: AppIconTile(source: source, side: 28)
            .environment(\.colorScheme, .dark))
        renderer.scale = 3
        let image = (renderer.uiImage ?? UIImage()).withRenderingMode(.alwaysOriginal)
        drawn[source] = image
        return image
    }
}
