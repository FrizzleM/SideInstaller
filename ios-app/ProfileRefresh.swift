import Foundation

// MARK: - Refresh with profiles only (beta)
//
// What decides whether an installed app can be refreshed by a new provisioning
// profile alone (`Engine.refreshProfileOnly`). Both checks are strict: an app
// they turn away is signed and installed again, as every app is with the
// setting off, so a wrong "no" costs time and a wrong "yes" an app that stops
// opening days later.

/// The checks behind Settings › Advanced › Refresh with profiles only. Static
/// functions with no device or UI state, so they can be tested on their own.
enum ProfileRefresh {

    /// Where the setting is kept. Off until the user turns it on.
    static let enabledKey = "profileOnlyRefresh"

    /// What the bundle IDs start with of the apps a refresh always signs and
    /// installs again. The app stores get their certificate and pairing file
    /// written into the bundle as it is signed, and renew their own App ID;
    /// LiveContainer may hold SideStore, and Madeira renews its own profile.
    static let alwaysReinstalled = [
        "com.SideStore.SideStore",
        "com.rileytestut.AltStore",
        "app.stik.store",
        "com.kdt.livecontainer",
        MadeiraPairingHandoff.bundleID,
    ]

    /// Why the app installed as `bundleID` (team ID and all) has to be signed
    /// and installed again from its IPA, for the log; nil when a new profile
    /// may do. `isCustomized` is set when the Customize sheet changes the IPA
    /// as it is signed.
    static func fullRefreshReason(bundleID: String, installedVersion: String?, ipaVersion: String?,
                                  isCustomized: Bool) -> String? {
        if alwaysReinstalled.contains(where: { bundleID.hasPrefix($0) }) {
            return "its refresh also renews what is inside the app"
        }
        if isCustomized {
            return "Customize changes it as it is signed"
        }
        guard let installedVersion, let ipaVersion, !installedVersion.isEmpty else {
            return "its version isn't known"
        }
        guard installedVersion == ipaVersion else {
            return "version \(installedVersion) is installed and the IPA is \(ipaVersion)"
        }
        return nil
    }

    /// Why `new` can't stand in for `old`, the profile an installed app runs
    /// under, on the device `udid`; nil when it can. For the log.
    ///
    /// `new` has to be for the same App ID, run out later, trust every
    /// certificate `old` does (the app is signed with one of them), grant
    /// every entitlement `old` does with the same value (the app's signature
    /// claims them) and list the device.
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
            guard let granted = new.entitlements[key] as? NSObject,
                  let wanted = value as? NSObject, granted.isEqual(wanted) else {
                return "the new profile doesn't grant \(key) as the current one does"
            }
        }
        let listsDevice = !udid.isEmpty && new.provisionedDevices.contains(where: {
            $0.caseInsensitiveCompare(udid) == .orderedSame
        })
        guard new.provisionsAllDevices || listsDevice else {
            return "the new profile doesn't list this device"
        }
        return nil
    }

    /// Whether `new` can stand in for `old` (see `replacementProblem`).
    static func canReplace(old: ProvisioningProfile, new: ProvisioningProfile,
                           udid: String, now: Date) -> Bool {
        replacementProblem(old: old, new: new, udid: udid, now: now) == nil
    }
}
