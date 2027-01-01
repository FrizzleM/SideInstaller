import Foundation

// MARK: - Apple Watch apps
//
// An app's Apple Watch app is signed along with it, under App IDs of its own and
// with profiles that list the Watch. watchOS takes it from the iPhone's copy
// only when a paid team signed it, so a free one's goes to the Watch from here,
// through the iPhone (`si_watch_install`), after BariStore and WatchBridge. It
// takes no new profile without the app either, so a refresh signs the Watch app
// again and sends it once it has few days left.

enum WatchApp {
    /// What sending one has come to.
    enum Step: Int32 {
        /// The Watch asks whether to trust SideInstaller, the first time only.
        case trust = 1
        case installing = 2

        /// What a refresh says it's doing.
        var status: String {
            switch self {
            case .trust:      L("Tap Trust on your Apple Watch")
            case .installing: L("Installing on your Apple Watch")
            }
        }
    }

    enum Failure: Error {
        /// The Watch doesn't run the code the app has.
        case tooOld
        /// The user went on without it.
        case skipped
        case failed(String)
    }

    /// `AppSigning.watchUntil` of an app whose Watch app has yet to get to the
    /// Watch.
    static let notThereYet = Date.distantPast

    /// How long before it stops opening a refresh sends it again.
    static let early: TimeInterval = 4 * 86_400

    /// Whether a refresh has to send the Watch app of an app signed as `signing`
    /// again.
    static func isDue(_ signing: AppSigning?, now: Date = Date()) -> Bool {
        signing?.watchUntil.map { $0 < now + early } ?? false
    }

    /// Whether it goes to the Watch from here, by when its profile runs out: a
    /// free team's lasts seven days, a paid one's a year.
    static func goesFromHere(expires: Date?, now: Date = Date()) -> Bool {
        expires.map { $0 < now + 30 * 86_400 } ?? true
    }

    /// The identifiers signing gives an app's Watch apps and their extensions
    /// once the app `original` is `bundleID` (isideload's `name_watch_apps`):
    /// each is under the app it's in, as iOS and watchOS ask.
    static func identifiers(of apps: [IPALibrary.WatchApp], original: String, bundleID: String) -> [String] {
        func moved(_ identifier: String, from old: String, to new: String) -> String {
            identifier.hasPrefix(old + ".")
                ? new + identifier.dropFirst(old.count)
                : "\(new).\(identifier.split(separator: ".").last ?? "watchkitapp")"
        }
        return apps.flatMap { app in
            let name = moved(app.bundleID, from: original, to: bundleID)
            return [name] + app.extensions.map { identifier in
                let its = moved(identifier, from: original, to: bundleID)
                return its.hasPrefix(name + ".") ? its : moved(identifier, from: app.bundleID, to: name)
            }
        }
    }
}

extension SignedApp {
    /// It was signed with its Apple Watch app.
    var hasWatchApp: Bool { ownIDs.keys.contains(where: AppSigning.isOnWatch) }
}

/// Asks what's going on in another thread to stop.
final class StopFlag: @unchecked Sendable {
    private let lock = NSLock()
    private var isSet = false

    func set() { lock.withLock { isSet = true } }
    var isStopped: Bool { lock.withLock { isSet } }
}
