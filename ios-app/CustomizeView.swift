import SwiftUI
import PhotosUI
import UniformTypeIdentifiers

/// A custom IPA for the Customize sheet to show: one about to be installed,
/// or one Side by Side will install on another iPhone.
struct CustomizeRequest: Identifiable, Equatable {
    let id = UUID()
    let ipa: URL
    /// Where the choices are kept.
    var store: IPACustomizationStore = .installs
    var purpose: Purpose = .install

    enum Purpose {
        /// The Install tab: Install saves and starts the run, signed with the
        /// active Apple ID shown on the sheet.
        case install
        /// Side by Side: Save keeps the choices for its run, which signs with
        /// the Apple ID picked there.
        case save
    }

    /// The app goes onto an Apple TV (Tools › Apple TV).
    var isForAppleTV: Bool { store == .appleTV }
    /// The app goes onto another iPhone (Side by Side), not this one.
    var isForAnotherIPhone: Bool { purpose == .save && !store.forKnownBuilds && !isForAppleTV }
}

/// The Customize sheet: before a custom IPA is signed, change its icon, name,
/// bundle ID and version, leave out frameworks, extensions and injected
/// libraries, inject tweaks, sign in extra entitlements, and set the
/// Info.plist switches Feather offers. Install saves the choices for the app's
/// bundle ID (`IPACustomizationStore`), so a refresh or a newer copy is signed
/// the same way, and starts the run.
struct CustomizeView: View {
    let request: CustomizeRequest

    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @EnvironmentObject private var accounts: AccountStore
    @Environment(\.dismiss) private var dismiss

    @State private var contents: IPAContents?
    @State private var unreadable = false
    @State private var choices = IPACustomization()
    /// A new icon, when one is picked; nil keeps the app's own.
    @State private var icon: UIImage?
    @State private var showIconFile = false
    @State private var showPhotos = false
    @State private var photo: PhotosPickerItem?
    @State private var showAlternates = false
    @State private var saveError: String?
    /// Tweak files, saved ones and new picks, in the order they load.
    @State private var tweaks: [URL] = []
    /// The entitlements file signed in, saved or newly picked.
    @State private var entitlements: URL?

    /// True when Reset has something to undo.
    private var changesSomething: Bool {
        !choices.changesNothing || icon != nil || !tweaks.isEmpty || entitlements != nil
    }

    var body: some View {
        NavigationStack {
            Group {
                if let contents {
                    form(contents)
                } else if unreadable {
                    unreadableNote
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .background(AppBackground())
            .navigationTitle(L("Customize"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { dismiss() }
                }
                if contents != nil {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button(L("Reset")) {
                            choices = IPACustomization()
                            icon = nil
                            tweaks = []
                            entitlements = nil
                        }
                        .disabled(!changesSomething)
                    }
                }
            }
        }
        .task { await load() }
        .sheet(isPresented: $showIconFile) {
            FileImporterRepresentableView(allowedContentTypes: [.image]) { urls in
                guard let url = urls.first,
                      let image = UIImage(contentsOfFile: url.path) else { return }
                icon = image
            }
            .ignoresSafeArea()
        }
        .sheet(isPresented: $showAlternates) {
            if let contents { AlternateIconsSheet(icons: contents.alternateIcons) { icon = $0 } }
        }
        .photosPicker(isPresented: $showPhotos, selection: $photo, matching: .images)
        .onChange(of: photo) { _, item in
            guard let item else { return }
            Task {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    icon = image
                }
                photo = nil
            }
        }
        .alert(L("Couldn't save the changes"),
               isPresented: Binding(get: { saveError != nil }, set: { if !$0 { saveError = nil } })) {
            Button(L("OK"), role: .cancel) { saveError = nil }
        } message: {
            Text(saveError ?? "")
        }
    }

    // MARK: Loading

    private func load() async {
        let ipa = request.ipa
        let read = await Task.detached(priority: .userInitiated) { IPAContents.read(ipa) }.value
        guard let read else {
            unreadable = true
            return
        }
        let store = request.store, id = read.info.bundleID
        if let saved = store.load(bundleID: id)?.resolved(for: read.info) {
            choices = saved
            if saved.hasIcon { icon = store.icon(bundleID: id) }
            tweaks = store.tweaks(bundleID: id, saved)
            entitlements = store.entitlements(bundleID: id, saved)
        }
        if !offersCopies(of: read.info) { choices.liveContainerCopy = nil }
        withAnimation(.smooth(duration: 0.25)) { contents = read }
    }

    /// When the IPA can't be read, it still installs, as it is.
    private var unreadableNote: some View {
        VStack(spacing: 16) {
            Image(systemName: "shippingbox")
                .font(.largeTitle)
                .foregroundStyle(Theme.muted)
            Text(L("SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is."))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button(request.purpose == .install ? L("Install as it is") : L("Done")) { start() }
                .buttonStyle(PrimaryButtonStyle())
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: Form

    private func form(_ contents: IPAContents) -> some View {
        Form {
            if offersCopies(of: contents.info) { copies }
            customization(contents)
            if request.purpose == .install { signing(contents) }
            if request.isForAppleTV, extensions > 0 { appleTVSigning }
            advanced(contents)
        }
        .scrollContentBackground(.hidden)
        .safeAreaInset(edge: .bottom) {
            Button { install(contents) } label: {
                HStack(spacing: 8) {
                    switch request.purpose {
                    case .install:
                        Image(systemName: "square.and.arrow.down")
                        Text(L("Install %@", name(contents)))
                            .lineLimit(1)
                    case .save:
                        Image(systemName: "checkmark")
                        Text(L("Save"))
                    }
                }
            }
            .buttonStyle(PrimaryButtonStyle())
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .background(Theme.page.opacity(0.92).ignoresSafeArea())
        }
    }

    /// LiveContainer can go on as an extra copy of itself: on this iPhone, and
    /// signed with an Apple ID, whose app groups let it share its apps.
    private func offersCopies(of info: IPALibrary.AppInfo) -> Bool {
        info.bundleID == LiveContainerCopy.original && !request.isForAnotherIPhone && !request.isForAppleTV
            && !engine.signsWithImportedCertificate
    }

    private var copies: some View {
        Section {
            Picker(L("Install as"), selection: $choices.liveContainerCopy) {
                Text(verbatim: "LiveContainer").tag(LiveContainerCopy?.none)
                ForEach(LiveContainerCopy.allCases) { copy in
                    Text(verbatim: copy.name).tag(Optional(copy))
                }
            }
        } footer: {
            Text(L("LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows."))
        }
    }

    /// What the app is called once it's installed.
    private func name(_ contents: IPAContents) -> String {
        choices.liveContainerCopy?.name ?? choices.name ?? contents.info.name
    }

    private func customization(_ contents: IPAContents) -> some View {
        Section {
            HStack(spacing: 16) {
                if request.isForAppleTV {
                    // Its icon is layers in an asset catalog, not a picture that
                    // can be swapped.
                    Image(systemName: "appletv")
                        .font(.title)
                        .foregroundStyle(Theme.accent)
                        .frame(width: 44)
                } else if choices.liveContainerCopy == nil {
                    iconMenu(contents)
                } else {
                    // The icon LiveContainer ships for its copies is a grey one.
                    CustomizedIcon(image: contents.icon, side: 64).grayscale(1)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(name(contents))
                        .font(.headline)
                        .lineLimit(1)
                    Text(request.ipa.lastPathComponent)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            .padding(.vertical, 4)

            if let copy = choices.liveContainerCopy {
                // Its own: they're what tells it from LiveContainer.
                LabeledContent(L("Name"), value: copy.name)
                LabeledContent(L("Identifier"), value: copy.bundleID)
            } else {
                NavigationLink {
                    ValueEditor(title: L("Name"), original: contents.info.name, value: $choices.name,
                                capitalization: .words)
                } label: {
                    LabeledContent(L("Name"), value: choices.name ?? contents.info.name)
                }
                NavigationLink {
                    ValueEditor(title: L("Identifier"), original: contents.info.bundleID, value: $choices.bundleID,
                                isValid: Self.isBundleID,
                                footer: { identifierFooter($0, original: contents.info.bundleID) })
                } label: {
                    LabeledContent(L("Identifier"), value: choices.bundleID ?? contents.info.bundleID)
                }
            }
            NavigationLink {
                ValueEditor(title: L("Version"), original: contents.info.version ?? "",
                            value: $choices.version, keyboard: .numbersAndPunctuation)
            } label: {
                LabeledContent(L("Version"), value: choices.version ?? contents.info.version ?? L("Unknown"))
            }
        } header: {
            Text(L("Customization"))
        }
    }

    /// The icon, which opens the ways to change it.
    private func iconMenu(_ contents: IPAContents) -> some View {
        Menu {
            if !contents.alternateIcons.isEmpty {
                Button(L("Alternate icons"), systemImage: "app.dashed") { showAlternates = true }
            }
            Button(L("Choose from Files"), systemImage: "folder") { showIconFile = true }
            Button(L("Choose from Photos"), systemImage: "photo") { showPhotos = true }
            if icon != nil {
                Divider()
                Button(L("Use the app's own icon"), systemImage: "arrow.uturn.backward") { icon = nil }
            }
        } label: {
            ZStack(alignment: .bottomTrailing) {
                CustomizedIcon(image: icon ?? contents.icon, side: 64)
                Image(systemName: "pencil.circle.fill")
                    .font(.title3)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(Theme.onFill, Theme.fill)
                    .offset(x: 6, y: 6)
            }
        }
        .accessibilityLabel(L("Change icon"))
    }

    private func identifierFooter(_ text: String, original: String) -> String {
        // An imported certificate's profile decides the ID, and uses no App IDs.
        if request.purpose == .install, let imported = SigningIdentityStore.shared.selected {
            let id = text.isEmpty ? original : text
            var lines = [L("Signed with your certificate, it installs as %@.", imported.info.bundleID(for: id))]
            if text != original {
                lines.append(L("A new identifier installs a separate copy of the app, with its own data."))
            }
            return lines.joined(separator: " ")
        }
        // Side by Side signs with an Apple ID picked later.
        let team = request.purpose == .install
            ? engine.signingTeamID ?? accounts.team(for: accounts.activeAppleID)?.teamId : nil
        let id = text.isEmpty ? original : text
        var lines = [team.map { L("Signing adds your team ID, so it installs as %@.", "\(id).\($0)") }
                     ?? L("Signing adds your team ID to the end, as with every app SideInstaller installs.")]
        if text != original {
            lines.append(L("A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs."))
        }
        return lines.joined(separator: " ")
    }

    /// Letters, digits, hyphens and dots, as Apple allows in a bundle ID.
    static func isBundleID(_ text: String) -> Bool {
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-."))
        return !text.isEmpty && text.unicodeScalars.allSatisfy { $0.isASCII && allowed.contains($0) }
            && !text.hasPrefix(".") && !text.hasSuffix(".") && !text.contains("..")
    }

    // MARK: Signing

    @ViewBuilder
    private func signing(_ contents: IPAContents) -> some View {
        // An imported certificate's profile is for the app alone.
        let hasWatchApp = contents.hasWatchApp && !engine.signsWithImportedCertificate
        let hasExtensions = extensions > 0 && !engine.signsWithImportedCertificate
        Section {
            if accounts.accounts.count > 1 {
                Menu {
                    ForEach(accounts.accounts) { account in
                        Button {
                            accounts.activate(account)
                        } label: {
                            if accounts.isActive(account) {
                                Label(account.appleID, systemImage: "checkmark")
                            } else {
                                Text(account.appleID)
                            }
                        }
                    }
                } label: {
                    HStack {
                        signingAccount
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.footnote.weight(.medium))
                            .foregroundStyle(.secondary)
                    }
                    .contentShape(Rectangle())
                }
                .tint(.primary)
                .disabled(engine.savedAccountInUse)
            } else {
                signingAccount
            }
            if hasWatchApp {
                Toggle(L("Install on Apple Watch"), isOn: $choices.installsOnWatch)
            }
            if hasExtensions {
                Toggle(L("An App ID for each extension"), isOn: $choices.extensionIDs)
            }
        } header: {
            Text(L("Signing"))
        } footer: {
            if hasWatchApp {
                Text(L("Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own."))
            }
            if hasExtensions { extensionIDsNote }
        }
    }

    private var extensionIDsNote: Text {
        Text(extensions == 1
             ? L("An App ID for its extension takes one more of yours. Only for an app that's refused without it.")
             : L("An App ID for each extension takes %d more of yours. Only for an app that's refused without them.", extensions))
    }

    /// How an app for an Apple TV is signed.
    private var appleTVSigning: some View {
        Section {
            Toggle(L("An App ID for each extension"), isOn: $choices.extensionIDs)
        } header: {
            Text(L("Signing"))
        } footer: {
            extensionIDsNote
        }
    }

    /// How many extensions the app keeps. A copy of LiveContainer has none.
    private var extensions: Int {
        guard choices.liveContainerCopy == nil else { return 0 }
        return (contents?.plugIns ?? []).filter { $0.name.hasSuffix(".appex") && !choices.removedFiles.contains($0.path) }.count
    }

    /// The Apple ID that signs, its team, and how long what it signs lasts.
    private var signingAccount: some View {
        let team = accounts.team(for: accounts.activeAppleID)
        return VStack(alignment: .leading, spacing: 6) {
            Text(accounts.active?.appleID ?? L("No Apple ID"))
                .font(.subheadline.weight(.semibold))
                .lineLimit(1)
                .truncationMode(.middle)
            if let team {
                Text(team.named)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            if let lasts = team.flatMap(lifetime) {
                Label(lasts, systemImage: "clock")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.positive)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(Theme.positive.opacity(0.14), in: Capsule())
            }
        }
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func lifetime(_ team: DeveloperTeam) -> String? {
        switch team.kind {
        case .free:    L("Lasts 7 days")
        case .paid:    L("Lasts a year")
        case .unknown: nil
        }
    }

    // MARK: Advanced

    private func advanced(_ contents: IPAContents) -> some View {
        Section {
            DisclosureGroup(L("Modify")) {
                NavigationLink {
                    DylibsPage(contents: contents, removed: $choices.removedDylibs)
                } label: {
                    LabeledContent(L("Existing dylibs"), value: count(contents.dylibs.count, removed: choices.removedDylibs.count))
                }
                NavigationLink {
                    BundleItemsPage(contents: contents, removed: $choices.removedFiles)
                } label: {
                    LabeledContent(L("Frameworks & PlugIns"),
                                   value: count(contents.frameworks.count + contents.plugIns.count,
                                                removed: choices.removedFiles.count))
                }
                NavigationLink {
                    TweaksPage(files: $tweaks, intoExtensions: $choices.injectIntoExtensions,
                               hasExtensions: !contents.plugIns.isEmpty)
                } label: {
                    LabeledContent(L("Tweaks"), value: "\(tweaks.count)")
                }
                NavigationLink {
                    EntitlementsPage(file: $entitlements)
                } label: {
                    LabeledContent(L("Entitlements"), value: entitlements == nil ? L("Value|None") : L("From a file"))
                }
            }
            NavigationLink {
                PropertiesPage(contents: contents, choices: $choices, isForAppleTV: request.isForAppleTV)
            } label: {
                Text(L("Properties"))
            }
        } header: {
            Text(L("Advanced"))
        }
    }

    /// "12", or "9 of 12" once some are left out.
    private func count(_ total: Int, removed: Int) -> String {
        removed == 0 ? "\(total)" : L("%d of %d", total - removed, total)
    }

    // MARK: Install

    private func install(_ contents: IPAContents) {
        var saved = choices
        saved.versionReplaces = contents.info.version
        saved.hasIcon = icon != nil
        saved.hasEntitlements = entitlements != nil
        saved.tweaks = tweaks.map(\.lastPathComponent)
        saved = saved.resolved(for: contents.info)
        do {
            try request.store.save(saved, icon: icon, tweaks: tweaks, entitlements: entitlements,
                                   bundleID: contents.info.bundleID)
        } catch {
            saveError = error.localizedDescription
            return
        }
        let target = request.isForAppleTV ? " for the Apple TV" : request.isForAnotherIPhone ? " for Side by Side" : ""
        engine.log(saved.changesNothing
                   ? "Customize: \(contents.info.name) installs as it is\(target)."
                   : "Customize: \(contents.info.name) is changed before signing\(target); the changes are kept for \(contents.info.bundleID).")
        start()
    }

    private func start() {
        switch request.purpose {
        case .install: engine.startCustomizedInstall()
        case .save:    dismiss()
        }
    }
}

// MARK: - Pieces

/// An app icon as the Home Screen rounds it, or a plain tile without one.
struct CustomizedIcon: View {
    let image: UIImage?
    var side: CGFloat = 64

    var body: some View {
        let tile = RoundedRectangle(cornerRadius: side * 23 / 86, style: .continuous)
        Group {
            if let image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    Rectangle().fill(Theme.raised)
                    Image(systemName: InstallSource.custom.iconSymbol)
                        .font(.system(size: side * 0.45, weight: .medium))
                        .foregroundStyle(Theme.muted)
                }
            }
        }
        .frame(width: side, height: side)
        .clipShape(tile)
        .overlay(tile.strokeBorder(Theme.hairline, lineWidth: 1))
    }
}

/// One text value on its own page, saved with Save; saving the app's own
/// value clears the change.
private struct ValueEditor: View {
    let title: String
    let original: String
    @Binding var value: String?
    var capitalization: TextInputAutocapitalization = .never
    var keyboard: UIKeyboardType = .asciiCapable
    var isValid: (String) -> Bool = { !$0.isEmpty }
    var footer: ((String) -> String)?

    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @FocusState private var focused: Bool

    private var trimmed: String { text.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        Form {
            Section {
                TextField(original, text: $text)
                    .startsWithLanguage()
                    .textInputAutocapitalization(capitalization)
                    .autocorrectionDisabled()
                    .keyboardType(keyboard)
                    .focused($focused)
                    .submitLabel(.done)
                    .onSubmit(save)
            } footer: {
                if let footer { Text(footer(trimmed)) }
            }
            if value != nil {
                Section {
                    Button(L("Use the app's own: %@", original)) {
                        value = nil
                        dismiss()
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Save"), action: save)
                    .disabled(!isValid(trimmed) || trimmed == (value ?? original))
            }
        }
        .onAppear {
            text = value ?? original
            focused = true
        }
    }

    private func save() {
        guard isValid(trimmed) else { return }
        value = trimmed == original ? nil : trimmed
        dismiss()
    }
}

/// The app's alternate icons, to pick one as its icon.
private struct AlternateIconsSheet: View {
    let icons: [IPAContents.AlternateIcon]
    let pick: (UIImage) -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(icons) { icon in
                Button {
                    pick(icon.image)
                    dismiss()
                } label: {
                    HStack(spacing: 12) {
                        CustomizedIcon(image: icon.image, side: 40)
                        Text(icon.name)
                            .foregroundStyle(.primary)
                    }
                    .padding(.vertical, 2)
                }
                .tint(.primary)
            }
            .navigationTitle(L("Alternate icons"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Done")) { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

/// Switches for what's in a list: on keeps an entry, off leaves it out.
private func keepBinding(_ entry: String, in removed: Binding<[String]>) -> Binding<Bool> {
    Binding(
        get: { !removed.wrappedValue.contains(entry) },
        set: { keep in
            if keep {
                removed.wrappedValue.removeAll { $0 == entry }
            } else if !removed.wrappedValue.contains(entry) {
                removed.wrappedValue.append(entry)
            }
        })
}

/// Frameworks and extensions, each with a switch to leave it out.
private struct BundleItemsPage: View {
    let contents: IPAContents
    @Binding var removed: [String]

    var body: some View {
        Form {
            if contents.frameworks.isEmpty && contents.plugIns.isEmpty {
                Text(L("This app has no frameworks or extensions."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            if !contents.frameworks.isEmpty {
                Section(L("Frameworks")) {
                    ForEach(contents.frameworks) { row($0) }
                }
            }
            if !contents.plugIns.isEmpty {
                Section {
                    ForEach(contents.plugIns) { row($0) }
                } header: {
                    Text(L("PlugIns"))
                } footer: {
                    Text(L("Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs."))
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(L("Frameworks & PlugIns"))
        .navigationBarTitleDisplayMode(.inline)
    }

    private func row(_ item: IPAContents.Item) -> some View {
        Toggle(isOn: keepBinding(item.path, in: $removed)) {
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .lineLimit(1)
                    .truncationMode(.middle)
                Text(Localizer.size(item.size))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

/// The libraries the app's executable loads from inside the app, each with
/// a switch to take its load command out.
private struct DylibsPage: View {
    let contents: IPAContents
    @Binding var removed: [String]

    var body: some View {
        Form {
            Section {
                if contents.dylibs.isEmpty {
                    Text(L("The app loads nothing of its own."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                ForEach(contents.dylibs, id: \.self) { path in
                    Toggle(isOn: keepBinding(path, in: $removed)) {
                        Text(path)
                            .font(.footnote.monospaced())
                            .lineLimit(2)
                            .truncationMode(.middle)
                    }
                }
            } footer: {
                Text(L("Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening."))
            }
            Section {
                Text(L("%d system libraries aren't shown.", contents.systemDylibCount))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("Hidden"))
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(L("Existing dylibs"))
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// Info.plist switches, as Feather's Properties page has them.
private struct PropertiesPage: View {
    let contents: IPAContents
    @Binding var choices: IPACustomization
    /// Only the look and the minimum tvOS mean anything there.
    var isForAppleTV = false

    var body: some View {
        Form {
            Section(L("General")) {
                Picker(selection: $choices.appearance) {
                    Text(L("Default")).tag(IPACustomization.Appearance.standard)
                    Text(L("Light")).tag(IPACustomization.Appearance.light)
                    Text(L("Dark")).tag(IPACustomization.Appearance.dark)
                } label: {
                    Label(L("Appearance"), systemImage: "paintpalette")
                }
                Picker(selection: $choices.minimumOS) {
                    Text(contents.minimumOS.map { L("Default (%@)", $0) } ?? L("Default"))
                        .tag(String?.none)
                    ForEach(IPACustomization.minimumOSChoices, id: \.self) { version in
                        Text(verbatim: "\(isForAppleTV ? "tvOS" : "iOS") \(version)").tag(Optional(version))
                    }
                } label: {
                    Label(isForAppleTV ? L("Minimum tvOS") : L("Minimum iOS"), systemImage: "ruler")
                }
            }
            if !isForAppleTV { iPhoneProperties }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(L("Properties"))
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private var iPhoneProperties: some View {
        Section(L("App features")) {
            toggle(L("Show its files in Files"), "folder", $choices.filesAppAccess)
            toggle(L("Document browser"), "doc.on.doc", $choices.documentBrowser)
            toggle(L("ProMotion (120 Hz)"), "speedometer", $choices.proMotion)
            toggle(L("Game Mode"), "gamecontroller", $choices.gameMode)
            toggle(L("iPad full screen"), "ipad.landscape", $choices.iPadFullScreen)
        }

        if contents.hasURLSchemes {
            Section {
                toggle(L("Remove URL schemes"), "link", $choices.removeURLSchemes)
            } header: {
                Text(L("Removal"))
            } footer: {
                Text(L("Links meant for the app stop opening it."))
            }
        }

        Section {
            toggle(L("Rename translations too"), "character.bubble", $choices.renameTranslations)
        } footer: {
            Text(L("A new name is written over the app's translated names as well, which the Home Screen shows first."))
        }

        Section {
            Picker(selection: $choices.liquidGlass) {
                Text(L("Default")).tag(IPACustomization.LiquidGlass.standard)
                Text(L("Off")).tag(IPACustomization.LiquidGlass.off)
                Text(L("On")).tag(IPACustomization.LiquidGlass.on)
            } label: {
                Label(L("Liquid Glass"), systemImage: "drop")
            }
        } header: {
            Text(L("Experiments"))
        } footer: {
            Text(L("Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes."))
        }
    }

    private func toggle(_ title: String, _ symbol: String, _ isOn: Binding<Bool>) -> some View {
        Toggle(isOn: isOn) {
            Label(title, systemImage: symbol)
        }
    }
}

/// Moves a file the picker copied in to a folder of its own, where it stays
/// until the sheet saves it (Application Support) or the system clears tmp.
private func stagePick(_ url: URL) -> URL? {
    let fm = FileManager.default
    let folder = fm.temporaryDirectory
        .appendingPathComponent("customize-picks/\(UUID().uuidString)", isDirectory: true)
    let target = folder.appendingPathComponent(url.lastPathComponent)
    do {
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        do { try fm.moveItem(at: url, to: target) } catch { try fm.copyItem(at: url, to: target) }
        return target
    } catch {
        return nil
    }
}

/// Tweaks to inject: each file, what it brings, and a switch for extensions.
private struct TweaksPage: View {
    @Binding var files: [URL]
    @Binding var intoExtensions: Bool
    let hasExtensions: Bool

    @State private var showImporter = false
    @State private var states: [URL: TweakState] = [:]

    private enum TweakState: Equatable {
        case reading
        case ready(TweakInjector.Summary)
        case failed(String)
    }

    private static let types: [UTType] = [
        UTType(filenameExtension: "deb"), UTType(filenameExtension: "dylib"), .framework,
    ].compactMap { $0 }

    var body: some View {
        Form {
            Section {
                ForEach(files, id: \.self) { row($0) }
                    .onDelete { files.remove(atOffsets: $0) }
                    .onMove { files.move(fromOffsets: $0, toOffset: $1) }
                Button {
                    showImporter = true
                } label: {
                    Label(L("Add a tweak"), systemImage: "plus")
                }
            } footer: {
                Text(L("A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken."))
            }
            if hasExtensions, !files.isEmpty {
                Section {
                    Toggle(isOn: $intoExtensions) {
                        Label(L("Inject into extensions too"), systemImage: "puzzlepiece.extension")
                    }
                } footer: {
                    Text(L("Widgets, share sheets and the app's other extensions load the tweaks as well."))
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(L("Tweaks"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if files.count > 1 { EditButton() }
        }
        .sheet(isPresented: $showImporter) {
            FileImporterRepresentableView(allowedContentTypes: Self.types, allowsMultipleSelection: true) { urls in
                for url in urls {
                    guard let staged = stagePick(url) else { continue }
                    files.removeAll { $0.lastPathComponent == staged.lastPathComponent }
                    files.append(staged)
                }
            }
            .ignoresSafeArea()
        }
        .task(id: files) { await readSummaries() }
    }

    private func row(_ file: URL) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: symbol(for: file))
                .font(.title3)
                .foregroundStyle(Theme.accent)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 3) {
                Text(file.lastPathComponent)
                    .lineLimit(1)
                    .truncationMode(.middle)
                switch states[file] ?? .reading {
                case .reading:
                    Text(L("Reading…"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                case .ready(let summary):
                    Text(L("Loads %@", summary.loads.joined(separator: ", ")))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                    if summary.libraries > 0 {
                        Text(summary.libraries == 1 ? L("Brings 1 more library")
                                                    : L("Brings %d more libraries", summary.libraries))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    if summary.needsSubstrate {
                        Text(L("Hooks with Substrate, so ElleKit is added"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    if !summary.missing.isEmpty {
                        Label(L("Needs %@, which no tweak here adds, so the app may not open.",
                                summary.missing.map { ($0 as NSString).lastPathComponent }.joined(separator: ", ")),
                              systemImage: "exclamationmark.triangle")
                            .font(.caption)
                            .foregroundStyle(Theme.warning)
                    }
                case .failed(let message):
                    Label(message, systemImage: "exclamationmark.triangle")
                        .font(.caption)
                        .foregroundStyle(Theme.warning)
                }
            }
        }
        .padding(.vertical, 2)
    }

    private func symbol(for file: URL) -> String {
        switch file.pathExtension.lowercased() {
        case "deb":       "shippingbox"
        case "framework": "square.stack.3d.up"
        default:          "puzzlepiece"
        }
    }

    /// Reads what each new file brings, off the main thread.
    private func readSummaries() async {
        for file in files where states[file] == nil {
            states[file] = .reading
            let state = await Task.detached(priority: .userInitiated) { () -> TweakState in
                do { return .ready(try TweakInjector.summary(of: file)) }
                catch { return .failed(error.localizedDescription) }
            }.value
            states[file] = state
        }
    }
}

/// An entitlements file signed in on top of the provisioning profile's, and
/// what's in it.
private struct EntitlementsPage: View {
    @Binding var file: URL?

    @State private var showImporter = false
    @State private var entries: [Entry] = []
    @State private var pickError: String?

    private struct Entry: Identifiable {
        let key: String
        let value: String
        var id: String { key }
    }

    private static let types: [UTType] = [
        .propertyList, .xml, UTType(filenameExtension: "entitlements"), UTType(filenameExtension: "xcent"),
    ].compactMap { $0 }

    var body: some View {
        Form {
            Section {
                if let file {
                    Label(file.lastPathComponent, systemImage: "doc.text")
                        .lineLimit(1)
                        .truncationMode(.middle)
                    Button(L("Choose another file")) { showImporter = true }
                    Button(L("Remove"), role: .destructive) { self.file = nil }
                } else {
                    Button {
                        showImporter = true
                    } label: {
                        Label(L("Choose an entitlements file"), systemImage: "doc.badge.plus")
                    }
                }
                if let pickError {
                    Label(pickError, systemImage: "exclamationmark.triangle")
                        .font(.footnote)
                        .foregroundStyle(Theme.warning)
                }
            } footer: {
                Text(L("Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few."))
            }
            if file != nil, !entries.isEmpty {
                Section(L("In this file")) {
                    ForEach(entries) { entry in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(entry.key)
                                .font(.footnote.monospaced())
                                .lineLimit(2)
                                .truncationMode(.middle)
                            Text(entry.value)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(3)
                        }
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppBackground())
        .navigationTitle(L("Entitlements"))
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showImporter) {
            FileImporterRepresentableView(allowedContentTypes: Self.types) { urls in
                guard let url = urls.first else { return }
                guard Self.read(url) != nil, let staged = stagePick(url) else {
                    pickError = L("%@ isn't a list of entitlements.", url.lastPathComponent)
                    return
                }
                pickError = nil
                file = staged
            }
            .ignoresSafeArea()
        }
        .onAppear(perform: reload)
        .onChange(of: file) { _, _ in reload() }
    }

    private func reload() {
        entries = (file.flatMap(Self.read) ?? [:])
            .map { Entry(key: $0.key, value: Self.describe($0.value)) }
            .sorted { $0.key < $1.key }
    }

    static func read(_ url: URL) -> [String: Any]? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return (try? PropertyListSerialization.propertyList(from: data, format: nil)) as? [String: Any]
    }

    private static func describe(_ value: Any) -> String {
        switch value {
        case let flag as Bool:
            return flag ? "true" : "false"
        case let text as String:
            return text
        case let list as [Any]:
            let strings = list.compactMap { $0 as? String }
            return strings.count == list.count && !strings.isEmpty
                ? strings.joined(separator: ", ") : list.count == 1 ? L("1 item") : L("%d items", list.count)
        case let dict as [String: Any]:
            return dict.count == 1 ? L("1 key") : L("%d keys", dict.count)
        default:
            return "\(value)"
        }
    }
}
