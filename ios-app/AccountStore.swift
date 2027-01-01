import Foundation
import Security
import SideInstallerFFI

/// One saved Apple ID. Only the email is kept in the struct: the password lives
/// in the keychain filed under `id`, so it never reaches a plist or an
/// unencrypted backup.
struct SavedAccount: Identifiable, Codable, Equatable {
    let id: UUID
    var appleID: String

    init(id: UUID = UUID(), appleID: String) {
        self.id = id
        self.appleID = appleID
    }

    /// The email as typed, trimmed: a stray space breaks the SRP proof.
    /// rust-core sends it to Apple in lower case (`apple_session::normalize_id`).
    var normalized: String {
        appleID.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

/// Saved Apple IDs and which one is active for sign-ins. Added during setup and
/// managed in Settings › Account.
///
/// A singleton so `Engine` can read the active credentials directly.
final class AccountStore: ObservableObject {

    static let shared = AccountStore()

    /// Every saved Apple ID, oldest first.
    @Published private(set) var accounts: [SavedAccount] = []

    /// The account every sign-in uses. Nil only while `accounts` is empty.
    @Published private(set) var activeID: UUID?

    /// Incremented when the active credentials change (different account or new
    /// password). Cached Apple sessions are dropped when it changes.
    @Published private(set) var revision: Int = 0

    /// Set when the keychain refused a write (the password won't survive a
    /// relaunch). Nil normally.
    @Published private(set) var keychainWarning: String?

    /// The developer team each Apple ID signs with, once picked, by its email
    /// in lower case (`teamKey`). An Apple ID on one team has none here.
    @Published private(set) var teams: [String: DeveloperTeam] = [:]

    /// The team each Apple ID last signed in with, the same way: what tells
    /// which of them can refresh an app.
    private(set) var lastTeams: [String: String] = [:]

    private static let accountsKey = "savedAppleAccounts"
    private static let lastTeamsKey = "lastTeamByAppleID"
    private static let activeKey = "activeAppleAccountID"
    private static let teamsKey = "signingTeamByAppleID"
    private static let passwords = KeychainPasswords(service: "com.frizzle.SideInstaller.appleID")

    /// Passwords the keychain rejected, kept in memory for this launch only.
    private var volatilePasswords: [UUID: String] = [:]

    private init() {
        let defaults = UserDefaults.standard
        if let data = defaults.data(forKey: Self.accountsKey),
           let decoded = try? JSONDecoder().decode([SavedAccount].self, from: data) {
            accounts = decoded
        }
        if let raw = defaults.string(forKey: Self.activeKey), let id = UUID(uuidString: raw),
           accounts.contains(where: { $0.id == id }) {
            activeID = id
        } else {
            activeID = accounts.first?.id
        }
        if let data = defaults.data(forKey: Self.teamsKey),
           let decoded = try? JSONDecoder().decode([String: DeveloperTeam].self, from: data) {
            teams = decoded
        }
        lastTeams = defaults.dictionary(forKey: Self.lastTeamsKey) as? [String: String] ?? [:]
        Self.keepPasswordsOnThisDevice()
    }

    // MARK: - The active account

    var active: SavedAccount? {
        guard let activeID else { return nil }
        return accounts.first { $0.id == activeID }
    }

    /// The active account's email, or "" when none is saved.
    var activeAppleID: String { active?.normalized ?? "" }

    /// The active account's password, or "" when none is saved.
    var activePassword: String {
        guard let active else { return "" }
        return password(for: active)
    }

    /// True when there is no account to sign in with.
    var isEmpty: Bool { accounts.isEmpty }

    /// True when `account` is the one in use.
    func isActive(_ account: SavedAccount) -> Bool { account.id == activeID }

    /// True when `appleID` is one of the saved accounts, active or not.
    func isSaved(_ appleID: String) -> Bool {
        let email = appleID.trimmingCharacters(in: .whitespacesAndNewlines)
        return accounts.contains { $0.normalized.caseInsensitiveCompare(email) == .orderedSame }
    }

    func password(for account: SavedAccount) -> String {
        volatilePasswords[account.id] ?? Self.passwords.read(account.id.uuidString) ?? ""
    }

    /// Drops the sign-ins kept for the active account: what sign-in reports of
    /// this device has changed (`Engine.setClientConfig`).
    func dropSignIns() { revision += 1 }

    // MARK: - The team that signs

    /// The team `appleID` signs with, when one was picked: asked the first time
    /// a sign-in finds it on more than one team, and used by every sign-in of
    /// it after that (install, refresh, Certificates, Entitlements).
    func team(for appleID: String) -> DeveloperTeam? {
        teams[Self.teamKey(appleID)]
    }

    /// Remembers `team` as the one `appleID` signs with. The sign-in that
    /// asked uses it already, so nothing signed in is dropped.
    func remember(_ team: DeveloperTeam, for appleID: String) {
        teams[Self.teamKey(appleID)] = team
        persistTeams()
    }

    /// Forgets the team `appleID` signs with, so its next sign-in asks again.
    /// For the active account, the sign-ins kept for it are dropped too
    /// (`revision`), since they're on the old team.
    func forgetTeam(for appleID: String) {
        guard teams.removeValue(forKey: Self.teamKey(appleID)) != nil else { return }
        persistTeams()
        if Self.teamKey(appleID) == Self.teamKey(activeAppleID) { revision += 1 }
    }

    /// Notes that a sign-in of `appleID` signs with team `teamID`, the ID its
    /// summary names (`Engine.teamID(inSummary:)`). A remembered team that
    /// isn't that one is dropped: the account is no longer on it, and has one
    /// team left, so nothing was asked.
    func signedIn(_ appleID: String, withTeam teamID: String?) {
        let key = Self.teamKey(appleID)
        if let teamID, lastTeams[key] != teamID {
            lastTeams[key] = teamID
            UserDefaults.standard.set(lastTeams, forKey: Self.lastTeamsKey)
        }
        guard let teamID, let remembered = teams[key], remembered.teamId != teamID else { return }
        teams[key] = nil
        persistTeams()
    }

    /// The team `appleID` last signed in with.
    func lastTeam(of appleID: String) -> String? { lastTeams[Self.teamKey(appleID)] }

    /// The saved Apple ID that signs for team `teamID`, as its last sign-in had
    /// it: the one in use when it's that, else the oldest. Nil when none is
    /// known to.
    func account(forTeam teamID: String) -> SavedAccount? {
        Self.account(forTeam: teamID, among: accounts, active: active, lastTeams: lastTeams)
    }

    static func account(forTeam teamID: String, among accounts: [SavedAccount], active: SavedAccount?,
                        lastTeams: [String: String]) -> SavedAccount? {
        let known = accounts.filter { lastTeams[teamKey($0.normalized)] == teamID }
        return known.first { $0.id == active?.id } ?? known.first
    }

    /// Apple IDs don't tell case apart.
    private static func teamKey(_ appleID: String) -> String {
        appleID.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    // MARK: - Mutations

    /// Adds or updates an Apple ID and makes it active. Updates `existing` if
    /// given, otherwise any account with the same email (so a new password
    /// doesn't create a duplicate). When `existing` is edited into the email
    /// of another saved account, the two become one: that account takes the
    /// password and `existing` is removed, since the team and the Apple
    /// session are kept by email and two rows would share them.
    @discardableResult
    func save(appleID: String, password: String, replacing existing: SavedAccount? = nil) -> SavedAccount {
        let email = appleID.trimmingCharacters(in: .whitespacesAndNewlines)
        var target = existing
            ?? accounts.first { $0.normalized.caseInsensitiveCompare(email) == .orderedSame }
        if let existing, let twin = Self.twin(of: email, in: accounts, besides: existing.id) {
            discard(existing)
            target = twin
        }

        let account: SavedAccount
        if let target, let idx = accounts.firstIndex(where: { $0.id == target.id }) {
            // A changed password or email invalidates the saved Apple session.
            if password != self.password(for: target) || email != target.normalized {
                Self.forgetAppleSession(for: target.normalized)
            }
            // Another Apple ID is on teams of its own.
            if Self.teamKey(email) != Self.teamKey(target.normalized),
               teams.removeValue(forKey: Self.teamKey(target.normalized)) != nil {
                persistTeams()
            }
            accounts[idx].appleID = email
            account = accounts[idx]
        } else {
            account = SavedAccount(appleID: email)
            accounts.append(account)
        }
        store(password: password, for: account.id)
        activeID = account.id
        persist()
        revision += 1
        return account
    }

    /// Removes an Apple ID and its password. If it was active, the first
    /// remaining account becomes active.
    func remove(_ account: SavedAccount) {
        discard(account)
        if activeID == account.id {
            activeID = accounts.first?.id
            revision += 1
        }
        persist()
    }

    /// The saved account other than `id` whose email is `email`, whatever its
    /// case: the one an edit to that email would double.
    static func twin(of email: String, in accounts: [SavedAccount], besides id: UUID) -> SavedAccount? {
        let email = email.trimmingCharacters(in: .whitespacesAndNewlines)
        return accounts.first { $0.id != id && $0.normalized.caseInsensitiveCompare(email) == .orderedSame }
    }

    /// Takes `account` and its password out. Its Apple session and team go
    /// too, unless another saved account has the same email: those are kept by
    /// email, and that account still signs in with them. The caller persists.
    private func discard(_ account: SavedAccount) {
        accounts.removeAll { $0.id == account.id }
        volatilePasswords[account.id] = nil
        Self.passwords.delete(account.id.uuidString)
        let key = Self.teamKey(account.normalized)
        guard !accounts.contains(where: { Self.teamKey($0.normalized) == key }) else { return }
        Self.forgetAppleSession(for: account.normalized)
        if teams.removeValue(forKey: key) != nil {
            persistTeams()
        }
    }

    /// Make `account` the one every sign-in uses.
    func activate(_ account: SavedAccount) {
        guard activeID != account.id, accounts.contains(where: { $0.id == account.id }) else { return }
        activeID = account.id
        persist()
        revision += 1
    }

    /// Delete the developer session the Rust core saved for `appleID`, so its
    /// next sign-in logs in to Apple again instead of reusing the token.
    private static func forgetAppleSession(for appleID: String) {
        _ = si_forget_apple_session(PrivateStore.isideload.path, appleID)
    }

    // MARK: - Persistence

    private func persist() {
        let defaults = UserDefaults.standard
        if let data = try? JSONEncoder().encode(accounts) {
            defaults.set(data, forKey: Self.accountsKey)
        }
        defaults.set(activeID?.uuidString, forKey: Self.activeKey)
    }

    private func persistTeams() {
        if let data = try? JSONEncoder().encode(teams) {
            UserDefaults.standard.set(data, forKey: Self.teamsKey)
        }
    }

    /// Saves the password to the keychain, or to memory with a warning if the
    /// keychain refuses.
    private func store(password: String, for id: UUID) {
        if let status = Self.passwords.write(password, for: id.uuidString) {
            volatilePasswords[id] = password
            keychainWarning = L("This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.", Int(status))
        } else {
            volatilePasswords[id] = nil
            keychainWarning = nil
        }
    }

    /// Moves passwords saved by earlier versions, readable after first unlock
    /// on any device a backup is restored to, to `KeychainPasswords.accessibility`. Matches only
    /// those, so it does nothing once they're moved; one the keychain can't
    /// update yet (say, before the first unlock) is tried again next launch.
    private static func keepPasswordsOnThisDevice() {
        let saved: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrService as String: passwords.service,
                                    kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock]
        SecItemUpdate(saved as CFDictionary,
                      [kSecAttrAccessible as String: KeychainPasswords.accessibility] as CFDictionary)
    }
}
