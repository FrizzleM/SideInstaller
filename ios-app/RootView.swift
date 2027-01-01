import SwiftUI

/// Tab container (Install, My apps, Tools, Sources, About). Each page draws its own
/// `AppBackground`, since `TabView` would hide a shared one. Also hosts the
/// sign-in sheet (2FA, and which team signs) and the pages' popups, so they
/// show over any tab.
struct RootView: View {
    /// The tabs. The selection is tracked so a tab switch can tick, and a
    /// link can bring the Install tab forward.
    private enum Page: Hashable {
        case install, myApps, tools, sources, about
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
        /// The app a Home Screen icon is opening with JIT, by name.
        case openingWithJIT(String)
        case portal(ToolPopup)
        case appleTV(ToolPopup)
    }

    /// Popups that always come up together, so they share one card.
    private enum PopupGroupKind: Hashable {
        /// What an Install run is waiting on: the pairing code and the steps
        /// for Settings, or Wi-Fi or the tunnel alone.
        case installWaiting
        /// Why an install stopped: the error, the guide for it, and
        /// revoke-and-retry.
        case installStopped
        /// The steps left after a finished install: the trust step and
        /// LiveContainer's certificate import.
        case installFinished
        /// The Pairing page's code and the steps for Settings.
        case pairingPage
    }

    /// What calls for a sound as it changes: the popups up, and an install
    /// having finished, which has no popup of its own.
    private struct Announcement: Equatable {
        var popups: [PopupItem]
        var installed: Bool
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
    /// The app's own, shared with the Developer portal page, which asks Apple
    /// over its session.
    @ObservedObject private var certManager = CertManager.shared
    /// The app's own, shared with the JIT page, which generates a missing
    /// pairing file with it.
    @ObservedObject private var pairingManager = PairingManager.shared
    /// The app's own, shared with the Shortcuts actions.
    @ObservedObject private var locationManager = LocationManager.shared
    /// Owned here so they survive tab switches and share the one `Engine`.
    @StateObject private var entitlementsManager = EntitlementsManager()
    @StateObject private var portalManager = DeveloperPortalManager()
    /// The app's own, shared with the Shortcuts actions.
    @ObservedObject private var appsManager = SideloadedAppsManager.shared
    @StateObject private var sideBySideManager = SideBySideManager()
    @StateObject private var sourcesManager = SourcesManager()
    /// The app's own, shared with the Shortcuts action.
    @ObservedObject private var jitManager = JITManager.shared
    /// The app's own, shared with the Shortcuts action.
    @ObservedObject private var appleTVManager = AppleTVManager.shared
    /// What the sign-in sheet showed last, so it keeps its content while it
    /// slides away after the sign-in clears it.
    @State private var shownSignInSheet: SignInSheet?
    @State private var page: Page = .install

    var body: some View {
        // `.tabItem`/`.tag` rather than iOS 18's `Tab`, to keep iOS 17.
        TabView(selection: tabSelection) {
            ContentView()
                .tabItem { Label(L("Install"), systemImage: "square.and.arrow.down") }
                .tag(Page.install)
            MyAppsView(manager: appsManager, appleTVManager: appleTVManager)
                .tabItem { Label(L("My apps"), systemImage: "square.grid.2x2") }
                .tag(Page.myApps)
            ToolsView(pairingManager: pairingManager,
                      certManager: certManager,
                      locationManager: locationManager,
                      entitlementsManager: entitlementsManager,
                      portalManager: portalManager,
                      appsManager: appsManager,
                      sideBySideManager: sideBySideManager,
                      jitManager: jitManager,
                      appleTVManager: appleTVManager)
                .tabItem { Label(L("Tools"), systemImage: "wrench.and.screwdriver") }
                .tag(Page.tools)
            SourcesView(manager: sourcesManager, appsManager: appsManager)
                .tabItem { Label(L("Sources"), systemImage: "square.stack.3d.up") }
                // How many apps have an update; 0 shows no badge.
                .badge(sourcesManager.updateCount(installed: appsManager.entries))
                .tag(Page.sources)
            AboutView()
                .tabItem { Label(L("About"), systemImage: "info.circle") }
                .tag(Page.about)
        }
        // A link's install or pairing file ends up on the Install tab, so its
        // popup comes up over that.
        .onChange(of: engine.pendingLink) { _, link in
            switch link {
            case .source?: page = .sources
            case nil:      break
            default:       page = .install
            }
        }
        // A source a link brought: its apps are what the page lists then.
        .onChange(of: engine.sourceToAdd) { _, url in
            guard let url else { return }
            engine.sourceToAdd = nil
            Task {
                if await sourcesManager.add(url.absoluteString) {
                    sourcesManager.pickedSource = url
                } else {
                    engine.lastError = sourcesManager.addError
                    sourcesManager.addError = nil
                }
            }
        }
        // A refresh link's refresh shows on My apps, as one started there.
        .onChange(of: appsManager.linkRefreshes) { _, _ in
            page = .myApps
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
        // Together, so an install that ends with popups makes one sound.
        .onChange(of: Announcement(popups: popups,
                                   installed: engine.finished && !engine.isRunning)) { old, new in
            playSound(forShown: new.popups.filter { !old.popups.contains($0) },
                      installed: new.installed && !old.installed)
        }
        // The Install tab's revoke-and-retry runs through this same manager
        // (declared below the popups, which use it too).
        .environmentObject(certManager)
        // The certificate siboot handed over, once there's an Apple ID to
        // check it against (at launch, or when one is added).
        .task { certManager.importHandedOverCertificate() }
        // In a re-signed SideInstaller's first launch, what the copy it
        // replaces handed over.
        .task { engine.takeInHandoff() }
        // Where SideInstaller updated itself, that this is the new one.
        .task { engine.welcomeNewCopy() }
        // Installed from a sideinstaller.net order: the certificate it was
        // signed with, inside it.
        .task { await engine.takeInBundledCertificate() }
        // When the active Apple ID changes, drop all four cached Apple sessions
        // (Side by Side's too, unless it's someone else's) so none is reused
        // for the new account.
        .onChange(of: accounts.revision) { _, _ in
            dropAppleSessions()
            // A new Apple ID may be the one the handed-over certificate is for.
            certManager.importHandedOverCertificate()
        }
        // They reach Apple the way they began.
        .onChange(of: ProxySettings.shared.changes) { _, _ in dropAppleSessions() }
        // The sources are checked for updates once when SideInstaller opens,
        // as SideInstallerApp checks SideInstaller itself, so the Sources tab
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
        let install = engine.popups
        let certificates = certManager.popups.map(PopupItem.certificates)
        // The error 7460 popup's buttons go through the Certificates manager.
        // What they ran into comes above that popup, whose card is taller than
        // the screen: under it, nobody would see it.
        let certificatesFirst = install.contains(.certConflict)
        let pages = [certificatesFirst ? certificates : [],
                     install.map(PopupItem.install),
                     pairingManager.popups.map(PopupItem.pairing),
                     certificatesFirst ? [] : certificates,
                     entitlementsManager.popups.map(PopupItem.entitlements),
                     locationManager.popups.map(PopupItem.location),
                     appsManager.popups.map(PopupItem.apps),
                     (jitManager.openingFromLink.map { [.openingWithJIT($0)] } ?? []) + jitManager.popups.map(PopupItem.jit),
                     portalManager.popups.map(PopupItem.portal),
                     appleTVManager.popups.map(PopupItem.appleTV)]
        let waiting = pages.filter { $0.contains(where: blocks) }
        let others = pages.filter { !$0.contains(where: blocks) }
        return Array((waiting + others).joined())
    }

    /// Closes every popup that only informs. The ones a run is waiting on stay
    /// up, so a stray tap can't stop it; with only those up, taps do nothing.
    private var backdropTap: (() -> Void)? {
        let closable = popups.filter {
            if case .openingWithJIT = $0 { false } else { !blocks($0) }
        }
        guard !closable.isEmpty else { return nil }
        return {
            SoundEffects.play(.dismiss)
            closable.forEach(close)
        }
    }

    /// Plays the sound for popups that just came up, or for an install that
    /// just finished: an error over a success over a request for the user, when
    /// several come at once.
    private func playSound(forShown items: [PopupItem], installed: Bool) {
        var sounds = Set(items.compactMap(sound(for:)))
        if installed { sounds.insert(.success) }
        if let sound = [UISound.error, .success, .attention].first(where: sounds.contains) {
            SoundEffects.play(sound)
        }
    }

    /// What a popup sounds like as it comes up, if anything.
    private func sound(for item: PopupItem) -> UISound? {
        switch item {
        case .install(.error), .install(.certConflict), .pairing(.error),
             .certificates(.error), .entitlements(.error), .location(.error), .apps(.error),
             .jit(.error), .portal(.error), .appleTV(.error):
            .error
        case .pairing(.success), .certificates(.success), .location(.success), .apps(.success),
             .jit(.success), .portal(.success), .appleTV(.success):
            .success
        // Apple granting nothing it was asked for is a failure.
        case .entitlements(.results(_, let outcomes)):
            outcomes.contains(where: \.ok) ? .success : .error
        // A guide that comes up mid-run is what the run waits on; after one,
        // it comes with the error or the finished install, which speak for it.
        case .install(.guide):
            engine.isRunning ? .attention : nil
        // A download under way: the popup that follows it speaks.
        case .install(.storeOrder), .openingWithJIT:
            nil
        case .install(.oldCopy), .install(.newCopy):
            .success
        // Waiting on the user: a code to type, steps to follow, a go-ahead.
        case .install(.pairingCode), .install(.liveContainerImport), .install(.appIDCost), .install(.question),
             .install(.watchTrust), .install(.vpnSwitch), .install(.link), .pairing(.pairingCode),
             .pairing(.pairInSettings):
            .attention
        // It comes with the finished install, which speaks for it.
        case .install(.watchNote):
            nil
        }
    }

    /// True when a run is waiting on the popup, so closing it stops the run.
    private func blocks(_ item: PopupItem) -> Bool {
        switch item {
        case .install(let popup):    engine.blocks(popup)
        case .pairing(let popup):    pairingManager.blocks(popup)
        // The Tools pages only report; nothing waits on their popups.
        case .certificates, .entitlements, .location, .apps, .jit, .portal, .appleTV: false
        // The backdrop doesn't stop it, but its X does, without a question.
        case .openingWithJIT: false
        }
    }

    /// Has the next thing asked of Apple sign in again.
    private func dropAppleSessions() {
        engine.forgetAppleSession()
        certManager.signOut()
        entitlementsManager.signOut()
        portalManager.signOut()
        sideBySideManager.savedAccountChanged()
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
        case .install(.liveContainerImport), .install(.watchNote):
            .installFinished
        // Up on its own, waiting for the go-ahead to sign, or to act on a link.
        case .install(.appIDCost), .install(.question), .install(.watchTrust), .install(.vpnSwitch), .install(.link),
             .install(.storeOrder), .install(.oldCopy), .install(.newCopy):
            nil
        case .pairing(.pairingCode), .pairing(.pairInSettings):
            .pairingPage
        case .pairing, .certificates, .entitlements, .location, .apps, .jit, .openingWithJIT, .portal, .appleTV:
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
        case .openingWithJIT:          jitManager.stopOpeningFromLink()
        case .portal(let popup):       portalManager.closePopup(popup)
        case .appleTV(let popup):      appleTVManager.closePopup(popup)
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
        case .openingWithJIT(let name):
            PopupCard(title: L("Opening %@", name), systemImage: "bolt", tint: Theme.accent,
                      onClose: { jitManager.stopOpeningFromLink() }) {
                HStack(spacing: 12) {
                    ProgressView()
                    Text(L("With JIT on, as soon as this iPhone's debugger is ready."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        case .portal(let popup):
            toolPopup(popup, successTitle: L("Developer portal")) { portalManager.closePopup(popup) }
        case .appleTV(let popup):
            toolPopup(popup, successTitle: "Apple TV") { appleTVManager.closePopup(popup) }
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
                            .startsWithLanguage()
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
    @ObservedObject var portalManager: DeveloperPortalManager
    @ObservedObject var appsManager: SideloadedAppsManager
    @ObservedObject var sideBySideManager: SideBySideManager
    @ObservedObject var jitManager: JITManager
    @ObservedObject var appleTVManager: AppleTVManager

    @State private var showSettings = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header.cascadeItem(0)
                    LazyVGrid(columns: Self.columns, spacing: 12) {
                        NavigationLink {
                            SideBySideView(manager: sideBySideManager)
                        } label: {
                            ToolTile(image: "SideBySideLogo", title: L("Side by Side"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(1)
                        // The Pairing page generates a pairing file on-device, which
                        // needs iOS 27+. Older iOS imports it on the Install screen.
                        if Engine.deviceCanSelfPair {
                            NavigationLink {
                                PairingView(manager: pairingManager)
                            } label: {
                                ToolTile(image: "PairingLogo", title: L("Pairing"))
                            }
                            .buttonStyle(.plain, sound: .tick)
                            .cascadeItem(2)
                        }
                        NavigationLink {
                            JITView(manager: jitManager)
                        } label: {
                            ToolTile(image: "JITLogo", title: L("JIT"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(2))
                        NavigationLink {
                            CertsView(manager: certManager)
                        } label: {
                            ToolTile(image: "CertsLogo", title: L("Certificates"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(3))
                        NavigationLink {
                            EntitlementsView(manager: entitlementsManager)
                        } label: {
                            ToolTile(image: "EntitlementsLogo", title: L("Entitlements"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(4))
                        NavigationLink {
                            LocationView(manager: locationManager)
                        } label: {
                            ToolTile(image: "LocationLogo", title: L("Location spoofing"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(5))
                        NavigationLink {
                            AppsView(manager: appsManager)
                        } label: {
                            ToolTile(image: "AppsLogo", title: L("Sideloaded apps"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(6))
                        NavigationLink {
                            DeveloperPortalView(manager: portalManager, certManager: certManager,
                                                entitlementsManager: entitlementsManager)
                        } label: {
                            ToolTile(image: "PortalLogo", title: L("Developer portal"))
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(7))
                        NavigationLink {
                            AppleTVView(manager: appleTVManager)
                        } label: {
                            ToolTile(image: "AppleTVLogo", title: "Apple TV")
                        }
                        .buttonStyle(.plain, sound: .tick)
                        .cascadeItem(rowIndex(8))
                    }
                }
                // No bottom padding: the tab bar's inset already clears the last
                // row of tiles, and the extra 20pt would make a page that fits scroll.
                .padding([.horizontal, .top], 20)
                .pageColumn()
            }
            // Still unless the tiles don't all fit on the screen.
            .scrollBounceBehavior(.basedOnSize)
            .background(AppBackground())
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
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

/// One Tools menu tile: a square with the logo above the name.
private struct ToolTile: View {
    var image: String
    var title: String
    /// Shows a Beta badge in the top corner.
    var beta: Bool = false

    var body: some View {
        let logo = RoundedRectangle(cornerRadius: 16, style: .continuous)
        let tile = RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous)
        return VStack(spacing: 12) {
            LogoArt(image)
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
        }
        .cardSurface(in: tile)
        .contentShape(tile)
    }
}
