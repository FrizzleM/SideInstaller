import SwiftUI

/// The Developer portal page: the team's App IDs, provisioning profiles,
/// certificates, app groups and devices, each with a page of its own. Pushed
/// from Tools (relies on its `NavigationStack`).
struct DeveloperPortalView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: DeveloperPortalManager
    @ObservedObject var certManager: CertManager
    @ObservedObject var entitlementsManager: EntitlementsManager

    @State private var showSettings = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                loadButton.cascadeItem(1)
                // Errors show as a popup, which `RootView` lays over the app.
                lists.cascadeItem(2)
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.3), value: manager.doing)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.autoLoad() }
    }

    private var header: some View {
        BrandHeader(icon: "person.text.rectangle", image: "PortalLogo", title: L("Developer portal")) {
            if let team = certManager.teamSummary {
                StatusDot(text: team, color: Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    private var loadButton: some View {
        Button { manager.load() } label: {
            HStack(spacing: 8) {
                if let doing = manager.doing {
                    ProgressView()
                    Text(doing)
                } else {
                    Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "list.bullet.rectangle")
                        .contentTransition(.symbolEffect(.replace))
                    Text(manager.hasLoaded ? L("Refresh") : L("Load"))
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isBusy)
    }

    private var lists: some View {
        PanelCard {
            VStack(spacing: 4) {
                link(.appIDs)
                Divider().overlay(Theme.hairline)
                link(.profiles)
                Divider().overlay(Theme.hairline)
                NavigationLink { CertsView(manager: certManager) } label: {
                    PortalRow(title: L("Certificates"), systemImage: "checkmark.seal",
                              value: certManager.hasLoaded ? "\(certManager.certs.count)" : nil)
                }
                .buttonStyle(.plain, sound: .tick)
                Divider().overlay(Theme.hairline)
                link(.groups)
                Divider().overlay(Theme.hairline)
                link(.devices)
            }
        }
    }

    private func link(_ part: DeveloperPortalManager.Part) -> some View {
        NavigationLink {
            PortalListView(part: part, manager: manager, entitlementsManager: entitlementsManager)
        } label: {
            PortalRow(title: part.title, systemImage: part.systemImage,
                      value: manager.refused[part] != nil ? L("Refused") : manager.count(part).map(String.init),
                      isWarning: manager.refused[part] != nil)
        }
        .buttonStyle(.plain, sound: .tick)
    }
}

private extension DeveloperPortalManager.Part {
    var title: String {
        switch self {
        case .appIDs:   L("App IDs")
        case .profiles: L("Provisioning profiles")
        case .groups:   L("App groups")
        case .devices:  L("Devices")
        }
    }

    var systemImage: String {
        switch self {
        case .appIDs:   "app.badge.checkmark"
        case .profiles: "doc.badge.gearshape"
        case .groups:   "rectangle.3.group"
        case .devices:  "iphone"
        }
    }
}

/// A row that opens one of the lists, with how many entries it has.
private struct PortalRow: View {
    let title: String
    let systemImage: String
    var value: String?
    var isWarning = false

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .foregroundStyle(Theme.accent)
                .frame(width: 28)
            Text(title).font(.body.weight(.medium))
            Spacer(minLength: 8)
            if let value {
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(isWarning ? Theme.warning : .secondary)
            }
            Image(systemName: "chevron.forward")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Theme.muted)
        }
        .frame(minHeight: 44)
        .contentShape(Rectangle())
    }
}

// MARK: - A list

/// One of the portal's lists: what it's for, what adds to it, and its entries,
/// each with what can be done to it.
private struct PortalListView: View {
    let part: DeveloperPortalManager.Part
    @ObservedObject var manager: DeveloperPortalManager
    @ObservedObject var entitlementsManager: EntitlementsManager

    @EnvironmentObject private var loc: Localizer
    @State private var query = ""
    @State private var isAdding = false
    /// Kept here, so what Apple refused is still filled in for another try.
    @State private var draft = PortalDraft()
    @State private var deleting: PortalDeletion?
    @State private var renaming: PortalRename?
    @State private var newName = ""

    /// From this many entries on, the list can be searched.
    private static let searchableCount = 8

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                about.cascadeItem(0)
                if (manager.count(part) ?? 0) >= Self.searchableCount {
                    TextField(L("Search by name or identifier"), text: $query)
                        .startsWithLanguage()
                        .textFieldStyle(.plain)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.search)
                        .fieldBackground()
                }
                entries
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.3), value: manager.doing)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(AppBackground())
        .navigationTitle(part.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $isAdding) {
            PortalAddSheet(part: part, manager: manager, draft: $draft)
        }
        .alert(deleting?.title ?? "", isPresented: isPresented($deleting), presenting: deleting) { item in
            Button(item.confirm, role: .destructive) { delete(item) }
            Button(L("Cancel"), role: .cancel) {}
        } message: { item in
            Text(item.message)
        }
    }

    private func isPresented<T>(_ item: Binding<T?>) -> Binding<Bool> {
        Binding(get: { item.wrappedValue != nil }, set: { if !$0 { item.wrappedValue = nil } })
    }

    // MARK: What it's for

    private var about: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(aboutText)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                if let refusal = manager.refused[part] {
                    Label(L("Apple refused this list: %@", refusal), systemImage: "exclamationmark.triangle")
                        .font(.caption)
                        .foregroundStyle(Theme.negative)
                        .fixedSize(horizontal: false, vertical: true)
                }
                HStack(spacing: 8) {
                    if let addTitle {
                        Button { startAdding() } label: {
                            Label(addTitle, systemImage: "plus").frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    }
                    if part == .profiles, (manager.profiles?.count ?? 0) > 1 {
                        Button(role: .destructive) {
                            deleting = .allProfiles(manager.profiles?.count ?? 0)
                        } label: {
                            Label(L("Delete all"), systemImage: "trash").frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .tap)
                    }
                }
                .font(.subheadline.weight(.medium))
                .disabled(manager.isBusy || manager.count(part) == nil)
                if let doing = manager.doing {
                    HStack(spacing: 8) {
                        ProgressView().controlSize(.small)
                        Text(doing).font(.caption).foregroundStyle(.secondary)
                    }
                    .transition(.opacity)
                }
            }
        }
        // Here rather than beside the delete alert: one view, one alert.
        .alert(L("Rename"), isPresented: isPresented($renaming), presenting: renaming) { item in
            TextField(L("Name"), text: $newName)
            Button(L("Rename")) { rename(item) }
            Button(L("Cancel"), role: .cancel) {}
        }
    }

    private var aboutText: String {
        switch part {
        case .appIDs:
            var text = L("Each app signed for your team has one, by its bundle ID.")
            if manager.teamIsFree {
                text += " " + L("A free Apple ID gets 10 in 7 days, and each expires after 7 days.")
                if let left = manager.appIDsLeft { text += " " + L("%d left now.", left) }
            }
            return text
        case .profiles:
            return L("What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.")
        case .groups:
            return L("Apps in the same group share files. Which ones an app may use is set on its App ID.")
        case .devices:
            return L("Apps signed for your team run on these.")
        }
    }

    private var addTitle: String? {
        switch part {
        case .appIDs:   L("Register an App ID")
        case .profiles: nil
        case .groups:   L("Add an app group")
        case .devices:  L("Register a device")
        }
    }

    /// Opens the form, with this iPhone filled in when the team lacks it.
    private func startAdding() {
        if part == .devices, draft == PortalDraft(), let udid = Engine.shared.deviceUDID,
           manager.devices?.contains(where: { $0.isDevice(udid) }) == false {
            draft.identifier = udid
            draft.name = UIDevice.current.name
        }
        isAdding = true
    }

    // MARK: Entries

    /// Which app uses an App ID, or that none does; nil when it isn't known.
    private func usedBy(_ app: PortalAppID) -> String? {
        switch manager.users?.user(of: app.identifier) {
        case .app(let name): L("Used by %@", name)
        case .nobody:        L("Free: no app uses it")
        case nil:            nil
        }
    }

    private func shown(_ texts: String...) -> Bool {
        let query = query.trimmingCharacters(in: .whitespaces)
        return query.isEmpty || (manager.count(part) ?? 0) < Self.searchableCount
            || texts.contains { $0.localizedStandardContains(query) }
    }

    @ViewBuilder
    private var entries: some View {
        if manager.count(part) == 0 {
            Text(L("Nothing here yet."))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        switch part {
        case .appIDs:
            ForEach((manager.appIDs ?? []).filter { shown($0.name, $0.identifier) }) { app in
                NavigationLink {
                    PortalAppIDView(id: app.id, manager: manager, entitlementsManager: entitlementsManager)
                } label: {
                    PortalEntry(title: app.displayName, subtitle: app.identifier, detail: usedBy(app),
                                note: PortalDates.expiry(app.expires), noteColor: PortalDates.color(app.expires)) {
                        Image(systemName: "chevron.forward")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(Theme.muted)
                    }
                }
                .buttonStyle(.plain, sound: .tick)
            }
        case .profiles:
            ForEach((manager.profiles ?? []).filter { shown($0.name, $0.identifier) }) { profile in
                PortalEntry(title: profile.name, subtitle: profile.identifier,
                            note: PortalDates.expiry(profile.expires), noteColor: PortalDates.color(profile.expires)) {
                    menu {
                        Button {
                            manager.saveProfile(.profileFile(id: profile.id), name: profile.name, share: FileShare.present)
                        } label: { Label(L("Save the file"), systemImage: "square.and.arrow.up") }
                        deleteButton(.profile(profile))
                    }
                }
            }
        case .groups:
            ForEach((manager.groups ?? []).filter { shown($0.name, $0.identifier) }) { group in
                PortalEntry(title: group.name, subtitle: group.identifier) {
                    menu {
                        renameButton(.group(group), name: group.name)
                        copyButton(L("Copy the identifier"), group.identifier)
                        deleteButton(.group(group))
                    }
                }
            }
        case .devices:
            ForEach((manager.devices ?? []).filter { shown($0.name, $0.udid) }) { device in
                PortalEntry(title: device.name.isEmpty ? device.kindName : device.name, subtitle: device.udid,
                            note: device.disabled ? L("Disabled")
                                : device.isDevice(Engine.shared.deviceUDID) ? L("This iPhone") : device.kindName,
                            noteColor: device.disabled ? Theme.warning : Theme.muted) {
                    menu {
                        renameButton(.device(device), name: device.name)
                        copyButton(L("Copy the UDID"), device.udid)
                        if !device.disabled { deleteButton(.device(device)) }
                    }
                }
            }
        }
    }

    private func menu(@ViewBuilder _ items: () -> some View) -> some View {
        Menu(content: items) {
            Image(systemName: "ellipsis.circle")
                .font(.title3)
                .foregroundStyle(.secondary)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .disabled(manager.isBusy)
        .accessibilityLabel(L("Options"))
    }

    private func copyButton(_ title: String, _ text: String) -> some View {
        Button { UIPasteboard.general.string = text } label: { Label(title, systemImage: "doc.on.doc") }
    }

    private func renameButton(_ item: PortalRename, name: String) -> some View {
        Button {
            newName = name
            renaming = item
        } label: { Label(L("Rename"), systemImage: "pencil") }
    }

    private func deleteButton(_ item: PortalDeletion) -> some View {
        Button(role: .destructive) { deleting = item } label: { Label(item.confirm, systemImage: "trash") }
    }

    // MARK: Changes

    private func rename(_ item: PortalRename) {
        let name = newName.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty else { return }
        switch item {
        case .group(let group):   manager.change(.renameGroup(group, name: name), in: .groups)
        case .device(let device): manager.change(.renameDevice(device, name: name), in: .devices)
        }
    }

    private func delete(_ item: PortalDeletion) {
        switch item {
        case .appID(let app):       manager.change(.deleteAppID(id: app.id), in: .appIDs)
        case .profile(let profile): manager.change(.deleteProfile(id: profile.id), in: .profiles)
        case .allProfiles:          manager.deleteAllProfiles()
        case .group(let group):     manager.change(.deleteGroup(id: group.id), in: .groups)
        case .device(let device):   manager.change(.deleteDevice(device), in: .devices)
        }
    }
}

/// What a rename is of.
private enum PortalRename {
    case group(PortalGroup)
    case device(PortalDevice)
}

/// What a delete is of, and what it means.
private enum PortalDeletion {
    case appID(PortalAppID)
    case profile(PortalProfile)
    case allProfiles(Int)
    case group(PortalGroup)
    case device(PortalDevice)

    var title: String {
        switch self {
        case .appID:                 L("Delete this App ID?")
        case .profile:               L("Delete this profile?")
        case .allProfiles(let count): L("Delete all %d profiles?", count)
        case .group:                 L("Delete this app group?")
        case .device:                L("Remove this device?")
        }
    }

    var confirm: String {
        switch self {
        case .allProfiles: L("Delete all")
        case .device:      L("Remove")
        default:           L("Delete")
        }
    }

    var message: String {
        switch self {
        case .appID(let app):
            app.expires.isEmpty
                ? L("Its provisioning profiles go with it.")
                : L("It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.",
                    app.identifier, PortalDates.day(app.expires))
        case .profile(let profile):
            L("“%@” goes from Apple's portal. Installed apps keep opening until they expire.", profile.name)
        case .allProfiles:
            L("Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.")
        case .group(let group):
            L("Apps that share files through “%@” can't once they're signed again.", group.identifier)
        case .device(let device):
            L("Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.", device.name)
        }
    }
}

/// One entry of a list.
private struct PortalEntry<Accessory: View>: View {
    let title: String
    let subtitle: String
    var detail: String?
    var note: String?
    var noteColor: Color = Theme.muted
    @ViewBuilder var accessory: Accessory

    var body: some View {
        PanelCard {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.subheadline.weight(.medium))
                        .lineLimit(2)
                    Text(subtitle)
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                    if let detail {
                        Text(detail)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    if let note, !note.isEmpty {
                        Text(note)
                            .font(.caption)
                            .foregroundStyle(noteColor)
                    }
                }
                Spacer(minLength: 8)
                accessory
            }
        }
    }
}

/// The portal's dates: RFC 3339 text, "" where Apple gives none.
private enum PortalDates {
    static func date(_ text: String) -> Date? { SourceVersion.date(text) }

    static func day(_ text: String) -> String {
        date(text)?.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
            .locale(Localizer.locale)) ?? ""
    }

    static func expiry(_ text: String) -> String? {
        guard let date = date(text) else { return nil }
        return date < Date() ? L("Expired %@", day(text)) : L("Expires %@", day(text))
    }

    static func color(_ text: String) -> Color {
        guard let date = date(text) else { return Theme.muted }
        return date < Date() ? Theme.negative : date.timeIntervalSinceNow < 2 * 86_400 ? Theme.warning : Theme.muted
    }
}

// MARK: - Adding

/// What's typed in the form that adds an entry.
private struct PortalDraft: Equatable {
    var name = ""
    var identifier = ""
    var isTV = false
}

/// Registers an App ID or a device, or adds an app group.
private struct PortalAddSheet: View {
    let part: DeveloperPortalManager.Part
    @ObservedObject var manager: DeveloperPortalManager
    @Binding var draft: PortalDraft

    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var loc: Localizer
    @FocusState private var nameFocused: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField(L("Name"), text: $draft.name)
                        .startsWithLanguage()
                        .autocorrectionDisabled()
                        .focused($nameFocused)
                    TextField(placeholder, text: $draft.identifier)
                        .startsWithLanguage()
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .font(.body.monospaced())
                    if part == .devices {
                        Picker(L("Kind"), selection: $draft.isTV) {
                            Text(L("iPhone, iPad or Apple Watch")).tag(false)
                            Text(verbatim: "Apple TV").tag(true)
                        }
                        .redrawsWithAppColor()
                    }
                } footer: {
                    Text(isValid || draft.identifier.isEmpty ? hint : problem)
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Add"), action: add).disabled(!isValid || manager.isBusy)
                }
            }
        }
        .onAppear { nameFocused = draft.name.isEmpty }
    }

    private var title: String {
        switch part {
        case .appIDs, .profiles: L("Register an App ID")
        case .groups:            L("Add an app group")
        case .devices:           L("Register a device")
        }
    }

    private var placeholder: String {
        switch part {
        case .appIDs, .profiles: "com.example.app"
        case .groups:            "group.com.example.app"
        case .devices:           "UDID"
        }
    }

    private var isValid: Bool {
        switch part {
        case .appIDs, .profiles: PortalRules.isBundleID(draft.identifier)
        case .groups:            PortalRules.isGroupID(draft.identifier)
        case .devices:           PortalRules.isUDID(draft.identifier)
        }
    }

    private var hint: String {
        switch part {
        case .appIDs, .profiles: L("The bundle ID the app is signed with.")
        case .groups:            L("The identifier apps use for the group. It starts with “group.”.")
        case .devices:           L("The device's UDID, as a computer shows it in Finder or iTunes.")
        }
    }

    private var problem: String {
        switch part {
        case .appIDs, .profiles: L("A bundle ID looks like com.example.app: letters, digits, dots and hyphens.")
        case .groups:            L("An app group's identifier starts with “group.”, like group.com.example.app.")
        case .devices:           L("That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.")
        }
    }

    private func add() {
        let identifier = draft.identifier.trimmingCharacters(in: .whitespacesAndNewlines)
        let typed = draft.name.trimmingCharacters(in: .whitespaces)
        let request: PortalRequest
        switch part {
        case .appIDs, .profiles:
            request = .addAppID(identifier: identifier, name: typed.isEmpty ? identifier : typed)
        case .groups:
            request = .addGroup(identifier: identifier, name: typed.isEmpty ? identifier : typed)
        case .devices:
            request = .addDevice(udid: identifier, name: typed.isEmpty ? "Device" : typed, tv: draft.isTV)
        }
        // Emptied only once Apple took it.
        manager.change(request, in: part) { draft = PortalDraft() }
        dismiss()
    }
}

// MARK: - An App ID

/// An App ID: its profile, its capabilities (added on the Entitlements page)
/// and its app groups. Those it has are only in its profile, so they're read
/// there, on a tap, before others are put in their place.
private struct PortalAppIDView: View {
    let id: String
    @ObservedObject var manager: DeveloperPortalManager
    @ObservedObject var entitlementsManager: EntitlementsManager

    @EnvironmentObject private var loc: Localizer
    @Environment(\.dismiss) private var dismiss
    @State private var confirmsDelete = false
    /// The groups ticked, once any was changed.
    @State private var picked: Set<String>?

    private var app: PortalAppID? { manager.appIDs?.first { $0.id == id } }

    /// The groups it has now: none with the capability off, unknown until read
    /// with it on.
    private var current: [String]? {
        guard let app else { return nil }
        return manager.assigned[id] ?? (app.grouped ? nil : [])
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let app {
                    details(app).cascadeItem(0)
                    capabilities(app).cascadeItem(1)
                    appGroups(app).cascadeItem(2)
                }
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.3), value: manager.doing)
        }
        .background(AppBackground())
        .navigationTitle(app?.displayName ?? "")
        .navigationBarTitleDisplayMode(.inline)
        // Deleted, or gone from the list since.
        .onChange(of: app == nil) { _, isGone in if isGone { dismiss() } }
    }

    private func details(_ app: PortalAppID) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                LabeledContent(L("Bundle ID"), value: app.identifier)
                LabeledContent(L("App ID"), value: app.id)
                if !app.expires.isEmpty {
                    LabeledContent(L("Expires"), value: PortalDates.day(app.expires))
                }
                switch manager.users?.user(of: app.identifier) {
                case .app(let name): LabeledContent(L("Used by"), value: name)
                case .nobody:        LabeledContent(L("Used by"), value: L("No app on this iPhone"))
                case nil:            EmptyView()
                }
                HStack(spacing: 8) {
                    Button {
                        manager.saveProfile(.appProfileFile(appID: app.id), name: app.identifier,
                                            share: FileShare.present)
                    } label: {
                        Label(L("Save profile"), systemImage: "square.and.arrow.up").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    Button(role: .destructive) { confirmsDelete = true } label: {
                        Label(L("Delete"), systemImage: "trash").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .tap)
                }
                .font(.subheadline.weight(.medium))
                .disabled(manager.isBusy)
                if let doing = manager.doing {
                    HStack(spacing: 8) {
                        ProgressView().controlSize(.small)
                        Text(doing).font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            .font(.subheadline)
        }
        .alert(PortalDeletion.appID(app).title, isPresented: $confirmsDelete) {
            Button(L("Delete"), role: .destructive) { manager.change(.deleteAppID(id: app.id), in: .appIDs) }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(PortalDeletion.appID(app).message)
        }
    }

    private func capabilities(_ app: PortalAppID) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("Capabilities"), systemImage: "checkmark.seal")
                Text(app.capabilities.isEmpty ? L("None on.") : app.capabilities.joined(separator: ", "))
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
                NavigationLink {
                    EntitlementsView(manager: entitlementsManager)
                } label: {
                    Text(L("Add capabilities")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tick)
            }
        }
    }

    private func appGroups(_ app: PortalAppID) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: L("App groups"), systemImage: "rectangle.3.group")
                if let groups = manager.groups, !groups.isEmpty {
                    if let current {
                        groupPicker(app, groups, current: current)
                    } else {
                        note(L("It has app groups on. Apple tells which only in its profile."))
                        Button { manager.readGroups(of: app) } label: {
                            Text(L("Read its app groups")).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                        .disabled(manager.isBusy)
                    }
                } else {
                    note(manager.groups == nil ? L("Your team's app groups aren't loaded.")
                                               : L("Your team has no app groups yet. Add one under App groups."))
                }
            }
        }
    }

    private func note(_ text: String) -> some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    @ViewBuilder
    private func groupPicker(_ app: PortalAppID, _ groups: [PortalGroup], current: [String]) -> some View {
        let ticked = picked ?? Set(current)
        note(L("Saving puts these in place of the ones it has."))
        ForEach(groups) { group in
            Toggle(isOn: Binding(get: { ticked.contains(group.identifier) },
                                 set: { isOn in
                                     var next = ticked
                                     if isOn { next.insert(group.identifier) } else { next.remove(group.identifier) }
                                     picked = next
                                 })) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(group.name).font(.subheadline.weight(.medium))
                    Text(group.identifier)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
        }
        Button {
            manager.setGroups(groups.filter { ticked.contains($0.identifier) }, of: app)
            picked = nil
        } label: {
            Text(L("Save"))
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isBusy || ticked == Set(current))
    }
}

// MARK: - Sharing a file

/// Offers a file to Files, AirDrop or another app, then deletes it and the
/// temporary folder it's alone in.
enum FileShare {
    @MainActor
    static func present(_ file: URL) {
        let folder = file.deletingLastPathComponent()
        // A popup or an alert may still be animating away.
        var top = UIApplication.shared.topViewController
        while let leaving = top, leaving.isBeingDismissed { top = leaving.presentingViewController }
        guard let top else {
            try? FileManager.default.removeItem(at: folder)
            return
        }
        let sheet = UIActivityViewController(activityItems: [file], applicationActivities: nil)
        sheet.completionWithItemsHandler = { _, _, _, _ in try? FileManager.default.removeItem(at: folder) }
        // On iPad the share sheet is a popover and needs an anchor.
        sheet.popoverPresentationController?.sourceView = top.view
        sheet.popoverPresentationController?.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.midY,
                                                                 width: 0, height: 0)
        top.present(sheet, animated: true)
    }
}
