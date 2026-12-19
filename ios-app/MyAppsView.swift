import SwiftUI

// MARK: - What SideInstaller installed

/// The apps SideInstaller installed, by the bundle ID they have on the device
/// (isideload's `<bundle id>.<team id>`), so My apps can tell them from apps
/// other tools installed. Each read of the device forgets the ones that are
/// gone.
enum InstalledAppsLedger {
    /// Bundle ID → when SideInstaller installed it.
    private static let key = "installedApps"

    private static func all(_ defaults: UserDefaults) -> [String: Date] {
        defaults.dictionary(forKey: key)?.compactMapValues { $0 as? Date } ?? [:]
    }

    /// The bundle IDs SideInstaller installed.
    static func installed(_ defaults: UserDefaults = .standard) -> Set<String> {
        Set(all(defaults).keys)
    }

    /// Notes an app SideInstaller has just installed. `flush` writes it out at
    /// once, for when this process is about to end (SideInstaller replacing
    /// itself).
    static func record(_ bundleID: String, flush: Bool = false, defaults: UserDefaults = .standard) {
        var apps = all(defaults)
        apps[bundleID] = Date()
        defaults.set(apps, forKey: key)
        if flush { defaults.synchronize() }
    }

    /// Forgets the apps that aren't among `onDevice` any more.
    static func keep(_ onDevice: Set<String>, defaults: UserDefaults = .standard) {
        let apps = all(defaults)
        let kept = apps.filter { onDevice.contains($0.key) }
        if kept.count != apps.count { defaults.set(kept, forKey: key) }
    }
}

/// Which listed apps are SideInstaller's own. Static, so it's tested without
/// a device.
enum MyApps {
    /// The apps SideInstaller recorded installing, and, from before it kept a
    /// record, the ones it can sign again from an IPA it holds that carry the
    /// team suffix its signing adds.
    static func select(_ entries: [SideloadedAppStatus], recorded: Set<String>,
                       refreshable: [RefreshJob]) -> [SideloadedAppStatus] {
        let signedHere = Set(refreshable.filter { job in
            guard let team = job.teamID, !team.isEmpty else { return false }
            return job.bundleID.hasSuffix("." + team)
        }.map(\.bundleID))
        return entries.filter { recorded.contains($0.id) || signedHere.contains($0.id) }
    }

    /// Whose icon an installed app gets: SideInstaller's builds by their
    /// bundle ID, anything else a custom IPA's plain tile.
    static func source(of bundleID: String) -> InstallSource {
        InstallSource.allCases.first { source in
            source.pairingBundleIDBase.map { bundleID == $0 || bundleID.hasPrefix($0 + ".") } ?? false
        } ?? .custom
    }
}

// MARK: - View

/// The My apps tab: the apps SideInstaller installed that are still on this
/// iPhone, with how long each has left, refreshed one at a time or all
/// together. It's Tools › Sideloaded apps' list cut to SideInstaller's own,
/// from the same manager, so both pages show the same read and the same
/// refresh.
struct MyAppsView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// Observed for `installProgress` during a refresh.
    @Environment(Engine.self) private var engine
    @ObservedObject var manager: SideloadedAppsManager

    @State private var showSettings = false
    @State private var confirmRefresh = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var search: ToolsSearchState
    @State private var expiringOnly = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if MultiAppearanceStore.shared.selection == .graphite {
                        modernLibrary
                    } else {
                        header.cascadeItem(0)
                        actions.cascadeItem(1)
                        searchControls
                        list
                    }
                }
                .padding(MultiAppearanceStore.shared.selection == .classic ? 20 : 16)
                .pageColumn()
                .animation(SpatialMotion.animation(reduceMotion), value: manager.entries)
                .animation(SpatialMotion.animation(reduceMotion), value: manager.isWorking)
                .animation(SpatialMotion.animation(reduceMotion), value: manager.jobs)
                .animation(SpatialMotion.animation(reduceMotion), value: manager.refreshable)
            }
            .scrollDismissesKeyboard(.interactively)
            .scrollBounceBehavior(.basedOnSize)
            .background(AppBackground())
            .navigationTitle(MultiAppearanceStore.shared.selection == .graphite ? L("My apps") : "")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
            .onAppear { manager.autoLoadMine() }
            .alert(L("Refresh all apps?"), isPresented: $confirmRefresh) {
                Button(L("Refresh all")) { manager.refreshMine() }
                Button(L("Cancel"), role: .cancel) { }
            } message: {
                let jobs = manager.mineRefreshable
                Text(jobs.count == 1
                     ? L("%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.",
                         jobs.first?.name ?? "")
                     : L("%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.",
                         jobs.count))
            }
        }
    }

    private var modernLibrary: some View {
        let mine = manager.mine
        let expiring = mine.filter { [.expired, .critical].contains(ExpiryUrgency.of($0.current)) }
        let visible = filteredApps
        return VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 0) {
                MultiStat(value: manager.hasLoaded ? String(mine.count) : "—", title: "Installed", icon: "square.grid.2x2", color: Theme.accent)
                Divider().frame(height: 34)
                MultiStat(value: manager.hasLoaded ? String(expiring.count) : "—", title: "Needs refresh", icon: "clock", color: Theme.warning)
                Divider().frame(height: 34)
                MultiStat(value: String(manager.mineRefreshable.count), title: "Refreshable", icon: "arrow.clockwise", color: Theme.positive)
            }
            .padding(.vertical, 4)
            .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.cardRadius))
            actions
            searchControls
            if !manager.hasLoaded && manager.isWorking && mine.isEmpty {
                VStack(spacing: 0) {
                    ForEach(0..<3) { index in
                        SpatialSkeletonRow()
                        if index < 2 { Divider().padding(.leading, 60) }
                    }
                }
                .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.cardRadius))
                .transition(reduceMotion ? .identity : .opacity)
                .accessibilityLabel(L("Reading the device"))
            } else if visible.isEmpty && manager.hasLoaded && !manager.isWorking {
                if mine.isEmpty { emptyState }
                else { Text("No matching apps").foregroundStyle(.secondary).frame(maxWidth: .infinity).padding() }
            } else {
                VStack(spacing: 0) {
                    ForEach(Array(visible.enumerated()), id: \.element.id) { index, item in
                        row(item)
                        if index < visible.count - 1 { Divider().padding(.leading, 60) }
                    }
                }
                .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.cardRadius))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
            }
        }
    }
    private var searchControls: some View {
        ToolsSearchDock(search: $search, placeholder: "Search your apps") {
            SpatialPillPicker(selection: $expiringOnly,
                              options: [(L("All apps"), false), (L("Needs refresh"), true)],
                              accessibilityTitle: L("Filter apps"), motionKey: "apps.filter")
        }
    }

    private var filteredApps: [SideloadedAppStatus] {
        manager.mine.filter { item in
            (!expiringOnly || [.expired, .critical].contains(ExpiryUrgency.of(item.current))) &&
            search.matches(item.app.name + " " + item.id + " " + (item.app.version ?? ""))
        }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "square.grid.2x2", image: "AppsLogo", title: L("My apps")) {
            let mine = manager.mine
            if manager.hasLoaded && !mine.isEmpty {
                let expiring = mine.filter { [.expired, .critical].contains(ExpiryUrgency.of($0.current)) }.count
                StatusDot(text: expiring > 0
                             ? (expiring == 1 ? L("%d app needs refreshing", expiring)
                                              : L("%d apps need refreshing", expiring))
                             : (mine.count == 1 ? L("%d app", mine.count) : L("%d apps", mine.count)),
                          color: expiring > 0 ? Theme.warning : Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    // MARK: Actions

    /// Refresh all and Reload once the list is read (Cancel and what the
    /// refresh is doing while it runs), Load apps before.
    @ViewBuilder
    private var actions: some View {
        let refreshable = manager.mineRefreshable
        VStack(spacing: 8) {
            if manager.isRefreshing {
                Button { } label: {
                    HStack(spacing: 8) {
                        ProgressView()
                        Text(manager.refreshStatus ?? L("Getting ready")).lineLimit(1)
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(true)
                // Only the install step reports progress.
                if engine.installProgress > 0, engine.installProgress < 1 {
                    ProgressView(value: engine.installProgress).tint(Theme.accent)
                }
                Button(role: .cancel) { manager.cancelRefresh() } label: {
                    Text(L("Cancel")).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.large)
            } else if manager.hasLoaded && !refreshable.isEmpty {
                let layout = MultiAppearanceStore.shared.selection == .classic
                    ? AnyLayout(VStackLayout(spacing: 8))
                    : AnyLayout(HStackLayout(spacing: 8))
                layout {
                Button { confirmRefresh = true } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                        Text(L("Refresh all"))
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(manager.isWorking)
                Button { manager.load() } label: {
                    loadLabel(spinner: Theme.accent).frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.large)
                .disabled(manager.isWorking)
                }
            } else {
                Button { manager.load() } label: { loadLabel(spinner: .white) }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(manager.isWorking)
            }
            // How the last refresh went, once one has.
            if MultiAppearanceStore.shared.selection == .classic || manager.refreshSummary != nil {
                Text((manager.isRefreshing ? nil : manager.refreshSummary)
                     ?? L("Apps on a free Apple ID last seven days. Refreshing one starts its seven days again."))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func loadLabel(spinner: Color) -> some View {
        HStack(spacing: 8) {
            if manager.isWorking {
                ProgressView().tint(spinner)
                Text(L("Reading the device"))
            } else {
                SpatialIcon(symbol: manager.hasLoaded ? "arrow.clockwise" : "iphone.and.arrow.forward")
                Text(manager.hasLoaded ? L("Reload") : L("Load apps"))
            }
        }
    }

    // MARK: List

    @ViewBuilder
    private var list: some View {
        let mine = manager.mine
        let visible = filteredApps
        if manager.hasLoaded && mine.isEmpty && !manager.isWorking {
            emptyState
                .transition(.cardAppear)
                .cascadeItem(2)
        } else if visible.isEmpty && manager.hasLoaded && !manager.isWorking {
            Text(L("No matching apps")).foregroundStyle(.secondary).frame(maxWidth: .infinity).padding()
        } else if !visible.isEmpty {
            // Enumerated so rows redraw on a language change.
            ForEach(Array(visible.enumerated()), id: \.element.id) { idx, status in
                row(status).cascadeItem(2 + idx)
            }
        }
    }

    private func row(_ status: SideloadedAppStatus) -> some View {
        let profile = status.current
        let urgency = ExpiryUrgency.of(profile)
        let job = manager.jobs.first { $0.bundleID == status.id }
        let refreshable = manager.job(for: status.id) != nil
        let content = VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 12) {
                    InstalledAppArtwork(status: status, ipa: manager.job(for: status.id)?.ipa)
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Text(status.app.name)
                                .font(.subheadline.weight(.medium))
                                .lineLimit(2)
                                .layoutPriority(1)
                            if let version = status.app.version, !version.isEmpty {
                                Text(version)
                                    .font(.caption)
                                    .foregroundStyle(Theme.muted)
                                    .lineLimit(1)
                            }
                        }
                        HStack(spacing: 6) {
                            Image(systemName: urgency.symbol)
                            Text(ExpiryUrgency.text(for: profile))
                        }
                        .font(.caption)
                        .foregroundStyle(urgency.color)
                    }
                    Spacer(minLength: 8)
                    trailing(job: job, status: status, refreshable: refreshable)
                }
                if case let .failed(message)? = job?.state {
                    Text(message)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                } else if !refreshable {
                    Text(L("Its IPA is gone. Install it again to refresh it."))
                        .font(.caption2)
                        .foregroundStyle(Theme.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
        }
        return Group {
            if MultiAppearanceStore.shared.selection == .graphite {
                content.padding(.horizontal, 12).padding(.vertical, 11)
            } else {
                PanelCard { content }
            }
        }
    }

    /// The row's Refresh button, or how its refresh is going while one runs.
    @ViewBuilder
    private func trailing(job: RefreshJob?, status: SideloadedAppStatus, refreshable: Bool) -> some View {
        switch manager.isRefreshing ? job?.state : nil {
        case .pending?:
            Text(L("Waiting"))
                .font(.caption2.weight(.medium))
                .foregroundStyle(.secondary)
        case .working?:
            ProgressView().controlSize(.small)
        case .done?:
            Image(systemName: "checkmark.circle")
                .foregroundStyle(Theme.positive)
                .accessibilityLabel(L("Done"))
        default:
            if refreshable {
                Button { manager.refresh(bundleID: status.id) } label: {
                    Text(L("Refresh"))
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .controlSize(.small)
                .disabled(manager.isRefreshing || manager.isWorking)
            } else if case .failed? = job?.state {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(Theme.negative)
                    .accessibilityLabel(L("Failed"))
            }
        }
    }

    private var emptyState: some View {
        PanelCard {
            VStack(spacing: 8) {
                Image(systemName: "square.grid.2x2")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.muted)
                Text(L("No apps yet"))
                    .font(.headline)
                Text(L("Apps SideInstaller installs show up here, with how long they have left."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
    }
}

// Read only the app icon from its already-local IPA. No network or device
// access is required. Asset-catalog-only icons get a named fallback.
struct InstalledAppArtwork: View {
    let status: SideloadedAppStatus
    let ipa: URL?
    @State private var decoded: UIImage?
    var body: some View {
        Group {
            if status.id == Bundle.main.bundleIdentifier {
                BundledLogo.image("AppLogo").logoArt()
            } else if let decoded {
                Image(uiImage: decoded).logoArt()
            } else if MyApps.source(of: status.id) != .custom {
                AppIconTile(source: MyApps.source(of: status.id), side: 44)
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 12).fill(Theme.raised)
                    Text(String(status.app.name.prefix(1)).uppercased())
                        .font(.title3.weight(.semibold)).foregroundStyle(Theme.accent)
                }
            }
        }
        .frame(width: 44, height: 44)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .accessibilityHidden(true)
        .task(id: ipa) {
            decoded = nil
            guard status.id != Bundle.main.bundleIdentifier, let ipa else { return }
            let data = await Task.detached(priority: .utility) {
                LocalIPAIcon.data(at: ipa)
            }.value
            guard !Task.isCancelled, let data else { return }
            decoded = UIImage(data: data)
        }
    }
}

enum LocalIPAIcon {
    static func data(at url: URL) -> Data? {
        guard let files = IPALibrary.archiveFiles(at: url),
              let plist = files.first(where: {
                  let p = $0.path.split(separator: "/")
                  return p.count == 3 && p[0] == "Payload" && p[1].hasSuffix(".app") && p[2] == "Info.plist"
              }), plist.size < 4 * 1024 * 1024,
              let raw = IPALibrary.contents(of: plist, in: url),
              let info = (try? PropertyListSerialization.propertyList(from: raw, format: nil)) as? [String: Any]
        else { return nil }
        let primary = (info["CFBundleIcons"] as? [String: Any])?["CFBundlePrimaryIcon"] as? [String: Any]
        let declared = (primary?["CFBundleIconFiles"] as? [String] ?? [])
            + (info["CFBundleIconFiles"] as? [String] ?? [])
            + [primary?["CFBundleIconName"] as? String, info["CFBundleIconFile"] as? String].compactMap { $0 }
        let stems = declared.map { ($0 as NSString).deletingPathExtension.lowercased() }
        let prefix = String(plist.path.dropLast("Info.plist".count))
        let icons = files.filter { file in
            guard file.path.hasPrefix(prefix), file.size > 0, file.size < 4 * 1024 * 1024 else { return false }
            let name = String(file.path.dropFirst(prefix.count)).lowercased()
            guard !name.contains("/"), name.hasSuffix(".png") else { return false }
            let stem = (name as NSString).deletingPathExtension
            return stems.contains { stem == $0 || stem.hasPrefix($0 + "@") || stem.hasPrefix($0 + "~") }
                || stem.hasPrefix("appicon") || stem == "icon" || stem.hasPrefix("icon@")
        }.sorted { $0.size > $1.size }
        for icon in icons.prefix(8) {
            if let data = IPALibrary.contents(of: icon, in: url) { return data }
        }
        return nil
    }
}
