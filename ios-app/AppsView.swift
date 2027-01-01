import SwiftUI

// MARK: - Models

/// One provisioning profile, decoded from the CMS blob misagent returns.
///
/// The CMS signature isn't verified (the device already trusts installed
/// profiles). The plist payload is found by scanning the blob, as StikDebug
/// does, rather than using `CMSDecoder`.
struct ProvisioningProfile: Identifiable, Equatable {

    /// Apple's name for the App ID the profile was issued against, e.g.
    /// "SideStore" — not the app's display name, though they usually match.
    let appIDName: String
    /// The full `TEAMID.bundle.id` from the profile's entitlements. This is the
    /// App ID as the developer portal knows it, and may end in `*`.
    let applicationIdentifier: String
    let teamName: String
    let uuid: String
    let creationDate: Date?
    let expirationDate: Date?
    /// Entitlements granted by the profile, as a plist dictionary.
    let entitlements: [String: Any]
    /// The signing certificates the profile trusts, DER-encoded.
    let developerCertificates: [Data]
    /// The UDIDs the profile lists.
    let provisionedDevices: [String]
    /// True for a profile that covers any device, as an enterprise one does.
    let provisionsAllDevices: Bool
    /// True for one Apple issued to a free Apple ID.
    let isFreeTeams: Bool

    var id: String { uuid }

    /// Compares identity only (UUID and expiry); `[String: Any]` isn't `Equatable`.
    static func == (lhs: ProvisioningProfile, rhs: ProvisioningProfile) -> Bool {
        lhs.uuid == rhs.uuid && lhs.expirationDate == rhs.expirationDate
    }

    /// The bundle ID without the team prefix:
    /// `A1B2C3D4E5.com.example.app` → `com.example.app`.
    var bundleIdentifier: String {
        guard let dot = applicationIdentifier.firstIndex(of: ".") else {
            return applicationIdentifier
        }
        return String(applicationIdentifier[applicationIdentifier.index(after: dot)...])
    }

    /// The team prefix on its own, or nil when the identifier has no prefix.
    var teamIdentifier: String? {
        guard let dot = applicationIdentifier.firstIndex(of: ".") else { return nil }
        return String(applicationIdentifier[..<dot])
    }

    /// The team as a list row names it, "Ann (A1B2C3D4E5)", with whichever of
    /// the two the profile has; nil with neither.
    var teamLabel: String? {
        switch (teamName.isEmpty, teamIdentifier) {
        case (false, let id?): "\(teamName) (\(id))"
        case (false, nil):     teamName
        case (true, let id):   id
        }
    }

    /// True when the App ID is a wildcard (ends in `*`).
    var isWildcard: Bool { applicationIdentifier.hasSuffix("*") }

    /// True for an App Store distribution profile, the kind TestFlight builds
    /// carry. Nothing can be sideloaded with one, so the page leaves it out.
    var isAppStoreDistribution: Bool { entitlements["beta-reports-active"] as? Bool == true }

    /// Calendar days until expiry (1 = tomorrow); negative once expired.
    var daysRemaining: Int? { expirationDate.flatMap(ExpiryUrgency.days(until:)) }

    var isExpired: Bool {
        guard let expirationDate else { return false }
        return expirationDate < Date()
    }

    /// Entitlement keys to display, excluding the four every profile has.
    var capabilityKeys: [String] {
        let boilerplate: Set<String> = [
            "application-identifier",
            "com.apple.developer.team-identifier",
            "keychain-access-groups",
            "get-task-allow",
        ]
        return entitlements.keys.filter { !boilerplate.contains($0) }.sorted()
    }

    /// Decodes a `.mobileprovision` payload. Returns nil if no readable plist is
    /// found; such profiles are left off the page.
    init?(data: Data) {
        guard let payload = Self.plistPayload(in: data),
              let plist = try? PropertyListSerialization.propertyList(from: payload, format: nil),
              let dict = plist as? [String: Any] else { return nil }

        let entitlements = dict["Entitlements"] as? [String: Any] ?? [:]
        self.entitlements = entitlements
        self.appIDName = dict["AppIDName"] as? String ?? ""
        self.applicationIdentifier = entitlements["application-identifier"] as? String ?? ""
        self.teamName = dict["TeamName"] as? String ?? ""
        self.uuid = dict["UUID"] as? String ?? UUID().uuidString
        self.creationDate = dict["CreationDate"] as? Date
        self.expirationDate = dict["ExpirationDate"] as? Date
        self.developerCertificates = dict["DeveloperCertificates"] as? [Data] ?? []
        self.provisionedDevices = dict["ProvisionedDevices"] as? [String] ?? []
        self.provisionsAllDevices = dict["ProvisionsAllDevices"] as? Bool ?? false
        self.isFreeTeams = dict["LocalProvision"] as? Bool ?? false
    }

    /// Find the plist inside the CMS wrapper: XML between `<?xml` and `</plist>`,
    /// or everything from `bplist00` on. Apple has shipped both.
    private static func plistPayload(in data: Data) -> Data? {
        let xmlStart = Data("<?xml".utf8)
        let xmlEnd = Data("</plist>".utf8)
        if let start = data.range(of: xmlStart),
           let end = data.range(of: xmlEnd, options: [], in: start.lowerBound..<data.endIndex) {
            return data[start.lowerBound..<end.upperBound]
        }
        if let start = data.range(of: Data("bplist00".utf8)) {
            return data[start.lowerBound..<data.endIndex]
        }
        return nil
    }
}

/// One app installation_proxy reported, kept only when it was installed with a
/// provisioning profile — i.e. sideloaded rather than from the App Store.
struct SideloadedApp: Identifiable, Equatable {

    let bundleID: String
    let name: String
    let version: String?
    /// `CFBundleVersion`, the build number.
    let build: String?
    /// Tells it from another build with the same bundle ID.
    let facts: BuildFacts
    /// `TEAMID.bundle.id` from the app's signed entitlements. When missing,
    /// profile matching falls back to the bundle ID.
    let applicationIdentifier: String?

    var id: String { bundleID }

    /// Returns nil unless `ProfileValidated` is set. installd sets it only for
    /// apps installed with a provisioning profile, not App Store apps. TestFlight
    /// apps carry a profile too, so they're left out separately.
    init?(plist: [String: Any]) {
        guard plist["ProfileValidated"] != nil,
              let bundleID = plist["CFBundleIdentifier"] as? String else { return nil }
        let entitlements = plist["Entitlements"] as? [String: Any]
        guard !Self.isFromTestFlight(signer: plist["SignerIdentity"] as? String,
                                     entitlements: entitlements) else { return nil }
        self.bundleID = bundleID
        let display = plist["CFBundleDisplayName"] as? String
        let bundleName = plist["CFBundleName"] as? String
        self.name = display?.isEmpty == false ? display! : (bundleName?.isEmpty == false ? bundleName! : bundleID)
        self.version = plist["CFBundleShortVersionString"] as? String
        self.build = plist["CFBundleVersion"] as? String
        self.facts = BuildFacts(plist: plist)
        self.applicationIdentifier = entitlements?["application-identifier"] as? String
    }

    /// Whether an app came from TestFlight: Apple signed it (only App Store and
    /// TestFlight builds carry Apple's own signer) or it has the
    /// `beta-reports-active` entitlement, which only App Store distribution
    /// profiles grant. Neither is ever true of a sideloaded app.
    static func isFromTestFlight(signer: String?, entitlements: [String: Any]?) -> Bool {
        if let signer, signer.hasPrefix("Apple iPhone OS Application Signing") { return true }
        return entitlements?["beta-reports-active"] as? Bool == true
    }
}

/// An installed app with every profile on the device that could have signed it,
/// latest expiry first. Multiple profiles are normal: each re-sign leaves one.
struct SideloadedAppStatus: Identifiable, Equatable {

    let app: SideloadedApp
    let profiles: [ProvisioningProfile]
    /// Profiles for the App IDs under the app's, which its extensions have
    /// when each was given one of its own.
    var extensionProfiles: [ProvisioningProfile] = []
    /// How SideInstaller signed it, when it's still the one it installed.
    var signing: AppSigning?

    var id: String { app.bundleID }

    /// What it would be installed as under its own App ID, which tells which app
    /// it is where it took another's.
    var ownID: String {
        signing.flatMap { $0.isUnderAnother(app.bundleID) ? $0.bundleID : nil } ?? app.bundleID
    }

    /// The profile in use: the one that expires last.
    var current: ProvisioningProfile? { profiles.first }

    /// Profiles kept only for history, shown on the detail page.
    var superseded: [ProvisioningProfile] { Array(profiles.dropFirst()) }

    /// Sort key: expiry date. Apps without a profile sort last.
    var sortKey: Date { current?.expirationDate ?? .distantFuture }
}

/// Expiry urgency bands and colors (same as AltStore/StikDebug), scaled to a
/// free profile's seven days.
enum ExpiryUrgency {
    case expired, critical, soon, later, comfortable, unknown

    static func of(_ profile: ProvisioningProfile?) -> ExpiryUrgency { of(until: profile?.expirationDate) }

    /// The same by the day the profile runs out.
    static func of(until expiration: Date?) -> ExpiryUrgency {
        guard let expiration, let days = days(until: expiration) else { return .unknown }
        if expiration < Date() { return .expired }
        switch days {
        case ...1:  return .critical
        case 2...3: return .soon
        case 4...5: return .later
        default:    return .comfortable
        }
    }

    var color: Color {
        switch self {
        case .expired, .critical: return Theme.negative
        case .soon:               return Theme.warning
        // Between the warning and the positive, toned like them.
        case .later:              return Color(red: 214 / 255, green: 194 / 255, blue: 86 / 255)
        case .comfortable:        return Theme.positive
        case .unknown:            return .secondary
        }
    }

    var symbol: String {
        switch self {
        case .expired:  return "exclamationmark.triangle"
        case .critical: return "clock.badge.exclamationmark"
        case .unknown:  return "questionmark.circle"
        default:        return "clock"
        }
    }

    /// Expiry text, e.g. "Expires today", "Expires in 5 days — 23 Aug",
    /// "Expired 12 Aug". More than 30 days out shows only the date.
    static func text(for profile: ProvisioningProfile?) -> String { text(until: profile?.expirationDate) }

    static func text(until expiration: Date?) -> String {
        guard let expiration else { return L("No matching profile") }
        let formatted = date(expiration)
        if expiration < Date() { return L("Expired %@", formatted) }
        switch days(until: expiration) {
        case 0:                    return L("Expires today")
        case 1:                    return L("Expires tomorrow")
        case let days? where (2...30).contains(days): return L("Expires in %d days — %@", days, formatted)
        default:                   return L("Expires %@", formatted)
        }
    }

    /// Calendar days until then (1 = tomorrow); negative once it's past.
    static func days(until date: Date) -> Int? {
        let calendar = Calendar.current
        return calendar.dateComponents([.day], from: calendar.startOfDay(for: Date()),
                                       to: calendar.startOfDay(for: date)).day
    }

    /// The same for an app's Apple Watch app (`AppSigning.watchUntil`).
    static func text(forWatchApp until: Date) -> String {
        if until == WatchApp.notThereYet { return L("Not on the Watch yet") }
        return until < Date() ? L("Expired %@", date(until)) : L("Expires %@", date(until))
    }

    private static func date(_ date: Date) -> String {
        date.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted).locale(Localizer.locale))
    }
}

// MARK: - Matching

/// Matches installed apps to the profiles that signed them. Static functions
/// with no device or UI state, so the logic can be tested on its own.
enum ProfileMatcher {

    /// Index every profile by the App ID it was issued against, then hand each
    /// app the ones that could have signed it.
    static func match(apps: [SideloadedApp],
                      profiles: [ProvisioningProfile]) -> (entries: [SideloadedAppStatus],
                                                           unmatched: [ProvisioningProfile]) {
        let sorted = profiles.sorted { expiry($0) > expiry($1) }
        // A wildcard App ID covers every bundle id under it, so those can't be
        // looked up — they have to be tried against each app in turn.
        let wildcards = sorted.filter(\.isWildcard)
        let specific = sorted.filter { !$0.isWildcard }
        let byAppID = Dictionary(grouping: specific, by: \.applicationIdentifier)
        // Also index by bundle ID, for apps that don't report
        // `application-identifier`.
        let byBundleID = Dictionary(grouping: specific, by: \.bundleIdentifier)

        var claimed = Set<String>()
        let entries = apps.map { app -> SideloadedAppStatus in
            let matched = matchingProfiles(for: app, byAppID: byAppID,
                                           byBundleID: byBundleID, wildcards: wildcards)
            claimed.formUnion(matched.map(\.uuid))
            let ofExtensions = specific.filter { $0.bundleIdentifier.hasPrefix(app.bundleID + ".") }
            let status = SideloadedAppStatus(app: app, profiles: matched, extensionProfiles: ofExtensions)
            // Ones left over from an earlier signing stay among the unused.
            claimed.formUnion(ProfileRefresh.extensionProfilesInUse(status).map(\.uuid))
            return status
        }

        // Profiles no app matched (deleted apps, unused wildcards). Shown because
        // they count toward a free account's App ID limit.
        let unmatched = sorted.filter { !claimed.contains($0.uuid) }

        return (entries.sorted(by: order), unmatched)
    }

    /// Soonest expiry first, then by name.
    private static func order(_ lhs: SideloadedAppStatus, _ rhs: SideloadedAppStatus) -> Bool {
        if lhs.sortKey != rhs.sortKey { return lhs.sortKey < rhs.sortKey }
        return lhs.app.name.localizedCaseInsensitiveCompare(rhs.app.name) == .orderedAscending
    }

    /// The profiles that could have signed `app`, latest expiry first.
    ///
    /// Profiles for this exact App ID or bundle ID take priority. Wildcards are
    /// used only when there are none, so a long-lived wildcard can't hide an
    /// app-specific profile's earlier expiry.
    private static func matchingProfiles(for app: SideloadedApp,
                                         byAppID: [String: [ProvisioningProfile]],
                                         byBundleID: [String: [ProvisioningProfile]],
                                         wildcards: [ProvisioningProfile]) -> [ProvisioningProfile] {
        let target = app.applicationIdentifier ?? app.bundleID
        let specific = (byAppID[target] ?? []) + (byBundleID[app.bundleID] ?? [])
        if !specific.isEmpty { return deduplicated(specific) }
        return deduplicated(wildcards.filter { covers(pattern: $0.applicationIdentifier, app) })
    }

    /// Whether a wildcard App ID covers this app. Checks the app's identifier
    /// first, then its bundle ID against the pattern without the team prefix.
    static func covers(pattern: String, _ app: SideloadedApp) -> Bool {
        if let identifier = app.applicationIdentifier, matches(pattern: pattern, identifier) {
            return true
        }
        guard let dot = pattern.firstIndex(of: ".") else {
            return matches(pattern: pattern, app.bundleID)
        }
        return matches(pattern: String(pattern[pattern.index(after: dot)...]), app.bundleID)
    }

    /// Does `pattern` — an App ID that may end in `*` — cover `value`?
    static func matches(pattern: String, _ value: String) -> Bool {
        let escaped = NSRegularExpression.escapedPattern(for: pattern)
            .replacingOccurrences(of: "\\*", with: ".*")
        return value.range(of: "^" + escaped + "$", options: .regularExpression) != nil
    }

    /// Removes duplicate profiles (the two indexes overlap) and sorts by latest
    /// expiry.
    private static func deduplicated(_ profiles: [ProvisioningProfile]) -> [ProvisioningProfile] {
        var seen = Set<String>()
        return profiles
            .filter { seen.insert($0.uuid).inserted }
            .sorted { expiry($0) > expiry($1) }
    }

    private static func expiry(_ profile: ProvisioningProfile) -> Date {
        profile.expirationDate ?? .distantPast
    }

    /// Whether an installed app was built from the IPA with `ipaBundleID`.
    /// isideload signs apps as `<bundle id>.<team id>`, so this checks for that
    /// suffix: `teamID` when known, otherwise any 10-character team ID.
    static func installed(_ bundleID: String, isBuiltFrom ipaBundleID: String,
                          teamID: String?) -> Bool {
        if bundleID == ipaBundleID { return true }        // signed by something else
        if let teamID, !teamID.isEmpty { return bundleID == "\(ipaBundleID).\(teamID)" }
        guard bundleID.hasPrefix(ipaBundleID + ".") else { return false }
        let suffix = bundleID.dropFirst(ipaBundleID.count + 1)
        // A team id is ten characters, upper-case letters and digits only.
        return suffix.count == 10 && suffix.allSatisfy { $0.isUppercase || $0.isNumber }
    }
}

/// One app a refresh will act on: what is installed, and the IPA on disk it
/// can be signed again from.
struct RefreshJob: Identifiable, Equatable {

    enum State: Equatable {
        case pending, working, done
        case failed(String)
    }

    /// The bundle id as installed — team id and all.
    let bundleID: String
    let name: String
    /// Nil when none here is known to be the build that's installed
    /// (`OwnIPA`): only a new provisioning profile can refresh it then.
    let ipa: URL?
    /// Team ID the app is currently signed under (from its current profile).
    let teamID: String?
    /// The update to download and install in its place, for Update all.
    var update: AppUpdate?
    var state: State = .pending
    /// What went wrong with its Apple Watch app, once it's `done` itself.
    var note: String?

    var id: String { bundleID }

    /// What to say went wrong.
    var problem: String? {
        if case .failed(let why) = state { why } else { note }
    }
}

// MARK: - Manager

/// Drives the Sideloaded apps page: loads installed apps and profiles from the
/// device, matches them, and runs "Refresh all" through the install pipeline.
///
/// One for the app, so the Shortcuts actions (AppsShortcuts.swift) see and
/// refresh the same apps as the page.
@MainActor
final class SideloadedAppsManager: ObservableObject {

    static let shared = SideloadedAppsManager()

    /// How a refresh run went.
    struct RefreshOutcome {
        /// Why the run couldn't start (no device link, or no sign-in).
        var failure: String?
        /// The apps it went through, each `done` or `failed`.
        var jobs: [RefreshJob] = []
        var refreshed: Int { jobs.filter { $0.state == .done }.count }
    }

    @Published private(set) var entries: [SideloadedAppStatus] = []
    /// Profiles belonging to no installed app — deleted apps' leftovers.
    @Published private(set) var unmatched: [ProvisioningProfile] = []
    @Published private(set) var isWorking = false
    @Published private(set) var hasLoaded = false
    @Published private(set) var lastRefreshed: Date?
    @Published var lastError: String?

    /// The listed apps SideInstaller installed or has an IPA for. Rebuilt on
    /// every load.
    @Published private var refreshCandidates: [RefreshJob] = []
    /// The apps a refresh can act on. A new provisioning profile needs no IPA;
    /// an imported certificate has none to fetch, so it always signs the IPA
    /// again.
    var refreshable: [RefreshJob] {
        guard engine.signsWithImportedCertificate else { return refreshCandidates }
        return refreshCandidates.filter { $0.ipa != nil || fromSources.contains($0.bundleID) }
    }
    /// The apps installed from a source, which may still have their IPAs.
    private var fromSources: Set<String> = []
    /// How many apps on the page can't be refreshed, for the note that says why
    /// they aren't included.
    var unrefreshable: Int { max(0, entries.count - refreshable.count) }
    /// The run in progress, or the last one's results until another starts.
    @Published private(set) var jobs: [RefreshJob] = []
    @Published private(set) var isRefreshing = false {
        didSet {
            engine.refreshUsesSavedAccount = isRefreshing && !engine.signsWithImportedCertificate
        }
    }
    /// What the refresh is doing right now, shown on the button.
    @Published private(set) var refreshStatus: String?
    /// How the last finished run went, e.g. "Refreshed 2 of 3 apps."
    @Published private(set) var refreshSummary: String?

    private var engine: Engine { Engine.shared }

    /// Silent audio, so a refresh a shortcut started with SideInstaller in the
    /// background isn't suspended halfway, as the location page keeps it
    /// running.
    private let keepAlive = KeepAlive()

    /// Keeps `autoLoad` to a single attempt.
    private var didAutoLoad = false

    /// The refresh in flight, kept so it can be called off between apps.
    private var refreshTask: Task<RefreshOutcome, Never>?

    /// What went wrong last, as a popup `RootView` stacks over the app.
    var popups: [ToolPopup] { lastError.map { [.error($0)] } ?? [] }

    func closePopup(_ popup: ToolPopup) { lastError = nil }

    /// Number of apps expiring within a day (shown in the header pill).
    var expiringSoon: Int {
        entries.filter { status in
            switch ExpiryUrgency.of(status.current) {
            case .expired, .critical: return true
            default: return false
            }
        }.count
    }

    /// Loads once when the page opens with this iPhone in reach and a pairing
    /// file, without showing errors. Opening the page doesn't start LocalDevVPN;
    /// Load does.
    func autoLoad() {
        guard !didAutoLoad, !hasLoaded, !isWorking, engine.hasPairingFile else { return }
        engine.refreshNetworkStatus()
        guard engine.readsDeviceQuietly else { return }
        didAutoLoad = true
        load(quiet: true)
    }

    /// Ask the device what it has. `quiet` logs failures instead of showing them.
    func load(quiet: Bool = false) {
        guard !isWorking, !isRefreshing else { return }
        isWorking = true
        lastError = nil
        if !quiet { engine.log("=== Sideloaded apps: reading the device ===") }
        Task {
            do {
                // Only what the user asked for offers Mobile Data Mode.
                if quiet {
                    // Even after a refresh, which is an action of its own.
                    try await MobileDataMode.quietly { try await performLoad() }
                } else {
                    try await MobileDataMode.shared.run(.apps) { try await performLoad() }
                }
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                let message = Self.text(for: error)
                if quiet {
                    engine.log("Sideloaded apps: not ready yet (\(message))")
                } else {
                    lastError = message
                    engine.log("⛔️ Sideloaded apps: \(message)")
                }
            }
            isWorking = false
        }
    }

    /// Reads the device's apps and profiles and matches them. The caller holds
    /// `isWorking`.
    private func performLoad() async throws {
        let inventory = try await engine.sideloadedAppInventory()
        let apps = inventory.apps.compactMap(SideloadedApp.init(plist:))
        // TestFlight apps' profiles would otherwise show as unused.
        let profiles = inventory.profiles.compactMap(ProvisioningProfile.init(data:))
            .filter { !$0.isAppStoreDistribution }
        let matched = ProfileMatcher.match(apps: apps, profiles: profiles)
        let builds = InstalledBuildLedger.all()
        entries = matched.entries.map { entry in
            var entry = entry
            entry.signing = builds[entry.id]?.signing(of: entry.app.facts)
            return entry
        }
        unmatched = matched.unmatched
        // What SideInstaller installed and is gone is forgotten.
        let onDevice = Set(inventory.apps.compactMap { $0["CFBundleIdentifier"] as? String })
        if !onDevice.isEmpty {
            InstalledAppsLedger.keep(onDevice)
            SourceReleaseLedger.keep(onDevice)
            InstalledBuildLedger.keep(onDevice)
        }
        recorded = InstalledAppsLedger.installed()
        fromSources = Set(SourceReleaseLedger.installed().keys)
        await rebuildRefreshable()
        hasLoaded = true
        lastRefreshed = Date()
        engine.log("Sideloaded apps: \(apps.count) sideloaded, \(profiles.count) profile(s) decoded.")
    }

    /// The apps on this iPhone, for the App IDs they use: asked while it's in
    /// reach with nothing turned on for it, or as they were last read here. Nil
    /// when they aren't known.
    func deviceApps() async -> [DeviceApp]? {
        engine.refreshNetworkStatus()
        if engine.hasPairingFile, engine.readsDeviceQuietly, !engine.isRunning,
           let read = try? await MobileDataMode.quietly({ try await engine.sideloadedAppInventory() }) {
            return read.apps.compactMap(DeviceApp.init(plist:))
        }
        guard hasLoaded else { return nil }
        return entries.map {
            DeviceApp(bundleID: $0.app.bundleID, name: $0.app.name, team: $0.current?.teamIdentifier)
        }
    }

    // MARK: - Refresh all

    /// Refreshes every refreshable app, one at a time (they share
    /// one device link and signing queue, and Apple's API is rate-limited).
    func refreshAll() {
        refresh(refreshable)
    }

    /// Installs each of `updates` over the app it's for, one at a time.
    func update(_ updates: [AppUpdate]) {
        let teams = Dictionary(entries.map { ($0.id, $0.current?.teamIdentifier) }, uniquingKeysWith: { a, _ in a })
        let jobs = updates.compactMap { update in
            teams[update.bundleID].map { team in
                RefreshJob(bundleID: update.bundleID, name: update.name, ipa: nil, teamID: team, update: update)
            }
        }
        guard !isRefreshing, !isWorking, !jobs.isEmpty else { return }
        guard !engine.isRunning else {
            lastError = ErrorHelp.explained(L("An install is already running. Wait for it to finish, then update."))
            return
        }
        if let busy = engine.signingIsBusy { return lastError = ErrorHelp.explained(busy) }
        startRefresh(jobs, showsFailure: true)
    }

    /// The run in progress, or the last one, installs updates.
    var isUpdate: Bool { jobs.contains { $0.update != nil } }

    /// Refreshes `selected`, unless a load, a refresh or an install runs.
    private func refresh(_ selected: [RefreshJob]) {
        guard !isRefreshing, !isWorking, !selected.isEmpty else { return }
        guard !engine.isRunning else {
            lastError = ErrorHelp.explained(L("An install is already running. Wait for it to finish, then refresh."))
            return
        }
        if let busy = engine.signingIsBusy { return lastError = ErrorHelp.explained(busy) }
        startRefresh(selected, showsFailure: true)
    }

    // MARK: - My apps

    /// The bundle IDs SideInstaller recorded installing, as of the last read.
    @Published private(set) var recorded: Set<String> = []

    /// The listed apps SideInstaller installed, for the My apps tab.
    var mine: [SideloadedAppStatus] {
        MyApps.select(entries, recorded: recorded, refreshable: refreshCandidates)
    }

    /// The refresh jobs for `mine`.
    var mineRefreshable: [RefreshJob] {
        let ids = Set(mine.map(\.id))
        return refreshable.filter { ids.contains($0.bundleID) }
    }

    /// The job that refreshes `bundleID`, when it can be refreshed.
    func job(for bundleID: String) -> RefreshJob? {
        refreshable.first { $0.bundleID == bundleID }
    }

    /// My apps' Refresh all.
    func refreshMine() {
        refresh(mineRefreshable)
    }

    /// My apps' Refresh on one app.
    func refresh(bundleID: String) {
        refresh(job(for: bundleID).map { [$0] } ?? [])
    }

    /// The read when the My apps tab shows: the first time, as `autoLoad`,
    /// and again once SideInstaller has installed an app the last read
    /// didn't have, so the new app is listed.
    func autoLoadMine() {
        guard hasLoaded else { return autoLoad() }
        guard !isWorking, !isRefreshing,
              !InstalledAppsLedger.installed().isSubset(of: recorded) else { return }
        engine.refreshNetworkStatus()
        guard engine.readsDeviceQuietly else { return }
        load(quiet: true)
    }

    /// `jobs` with the one for `own`, the bundle ID of the app running them,
    /// moved to the end. When SideInstaller signs and installs its own copy
    /// again, iOS ends this process as it replaces the app (#194), and the
    /// jobs after it would never run.
    nonisolated static func ownCopyLast(_ jobs: [RefreshJob], own: String?) -> [RefreshJob] {
        guard let own else { return jobs }
        return jobs.filter { $0.bundleID != own } + jobs.filter { $0.bundleID == own }
    }

    /// `jobs` by the Apple ID that refreshes them, each with their places in the
    /// list: the saved one that signs for the app's team, or the one in use (nil)
    /// where that's it or none is known to. The one with the last job goes last,
    /// for `ownCopyLast`.
    nonisolated static func signers(of jobs: [RefreshJob], active: SavedAccount?,
                                    account: (String) -> SavedAccount?) -> [(account: SavedAccount?, jobs: [Int])] {
        var groups: [(account: SavedAccount?, jobs: [Int])] = []
        for (index, job) in jobs.enumerated() {
            let known = job.teamID.flatMap(account)
            let signer = known?.id == active?.id ? nil : known
            if let at = groups.firstIndex(where: { $0.account?.id == signer?.id }) {
                groups[at].jobs.append(index)
            } else {
                groups.append((signer, [index]))
            }
        }
        return groups.sorted { ($0.jobs.last ?? 0) < ($1.jobs.last ?? 0) }
    }

    // MARK: - Deleting

    /// Deletes an app and its data from this iPhone, and reads what's left.
    func delete(_ status: SideloadedAppStatus) {
        guard !isWorking, !isRefreshing else { return }
        guard !engine.isRunning else {
            lastError = ErrorHelp.explained(L("An install is already running. Wait for it to finish, then delete the app."))
            return
        }
        isWorking = true
        lastError = nil
        Task {
            do {
                try await MobileDataMode.shared.run(.apps) {
                    try await engine.deleteApp(bundleID: status.id, name: status.app.name)
                    try await performLoad()
                }
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                let message = Self.text(for: error)
                lastError = L("Couldn't delete %@: %@", status.app.name, message)
                engine.log("⛔️ Deleting \(status.app.name): \(message)")
            }
            isWorking = false
        }
    }

    /// False for SideInstaller itself, which would end halfway.
    func canDelete(_ status: SideloadedAppStatus) -> Bool { status.id != Bundle.main.bundleIdentifier }

    /// Refreshes `selected` in the background, as the page lists them, with
    /// SideInstaller's own copy last (`ownCopyLast`). A run that can't start
    /// says why in a popup when `showsFailure` is set.
    @discardableResult
    private func startRefresh(_ selected: [RefreshJob], showsFailure: Bool) -> Task<RefreshOutcome, Never> {
        jobs = Self.ownCopyLast(selected, own: Bundle.main.bundleIdentifier)
        isRefreshing = true
        lastError = nil
        refreshSummary = nil
        refreshStatus = L("Getting ready")
        let isUpdate = isUpdate
        engine.log("=== \(isUpdate ? "Update" : "Refresh") all: \(jobs.count) app(s) ===")
        let nothing = isUpdate ? L("Nothing was updated.") : L("Nothing was refreshed.")

        let task = Task { () -> RefreshOutcome in
            // The whole refresh is one action for Mobile Data Mode, which
            // keeps the tunnel it opens for every app.
            await MobileDataMode.shared.run(.refresh) { () -> RefreshOutcome in
                defer {
                    isRefreshing = false
                    refreshStatus = nil
                    refreshTask = nil
                }
                // Each saved Apple ID refreshes the apps its team signed, so they
                // sign in one after the other.
                let signers = engine.signsWithImportedCertificate
                    ? [(account: nil, jobs: Array(jobs.indices))]
                    : Self.signers(of: jobs, active: AccountStore.shared.active,
                                   account: AccountStore.shared.account(forTeam:))
                var refreshed = 0
                for (account, indices) in signers {
                    if Task.isCancelled { break }
                    do {
                        try await engine.prepareRefresh(account: account)
                    } catch is CancellationError {
                        engine.log("Refresh all: stopped before it began.")
                        if refreshed > 0 { break }
                        jobs = []
                        return RefreshOutcome(failure: nothing)
                    } catch {
                        let message = Self.text(for: error)
                        engine.log("⛔️ Refresh all: \(message)")
                        if signers.count > 1 {
                            for index in indices { jobs[index].state = .failed(message) }
                            continue
                        }
                        if showsFailure { lastError = message }
                        jobs = []
                        return RefreshOutcome(failure: message)
                    }

                    for index in indices {
                        // Cancellation is checked between apps; signing and installing
                        // can't be interrupted midway.
                        if Task.isCancelled { break }
                        let job = jobs[index]
                        // Skip apps signed by a different team: the new bundle ID would
                        // install a second copy instead of replacing the app.
                        if let team = engine.refreshTeamID, let installed = job.teamID, installed != team {
                            jobs[index].state = .failed(
                                L("Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.", installed))
                            continue
                        }
                        jobs[index].state = .working
                        let installed = entries.first { $0.app.bundleID == job.bundleID }
                        do {
                            var ipa = job.ipa
                            if let update = job.update {
                                refreshStatus = L("Downloading %@", job.name)
                                // The app before this one may have needed Airplane Mode.
                                try await MobileDataMode.shared.requireInternet(.install)
                                ipa = try await engine.fetchSourceIPA(update.download, for: job.bundleID,
                                                                      named: job.name, signing: installed?.signing)
                                refreshStatus = L("Updating %@", job.name)
                            } else {
                                refreshStatus = L("Refreshing %@", job.name)
                            }
                            jobs[index].note = try await engine.refreshInstalledApp(
                                named: job.name, bundleID: job.bundleID, ipaPath: ipa?.path,
                                installed: installed, isUpdate: job.update != nil,
                                onWatch: { self.refreshStatus = $0.status })
                            jobs[index].state = .done
                            refreshed += 1
                        } catch {
                            let message = Self.text(for: error)
                            jobs[index].state = .failed(message)
                            engine.log("⛔️ \(isUpdate ? "Update" : "Refresh") \(job.name): \(message)")
                        }
                    }
                    await engine.removeSupersededProfiles(teamID: engine.refreshTeamID)
                }

                refreshSummary = if jobs.count > 1 {
                    isUpdate ? L("Updated %d of %d apps.", refreshed, jobs.count)
                             : L("Refreshed %d of %d apps.", refreshed, jobs.count)
                } else if refreshed == 0 {
                    nothing
                } else if isUpdate {
                    L("Updated %@.", jobs[0].name)
                } else {
                    Self.refreshedNotice(withCertificate: engine.signsWithImportedCertificate)
                }
                engine.log("Refresh all finished: \(refreshed)/\(jobs.count) refreshed.")
                let outcome = RefreshOutcome(jobs: jobs)
                // Read the device again, so the days on screen are the new ones.
                if refreshed > 0 {
                    isRefreshing = false        // `load` won't run while a refresh holds the link
                    load(quiet: true)
                }
                return outcome
            }
        }
        refreshTask = task
        return task
    }

    // MARK: - Shortcuts

    /// Reads the device afresh for a Shortcuts action, once the page's own
    /// load or refresh is done.
    func loadForShortcut() async throws {
        try await waitUntilIdle()
        isWorking = true
        defer { isWorking = false }
        lastError = nil
        try await MobileDataMode.shared.run(.apps) { try await performLoad() }
    }

    /// Reads the device afresh, then refreshes the refreshable apps whose
    /// bundle ids are in `bundleIDs`, or all of them when it's nil, as Refresh
    /// all does. Returns once the last one is done.
    func refreshForShortcut(_ bundleIDs: Set<String>? = nil) async throws -> RefreshOutcome {
        try await loadForShortcut()
        guard !engine.isRunning else {
            throw EngineError.message(L("An install is already running. Wait for it to finish, then refresh."))
        }
        if let busy = engine.signingIsBusy { throw EngineError.message(busy) }
        let selected = bundleIDs.map { ids in refreshable.filter { ids.contains($0.bundleID) } }
            ?? refreshable
        guard !selected.isEmpty else {
            if entries.isEmpty {
                throw EngineError.message(L("Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here."))
            }
            let names = entries.filter { bundleIDs?.contains($0.app.bundleID) ?? true }.map(\.app.name)
            // An app picked in a shortcut may be gone since: its bundle ID, then.
            let named = names.isEmpty ? (bundleIDs ?? []).sorted() : names
            throw EngineError.message(L("%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.",
                                        named.joined(separator: ", ")))
        }
        // A load from the page may have started meanwhile.
        try await waitUntilIdle()
        // Signing in, signing and installing each app outlast the time iOS
        // gives an action in the background.
        keepAlive.startAudio()
        defer { keepAlive.stopAudio() }
        let run = startRefresh(selected, showsFailure: false)
        // Stopping the shortcut stops the run after the app being refreshed,
        // as the page's Stop does.
        let outcome = await withTaskCancellationHandler {
            await run.value
        } onCancel: {
            run.cancel()
        }
        if let failure = outcome.failure { throw EngineError.message(failure) }
        return outcome
    }

    // MARK: - Links

    /// How many refreshes `sideinstaller://refresh` links have started, so
    /// `RootView` brings My apps forward for each.
    @Published private(set) var linkRefreshes = 0

    /// The refresh a link started, so a second link doesn't line another up
    /// behind it.
    private var linkRefresh: Task<Void, Never>?

    /// A `sideinstaller://refresh` link's refresh: reads the device afresh,
    /// as no page may have yet, then refreshes every app that can be, as
    /// Refresh all does and as the Refresh All Apps action does. The link may
    /// come from an automation that leaves the app again, so it runs as that
    /// action's does. What stops it comes up in a popup, as on the page.
    func refreshFromLink() {
        guard linkRefresh == nil, !isRefreshing else {
            engine.log("Link: a refresh is already running, so this one is left out.")
            return
        }
        linkRefreshes += 1
        linkRefresh = Task {
            defer { linkRefresh = nil }
            do {
                _ = try await refreshForShortcut()
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                let message = Self.text(for: error)
                lastError = message
                engine.log("⛔️ Refresh link: \(message)")
            }
        }
    }

    /// Returns once the page isn't loading or refreshing.
    private func waitUntilIdle() async throws {
        while isWorking || isRefreshing {
            try await Task.sleep(for: .milliseconds(250))
        }
    }

    /// Stops the run after the current app finishes. Remaining apps are left
    /// unchanged.
    func cancelRefresh() {
        guard isRefreshing, refreshTask != nil else { return }
        refreshTask?.cancel()
        refreshStatus = L("Stopping after this app")
        engine.log("Refresh all: stopping after the current app.")
    }

    /// A thrown error as the page should print it.
    private static func text(for error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    /// Finds which listed apps can be refreshed, and the IPA in Documents each
    /// came from. The IPAs are read off the main thread.
    private func rebuildRefreshable() async {
        let builds = InstalledBuildLedger.all()
        let installed = entries.map {
            InstalledRef(bundleID: $0.app.bundleID, name: $0.app.name,
                         teamID: $0.current?.teamIdentifier, facts: $0.app.facts,
                         isRecorded: recorded.contains($0.app.bundleID), build: builds[$0.app.bundleID])
        }
        let matched = await Task.detached(priority: .userInitiated) {
            SideloadedAppsManager.pair(installed, with: IPALibrary.installable())
        }.value
        refreshCandidates = matched
        let withoutIPA = matched.filter { $0.ipa == nil }.map(\.name)
        engine.log("Sideloaded apps: \(matched.count - withoutIPA.count) of \(entries.count) can be signed again from an IPA on disk."
                   + (withoutIPA.isEmpty ? "" : " Refreshed with a new profile only, as no IPA here is known to be the one installed: \(withoutIPA.joined(separator: ", "))."))
    }

    /// A page entry cut down to what the matching needs, so that work can be
    /// handed off the main actor.
    struct InstalledRef: Sendable {
        let bundleID: String
        let name: String
        let teamID: String?
        let facts: BuildFacts
        /// SideInstaller recorded installing it (`InstalledAppsLedger`).
        let isRecorded: Bool
        /// Which build it installed, when it noted that.
        let build: InstalledBuild?
    }

    /// One job per installed app that SideInstaller installed or that has the
    /// bundle ID of an IPA on disk, in the page's own order. The job only gets
    /// an IPA that is known to be that app's: a fork and the original share
    /// their bundle ID.
    nonisolated static func pair(
        _ installed: [InstalledRef],
        with library: [(entry: IPALibrary.Entry, info: IPALibrary.AppInfo)]
    ) -> [RefreshJob] {
        installed.compactMap { app in
            let candidates = OwnIPA.candidates(for: app.bundleID, teamID: app.teamID,
                                               signing: app.build?.signing(of: app.facts), in: library)
            guard app.isRecorded || !candidates.isEmpty else { return nil }
            return RefreshJob(bundleID: app.bundleID, name: app.name,
                              ipa: OwnIPA.pick(for: app.facts, installedAs: app.build, from: candidates)?.url,
                              teamID: app.teamID)
        }
    }
}

extension SideloadedAppsManager {
    /// What "Refresh all apps?" says will happen to `count` apps, the only one
    /// being `name`. An imported certificate signs in the Apple ID's place and
    /// its apps last as long as its profile does, so with one the question
    /// names the certificate and promises no seven days.
    ///
    /// With `profilesOnly`, Settings › Advanced › Refresh with profiles only,
    /// an app is signed again only where a new profile can't do.
    nonisolated static func refreshQuestion(count: Int, name: String, withCertificate: Bool,
                                            profilesOnly: Bool) -> String {
        if withCertificate {
            return count == 1
                ? L("%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.",
                    name)
                : L("%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.",
                    count)
        }
        if profilesOnly {
            return count == 1
                ? L("%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.",
                    name)
                : L("%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.",
                    count)
        }
        return count == 1
            ? L("%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.",
                name)
            : L("%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.",
                count)
    }

    /// What a refresh of one app says when it worked, on the page and from
    /// Shortcuts. The seven days are the Apple ID's, so a certificate's
    /// refresh doesn't mention them.
    nonisolated static func refreshedNotice(withCertificate: Bool) -> String {
        withCertificate ? L("Refreshed.") : L("Refreshed. Its seven days start again now.")
    }
}

// MARK: - View

/// Sideloaded apps page: apps installed with a provisioning profile, their App
/// ID, and time until expiry. Pushed from Tools (relies on its `NavigationStack`).
struct AppsView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// Observed for `installProgress` during a refresh.
    @Environment(Engine.self) private var engine
    @ObservedObject var manager: SideloadedAppsManager

    @State private var showSettings = false
    /// Shows the "Refresh all" confirmation alert.
    @State private var confirmRefresh = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                if engine.showsConnectionNote {
                    PanelCard { ConnectionNote() }.cascadeItem(1)
                }
                refreshAllButton
                loadButton
                refreshRunCard
                // Errors show as a popup, which `RootView` lays over the app.
                appList
                refreshNote
                unmatchedSection
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.entries)
            .animation(.smooth(duration: 0.3), value: manager.isWorking)
            .animation(.smooth(duration: 0.35), value: manager.jobs)
            .animation(.smooth(duration: 0.35), value: manager.refreshable)
            .animation(.smooth(duration: 0.3), value: engine.reach)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.autoLoad() }
        .alert(L("Refresh all apps?"), isPresented: $confirmRefresh) {
            Button(L("Refresh all")) { manager.refreshAll() }
            Button(L("Cancel"), role: .cancel) { }
        } message: {
            Text(SideloadedAppsManager.refreshQuestion(count: manager.refreshable.count,
                                                       name: manager.refreshable.first?.name ?? "",
                                                       withCertificate: engine.signsWithImportedCertificate,
                                                       profilesOnly: engine.profileOnlyRefresh
                                                           || manager.refreshable.allSatisfy { $0.ipa == nil }))
        }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "app.badge.clock", image: "AppsLogo", title: L("Sideloaded apps")) {
            if manager.hasLoaded {
                let expiring = manager.expiringSoon
                StatusDot(text: expiring > 0
                             ? (expiring == 1 ? L("%d app needs refreshing", expiring)
                                              : L("%d apps need refreshing", expiring))
                             : (manager.entries.count == 1 ? L("%d app", manager.entries.count)
                                                           : L("%d apps", manager.entries.count)),
                          color: expiring > 0 ? Theme.warning : Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    // MARK: Primary action

    /// "Refresh all" button, shown when at least one app can be refreshed.
    @ViewBuilder
    private var refreshAllButton: some View {
        if manager.hasLoaded && !manager.refreshable.isEmpty {
            VStack(spacing: 8) {
                Button { confirmRefresh = true } label: {
                    HStack(spacing: 8) {
                        if manager.isRefreshing {
                            ProgressView()
                            Text(manager.refreshStatus ?? L("Getting ready"))
                                .lineLimit(1)
                        } else {
                            Image(systemName: "arrow.triangle.2.circlepath")
                            Text(L("Refresh all"))
                        }
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(manager.isRefreshing || manager.isWorking)
                // Only the install step reports progress.
                if manager.isRefreshing, engine.installProgress > 0, engine.installProgress < 1 {
                    ProgressView(value: engine.installProgress)
                        .tint(Theme.accent)
                }
                if manager.isRefreshing { SelfReplacementNotice() }
                Text(manager.refreshable.count == 1
                     ? L("%d app can be refreshed from this page.",
                         manager.refreshable.count)
                     : L("%d apps can be refreshed from this page.",
                         manager.refreshable.count))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center)
            }
            .transition(.cardAppear)
            .cascadeItem(1)
        }
    }

    /// Load/Reload button: primary style until "Refresh all" is available, then
    /// secondary. Becomes Cancel during a refresh.
    @ViewBuilder
    private var loadButton: some View {
        if manager.isRefreshing {
            Button(role: .cancel) { manager.cancelRefresh() } label: {
                Text(L("Cancel")).frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.large)
            .cascadeItem(2)
        } else if manager.hasLoaded && !manager.refreshable.isEmpty {
            Button { manager.load() } label: {
                loadLabel(spinner: Theme.accent).frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.large)
            .disabled(manager.isWorking || manager.isRefreshing)
            .cascadeItem(2)
        } else {
            Button { manager.load() } label: { loadLabel(spinner: .white) }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(manager.isWorking || manager.isRefreshing)
                .cascadeItem(2)
        }
    }

    private func loadLabel(spinner: Color) -> some View {
        HStack(spacing: 8) {
            if manager.isWorking {
                ProgressView().tint(spinner)
                Text(L("Reading the device"))
            } else {
                Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "iphone.and.arrow.forward")
                    .contentTransition(.symbolEffect(.replace))
                Text(manager.hasLoaded ? L("Reload") : L("Load apps"))
            }
        }
    }

    // MARK: Refresh run

    /// Per-app refresh progress and results. Stays visible after the run so
    /// failures can be read.
    @ViewBuilder
    private var refreshRunCard: some View {
        if !manager.jobs.isEmpty {
            PanelCard {
                VStack(alignment: .leading, spacing: 12) {
                    Text(L("Refresh all"))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    // Enumerated so rows redraw on a language change.
                    ForEach(Array(manager.jobs.enumerated()), id: \.element.id) { _, job in
                        jobRow(job)
                    }
                    if let summary = manager.refreshSummary {
                        Text(summary)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .transition(.cardAppear)
            .cascadeItem(3)
        }
    }

    private func jobRow(_ job: RefreshJob) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 8) {
                jobIcon(job.state)
                Text(job.name)
                    .font(.caption.weight(.medium))
                Spacer(minLength: 6)
                Text(Self.stateText(job.state))
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(Self.stateColor(job.state))
            }
            if let problem = job.problem {
                Text(problem)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    @ViewBuilder
    private func jobIcon(_ state: RefreshJob.State) -> some View {
        switch state {
        case .pending:  Image(systemName: "clock").foregroundStyle(Theme.muted)
        case .working:  ProgressView().controlSize(.small)
        case .done:     Image(systemName: "checkmark.circle").foregroundStyle(Theme.positive)
        case .failed:   Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.negative)
        }
    }

    private static func stateText(_ state: RefreshJob.State) -> String {
        switch state {
        case .pending: return L("Waiting")
        case .working: return L("In progress")
        case .done:    return L("Done")
        case .failed:  return L("Failed")
        }
    }

    private static func stateColor(_ state: RefreshJob.State) -> Color {
        switch state {
        case .pending, .working: return .secondary
        case .done:              return Theme.positive
        case .failed:            return Theme.negative
        }
    }

    /// Note explaining that apps SideInstaller didn't install and has no IPA
    /// for can't be refreshed.
    @ViewBuilder
    private var refreshNote: some View {
        if manager.hasLoaded && manager.unrefreshable > 0 && !manager.entries.isEmpty {
            Text(manager.unrefreshable == 1
                 ? L("%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.",
                     manager.unrefreshable)
                 : L("%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.",
                     manager.unrefreshable))
                .font(.caption)
                .foregroundStyle(Theme.muted)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cascadeItem(5 + manager.entries.count)
        }
    }

    // MARK: App list

    @ViewBuilder
    private var appList: some View {
        if manager.hasLoaded && manager.entries.isEmpty && !manager.isWorking {
            emptyState.transition(.cardAppear)
        } else if !manager.entries.isEmpty {
            VStack(spacing: 16) {
                HStack {
                    Text(manager.entries.count == 1
                         ? L("%d app", manager.entries.count)
                         : L("%d apps", manager.entries.count))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    Spacer()
                    if let refreshed = manager.lastRefreshed {
                        Text(refreshed.formatted(Date.FormatStyle(date: .omitted, time: .shortened)
                                                     .locale(Localizer.locale)))
                            .font(.caption)
                            .foregroundStyle(Theme.muted)
                    }
                }
                .cascadeItem(4)
                ForEach(Array(manager.entries.enumerated()), id: \.element.id) { idx, status in
                    NavigationLink {
                        AppProfileDetail(status: status, canDelete: manager.canDelete(status)) {
                            manager.delete(status)
                        }
                    } label: {
                        appRow(status)
                    }
                    .buttonStyle(.plain, sound: .tick)
                    .cascadeItem(5 + idx)
                }
            }
        }
    }

    private func appRow(_ status: SideloadedAppStatus) -> some View {
        let profile = status.current
        let urgency = ExpiryUrgency.of(profile)
        return PanelCard {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "app.dashed")
                    .font(.title3)
                    .foregroundStyle(Theme.muted)
                VStack(alignment: .leading, spacing: 4) {
                    Text(status.app.name)
                        .font(.subheadline.weight(.medium))
                    // The App ID, which is what a profile is issued against —
                    // the bundle id alone doesn't say which team signed it.
                    Text(profile?.applicationIdentifier ?? status.app.applicationIdentifier ?? status.app.bundleID)
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                    expiryLabel(profile, urgency: urgency)
                }
                Spacer(minLength: 8)
                Image(systemName: "chevron.forward")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.muted)
            }
        }
    }

    /// The one line that matters: how long is left, and the date it runs out.
    @ViewBuilder
    private func expiryLabel(_ profile: ProvisioningProfile?, urgency: ExpiryUrgency) -> some View {
        HStack(spacing: 8) {
            Image(systemName: urgency.symbol)
            Text(ExpiryUrgency.text(for: profile))
        }
        .font(.caption.weight(.medium))
        .foregroundStyle(urgency.color)
        .padding(.top, 1)
    }

    private var emptyState: some View {
        PanelCard {
            VStack(spacing: 8) {
                Image(systemName: "questionmark.app.dashed")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.muted)
                Text(L("No sideloaded apps"))
                    .font(.headline)
                Text(L("Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
    }

    // MARK: Leftover profiles

    /// Profiles not used by any installed app (e.g. from deleted apps). Useful
    /// because a free Apple ID is limited to ten App IDs a week.
    @ViewBuilder
    private var unmatchedSection: some View {
        if !manager.unmatched.isEmpty {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(L("Unused profiles"))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    Text(L("Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out."))
                        .font(.caption)
                        .foregroundStyle(Theme.muted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                // Enumerated so rows redraw on a language change (a plain
                // `ForEach` over an `Equatable` array may skip re-rendering).
                ForEach(Array(manager.unmatched.enumerated()), id: \.element.id) { idx, profile in
                    PanelCard {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(profile.appIDName.isEmpty ? profile.bundleIdentifier : profile.appIDName)
                                .font(.subheadline.weight(.medium))
                            Text(profile.applicationIdentifier)
                                .font(.caption.monospaced())
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                                .truncationMode(.middle)
                            // Whose it is: another tool or a signing service
                            // may have left it, under a name nobody knows.
                            if let team = profile.teamLabel {
                                Text("\(L("Team")) · \(team)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                            Text(ExpiryUrgency.text(for: profile))
                                .font(.caption.weight(.medium))
                                .foregroundStyle(ExpiryUrgency.of(profile).color)
                        }
                    }
                    .cascadeItem(7 + manager.entries.count + idx)
                }
            }
            .cascadeItem(6 + manager.entries.count)
        }
    }
}

// MARK: - Detail

/// Everything the device knows about one app: its App ID, the profile it is
/// living on, and the older profiles left behind by earlier signings.
private struct AppProfileDetail: View {
    let status: SideloadedAppStatus
    let canDelete: Bool
    let onDelete: () -> Void

    @EnvironmentObject private var loc: Localizer
    @Environment(\.dismiss) private var dismiss
    @State private var confirmsDelete = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                appCard.cascadeItem(0)
                if let current = status.current {
                    profileCard(current, isCurrent: true).cascadeItem(1)
                } else {
                    noProfileCard.cascadeItem(1)
                }
                if !status.superseded.isEmpty {
                    HStack {
                        Text(L("Older profiles"))
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.secondary)
                        Spacer()
                    }
                    .cascadeItem(2)
                    ForEach(Array(status.superseded.enumerated()), id: \.element.id) { idx, profile in
                        profileCard(profile, isCurrent: false).cascadeItem(3 + idx)
                    }
                }
                if canDelete { deleteButton.cascadeItem(3 + status.superseded.count) }
            }
            .padding(20)
            .pageColumn()
        }
        .background(AppBackground())
        .navigationTitle(status.app.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    /// Deletes the app from this iPhone, after asking.
    private var deleteButton: some View {
        Button(role: .destructive) { confirmsDelete = true } label: {
            Label(L("Delete app"), systemImage: "trash")
                .font(.subheadline.weight(.medium))
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .alert(L("Delete %@?", status.app.name), isPresented: $confirmsDelete) {
            Button(L("Delete"), role: .destructive) {
                onDelete()
                dismiss()
            }
            Button(L("Cancel"), role: .cancel) { }
        } message: {
            Text(L("The app and its data are deleted from this iPhone."))
        }
    }

    private var appCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(status.app.name)
                    .font(.title3.weight(.semibold))
                field(L("Bundle identifier"), status.app.bundleID)
                if let identifier = status.app.applicationIdentifier ?? status.current?.applicationIdentifier {
                    field(L("App ID"), identifier)
                }
                if let version = status.app.version {
                    field(L("Version"), version)
                }
                if let until = status.signing?.watchUntil {
                    field("Apple Watch", ExpiryUrgency.text(forWatchApp: until))
                }
            }
        }
    }

    private func profileCard(_ profile: ProvisioningProfile, isCurrent: Bool) -> some View {
        let urgency = ExpiryUrgency.of(profile)
        return PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: urgency.symbol)
                        .foregroundStyle(urgency.color)
                    Text(ExpiryUrgency.text(for: profile))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(urgency.color)
                    Spacer(minLength: 6)
                    if isCurrent {
                        Text(L("In use"))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(Theme.accent)
                    }
                }
                if !profile.appIDName.isEmpty {
                    field(L("Profile name"), profile.appIDName)
                }
                if !profile.teamName.isEmpty {
                    field(L("Team"), profile.teamName)
                }
                if let team = profile.teamIdentifier {
                    field(L("Team ID"), team)
                }
                if profile.isWildcard {
                    // A wildcard App ID can't hold per-app capabilities, which
                    // is the usual reason an entitlement won't stick.
                    Text(L("Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities."))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let created = profile.creationDate {
                    field(L("Issued"), created.formatted(
                        Date.FormatStyle(date: .abbreviated, time: .shortened).locale(Localizer.locale)))
                }
                field(L("Profile UUID"), profile.uuid)
                capabilities(profile)
            }
        }
    }

    @ViewBuilder
    private func capabilities(_ profile: ProvisioningProfile) -> some View {
        let keys = profile.capabilityKeys
        if !keys.isEmpty {
            VStack(alignment: .leading, spacing: 4) {
                Text(L("Capabilities"))
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
                ForEach(keys, id: \.self) { key in
                    Text(key)
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            .padding(.top, 2)
        }
    }

    private var noProfileCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 4) {
                Label(L("No matching profile"), systemImage: "exclamationmark.triangle")
                    .font(.subheadline.weight(.medium))
                Text(L("The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    /// A labelled value with selectable text, so identifiers can be copied.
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
