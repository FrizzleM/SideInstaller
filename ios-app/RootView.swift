import SwiftUI

/// Tab container (Install, My apps, Tools, About). Each page draws its own
/// `AppBackground`, since `TabView` would hide a shared one. Also hosts the
/// sign-in sheet (2FA, and which team signs) and the pages' popups, so they
/// show over any tab.
struct RootView: View {
    /// The tabs. The selection is tracked so a tab switch can tick, and a
    /// link can bring the Install tab forward.
    private enum Page: Hashable {
        case install, myApps, tools, about
    }

    /// What the sign-in sheet shows: a 2FA prompt, or which team signs.
    private enum SignInSheet: Equatable {
        case twoFactor(TwoFactorPhase)
        case team(TeamQuestion)
    }

    /// One popup, tagged with the page that raised it.
    private enum PopupItem: Hashable {
        case install(Engine.Popup)
        case pairing(PairingManager.Popup)
        case certificates(ToolPopup)
        case entitlements(EntitlementsManager.Popup)
        case location(ToolPopup)
        case apps(ToolPopup)
        case jit(ToolPopup)
    }

    /// Popups that always come up together, so they share one card.
    private enum PopupGroupKind: Hashable {
        /// What an Install run is waiting on: the pairing code and the steps
        /// for Settings, or Wi-Fi or the tunnel alone.
        case installWaiting
        /// Why an install stopped: the error, the guide for it, and
        /// revoke-and-retry.
        case installStopped
        /// A finished install: the news, the trust step, and LiveContainer's
        /// certificate import.
        case installFinished
        /// The Pairing page's code and the steps for Settings.
        case pairingPage
    }

    /// One card in the popup stack: a popup, or popups that come up together.
    private struct PopupEntry: Identifiable, Equatable {
        var group: PopupGroupKind?
        var items: [PopupItem]

        /// A group keeps its card while members come and go.
        var id: AnyHashable { group.map { AnyHashable($0) } ?? AnyHashable(items[0]) }
    }

    @Environment(Engine.self) private var engine
    /// Declared so a language change relabels the tab bar.
    @EnvironmentObject private var loc: Localizer
    /// Watched so switching Apple ID invalidates every cached sign-in below.
    @EnvironmentObject private var accounts: AccountStore
    /// Owned here so they survive tab switches and share the one `Engine`.
    @StateObject private var certManager = CertManager()
    /// The app's own, shared with the JIT page, which generates a missing
    /// pairing file with it.
    @ObservedObject private var pairingManager = PairingManager.shared
    /// The app's own, shared with the Shortcuts actions.
    @ObservedObject private var locationManager = LocationManager.shared
    @StateObject private var entitlementsManager = EntitlementsManager()
    /// The app's own, shared with the Shortcuts actions.
    @ObservedObject private var appsManager = SideloadedAppsManager.shared
    @StateObject private var sideBySideManager = SideBySideManager()
    @StateObject private var sourcesManager = SourcesManager()
    @StateObject private var jitManager = JITManager()
    /// What the sign-in sheet showed last, so it keeps its content while it
    /// slides away after the sign-in clears it.
    @State private var shownSignInSheet: SignInSheet?
    @State private var page: Page = .install
    @State private var toolsSearch = ToolsSearchState()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        // `.tabItem`/`.tag` rather than iOS 18's `Tab`, to keep iOS 17.
        ZStack(alignment: .bottom) {
            TabView(selection: tabSelection) {
            ContentView()
                .tabItem { Label { Text(L("Install")) } icon: { BundledLogo.glyph("InstallLogo", fallback: "square.and.arrow.down") } }
                .tag(Page.install)
            MyAppsView(manager: appsManager)
                .tabItem { Label { Text(L("My apps")) } icon: { BundledLogo.glyph("MyAppsLogo", fallback: "square.grid.2x2") } }
                .tag(Page.myApps)
            ToolsView(pairingManager: pairingManager,
                      certManager: certManager,
                      locationManager: locationManager,
                      entitlementsManager: entitlementsManager,
                      appsManager: appsManager,
                      sideBySideManager: sideBySideManager,
                      sourcesManager: sourcesManager,
                      jitManager: jitManager,
                      search: $toolsSearch)
                .tabItem { Label { Text(L("Tools")) } icon: { BundledLogo.glyph("ToolsLogo", fallback: "wrench.and.screwdriver") } }
                .tag(Page.tools)
            AboutView()
                .tabItem { Label { Text(L("About")) } icon: { BundledLogo.glyph("AboutLogo", fallback: "info.circle") } }
                .tag(Page.about)
            }
            // Freeze the underlying page while the keyboard moves the search
            // panel. Blur the complete tab, including navigation and tab bars.
            .ignoresSafeArea(toolsSearch.isPresented ? .keyboard : [], edges: .bottom)
            .blur(radius: toolsSearch.isPresented ? 17 : 0)
            .allowsHitTesting(!toolsSearch.isPresented)
            .accessibilityHidden(toolsSearch.isPresented)

            if toolsSearch.isPresented && page == .tools {
                ToolsSearchOverlay(search: $toolsSearch)
                    .transition(reduceMotion ? .opacity : .opacity.combined(with: .offset(y: 12)))
                    .zIndex(1)
            }
        }
        .animation(SpatialMotion.animation(reduceMotion, base: 0.28), value: toolsSearch.isPresented)
        .onChange(of: page) { _, next in
            if next != .tools { toolsSearch.cancel() }
        }

        // A link's install or pairing file ends up on the Install tab, so its
        // popup comes up over that.
        .onChange(of: engine.pendingLink) { _, link in
            if link != nil { page = .install }
        }
        // A certificate a link brought is checked and imported by the same
        // manager as the Certificates page.
        .onChange(of: engine.certificateToImport) { _, request in
            guard let request else { return }
            engine.certificateToImport = nil
            certManager.importCertificate(request)
        }
        // Over the tab bar too, so the whole app dims behind the popups.
        .popupStack(entries, onBackdropTap: backdropTap) { entry in
            card(for: entry)
        }
        .onChange(of: popups) { old, new in
            playSound(forShown: new.filter { !old.contains($0) })
        }
        // The Install tab's revoke-and-retry runs through this same manager
        // (declared below the popups, which use it too).
        .environmentObject(certManager)
        // When the active Apple ID changes, drop all four cached Apple sessions
        // (Side by Side's included) so none is reused for the new account.
        .onChange(of: accounts.revision) { _, _ in
            // Refresh uses an explicit account and clears its session when done.
            if !appsManager.isRefreshing { engine.forgetAppleSession() }
            certManager.signOut()
            entitlementsManager.signOut()
            sideBySideManager.signOut()
        }
        // The sources are checked for updates once when SideInstaller opens,
        // as SideInstallerApp checks SideInstaller itself, so the Sources tile
        // can show how many there are.
        .task { await sourcesManager.checkAtLaunch(apps: appsManager) }
        .tint(Theme.accent)
        .preferredColorScheme(.dark)
        // A swipe down is a cancel; the sign-in closing it is not.
        .sheet(isPresented: Binding(
            get: { signInSheet != nil },
            set: { if !$0 { cancel(signInSheet) } }
        )) {
            switch signInSheet ?? shownSignInSheet {
            case .twoFactor(let phase): TwoFactorSheet(phase: phase)
            case .team(let question):   TeamSheet(question: question)
            case nil:                   EmptyView()
            }
        }
        .onChange(of: signInSheet) { _, sheet in
            if let sheet { shownSignInSheet = sheet }
        }
        // Which team signs is asked once per Apple ID.
        .onChange(of: engine.teamQuestion) { old, question in
            if let question, old?.request != question.request {
                SoundEffects.play(.attention)
            }
        }
        .onChange(of: engine.twoFactor) { old, phase in
            // A code is wanted, or the one entered was turned down.
            if let phase, phase.isAsking {
                if old?.signIn != phase.signIn {
                    SoundEffects.play(.attention)
                } else if old?.isAsking == false, phase.prompt.lastError != nil {
                    SoundEffects.play(.error)
                }
            }
        }
    }

    /// The sign-in sheet's content now. The team question comes once the code
    /// has gone through, so it takes the sheet over.
    private var signInSheet: SignInSheet? {
        if let question = engine.teamQuestion { return .team(question) }
        return engine.twoFactor.map(SignInSheet.twoFactor)
    }

    /// Stops the sign-in the sheet asks for, as a swipe down does.
    private func cancel(_ sheet: SignInSheet?) {
        switch sheet {
        case .twoFactor(let phase): engine.cancelTwoFactor(phase)
        case .team(let question):   engine.cancelTeamQuestion(question)
        case nil:                   break
        }
    }

    /// The tab selection, ticking as the user changes tab.
    private var tabSelection: Binding<Page> {
        Binding(get: { page },
                set: { newPage in
                    if newPage != page { SoundEffects.play(.tick) }
                    page = newPage
                })
    }

    // MARK: Popups

    /// Every popup up, top to bottom: each page's in its own order, and a page
    /// whose run is waiting on its popups ahead of the others, so those are
    /// never pushed down out of sight.
    private var popups: [PopupItem] {
        let pages = [engine.popups.map(PopupItem.install),
                     pairingManager.popups.map(PopupItem.pairing),
                     certManager.popups.map(PopupItem.certificates),
                     entitlementsManager.popups.map(PopupItem.entitlements),
                     locationManager.popups.map(PopupItem.location),
                     appsManager.popups.map(PopupItem.apps),
                     jitManager.popups.map(PopupItem.jit)]
        let waiting = pages.filter { $0.contains(where: blocks) }
        let others = pages.filter { !$0.contains(where: blocks) }
        return Array((waiting + others).joined())
    }

    /// Closes every popup that only informs. The ones a run is waiting on stay
    /// up, so a stray tap can't stop it; with only those up, taps do nothing.
    private var backdropTap: (() -> Void)? {
        let closable = popups.filter { !blocks($0) }
        guard !closable.isEmpty else { return nil }
        return {
            SoundEffects.play(.dismiss)
            closable.forEach(close)
        }
    }

    /// Plays the sound for popups that just came up: an error over a success
    /// over a request for the user, when several come up at once.
    private func playSound(forShown items: [PopupItem]) {
        let sounds = Set(items.compactMap(sound(for:)))
        if let sound = [UISound.error, .success, .attention].first(where: sounds.contains) {
            SoundEffects.play(sound)
        }
    }

    /// What a popup sounds like as it comes up, if anything.
    private func sound(for item: PopupItem) -> UISound? {
        switch item {
        case .install(.error), .install(.certConflict), .pairing(.error),
             .certificates(.error), .entitlements(.error), .location(.error), .apps(.error),
             .jit(.error):
            .error
        case .install(.success), .pairing(.success),
             .certificates(.success), .location(.success), .apps(.success), .jit(.success):
            .success
        // Apple granting nothing it was asked for is a failure.
        case .entitlements(.results(_, let outcomes)):
            outcomes.contains(where: \.ok) ? .success : .error
        // A guide that comes up mid-run is what the run waits on; after one,
        // it comes with the error or the success, which speak for it.
        case .install(.guide):
            engine.isRunning ? .attention : nil
        // Waiting on the user: a code to type, steps to follow, a go-ahead.
        case .install(.pairingCode), .install(.liveContainerImport), .install(.appIDCost),
             .install(.link), .pairing(.pairingCode), .pairing(.pairInSettings):
            .attention
        }
    }

    /// True when a run is waiting on the popup, so closing it stops the run.
    private func blocks(_ item: PopupItem) -> Bool {
        switch item {
        case .install(let popup):    engine.blocks(popup)
        case .pairing(let popup):    pairingManager.blocks(popup)
        // The Tools pages only report; nothing waits on their popups.
        case .certificates, .entitlements, .location, .apps, .jit: false
        }
    }

    /// The popups as cards, top to bottom: neighbours that come up together
    /// share one.
    private var entries: [PopupEntry] {
        var entries: [PopupEntry] = []
        for item in popups {
            let kind = group(of: item)
            if let kind, entries.last?.group == kind {
                entries[entries.count - 1].items.append(item)
            } else {
                entries.append(PopupEntry(group: kind, items: [item]))
            }
        }
        return entries
    }

    /// The group a popup comes up in, if it's ever up with others.
    private func group(of item: PopupItem) -> PopupGroupKind? {
        switch item {
        case .install(.pairingCode):
            .installWaiting
        // The same guide slot holds what a run waits on, why it stopped, or
        // the trust step it ended on.
        case .install(.guide):
            engine.isRunning ? .installWaiting : engine.finished ? .installFinished : .installStopped
        case .install(.certConflict), .install(.error):
            .installStopped
        case .install(.success), .install(.liveContainerImport):
            .installFinished
        // Up on its own, waiting for the go-ahead to sign, or to act on a link.
        case .install(.appIDCost), .install(.link):
            nil
        case .pairing(.pairingCode), .pairing(.pairInSettings):
            .pairingPage
        case .pairing, .certificates, .entitlements, .location, .apps, .jit:
            nil
        }
    }

    /// A group card's title, symbol and tint. A member titled the same goes
    /// without its own title inside, so it's said once.
    private func groupHeader(for group: PopupGroupKind,
                             _ items: [PopupItem]) -> (title: String, systemImage: String, tint: Color) {
        switch group {
        case .installWaiting:
            // Named after the steps for Settings.
            let steps = items.lazy.compactMap { item -> Guide? in
                if case .install(.guide(let guide)) = item { guide } else { nil }
            }.first
            return (steps?.title ?? L("Pairing code"), "lock.iphone", Theme.accent)
        case .installStopped:
            // Named after the error.
            let stoppedRun = items.lazy.compactMap { item -> Bool? in
                if case .install(.error(_, let stoppedRun)) = item { stoppedRun } else { nil }
            }.first
            return (InstallPopup.errorTitle(stoppedRun: stoppedRun ?? true),
                    "exclamationmark.triangle", Theme.negative)
        case .installFinished:
            return (L("Success: last steps"), "checkmark.seal", Theme.positive)
        case .pairingPage:
            return (PairingPopup.pairInSettingsTitle, "lock.iphone", Theme.accent)
        }
    }

    private func close(_ item: PopupItem) {
        switch item {
        case .install(let popup):      engine.closePopup(popup)
        case .pairing(let popup):      pairingManager.closePopup(popup)
        case .certificates(let popup): certManager.closePopup(popup)
        case .entitlements(let popup): entitlementsManager.closePopup(popup)
        case .location(let popup):     locationManager.closePopup(popup)
        case .apps(let popup):         appsManager.closePopup(popup)
        case .jit(let popup):          jitManager.closePopup(popup)
        }
    }

    /// A group's card holds its members as tiles, under one X that closes
    /// them all; a popup alone is a card of its own.
    @ViewBuilder
    private func card(for entry: PopupEntry) -> some View {
        if let group = entry.group {
            let header = groupHeader(for: group, entry.items)
            PopupGroupCard(title: header.title, systemImage: header.systemImage, tint: header.tint,
                           isGrouped: entry.items.count > 1,
                           onClose: { entry.items.forEach(close) }) {
                ForEach(entry.items, id: \.self) { item in
                    card(for: item)
                        .environment(\.popupEndsProcess, blocks(item))
                        .transition(.popup)
                }
            }
            .environment(\.popupEndsProcess, entry.items.contains(where: blocks))
        } else if let item = entry.items.first {
            card(for: item).environment(\.popupEndsProcess, blocks(item))
        }
    }

    @ViewBuilder
    private func card(for item: PopupItem) -> some View {
        switch item {
        case .install(let popup):
            InstallPopup(popup: popup)
        case .pairing(let popup):
            PairingPopup(manager: pairingManager, popup: popup)
        case .certificates(let popup):
            toolPopup(popup, successTitle: L("Certificates")) { certManager.closePopup(popup) }
        case .entitlements(let popup):
            EntitlementsPopup(manager: entitlementsManager, popup: popup)
        case .location(let popup):
            toolPopup(popup, successTitle: L("Location spoofing")) { locationManager.closePopup(popup) }
        case .apps(let popup):
            toolPopup(popup, successTitle: L("Sideloaded apps")) { appsManager.closePopup(popup) }
        case .jit(let popup):
            toolPopup(popup, successTitle: L("JIT")) { jitManager.closePopup(popup) }
        }
    }

    /// A Tools page's report. A success is titled after its page, since it can
    /// show over any tab.
    private func toolPopup(_ popup: ToolPopup, successTitle: String,
                           onClose: @escaping () -> Void) -> some View {
        switch popup {
        case .error(let message):
            MessagePopup(title: L("Something went wrong"), message: message, isError: true,
                         onClose: onClose)
        case .success(let message):
            MessagePopup(title: successTitle, message: message, isError: false, onClose: onClose)
        }
    }
}

// MARK: - Two-factor sheet

/// Two-factor sign-in sheet: enter the code, or request one another way (trusted
/// devices, text or call). Stays open through wrong codes and resends; closes
/// when the sign-in returns.
struct TwoFactorSheet: View {
    @Environment(Engine.self) private var engine
    /// Declared so every label redraws when the language changes.
    @EnvironmentObject private var loc: Localizer

    let phase: TwoFactorPhase

    @State private var code = ""
    @FocusState private var codeFocused: Bool

    private var prompt: TwoFactorPrompt { phase.prompt }

    /// The answer the sign-in is acting on, while it does.
    private var pending: TwoFactorAnswer? { phase.answer }

    var body: some View {
        NavigationStack {
            Form {
                if let error = prompt.shownError {
                    Section {
                        Label(error, systemImage: "exclamationmark.triangle")
                            .foregroundStyle(Theme.warning)
                    }
                }
                Section {
                    Text(instructions)
                        .foregroundStyle(.secondary)
                    if prompt.expectsCode {
                        TextField(L("6-digit code"), text: $code)
                            .keyboardType(.numberPad)
                            // Lets a texted code fill itself in from Messages.
                            .textContentType(.oneTimeCode)
                            .font(.title2.monospacedDigit())
                            .focused($codeFocused)
                            .disabled(pending != nil)
                            .onChange(of: code) { _, typed in
                                let digits = String(typed.filter(\.isNumber).prefix(6))
                                if digits != typed { code = digits }
                            }
                    }
                    if let pending {
                        HStack(spacing: 8) {
                            ProgressView()
                            Text(status(for: pending))
                                .foregroundStyle(.secondary)
                        }
                    }
                } footer: {
                    // Whose code it is: Side by Side signs in with someone
                    // else's Apple ID, and can be queued behind the install's.
                    Label(phase.appleID, systemImage: "person.crop.circle")
                }
                Section {
                    options
                } header: {
                    if prompt.expectsCode { Text(L("Didn't get it?")) }
                }
                .disabled(pending != nil)
            }
            .navigationTitle(prompt.expectsCode ? L("Two-Factor Code") : L("Choose How to Get a Code"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { engine.cancelTwoFactor(phase) }
                }
                if prompt.expectsCode {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button(L("Verify")) { engine.answerTwoFactor(.code(code), to: phase) }
                            .disabled(pending != nil || code.count != 6)
                    }
                }
            }
        }
        .onAppear { codeFocused = prompt.expectsCode }
        .onChange(of: phase) { _, phase in
            // Checking an answer disables the field, which takes the keyboard
            // away. Unfocused here too, so focusing it again below is a change.
            guard phase.isAsking else {
                codeFocused = false
                return
            }
            // A fresh prompt — after a wrong code, or with a new code on its way —
            // starts from an empty field.
            code = ""
            // Focused a turn later: until then the field is still disabled, or
            // not there yet after choosing how to get a code, and can't take it.
            Task { @MainActor in codeFocused = phase.prompt.expectsCode }
        }
    }

    /// Every other route to a code, leaving out the one already in use.
    @ViewBuilder
    private var options: some View {
        switch prompt.method {
        case .device: option(L("Send a new code to my devices"), "arrow.clockwise", .resend)
        case .sms:    option(L("Text me a new code"), "arrow.clockwise", .resend)
        case .voice:  option(L("Call me again"), "arrow.clockwise", .resend)
        case .choose: EmptyView()
        }
        if prompt.method != .device {
            option(L("Send a code to my Apple devices"), "laptopcomputer.and.iphone", .devices)
        }
        // Enumerated, so a language switch relabels every row.
        ForEach(Array(prompt.numbers.enumerated()), id: \.element.id) { _, number in
            let inUse = number.id == prompt.selectedNumberId
            if number.takesTexts && !(inUse && prompt.method == .sms) {
                option(L("Text %@", number.number), "message", .sms(number.id))
            }
            if !(inUse && prompt.method == .voice) {
                option(L("Call %@", number.number), "phone", .voice(number.id))
            }
        }
    }

    private func option(_ title: String, _ systemImage: String, _ answer: TwoFactorAnswer) -> some View {
        Button { engine.answerTwoFactor(answer, to: phase) } label: {
            Label(title, systemImage: systemImage)
        }
    }

    private var instructions: String {
        switch prompt.method {
        case .device:
            L("Enter the code Apple just sent to your trusted device.")
        case .sms:
            prompt.selectedNumber.map { L("Enter the code Apple texted to %@.", $0.number) }
                ?? L("Enter the code Apple texted to your phone.")
        case .voice:
            prompt.selectedNumber.map { L("Apple is calling %@. Enter the code you hear.", $0.number) }
                ?? L("Apple is calling your phone. Enter the code you hear.")
        case .choose:
            L("Choose how Apple should send your verification code.")
        }
    }

    private func status(for answer: TwoFactorAnswer) -> String {
        let number = { (id: UInt32) in prompt.numbers.first { $0.id == id }?.number ?? "" }
        return switch answer {
        case .code:          L("Checking the code…")
        case .resend:        L("Requesting a new code…")
        case .devices:       L("Sending a code to your devices…")
        case .sms(let id):   L("Texting a code to %@…", number(id))
        case .voice(let id): L("Calling %@…", number(id))
        }
    }
}

// MARK: - Tools

/// A Tools page's popup, reporting how its last action went.
enum ToolPopup: Hashable {
    case error(String)
    case success(String)
}

/// The Tools tab: a menu of utility pages. Owns the `NavigationStack` they're
/// pushed onto, so those pages don't declare their own.
struct ToolsView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// Passed in (owned by `RootView`) so pages keep their state across tabs.
    @ObservedObject var pairingManager: PairingManager
    @ObservedObject var certManager: CertManager
    @ObservedObject var locationManager: LocationManager
    @ObservedObject var entitlementsManager: EntitlementsManager
    @ObservedObject var appsManager: SideloadedAppsManager
    @ObservedObject var sideBySideManager: SideBySideManager
    @ObservedObject var sourcesManager: SourcesManager
    @ObservedObject var jitManager: JITManager

    @State private var showSettings = false
    @Binding var search: ToolsSearchState
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage("multi.tools.layout") private var toolsLayout = "auto"
    private var gridLayout: Bool {
        toolsLayout == "grid" || (toolsLayout == "auto" && MultiAppearanceStore.shared.selection == .classic)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    searchControls
                    if !allToolTerms.contains(where: matches) {
                        ContentUnavailableView.search(text: search.query)
                            .frame(maxWidth: .infinity)
                    } else if !gridLayout {
                        modernDirectory
                    } else {
                        gridDirectory
                    }
                }
                // No bottom padding: the tab bar's inset already clears the last
                // row of tiles, and the extra 20pt would make a page that fits scroll.
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .pageColumn()
            }
            // Native, interruptible rubber-band at the scroll edges.
            .scrollBounceBehavior(.basedOnSize)
            .scrollDismissesKeyboard(.interactively)
            .background(AppBackground())
            .navigationTitle(L("Tools"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
        }
    }

    private var searchControls: some View {
        VStack(spacing: 12) {
            HStack(spacing: 10) {
                SpatialPillPicker(selection: $toolsLayout,
                                  options: [(L("Grid"), "grid"), (L("List"), "list")],
                                  accessibilityTitle: L("Tools layout"), motionKey: "tools.layout")
                    .onAppear {
                        if toolsLayout == "auto" { toolsLayout = gridLayout ? "grid" : "list" }
                    }
                if !search.hasQuery {
                    Button {
                        openSearch()
                    } label: {
                        BundledLogo.image("SearchLogo")
                            .resizable().scaledToFit()
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(Theme.hairline))
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(SpatialPlainButtonStyle())
                    .accessibilityLabel(L("Search tools"))
                    .transition(.opacity)
                }
            }
            if search.hasQuery {
                ToolsSearchBar {
                    Button(action: openSearch) {
                        Text(search.query)
                            .foregroundStyle(.primary)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(L("Edit search"))
                } trailing: {
                    Button {
                        withAnimation(SpatialMotion.animation(reduceMotion)) { search.clear() }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 20))
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(L("Clear search"))
                }
                .transition(.opacity)
            }
        }
    }

    private func openSearch() {
        SoundEffects.play(.tick)
        withAnimation(SpatialMotion.animation(reduceMotion)) { search.open() }
    }

    private var allToolTerms: [String] { appToolTerms + deviceToolTerms + networkToolTerms }

    private var gridDirectory: some View {
        LazyVGrid(columns: Self.columns, spacing: 12) {
            gridLink("Side by Side", detail: "Manage separate app copies", image: "SideBySideLogo") { SideBySideView(manager: sideBySideManager) }
            if Engine.deviceCanSelfPair {
                gridLink("Pairing", detail: "Manage device pairing", image: "PairingLogo") { PairingView(manager: pairingManager) }
            }
            gridLink("JIT", detail: "Manage JIT sessions", image: "JITLogo") { JITView(manager: jitManager) }
            gridLink("Certificates", detail: "Manage signing certificates", image: "CertsLogo") { CertsView(manager: certManager) }
            gridLink("Entitlements", detail: "Inspect app capabilities", image: "EntitlementsLogo") { EntitlementsView(manager: entitlementsManager) }
            gridLink("Location spoofing", detail: "Location simulation tools", image: "LocationLogo") { LocationView(manager: locationManager) }
            gridLink("Sideloaded apps", detail: "Inspect installed apps", image: "AppsLogo") { AppsView(manager: appsManager) }
            gridLink("Sources", detail: "Browse app sources", image: "SourcesLogo",
                     count: sourcesManager.updateCount(installed: appsManager.entries)) { SourcesView(manager: sourcesManager, appsManager: appsManager) }
            gridLink("Device monitor", detail: "CPU, RAM, storage and uptime", icon: "waveform.path.ecg") { UtilityDeviceView() }
            gridLink("Battery diagnostics", detail: "Charge and thermal status", icon: "battery.100") { UtilityBatteryView() }
            gridLink("Network tools", detail: "DNS and HTTPS diagnostics", icon: "wifi") { UtilityNetworkView() }
            gridLink("Local web server", detail: "Host a static HTML page", icon: "server.rack") { UtilityServerView(transfers: false) }
            gridLink("File transfer", detail: "Send or receive over Wi-Fi", icon: "arrow.left.arrow.right") { UtilityServerView(transfers: true) }
            gridLink("iOS Terminal", detail: "Sandbox command interface", icon: "terminal") { UtilityConsoleView() }
        }
    }

    @ViewBuilder
    private func gridLink<Destination: View>(_ title: String, detail: String, image: String? = nil,
                                              icon: String? = nil, count: Int = 0,
                                              @ViewBuilder destination: () -> Destination) -> some View {
        if matches(title + " " + detail) {
            NavigationLink { destination() } label: {
                ToolTile(image: image, icon: icon, title: L(title), count: count)
            }
            .buttonStyle(SpatialPlainButtonStyle(), sound: .tick)
        }
    }

    private let appToolTerms = [
        "Side by Side Manage separate app copies", "Certificates Manage signing certificates",
        "Entitlements Inspect app capabilities", "Sideloaded apps Inspect installed apps", "Sources Browse app sources"
    ]
    private var deviceToolTerms: [String] {
        [
            "JIT Manage JIT sessions", "Location spoofing Location simulation tools",
            "Device monitor CPU, RAM, storage and uptime", "Battery diagnostics Charge and thermal status",
            "iOS Terminal Sandbox command interface"
        ] + (Engine.deviceCanSelfPair ? ["Pairing Manage device pairing"] : [])
    }
    private let networkToolTerms = [
        "Network tools DNS and HTTPS diagnostics", "Local web server Host a static HTML page",
        "File transfer Send or receive over Wi-Fi"
    ]

    private var modernDirectory: some View {
        VStack(alignment: .leading, spacing: 20) {
            toolGroup("App & signing", searchable: appToolTerms) {
                toolLink("Side by Side", "Manage separate app copies", "square.on.square", image: "SideBySideLogo") { SideBySideView(manager: sideBySideManager) }
                toolLink("Certificates", "Manage signing certificates", "checkmark.seal", image: "CertsLogo") { CertsView(manager: certManager) }
                toolLink("Entitlements", "Inspect app capabilities", "list.bullet.rectangle", image: "EntitlementsLogo") { EntitlementsView(manager: entitlementsManager) }
                toolLink("Sideloaded apps", "Inspect installed apps", "square.grid.2x2", image: "AppsLogo") { AppsView(manager: appsManager) }
                toolLink("Sources", "Browse app sources", "shippingbox", image: "SourcesLogo") { SourcesView(manager: sourcesManager, appsManager: appsManager) }
            }
            toolGroup("Device & development", searchable: deviceToolTerms) {
                if Engine.deviceCanSelfPair {
                    toolLink("Pairing", "Manage device pairing", "link", image: "PairingLogo") { PairingView(manager: pairingManager) }
                }
                toolLink("JIT", "Manage JIT sessions", "bolt", image: "JITLogo") { JITView(manager: jitManager) }
                toolLink("Location spoofing", "Location simulation tools", "location", image: "LocationLogo") { LocationView(manager: locationManager) }
                toolLink("Device monitor", "CPU, RAM, storage and uptime", "waveform.path.ecg") { UtilityDeviceView() }
                toolLink("Battery diagnostics", "Charge and thermal status", "battery.100") { UtilityBatteryView() }
                toolLink("iOS Terminal", "Sandbox command interface", "terminal") { UtilityConsoleView() }
            }
            toolGroup("Network & sharing", searchable: networkToolTerms) {
                toolLink("Network tools", "DNS and HTTPS diagnostics", "wifi") { UtilityNetworkView() }
                toolLink("Local web server", "Host a static HTML page", "server.rack") { UtilityServerView(transfers: false) }
                toolLink("File transfer", "Send or receive over Wi-Fi", "arrow.left.arrow.right") { UtilityServerView(transfers: true) }
            }
        }
    }
    private func matches(_ text: String) -> Bool {
        search.matches(text)
    }

    @ViewBuilder
    private func toolGroup<Content: View>(_ title: String, searchable: [String],
                                          @ViewBuilder content: () -> Content) -> some View {
        if searchable.contains(where: { matches($0) }) {
            VStack(alignment: .leading, spacing: 8) {
                Text(title).font(.footnote.weight(.semibold)).foregroundStyle(.secondary)
                    .padding(.leading, 4)
                VStack(spacing: 0) { content() }
                    .background(Theme.card, in: RoundedRectangle(cornerRadius: 12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
    @ViewBuilder
    private func toolLink<Destination: View>(_ title: String, _ detail: String, _ icon: String, image: String? = nil,
                                             @ViewBuilder destination: () -> Destination) -> some View {
        if matches(title + " " + detail) {
            NavigationLink { destination() } label: {
                MultiDirectoryRow(title: title, detail: detail, icon: icon, image: image)
            }
            .buttonStyle(SpatialPlainButtonStyle())
            Divider().padding(.leading, 66)
        }
    }
    /// Two square tiles to a row.
    private static let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 2)

    /// Cascade index for rows below Pairing, shifted by one when that row is shown.
    private func rowIndex(_ position: Int) -> Int {
        Engine.deviceCanSelfPair ? position + 1 : position
    }

    /// Just the title: the tiles below carry the iconography on this page.
    private var header: some View {
        Text(L("Tools"))
            .font(.largeTitle.weight(.medium))
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
    }
}

/// One Tools menu tile: a square with the logo above the name. Pages without
/// logo art pass an SF Symbol, drawn on a plain tile at the same size.
private struct ToolTile: View {
    var image: String? = nil
    var icon: String? = nil
    var title: String
    /// Shows a Beta badge in the top corner.
    var beta: Bool = false
    /// A count in the top corner, such as the updates Sources found. 0 hides it.
    var count: Int = 0

    var body: some View {
        let logo = RoundedRectangle(cornerRadius: 16, style: .continuous)
        let tile = RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous)
        return VStack(spacing: 12) {
            glyph
                .frame(width: 64, height: 64)
                .clipShape(logo)
                // The art's black tile would melt into the card without it.
                .overlay(logo.strokeBorder(Theme.hairline, lineWidth: 1))
            Text(title)
                .font(.body.weight(.medium))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
        }
        .padding(12)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .overlay(alignment: .topTrailing) {
            if beta {
                BetaBadge()
                    .padding(12)
            }
            if count > 0 {
                Text("\(count)")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(minWidth: 24, minHeight: 24)
                    .padding(.horizontal, count > 9 ? 4 : 0)
                    .background(Capsule().fill(Theme.warning))
                    .padding(12)
                    .accessibilityLabel(count == 1 ? L("%d update", count) : L("%d updates", count))
            }
        }
        .cardSurface(in: tile)
        .contentShape(tile)
    }

    @ViewBuilder
    private var glyph: some View {
        if let image {
            BundledLogo.image(image)
                .logoArt()
        } else {
            MultiToolArtwork(symbol: icon ?? "questionmark")
        }
    }
}
