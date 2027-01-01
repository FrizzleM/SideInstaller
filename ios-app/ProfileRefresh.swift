import Foundation

// MARK: - Refresh with profiles only
//
// What decides whether an installed app can be refreshed by a new provisioning
// profile alone (`Engine.refreshProfileOnly`), as SideStore, AltStore and
// siboot refresh theirs. The checks are strict: an app they turn away is signed
// and installed again, as every app is with the setting off, so a wrong "no"
// costs time and a wrong "yes" an app that stops opening days later.

/// The checks behind Settings › Advanced › Refresh with profiles only. Static
/// functions with no device or UI state, so they can be tested on their own.
enum ProfileRefresh {

    /// Where the setting is kept, once the user has changed it.
    static let enabledKey = "profileOnlyRefresh"

    /// Whether the setting is on: unless the user turned it off.
    static func isEnabled(in defaults: UserDefaults = .standard) -> Bool {
        defaults.object(forKey: enabledKey) as? Bool ?? true
    }

    static let appGroupsKey = "com.apple.security.application-groups"
    static let memoryLimitKey = "com.apple.developer.kernel.increased-memory-limit"

    /// The app groups `profile` grants, for an App ID that has to be registered
    /// again.
    static func appGroups(of profile: ProvisioningProfile) -> [String] {
        profile.entitlements[appGroupsKey] as? [String] ?? []
    }

    /// Whether `profile` grants Increased Memory Limit.
    static func hasIncreasedMemoryLimit(_ profile: ProvisioningProfile) -> Bool {
        profile.entitlements[memoryLimitKey] as? Bool == true
    }

    /// What `fullRefreshReason` compares an installed app with: the IPA it can
    /// be signed again from.
    struct IPAState {
        let version: String?
        /// The Customize sheet changes the IPA as it is signed.
        let isCustomized: Bool
    }

    /// Why `app` has to be signed and installed again from its IPA, for the
    /// log; nil when a new profile may do. With no `ipa` there's nothing newer
    /// or customized to bring, so only what a profile can't do counts.
    /// `extensionIDs` are the App IDs SideInstaller gave its extensions, which
    /// get a new profile each.
    static func fullRefreshReason(for app: SideloadedAppStatus, ipa: IPAState?,
                                  extensionIDs: [String] = []) -> String? {
        if let ipa {
            if ipa.isCustomized {
                return "Customize changes it as it is signed"
            }
            // An IPA newer than what's installed is an update the refresh
            // brings. An older one isn't: the app updated itself since, and
            // signing the IPA again would take it back.
            guard let installed = app.app.version, !installed.isEmpty, let version = ipa.version else {
                return "its version isn't known"
            }
            guard installed == version || UpdateChecker.isNewer(installed, than: version) else {
                return "version \(installed) is installed and the IPA is \(version)"
            }
        }
        if extensionProfilesInUse(app).contains(where: { !extensionIDs.contains($0.bundleIdentifier) }) {
            return "its extensions have profiles of their own"
        }
        return nil
    }

    /// The profiles of their own that `app`'s extensions run under, which a new
    /// profile for the app does nothing for. SideInstaller signs extensions
    /// with the app's profile; other tools can give each its own, fetched along
    /// with the app's. One that runs out a day or more before the app's is left
    /// over from an earlier signing.
    static func extensionProfilesInUse(_ app: SideloadedAppStatus) -> [ProvisioningProfile] {
        guard let expires = app.current?.expirationDate else { return [] }
        return app.extensionProfiles.filter {
            ($0.expirationDate ?? .distantPast) > expires.addingTimeInterval(-86_400)
        }
    }

    /// Why `new` can't stand in for `old`, the profile an installed app runs
    /// under, on the device `udid`; nil when it can. For the log.
    ///
    /// `new` has to be for the same App ID, run out later, trust every
    /// certificate `old` does (the app is signed with one of them), grant
    /// every entitlement `old` does with the same value, or a list that has all
    /// of the old one's (the app's signature claims them), and list the device. It may not grant any other: one
    /// turned on since, under Tools › Entitlements, takes effect only once the
    /// app is signed with it.
    static func replacementProblem(old: ProvisioningProfile, new: ProvisioningProfile,
                                   udid: String, now: Date) -> String? {
        guard !old.applicationIdentifier.isEmpty, !old.isWildcard, !new.isWildcard,
              new.applicationIdentifier == old.applicationIdentifier else {
            return "the new profile is for another App ID"
        }
        guard let expires = new.expirationDate, expires > now else {
            return "the new profile has run out already"
        }
        guard let oldExpires = old.expirationDate, expires > oldExpires else {
            return "the new profile doesn't last longer than the current one"
        }
        guard !old.developerCertificates.isEmpty,
              old.developerCertificates.allSatisfy({ new.developerCertificates.contains($0) }) else {
            return "the signing certificate has changed"
        }
        for (key, value) in old.entitlements {
            guard covers(new.entitlements[key], value) else {
                return "the new profile doesn't grant \(key) as the current one does"
            }
        }
        if let added = new.entitlements.keys.filter({ old.entitlements[$0] == nil }).min() {
            return "the new profile also grants \(added), which the app has to be signed with"
        }
        let listsDevice = !udid.isEmpty && new.provisionedDevices.contains(where: {
            $0.caseInsensitiveCompare(udid) == .orderedSame
        })
        guard new.provisionsAllDevices || listsDevice else {
            return "the new profile doesn't list this device"
        }
        return nil
    }

    /// Whether an entitlement's value in a new profile covers the old one's: the
    /// same, or a list with everything the old one had, in any order.
    private static func covers(_ new: Any?, _ old: Any) -> Bool {
        if let new = new as? [NSObject], let old = old as? [NSObject] { return old.allSatisfy(new.contains) }
        guard let new = new as? NSObject, let old = old as? NSObject else { return false }
        return new.isEqual(old)
    }

    /// The profiles of the free team `teamID` that a newer one on the iPhone
    /// stands in for whole: for the same App ID, with every certificate and
    /// entitlement of the old one. A paid team's are left alone.
    static func superseded(_ profiles: [ProvisioningProfile], teamID: String) -> [ProvisioningProfile] {
        let ours = profiles.filter { $0.isFreeTeams && $0.teamIdentifier == teamID && !$0.isWildcard }
        return Dictionary(grouping: ours, by: \.applicationIdentifier).values.flatMap { same -> [ProvisioningProfile] in
            func age(_ p: ProvisioningProfile) -> (Date, Date) {
                (p.expirationDate ?? .distantPast, p.creationDate ?? .distantPast)
            }
            guard let newest = same.max(by: { age($0) < age($1) }) else { return [] }
            return same.filter { old in
                old.uuid != newest.uuid
                    && old.developerCertificates.allSatisfy(newest.developerCertificates.contains)
                    && old.entitlements.allSatisfy { covers(newest.entitlements[$0.key], $0.value) }
            }
        }
    }
}
