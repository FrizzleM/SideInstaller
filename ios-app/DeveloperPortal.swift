import Foundation

// MARK: - What Apple has for the team

/// One of the team's App IDs, as `si_portal` lists them.
struct PortalAppID: Identifiable, Decodable, Equatable {
    /// Apple's own id for it.
    let id: String
    /// The bundle ID.
    let identifier: String
    let name: String
    /// RFC 3339; "" on a paid team, whose App IDs stay.
    let expires: String
    /// Apple's names for the capabilities it has on.
    let capabilities: [String]
    /// App Groups is one of them.
    let grouped: Bool

    var displayName: String { name.isEmpty ? identifier : name }
}

/// One of the team's provisioning profiles.
struct PortalProfile: Identifiable, Decodable, Equatable {
    let id: String
    let name: String
    let uuid: String
    /// The bundle ID of the App ID it's for.
    let identifier: String
    /// Made and renewed by Apple, as for Xcode, rather than by hand.
    let managed: Bool
    let expires: String
}

/// One of the team's app groups.
struct PortalGroup: Identifiable, Decodable, Equatable {
    let id: String
    /// What apps call it: group.com.example.app.
    let identifier: String
    let name: String
}

/// One of the team's devices.
struct PortalDevice: Identifiable, Decodable, Equatable {
    /// Apple's own id for it, "" when it gives none.
    let appleID: String
    let udid: String
    let name: String
    /// Apple's word for the kind: iphone, ipad, watch, tvos…
    let kind: String
    /// Apple's own code, which a rename sends back.
    let status: String
    let disabled: Bool

    var id: String { udid }

    private enum CodingKeys: String, CodingKey {
        case appleID = "id"
        case udid, name, kind, status, disabled
    }

    /// The kind as people call it.
    var kindName: String {
        switch kind {
        case "iphone": "iPhone"
        case "ipad":   "iPad"
        case "ipod":   "iPod touch"
        case "watch":  "Apple Watch"
        case "tvos":   "Apple TV"
        case "mac":    "Mac"
        default:       kind
        }
    }

    /// True for the device `udid` names, however its hyphen and case are written.
    func isDevice(_ udid: String?) -> Bool {
        func plain(_ udid: String) -> String { udid.replacingOccurrences(of: "-", with: "").lowercased() }
        guard let udid, !udid.isEmpty else { return false }
        return plain(udid) == plain(self.udid)
    }
}

// MARK: - What is asked

/// One request to Apple's developer portal, as rust-core's `portal.rs` reads it.
enum PortalRequest: Equatable {
    case appIDs, profiles, groups, devices
    case addAppID(identifier: String, name: String)
    case deleteAppID(id: String)
    /// Which app groups an App ID has now: only its profile says.
    case appGroups(ofAppID: String)
    /// The app groups an App ID may use, in place of the ones it had.
    case setGroups(appID: String, groupIDs: [String], grouped: Bool)
    /// An App ID's own profile, made or renewed as it's asked for.
    case appProfileFile(appID: String)
    /// One of the listed ones.
    case profileFile(id: String)
    case deleteProfile(id: String)
    case addGroup(identifier: String, name: String)
    case renameGroup(PortalGroup, name: String)
    case deleteGroup(id: String)
    case addDevice(udid: String, name: String, tv: Bool)
    case renameDevice(PortalDevice, name: String)
    case deleteDevice(PortalDevice)

    /// The object `si_portal` takes.
    var fields: [String: Any] {
        switch self {
        case .appIDs:   ["op": "app_ids"]
        case .profiles: ["op": "profiles"]
        case .groups:   ["op": "groups"]
        case .devices:  ["op": "devices"]
        case .addAppID(let identifier, let name):
            ["op": "add_app_id", "identifier": identifier, "name": name]
        case .deleteAppID(let id):          ["op": "delete_app_id", "id": id]
        case .appGroups(let appID):         ["op": "app_groups_of", "id": appID]
        case .setGroups(let appID, let groupIDs, let grouped):
            ["op": "set_groups", "id": appID, "groups": groupIDs, "grouped": grouped]
        case .appProfileFile(let id):       ["op": "app_profile", "id": id]
        case .profileFile(let id):          ["op": "profile", "id": id]
        case .deleteProfile(let id):        ["op": "delete_profile", "id": id]
        case .addGroup(let identifier, let name):
            ["op": "add_group", "identifier": identifier, "name": name]
        case .renameGroup(let group, let name):
            ["op": "rename_group", "id": group.id, "identifier": group.identifier, "name": name]
        case .deleteGroup(let id):          ["op": "delete_group", "id": id]
        case .addDevice(let udid, let name, let tv):
            ["op": "add_device", "udid": udid, "name": name, "tv": tv]
        case .renameDevice(let device, let name):
            ["op": "rename_device", "udid": device.udid, "id": device.appleID, "name": name,
             "status": device.status]
        case .deleteDevice(let device):
            ["op": "delete_device", "udid": device.udid, "id": device.appleID]
        }
    }

    func json() throws -> Data { try JSONSerialization.data(withJSONObject: fields) }
}

/// What Apple needn't be asked, since it would only refuse it.
enum PortalRules {
    /// A bundle ID: com.example.app.
    static func isBundleID(_ text: String) -> Bool {
        matches(text, #"[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+"#)
    }

    /// An app group's identifier: group.com.example.app.
    static func isGroupID(_ text: String) -> Bool {
        matches(text, #"group(\.[A-Za-z0-9-]+)+"#)
    }

    /// A UDID: 40 hex digits, or 8, a hyphen and 16. Apple may keep a wrong
    /// one on the team for a year.
    static func isUDID(_ text: String) -> Bool {
        matches(text, "[0-9A-Fa-f]{40}|[0-9A-Fa-f]{8}-[0-9A-Fa-f]{16}")
    }

    private static func matches(_ text: String, _ pattern: String) -> Bool {
        let text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return text.range(of: "^(?:\(pattern))$", options: .regularExpression) != nil
    }
}

// MARK: - Manager

/// The Developer portal page: what the team has at Apple, and changes to it,
/// ported from siboot (Settings › Developer portal there). Certificates are
/// the Certificates page's, whose Apple session this shares, so signing in
/// once covers both. Owned by `RootView`, so it survives tab switches.
@MainActor
final class DeveloperPortalManager: ObservableObject {

    /// The lists, in the order they're read.
    enum Part: String, CaseIterable, Identifiable {
        case appIDs, profiles, groups, devices
        var id: String { rawValue }

        /// What the log calls it.
        var logName: String {
            switch self {
            case .appIDs:   "App IDs"
            case .profiles: "provisioning profiles"
            case .groups:   "app groups"
            case .devices:  "devices"
            }
        }
    }

    /// Nil until read, or when Apple refused the list.
    @Published private(set) var appIDs: [PortalAppID]?
    @Published private(set) var profiles: [PortalProfile]?
    @Published private(set) var groups: [PortalGroup]?
    @Published private(set) var devices: [PortalDevice]?
    /// How many more App IDs Apple lets the team register now, when it says.
    @Published private(set) var appIDsLeft: Int?
    /// Why Apple refused a list, for the ones it did.
    @Published private(set) var refused: [Part: String] = [:]
    /// The app groups of the App IDs they were read for, by Apple's id.
    @Published private(set) var assigned: [String: [String]] = [:]
    /// Which app uses each App ID, as far as this iPhone could say.
    @Published private(set) var users: AppIDUsers?
    /// What's being asked of Apple, if anything: one thing at a time.
    @Published private(set) var doing: String?
    @Published var lastError: String?
    @Published var lastSuccess: String?

    private let certificates: CertManager
    /// How often `signOut` has run: what began before the last time was for
    /// the Apple ID signed out then, so its outcome is dropped.
    private var signOuts = 0
    /// One attempt per sign-in, so a dismissed 2FA prompt doesn't come back
    /// every time the page opens.
    private var didAutoLoad = false

    private var engine: Engine { Engine.shared }

    init(certificates: CertManager = .shared) {
        self.certificates = certificates
    }

    var isBusy: Bool { doing != nil }
    var hasLoaded: Bool { appIDs != nil || profiles != nil || groups != nil || devices != nil }

    /// A free team's App IDs expire; a paid one's don't.
    var teamIsFree: Bool { appIDs?.contains { !$0.expires.isEmpty } ?? false }

    /// How many entries a list has, or nil when it isn't there.
    func count(_ part: Part) -> Int? {
        switch part {
        case .appIDs:   appIDs?.count
        case .profiles: profiles?.count
        case .groups:   groups?.count
        case .devices:  devices?.count
        }
    }

    // MARK: Popups

    var popups: [ToolPopup] {
        [lastError.map(ToolPopup.error), lastSuccess.map(ToolPopup.success)].compactMap { $0 }
    }

    func closePopup(_ popup: ToolPopup) {
        switch popup {
        case .error:   lastError = nil
        case .success: lastSuccess = nil
        }
    }

    // MARK: Lists

    /// Loads everything when the page opens. Does nothing without an Apple ID.
    func autoLoad() {
        guard !didAutoLoad, !hasLoaded, !isBusy,
              !engine.normalizedAppleID.isEmpty, !engine.applePassword.isEmpty else { return }
        didAutoLoad = true
        load()
    }

    /// Reads every list. One Apple refuses this team is said in its place,
    /// with the others shown.
    func load() {
        engine.log("=== Developer portal: loading ===")
        run(L("Asking Apple")) { [self] in
            var refusals: [Part: String] = [:]
            for part in Part.allCases {
                do {
                    try await read(part)
                } catch let error as EngineError where Self.isRefusal(error) {
                    refusals[part] = Self.text(error)
                    engine.log("Developer portal: the \(part.logName): \(Self.text(error))")
                }
            }
            // All of them: not this list's trouble, but the session's.
            if refusals.count == Part.allCases.count, let first = refusals[.appIDs] {
                throw EngineError.message(first)
            }
            refused = refusals
            assigned = [:]
            users = await readUsers()
            engine.log("Developer portal: " + Part.allCases.map { "\(count($0) ?? 0) \($0.logName)" }
                .joined(separator: ", ") + ".")
        }
    }

    private struct AppIDsAnswer: Decodable { let app_ids: [PortalAppID]; let left: Int? }
    private struct ProfilesAnswer: Decodable { let profiles: [PortalProfile] }
    private struct GroupsAnswer: Decodable { let groups: [PortalGroup] }
    private struct DevicesAnswer: Decodable { let devices: [PortalDevice] }

    private func read(_ part: Part) async throws {
        func byName(_ a: String, _ b: String) -> Bool { a.localizedStandardCompare(b) == .orderedAscending }
        switch part {
        case .appIDs:
            let answer: AppIDsAnswer = try await ask(.appIDs)
            appIDs = answer.app_ids.sorted { byName($0.displayName, $1.displayName) }
            appIDsLeft = answer.left
        case .profiles:
            let answer: ProfilesAnswer = try await ask(.profiles)
            profiles = answer.profiles.sorted { byName($0.name, $1.name) }
        case .groups:
            let answer: GroupsAnswer = try await ask(.groups)
            groups = answer.groups.sorted { byName($0.name, $1.name) }
        case .devices:
            let answer: DevicesAnswer = try await ask(.devices)
            devices = answer.devices.sorted { byName($0.name, $1.name) }
        }
    }

    /// The apps that use the team's App IDs: this iPhone's, and those
    /// SideInstaller put on other devices.
    private func readUsers() async -> AppIDUsers {
        let here = await SideloadedAppsManager.shared.deviceApps()
        let team = AccountStore.shared.lastTeam(of: engine.normalizedAppleID)
        let apps = ((here ?? []) + OtherDeviceApps.deviceApps()).filter { team == nil || $0.team == team }
        return AppIDUsers(apps: apps, isComplete: here != nil)
    }

    /// The list again after a change. Apple has made the change, so a list
    /// that can't be read again doesn't undo it: it's only not known here.
    private func readAgain(_ part: Part) async throws {
        do {
            try await read(part)
        } catch let error as EngineError {
            engine.log("⚠️ Developer portal: the \(part.logName) couldn't be read again after the change (\(Self.text(error))).")
            switch part {
            case .appIDs:   appIDs = nil
            case .profiles: profiles = nil
            case .groups:   groups = nil
            case .devices:  devices = nil
            }
        }
    }

    // MARK: Changes

    /// Makes `request` and reads its list again. `done` runs once Apple has
    /// made the change.
    func change(_ request: PortalRequest, in part: Part, done: (() -> Void)? = nil) {
        engine.log("Developer portal: \(request.fields["op"] as? String ?? "") …")
        run(L("Asking Apple")) { [self] in
            let _: Nothing = try await ask(request)
            done?()
            try await readAgain(part)
        }
    }

    /// Deletes every profile listed. Apple's word on the first it refuses is
    /// said, with the rest gone.
    func deleteAllProfiles() {
        let ids = (profiles ?? []).map(\.id).filter { !$0.isEmpty }
        guard !ids.isEmpty else { return }
        engine.log("Developer portal: deleting \(ids.count) provisioning profile(s) …")
        run(L("Asking Apple")) { [self] in
            var kept = 0
            var why: String?
            for (index, id) in ids.enumerated() {
                doing = L("Deleting %d of %d", index + 1, ids.count)
                do {
                    let _: Nothing = try await ask(.deleteProfile(id: id))
                } catch let error as EngineError where Self.isRefusal(error) {
                    kept += 1
                    why = why ?? Self.text(error)
                }
            }
            try await readAgain(.profiles)
            if let why { throw EngineError.message(L("Apple kept %d of %d: %@", kept, ids.count, why)) }
        }
    }

    /// Reads which app groups `app` has now, before others are put in their place.
    func readGroups(of app: PortalAppID) {
        run(L("Asking Apple")) { [self] in
            assigned[app.id] = try await groupsNow(of: app)
        }
    }

    private struct GroupNames: Decodable { let groups: [String] }

    private func groupsNow(of app: PortalAppID) async throws -> [String] {
        let answer: GroupNames = try await ask(.appGroups(ofAppID: app.id))
        return answer.groups
    }

    /// Lets `app` use these app groups and no others.
    func setGroups(_ chosen: [PortalGroup], of app: PortalAppID) {
        engine.log("Developer portal: \(app.identifier) gets \(chosen.count) app group(s) …")
        run(L("Asking Apple")) { [self] in
            let _: Nothing = try await ask(.setGroups(appID: app.id, groupIDs: chosen.map(\.id),
                                                      grouped: app.grouped))
            assigned[app.id] = chosen.map(\.identifier).sorted()
            try await readAgain(.appIDs)
            lastSuccess = L("Saved. %@ gets its app groups once it's signed and installed again.", app.displayName)
        }
    }

    private struct FileAnswer: Decodable { let file: String }

    /// Fetches a profile and hands its file, alone in a temporary folder, to
    /// `share`.
    func saveProfile(_ request: PortalRequest, name: String, share: @escaping (URL) -> Void) {
        run(L("Asking Apple")) { [self] in
            let answer: FileAnswer = try await ask(request)
            guard let data = Data(base64Encoded: answer.file) else {
                throw EngineError.message(L("Apple sent no provisioning profile."))
            }
            let folder = FileManager.default.temporaryDirectory
                .appendingPathComponent("Provisioning profile", isDirectory: true)
            try? FileManager.default.removeItem(at: folder)
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            let file = folder.appendingPathComponent(Self.fileName(name))
                .appendingPathExtension("mobileprovision")
            try data.write(to: file, options: .atomic)
            share(file)
        }
    }

    /// `name` without what a path takes for itself: Apple's profiles are
    /// called "iOS Team Provisioning Profile: com.example.app".
    nonisolated static func fileName(_ name: String) -> String {
        let safe = name.components(separatedBy: CharacterSet(charactersIn: "/\\:"))
            .joined(separator: "-").trimmingCharacters(in: .whitespaces)
        return safe.isEmpty ? "Profile" : safe
    }

    /// Clears the page when the Apple ID changes; the session is the
    /// Certificates page's to end.
    func signOut() {
        signOuts += 1
        didAutoLoad = false
        appIDs = nil
        profiles = nil
        groups = nil
        devices = nil
        appIDsLeft = nil
        users = nil
        refused = [:]
        assigned = [:]
        lastError = nil
        lastSuccess = nil
    }

    // MARK: Asking

    /// The answer to a change: `{}`.
    private struct Nothing: Decodable {}

    private func ask<Answer: Decodable>(_ request: PortalRequest) async throws -> Answer {
        let began = signOuts
        let data = try await certificates.askPortal(request.json())
        guard signOuts == began else { throw CancellationError() }
        return try JSONDecoder().decode(Answer.self, from: data)
    }

    /// Runs one thing at a time, saying `what` while it does; what goes wrong
    /// shows as a popup.
    private func run(_ what: String, _ work: @escaping @MainActor () async throws -> Void) {
        guard !isBusy else { return }
        doing = what
        lastError = nil
        lastSuccess = nil
        let began = signOuts
        Task {
            do {
                try await work()
            } catch {
                // Signed out meanwhile, it's no concern of the next Apple ID's.
                if signOuts == began, !(error is CancellationError) {
                    lastError = Self.text(error)
                    engine.log("⛔️ Developer portal: \(lastError ?? "failed")")
                }
            }
            doing = nil
        }
    }

    /// True for Apple's own refusal, rather than a sign-in or a connection
    /// that failed, which the next request would run into too.
    nonisolated static func isRefusal(_ error: EngineError) -> Bool {
        text(error).contains("(Apple code ")
    }

    private nonisolated static func text(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }
}
