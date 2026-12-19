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

/// Display ordering only; refreshing always keeps its existing manager order.
enum MyAppsSort: String, CaseIterable {
    case original = "Default order"
    case nameAscending = "Name A–Z"
    case nameDescending = "Name Z–A"
    case expirySoonest = "Expiry soonest"
    case expiryLatest = "Expiry latest"

    func ordered<T>(_ items: [T], key: (T) -> MyAppsSortKey) -> [T] {
        guard self != .original else { return items }
        return items.sorted { precedes(key($0), key($1)) }
    }

    private func precedes(_ a: MyAppsSortKey, _ b: MyAppsSortKey) -> Bool {
        switch self {
        case .original:
            return false
        case .nameAscending, .nameDescending:
            let comparison = a.name.localizedStandardCompare(b.name)
            if comparison != .orderedSame {
                return self == .nameAscending ? comparison == .orderedAscending : comparison == .orderedDescending
            }
        case .expirySoonest, .expiryLatest:
            // Unknown dates are always last in either expiry direction.
            if let aDate = a.expiry, let bDate = b.expiry {
                if aDate != bDate {
                    return self == .expirySoonest ? aDate < bDate : aDate > bDate
                }
            } else if (a.expiry == nil) != (b.expiry == nil) {
                return a.expiry != nil
            }
        }
        let comparison = a.name.localizedStandardCompare(b.name)
        if comparison != .orderedSame { return comparison == .orderedAscending }
        return a.id < b.id
    }
}

struct MyAppsSortKey {
    let id: String
    let name: String
    let expiry: Date?
}

/// The My apps tab: the apps SideInstaller installed that are still on this
/// iPhone, with how long each has left, refreshed one at a time or all
/// together. It's Tools › Sideloaded apps' list cut to SideInstaller's own,
/// from the same manager, so both pages show the same read and the same
/// refresh.
struct MyAppsView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: SideloadedAppsManager
    @ObservedObject private var renewal = AutoRenewalManager.shared

    @State private var showSettings = false
    @State private var confirmRefresh = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var search: ToolsSearchState
    @State private var expiringOnly = false
    @AppStorage("multi.apps.sort") private var sort: MyAppsSort = .original

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    if MultiAppearanceStore.shared.selection == .graphite {
                        modernLibrary
                    } else {
                        header.cascadeItem(0)
                        actions.cascadeItem(1)
                        list
                        refreshOptions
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
            .navigationTitle(L("My apps"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if search.hasQuery {
                    ToolbarItem(placement: .principal) {
                        NavigationSearchQuery(search: $search, open: openSearch)
                    }
                }
                settingsToolbarItem(isPresented: $showSettings, search: openSearch)
            }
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
        let expiring = mine.filter { ExpiryUrgency.of($0.current).needsRefresh }
        let visible = filteredApps
        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 0) {
                compactStat(manager.hasLoaded ? String(mine.count) : "—", title: "Installed", color: Theme.accent)
                Divider().frame(height: 26)
                compactStat(manager.hasLoaded ? String(expiring.count) : "—", title: "Needs refresh", color: Theme.warning)
                Divider().frame(height: 26)
                compactStat(String(manager.mineRefreshable.count), title: "Refreshable", color: Theme.positive)
            }
            .padding(.vertical, 8)
            .background(Theme.card, in: RoundedRectangle(cornerRadius: 12))
            actions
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
            refreshOptions
        }
    }
    private func compactStat(_ value: String, title: String, color: Color) -> some View {
        VStack(spacing: 3) {
            Text(value)
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(color)
            Text(L(title)).font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 4)
        .accessibilityElement(children: .combine)
    }

    private func openSearch() {
        SoundEffects.play(.tick)
        withAnimation(SpatialMotion.animation(reduceMotion)) { search.open() }
    }

    private var filteredApps: [SideloadedAppStatus] {
        let visible = manager.mine.filter { item in
            (!expiringOnly || ExpiryUrgency.of(item.current).needsRefresh) &&
            search.matches(item.app.name + " " + item.id + " " + (item.app.version ?? ""))
        }
        return sort.ordered(visible) { item in
            MyAppsSortKey(id: item.id, name: item.app.name, expiry: item.current?.expirationDate)
        }
    }

    private var filterMenu: some View {
        Menu {
            Picker(L("Filter apps"), selection: $expiringOnly) {
                Text(L("All apps")).tag(false)
                Text(L("Needs refresh")).tag(true)
            }
        } label: {
            toolbarMenuLabel(icon: "line.3.horizontal.decrease", title: "Filter", selected: expiringOnly)
        }
        .accessibilityLabel(L("Filter apps"))
        .accessibilityValue(L(expiringOnly ? "Needs refresh" : "All apps"))
    }

    private var sortMenu: some View {
        Menu {
            Picker(L("Sort by"), selection: $sort) {
                ForEach(MyAppsSort.allCases, id: \.self) { option in
                    Text(L(option.rawValue)).tag(option)
                }
            }
        } label: {
            toolbarMenuLabel(icon: "arrow.up.arrow.down", title: "Sort", selected: sort != .original)
        }
        .accessibilityLabel(L("Sort by"))
        .accessibilityValue(L(sort.rawValue))
    }

    private func toolbarMenuLabel(icon: String, title: String, selected: Bool) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon).font(.system(size: 15, weight: .medium))
            Text(L(title)).font(.system(size: 10, weight: .medium))
        }
        .frame(width: 44, height: 44)
        .foregroundStyle(selected ? Theme.accent : Color.primary)
        .background(selected ? Theme.accent.opacity(0.12) : Theme.control, in: RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(selected ? Theme.accent.opacity(0.35) : Theme.hairline, lineWidth: 0.5))
        .contentShape(Rectangle())
    }

    private func compactActionLabel(_ title: String, icon: String, primary: Bool, busy: Bool = false) -> some View {
        HStack(spacing: 5) {
            if busy {
                ProgressView().controlSize(.small).tint(primary ? .white : Theme.accent)
            } else {
                Image(systemName: icon).font(.system(size: 14, weight: .semibold))
            }
            Text(L(title)).font(.system(size: 13, weight: .semibold)).lineLimit(1).minimumScaleFactor(0.75)
        }
        .foregroundStyle(primary ? Color.white : Color.primary)
        .padding(.horizontal, 6)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(primary ? Theme.blue : Theme.control, in: RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(primary ? Color.clear : Theme.hairline, lineWidth: 0.5))
        .contentShape(Rectangle())
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "square.grid.2x2", image: "AppsLogo", title: L("My apps")) {
            let mine = manager.mine
            if manager.hasLoaded && !mine.isEmpty {
                let expiring = mine.filter { ExpiryUrgency.of($0.current).needsRefresh }.count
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

    /// The same refresh surface expands across the row while signing is
    /// running. The Cancel action is part of that surface, not a second row.
    @ViewBuilder
    private var actions: some View {
        let refreshable = manager.mineRefreshable
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                if manager.isRefreshing || (manager.hasLoaded && !refreshable.isEmpty) {
                    refreshAction
                }
                if !manager.isRefreshing {
                    // The global toolbar reload replaces the duplicate gray
                    // Reload button. Keep initial loading available before
                    // the device inventory has been read for the first time.
                    if !manager.hasLoaded {
                        Button { manager.load() } label: {
                            compactActionLabel("Load apps", icon: "iphone.and.arrow.forward",
                                               primary: true, busy: manager.isWorking)
                        }
                        .buttonStyle(SpatialPlainButtonStyle(), sound: .tap)
                        .disabled(manager.isWorking)
                        .opacity(manager.isWorking ? 0.7 : 1)
                    } else if refreshable.isEmpty {
                        Spacer(minLength: 0)
                    }
                    filterMenu
                    sortMenu
                }
            }
            .animation(SpatialMotion.animation(reduceMotion), value: manager.isRefreshing)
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

    /// Count processed jobs, including failed ones: this is batch progress,
    /// not the number of successful renewals. The spinner covers work within
    /// an app where the existing signing pipeline has no fractional progress.
    private var refreshFraction: CGFloat {
        guard !manager.jobs.isEmpty else { return 0 }
        let completed = manager.jobs.filter {
            switch $0.state {
            case .done, .failed: return true
            case .pending, .working: return false
            }
        }.count
        return CGFloat(completed) / CGFloat(manager.jobs.count)
    }

    private var stoppingRefresh: Bool {
        manager.refreshStatus == L("Stopping after this app")
    }

    private var refreshProgressTitle: String {
        if stoppingRefresh { return L("Stopping after this app") }
        if let index = manager.jobs.firstIndex(where: { $0.state == .working }) {
            return L("Refreshing %d of %d", index + 1, manager.jobs.count)
        }
        return manager.refreshStatus ?? L("Getting ready")
    }

    private var refreshAction: some View {
        let running = manager.isRefreshing
        let shape = RoundedRectangle(cornerRadius: 10)
        return ZStack(alignment: .leading) {
            shape.fill(Theme.control)
            GeometryReader { proxy in
                shape.fill(Theme.blue)
                    .frame(width: proxy.size.width * (running ? refreshFraction : 1))
                    .animation(SpatialMotion.animation(reduceMotion), value: refreshFraction)
            }
            if running {
                HStack(spacing: 0) {
                    HStack(spacing: 8) {
                        ProgressView().controlSize(.small).tint(.white)
                        Text(refreshProgressTitle)
                            .font(.system(size: 13, weight: .semibold))
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 12)
                    .padding(.trailing, 6)
                    .accessibilityValue("\(Int(refreshFraction * 100))%")
                    Button(role: .cancel) { manager.cancelRefresh() } label: {
                        Text(L("Cancel"))
                            .font(.system(size: 13, weight: .semibold))
                            .lineLimit(1)
                            .padding(.horizontal, 12)
                            .frame(minWidth: 66, minHeight: 44)
                            .foregroundStyle(.white)
                            .background(Theme.navy.opacity(0.45))
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(SpatialPlainButtonStyle(), sound: .tap)
                    .disabled(stoppingRefresh)
                    .opacity(stoppingRefresh ? 0.55 : 1)
                }
                .frame(minHeight: 44)
            } else {
                Button { confirmRefresh = true } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.system(size: 14, weight: .semibold))
                        Text(L("Refresh all"))
                            .font(.system(size: 13, weight: .semibold))
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(SpatialPlainButtonStyle(), sound: .tap)
                .disabled(manager.isWorking)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 44, maxHeight: 44)
        .clipShape(shape)
        .overlay(shape.strokeBorder(running ? Theme.hairline : Color.clear, lineWidth: 0.5))
        .opacity(!running && manager.isWorking ? 0.55 : 1)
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
                    InstalledAppArtwork(status: status, ipa: manager.job(for: status.id)?.ipa, side: 52)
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
                        Text(remainingText(profile))
                            .font(.subheadline)
                            .foregroundStyle(urgency.color)
                            .lineLimit(1)
                            .accessibilityLabel(ExpiryUrgency.text(for: profile))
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
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.system(size: 19, weight: .medium))
                        .foregroundStyle(.primary)
                        .frame(width: 44, height: 44)
                        .background(Theme.control, in: Circle())
                        .overlay(Circle().strokeBorder(Theme.hairline, lineWidth: 0.5))
                        .contentShape(Circle())
                }
                .buttonStyle(SpatialPlainButtonStyle(), sound: .tap)
                .accessibilityLabel(L("Refresh") + " " + status.app.name)
                .disabled(manager.isRefreshing || manager.isWorking)
            } else if case .failed? = job?.state {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(Theme.negative)
                    .accessibilityLabel(L("Failed"))
            }
        }
    }

    private func remainingText(_ profile: ProvisioningProfile?) -> String {
        guard let profile, let days = profile.daysRemaining else { return L("No matching profile") }
        if profile.isExpired || days < 0 { return L("Expired") }
        if days == 0 { return L("Expires today") }
        if days == 1 { return L("1 day remaining") }
        return L("%d days remaining", days)
    }

    private var refreshOptions: some View {
        VStack(spacing: 0) {
            Toggle(isOn: Binding(get: { renewal.enabled }, set: { renewal.setEnabled($0) })) {
                Label(L("Auto Refresh"), systemImage: "arrow.triangle.2.circlepath")
                    .font(.subheadline.weight(.medium))
            }
            .tint(Theme.positive)
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            Divider().padding(.leading, 14).padding(.trailing, 14)
            NavigationLink {
                refreshHistory
            } label: {
                HStack {
                    Label(L("Refresh History"), systemImage: "clock")
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Image(systemName: "chevron.right").font(.footnote.weight(.semibold)).foregroundStyle(.secondary)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 14)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        }
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 12))
    }

    private struct HistoryEntry: Identifiable {
        let report: RenewalReport
        let automatic: Bool
        var id: UUID { report.id }
    }

    private var refreshHistory: some View {
        let reports = (manager.manualRefreshHistory.map { HistoryEntry(report: $0, automatic: false) }
            + renewal.reports.map { HistoryEntry(report: $0, automatic: true) })
            .filter { !$0.report.isNoOp }
            .sorted { $0.report.date > $1.report.date }
        return ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if reports.isEmpty {
                    ContentUnavailableView {
                        Label(L("No refresh history"), systemImage: "clock.arrow.circlepath")
                    } description: {
                        Text(L("Refresh attempts and app-by-app results will appear here."))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 32)
                }
                ForEach(reports) { entry in
                    historyCard(entry)
                }
            }
            .padding(16)
            .pageColumn()
            .frame(maxWidth: .infinity)
        }
        .background(AppBackground())
        .navigationTitle(L("Refresh History"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .topBarTrailing) { AppReloadButton() } }
    }

    private func historyCard(_ entry: HistoryEntry) -> some View {
        let report = entry.report
        let successCount = report.details.filter { $0.hasSuffix(": Renewed") }.count
        let succeeded = !report.details.isEmpty && successCount == report.details.count && !report.inProgress
        let tint = report.inProgress ? Theme.accent : (succeeded ? Theme.positive : Theme.warning)
        let icon = report.inProgress ? "clock.arrow.circlepath" : (succeeded ? "checkmark.circle" : "exclamationmark.circle")
        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center, spacing: 10) {
                Image(systemName: icon).font(.system(size: 22, weight: .medium))
                    .foregroundStyle(tint)
                    .frame(width: 38, height: 38)
                    .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                VStack(alignment: .leading, spacing: 3) {
                    Text(entry.automatic ? L("Automatic refresh") : L("Manual refresh"))
                        .font(.subheadline.weight(.semibold))
                    Text(report.date.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 4)
                if !report.details.isEmpty {
                    Text("\(successCount)/\(report.details.count)")
                        .font(.subheadline.weight(.semibold).monospacedDigit())
                        .foregroundStyle(tint)
                }
            }
            Text(report.summary)
                .font(.subheadline)
                .foregroundStyle(.primary)
            if !report.details.isEmpty {
                Divider()
                ForEach(Array(report.details.enumerated()), id: \.offset) { _, detail in
                    let completed = detail.hasSuffix(": Renewed")
                    let waiting = detail.hasSuffix(": Waiting") || detail.hasSuffix(": Renewing (not yet verified)")
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: completed ? "checkmark.circle.fill" : (waiting ? "clock" : "exclamationmark.circle"))
                            .foregroundStyle(completed ? Theme.positive : (waiting ? Theme.muted : Theme.warning))
                        Text(detail)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .font(.footnote)
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.cardRadius))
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
    var side: CGFloat = 44
    @State private var decoded: UIImage?
    var body: some View {
        Group {
            if status.id == Bundle.main.bundleIdentifier {
                BundledLogo.image("AppLogo").logoArt()
            } else if let decoded {
                Image(uiImage: decoded).logoArt()
            } else if MyApps.source(of: status.id) != .custom {
                AppIconTile(source: MyApps.source(of: status.id), side: side)
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 12).fill(Theme.raised)
                    Text(String(status.app.name.prefix(1)).uppercased())
                        .font(.title3.weight(.semibold)).foregroundStyle(Theme.accent)
                }
            }
        }
        .frame(width: side, height: side)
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
