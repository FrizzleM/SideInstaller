import SwiftUI

/// SideInstaller installing a new copy over itself. iOS ends this process as it
/// puts the new copy in place, which looks like a crash to whoever isn't told:
/// `SelfReplacementNotice` says so beforehand, `InstallActivity` takes its
/// surfaces down in time, and the new copy says at launch that it's the new one.
enum SelfReplacement {
    /// Where the copy that started the install was.
    private static let key = "selfReplacementFrom"

    /// This copy's version, e.g. "2.8.0".
    static let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "?"

    /// Notes, written out at once, that a new copy is about to take the place of
    /// the one at `path`.
    static func begin(at path: String = Bundle.main.bundlePath, defaults: UserDefaults = .standard) {
        defaults.set(path, forKey: key)
        defaults.synchronize()
    }

    /// Forgets it: the install failed, or left this process running.
    static func end(defaults: UserDefaults = .standard) {
        defaults.removeObject(forKey: key)
    }

    /// At launch: true once in a copy that took another one's place. iOS puts
    /// each installed copy of an app in a new folder, so one still in the old
    /// folder is the old copy, whose install didn't get there.
    static func tookPlace(path: String = Bundle.main.bundlePath, defaults: UserDefaults = .standard) -> Bool {
        guard let old = defaults.string(forKey: key) else { return false }
        end(defaults: defaults)
        return old != path
    }
}

/// Says, while SideInstaller installs a new copy over itself, that it's going
/// to close. Nothing at any other time.
struct SelfReplacementNotice: View {
    @Environment(Engine.self) private var engine

    var body: some View {
        if engine.replacesItself {
            Text(L("SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen."))
                .font(.footnote)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .transition(.opacity)
        }
    }
}
