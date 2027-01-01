import Foundation
import Network
import Observation
import UIKit
import SideInstallerFFI

/// One ordered step of the one-click install.
enum Step: Int, CaseIterable, Identifiable {
    case network, pair, connect, signIn, download, sign, install, writePairing

    var id: Int { rawValue }

    /// Checklist label for this step, naming the chosen build.
    func title(for source: InstallSource) -> String {
        switch self {
        case .network:      return L("Check the connection")
        case .pair:         return L("Get pairing file")
        case .connect:      return L("Open the device link")
        case .signIn:       return L("Sign in to Apple ID")
        // An imported IPA is read off disk rather than downloaded.
        case .download:     return source == .custom ? L("Use your imported IPA")
                                                     : L("Download %@", source.shortName)
        case .sign:         return L("Sign the app")
        case .install:      return L("Install %@", source.shortName)
        case .writePairing: return L("Finish setup")
        }
    }
}

enum StepState {
    case pending   // not started
    case active    // running
    case waiting   // running, but blocked on something the user must do
    case done      // finished OK
    case failed    // stopped here
}

/// A contextual instruction card shown to the user.
struct Guide: Hashable {
    var title: String
    var systemImage: String
    var steps: [String]
    var actionLabel: String?
    var actionURLString: String?
    /// Draws `LoopbackSetup` in place of the steps and action: the guide is
    /// for the backup connection.
    var showsLoopbackSetup = false
    /// Offers to connect LocalDevVPN under the steps, where it's installed:
    /// the way on without Wi-Fi or Personal Hotspot.
    var offersLocalDevVPN = false

    var actionURL: URL? { actionURLString.flatMap(URL.init(string:)) }
}

/// What signing a custom IPA costs in App IDs, shown before it's signed.
struct AppIDCost: Hashable {
    /// The App IDs signing would register: the app's, if the Apple ID doesn't
    /// have it yet, and those of extensions that get one each. The others are
    /// signed with the app's profile and need none.
    let newIDs: [String]
    /// How many more Apple allows now; nil when it doesn't say.
    let available: Int?
    /// The limit, 10 a week for a free Apple ID; nil when Apple doesn't say.
    let limit: Int?
    /// When the soonest of the Apple ID's App IDs expires, freeing its slot.
    let nextExpiry: Date?
    /// The App ID the app is signed under.
    var appID = ""
    /// How many of its extensions get an App ID each.
    var extensions = 0
    /// Every App ID the Apple ID has now.
    var listed: [TeamAppID] = []
    var teamID = ""
    /// The ones no app uses any more. Empty where the app can't take one: it
    /// renews itself, or it isn't known which apps are on the iPhone.
    var free: [TeamAppID] = []

    var cost: Int { newIDs.count }
    /// The free ones the app can take in place of a new one of its own.
    var takeable: [TeamAppID] {
        newIDs.contains(appID) ? free.filter { !$0.identifier.hasPrefix(appID + ".") } : []
    }
    /// App IDs left over under the app's own, from extensions it had before,
    /// which its extensions take when there are too few for new ones.
    private var spare: Int {
        let new = newIDs.filter { $0 != appID }.count
        let under = listed.filter { $0.identifier.hasPrefix(appID + ".") }.count
        return Swift.min(new, Swift.max(0, under - (extensions - new)))
    }
    /// False when Apple says too few are left: signing would stop with 9120.
    var isAffordable: Bool { available.map { cost - spare <= $0 } ?? true }
    /// What's left once this install has registered its App IDs.
    var remainingAfter: Int? { available.map { Swift.max(0, $0 - cost) } }
}

/// A question a run waits on, answered with one of its buttons.
struct RunQuestion: Hashable {
    let title: String
    let systemImage: String
    let message: String
    /// What the buttons say, the way on first. Cancel is always there too.
    let options: [String]
}

/// A step failure carrying a user-facing message.
enum EngineError: LocalizedError {
    case message(String)
    /// iOS refused the app for something its extensions can cause, signed with
    /// the app's own profile: with an App ID each, it may take them.
    case extensionsRefused(String)
    /// Apple error 7460: a signing certificate already exists or is pending.
    case certExists
    /// Apple error 8220: the device UDID couldn't be registered with the team.
    case deviceRegistration(udid: String, raw: String)
    /// GrandSlam error -20209: Apple locked the account until it's reset at iForgot.
    case accountLocked
    /// Apple developer error 1102: the account's owner is too young for
    /// developer services.
    case underage
    /// Apple developer error 2160: the Apple Account's email address isn't
    /// verified yet.
    case emailUnverified
    /// Apple error 9120, or the signer's own check: no App IDs left this week.
    case appIDLimit
    /// installd refused a fourth app signed by a free Apple ID.
    case appLimit
    /// installd refused the Apple ID's certificate (`Engine.isRefusedCertificate`).
    case certRefused

    var errorDescription: String? {
        switch self {
        case let .message(m), let .extensionsRefused(m):
            return m
        case .accountLocked:
            return L("Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.")
        case .underage:
            return L("Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.")
        case .emailUnverified:
            return L("Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.")
        case .appIDLimit:
            return L("This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.")
        case .appLimit:
            return L("This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.")
        case .certRefused:
            return L("iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.")
        case .certExists:
            return L("Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.")
        case let .deviceRegistration(udid, raw):
            let tail = udid.isEmpty ? "" : L(" (UDID %@)", udid)
            return L("Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.",
                     tail, raw)
        }
    }
}

/// All install logic. A singleton so the C log callback can reach it.
@Observable
final class Engine {

    static let shared = Engine()

    // MARK: Inputs

    /// Active Apple ID credentials, read from `AccountStore` (entered during
    /// setup, switched in Settings › Account). Views observe the store directly.
    var appleID: String { AccountStore.shared.activeAppleID }
    var applePassword: String { AccountStore.shared.activePassword }
    /// Anisette server in use: the one picked in Settings or, with Auto on,
    /// the one the last successful sign-in used. Persisted.
    var anisetteURL: String = Engine.savedAnisetteURL() {
        didSet {
            guard anisetteURL != oldValue else { return }
            UserDefaults.standard.set(anisetteURL, forKey: Engine.anisetteURLKey)
        }
    }

    static let anisetteURLKey = "anisetteServerURL"

    /// Settings › Anisette Server › Auto: sign-in tries the servers in order
    /// of how likely they are to work, from `anisetteURL` (see
    /// `anisetteCandidates`). Off, the server picked there is the only one
    /// tried. On by default, as every sign-in tried them all before 1.6.
    var anisetteAuto: Bool =
        (UserDefaults.standard.object(forKey: Engine.anisetteAutoKey) as? Bool) ?? true {
        didSet {
            guard anisetteAuto != oldValue else { return }
            UserDefaults.standard.set(anisetteAuto, forKey: Engine.anisetteAutoKey)
        }
    }

    static let anisetteAutoKey = "anisetteServerAuto"

    /// The saved anisette server, or the one to start with, saved.
    ///
    /// Until 1.5.2 the default was `AnisetteServer.legacyDefault`, and a pick
    /// that stayed the default wasn't saved. Someone who signed in through it
    /// has an anisette identity on its library, with a developer token that
    /// only works with that identity, so they stay on it: moving them to the
    /// new default would make a new identity, which Apple asks the second
    /// factor for, and sign in again. The start is saved either way, since
    /// from 1.5.2 on a stored identity no longer means an older install.
    static func savedAnisetteURL() -> String {
        if let saved = UserDefaults.standard.string(forKey: anisetteURLKey) { return saved }
        let identity = PrivateStore.isideload.appendingPathComponent("anisette_state").path
        let start = FileManager.default.fileExists(atPath: identity)
            ? AnisetteServer.legacyDefault : AnisetteServer.fallback
        UserDefaults.standard.set(start.address, forKey: anisetteURLKey)
        return start.address
    }
    /// Servers for the picker; a bundled snapshot until the live list loads.
    private(set) var anisetteServers: [AnisetteServer] = AnisetteServer.bundledDefaults
    /// "Start LocalDevVPN when needed" setting: whatever didn't get through to
    /// this iPhone directly starts LocalDevVPN, instead of asking for the backup
    /// connection. On by default.
    /// Stored here (not `@AppStorage`) so the engine and the Settings toggle
    /// share one value.
    var autoStartVPN: Bool =
        (UserDefaults.standard.object(forKey: Engine.autoStartVPNKey) as? Bool) ?? true {
        didSet {
            guard autoStartVPN != oldValue else { return }
            UserDefaults.standard.set(autoStartVPN, forKey: Engine.autoStartVPNKey)
            log(autoStartVPN
                ? "LocalDevVPN will be started when this iPhone can't be reached directly."
                : "LocalDevVPN will no longer be started for you.")
        }
    }

    /// Kept from when the setting started LocalDevVPN at launch, so the choice
    /// carries over.
    static let autoStartVPNKey = "autoStartLocalDevVPN"

    /// Settings › Backup connection › "Check for loopback even without a VPN":
    /// the one network whose router may bring Device IP back, as its interface
    /// and IPv4 subnet. Nil while that's off (NOTES.md, "Loopback through a router").
    private static let lanNetworkKey = "lanLoopbackNetwork"
    static var savedLANNetwork: String? { UserDefaults.standard.string(forKey: lanNetworkKey) }
    /// The UDID the first tunnel over that network gave, which later ones have
    /// to give too (`DeviceConnection.requireThisIPhone`). Setting the switch
    /// forgets it.
    private static let lanDeviceKey = "lanLoopbackDevice"
    static var savedLANDevice: String? {
        get { UserDefaults.standard.string(forKey: lanDeviceKey) }
        set { UserDefaults.standard.set(newValue, forKey: lanDeviceKey) }
    }
    private var selectedLAN = Engine.savedLANNetwork
    private(set) var currentLAN: String?
    private var vpnCarriesDeviceIP = false
    var checkLANLoopback: Bool {
        get { selectedLAN != nil && (vpnCarriesDeviceIP || currentLAN == selectedLAN) }
        set {
            if newValue {
                guard let currentLAN, NetworkStatus.lanLoopbackTarget(deviceIP: deviceHost)?.network == currentLAN
                else { refreshNetworkStatus(); return }
            }
            selectedLAN = newValue ? currentLAN : nil
            Self.savedLANDevice = nil
            UserDefaults.standard.set(selectedLAN, forKey: Self.lanNetworkKey)
            refreshNetworkStatus()
        }
    }

    /// The device queue reads the saved network and checks the live route.
    static func allowedLANLoopbackTarget(deviceIP: String) -> NetworkStatus.LANLoopbackTarget? {
        guard let savedLANNetwork, let target = NetworkStatus.lanLoopbackTarget(deviceIP: deviceIP),
              target.network == savedLANNetwork else { return nil }
        return target
    }

    /// Settings › Backup connection › "Pause to switch VPNs": for where Apple is
    /// only reached through another VPN, which can't run beside Loopback. An
    /// install that went over Loopback then waits while the user switches to
    /// that VPN, and again for Loopback. Off by default.
    var pausesForVPNSwitch: Bool = UserDefaults.standard.bool(forKey: Engine.pausesForVPNSwitchKey) {
        didSet {
            guard pausesForVPNSwitch != oldValue else { return }
            UserDefaults.standard.set(pausesForVPNSwitch, forKey: Engine.pausesForVPNSwitchKey)
            log(pausesForVPNSwitch
                ? "Install will pause for you to switch VPNs."
                : "Install no longer pauses to switch VPNs.")
        }
    }

    static let pausesForVPNSwitchKey = "pausesForVPNSwitch"

    /// Whether a run may pause for the switch: not with an imported certificate,
    /// which asks Apple nothing, and not on mobile data alone, where Mobile
    /// Data Mode has its own Airplane Mode steps. It then only does when its
    /// device link came over the backup connection.
    static func runPausesForVPNSwitch(setting: Bool, importedCertificate: Bool, mobileDataOnly: Bool) -> Bool {
        setting && !importedCertificate && !mobileDataOnly
    }

    /// Settings › Activity Log › Verbose logging: idevice's DEBUG lines, every
    /// plist, XPC message and pairing step exchanged with iOS, go into the log.
    /// Off by default, since they quickly fill it.
    var verboseLogging: Bool = UserDefaults.standard.bool(forKey: Engine.verboseLoggingKey) {
        didSet {
            guard verboseLogging != oldValue else { return }
            UserDefaults.standard.set(verboseLogging, forKey: Engine.verboseLoggingKey)
            si_log_set_verbose(verboseLogging ? 1 : 0)
            log(verboseLogging
                ? "Verbose logging on: idevice's DEBUG lines now go into this log."
                : "Verbose logging off.")
        }
    }

    static let verboseLoggingKey = "verboseLogging"

    /// Settings › Advanced › Refresh with profiles only: a refresh installs a
    /// new provisioning profile for an app instead of signing and installing
    /// the app again, where that is safe (`ProfileRefresh`). On by default.
    var profileOnlyRefresh: Bool = ProfileRefresh.isEnabled() {
        didSet {
            guard profileOnlyRefresh != oldValue else { return }
            UserDefaults.standard.set(profileOnlyRefresh, forKey: ProfileRefresh.enabledKey)
            log(profileOnlyRefresh
                ? "Refresh with profiles only is on: a refresh installs a new provisioning profile where it can, and signs and installs the app again where it can't."
                : "Refresh with profiles only is off: a refresh signs and installs each app again.")
        }
    }

    /// Settings › Advanced › Refresh links run without asking: a
    /// `sideinstaller://refresh` link starts its refresh as it's opened, for an
    /// automation nobody is there to answer. Off by default, and every other
    /// link asks whatever this says.
    var refreshLinksRunUnasked: Bool = UserDefaults.standard.bool(forKey: Engine.refreshLinksRunUnaskedKey) {
        didSet {
            guard refreshLinksRunUnasked != oldValue else { return }
            UserDefaults.standard.set(refreshLinksRunUnasked, forKey: Engine.refreshLinksRunUnaskedKey)
            log(refreshLinksRunUnasked
                ? "Refresh links now run without asking."
                : "Refresh links ask first again.")
        }
    }

    static let refreshLinksRunUnaskedKey = "refreshLinksRunUnasked"

    /// Whether `link` acts without its popup: a refresh link, with the setting
    /// on. During an install it asks like the rest, once the install ends.
    static func linkRunsUnasked(_ link: DeepLink, setting: Bool, isRunning: Bool) -> Bool {
        link == .refresh && setting && !isRunning
    }

    // The loopback VPN's device-side IP; configurable under Backup connection, and kept
    // from one launch to the next (a reflector reached over Tailscale has its
    // own: #198). The default isn't stored, so a later default applies.
    var deviceIP: String = UserDefaults.standard.string(forKey: Engine.deviceIPKey) ?? Engine.defaultDeviceIP {
        didSet {
            let typed = deviceIP.trimmingCharacters(in: .whitespacesAndNewlines)
            if typed.isEmpty || typed == Engine.defaultDeviceIP {
                UserDefaults.standard.removeObject(forKey: Engine.deviceIPKey)
            } else {
                UserDefaults.standard.set(typed, forKey: Engine.deviceIPKey)
            }
            if lanProbe != nil, Self.dialHost(oldValue) != deviceHost { refreshNetworkStatus() }
        }
    }
    /// Device IP's default: the far end of the loopback's tunnel, in
    /// WireGuard's Loopback.conf and LocalDevVPN.
    static let defaultDeviceIP = "10.7.0.1"
    static let deviceIPKey = "deviceIP"
    /// `deviceIP` as a host to dial (`dialHost`).
    var deviceHost: String { Self.dialHost(deviceIP) }
    /// Device IP as typed, normalized to a dialable host, e.g. `10.7.0.1/32` →
    /// `10.7.0.1`. An empty field means the default, as its placeholder shows
    /// and as the next launch reads it: the field itself is left alone, since
    /// it's bound to every keystroke.
    static func dialHost(_ deviceIP: String) -> String {
        let host = NetworkStatus.host(deviceIP)
        return host.isEmpty ? defaultDeviceIP : host
    }
    // Which build to install (SideStore, LiveContainer + SideStore, Madeira, or
    // an imported IPA).
    var installSource: InstallSource = .sideStore
    // Which release track to pull that build from (nightly unless picked).
    var releaseChannel: ReleaseChannel = .nightly
    /// The track the selected build is installed from: the picked one, or the
    /// only one the build offers.
    var selectedChannel: ReleaseChannel {
        let offered = channels(for: installSource)
        return offered.contains(releaseChannel) ? releaseChannel : offered[0]
    }
    /// The channels the picker offers for `source`.
    func channels(for source: InstallSource) -> [ReleaseChannel] {
        source.channels(stableReleased: source.firstStableVersion == nil || stableReleased.contains(source))
    }
    /// Builds whose stable channel waits for a first release (Madeira, until
    /// 0.2.0) that GitHub has shown is out. Remembered across launches and
    /// checked again whenever the build is picked (`checkStableRelease`).
    private(set) var stableReleased: Set<InstallSource> =
        Set((UserDefaults.standard.stringArray(forKey: Engine.stableReleasedKey) ?? [])
            .compactMap(InstallSource.init(rawValue:)))
    private static let stableReleasedKey = "stableReleased"
    /// Versions picked under Advanced, per build and channel; a missing entry
    /// installs the latest release. Not persisted, like the channel.
    private var pickedVersions: [InstallSource: [ReleaseChannel: ReleaseVersion]] = [:]

    /// The version picked for the selected build and channel; nil installs the
    /// latest release.
    var selectedVersion: ReleaseVersion? {
        get { pickedVersions[installSource]?[selectedChannel] }
        set { pickedVersions[installSource, default: [:]][selectedChannel] = newValue }
    }

    /// Each build's releases, listed by the version picker under Advanced.
    private(set) var releaseCatalogs: [InstallSource: ReleaseCatalog] = [:]
    /// The build whose releases are being fetched, if any.
    private(set) var loadingCatalog: InstallSource?
    /// Why the last fetch of a build's releases failed.
    private(set) var catalogErrors: [InstallSource: String] = [:]

    // MARK: Plain-text status readouts

    /// Loopback-tunnel state, polled by `startStatusMonitor`.
    var vpnConnected: Bool = false
    /// A router can provide the backup without connecting a VPN.
    private(set) var lanLoopbackConnected = false
    var backupConnected: Bool { vpnConnected || lanLoopbackConnected }
    /// A device connection can be opened with no VPN: the pairing file allows it
    /// (`pairingOpensDirectly`) and this iPhone has an on-link address to source
    /// from (Wi-Fi or Personal Hotspot). Cached here, updated with the rest of
    /// the network state, because it reads the interface list and
    /// `deviceReachable` is read on every view redraw. See
    /// `DirectLockdownTransport` and `DeviceConnection.connectDirectLockdown`.
    var directConnectionAvailable: Bool = false
    /// Whether the pairing file in use can connect with no VPN, which takes a
    /// lockdown record (`opensDirectly`). When it can't, Loopback is the way to
    /// this iPhone, not the backup, and the pages say so.
    private(set) var pairingOpensDirectly = false
    /// Whether this iPhone wasn't reached without a VPN when last dialled, from
    /// the addresses it has now (`DirectLockdownTransport.failedHere`). The
    /// pages offer the backup connection then.
    var directConnectionFailed: Bool = false
    /// What carries the loopback while it's up, when that can be told.
    var loopbackApp: Loopback.App?
    /// WireGuard carries it, and another app holds the port SideInstaller
    /// answers it on.
    var wireGuardTaken = false
    /// Wi-Fi state (`NetworkStatus.isLAN`), polled alongside the tunnel.
    var wifiConnected: Bool = false
    var vpnStatus: String = "unknown"
    var wifiStatus: String = "unknown"

    /// Minimum iOS that can create its own pairing file (RPPairing host and the
    /// Settings pairing prompt).
    static let minimumOSMajorVersion = 27
    /// The same number as text, for UI copy.
    static var minimumOSText: String { "\(minimumOSMajorVersion)" }

    /// Minimum iOS for everything after pairing: 17.4, the app's deployment
    /// target and what the tunnel to the device's services needs
    /// (CoreDeviceProxy, with the pairing file a computer made).
    static var minimumTunnelOS: OperatingSystemVersion {
        OperatingSystemVersion(majorVersion: 17, minorVersion: 4, patchVersion: 0)
    }
    /// The same version as text, for UI copy.
    static var minimumTunnelOSText: String { "\(minimumTunnelOS.majorVersion).\(minimumTunnelOS.minorVersion)" }
    /// True when `version` is new enough for the install tunnel.
    static func runsTunnel(on version: OperatingSystemVersion) -> Bool {
        let floor = minimumTunnelOS
        return (version.majorVersion, version.minorVersion, version.patchVersion)
            >= (floor.majorVersion, floor.minorVersion, floor.patchVersion)
    }

    /// True when this iPhone can pair with itself, so no computer-made pairing
    /// file is needed. Static so non-isolated code can read it.
    static var deviceCanSelfPair: Bool {
        ProcessInfo.processInfo.isOperatingSystemAtLeast(
            OperatingSystemVersion(majorVersion: minimumOSMajorVersion,
                                   minorVersion: 0, patchVersion: 0))
    }

    var canSelfPair: Bool { Engine.deviceCanSelfPair }

    /// True below iOS 27 on hardware that can update to it, where updating
    /// makes the computer-made pairing file unnecessary. iOS 27 runs on the
    /// same iPhones as iOS 26 (iPhone 11 and SE 2nd generation on); iPadOS 27
    /// drops the A12/A12X iPads (8th generation iPad, mini 5, Air 3, the 2018
    /// iPad Pros) but keeps the 2020 A12Z iPad Pros.
    static var canUpdateToSelfPairingOS: Bool {
        guard !deviceCanSelfPair else { return false }
        let model = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"]
            ?? ProblemReport.sysctlString("hw.machine")
        return model.map(supportsSelfPairingOS) ?? false
    }

    /// Whether a hardware model, e.g. "iPhone12,8", is on the iOS/iPadOS 27 list.
    static func supportsSelfPairingOS(model: String) -> Bool {
        let family = model.prefix { $0.isLetter }
        let numbers = model.dropFirst(family.count).split(separator: ",").compactMap { Int($0) }
        guard numbers.count == 2 else { return false }
        let (major, minor) = (numbers[0], numbers[1])
        switch family {
        case "iPhone": return major >= 12               // iPhone12,1 = iPhone 11
        case "iPad": return major >= 12                 // iPad12,1 = iPad (9th generation)
            || (major == 8 && minor >= 9)               // iPad8,9–8,12 = 2020 iPad Pros
        default: return false
        }
    }

    /// Whether Developer Mode is on, from the `security.mac.amfi.developer_mode_status`
    /// sysctl AMFI publishes; nil when this iOS won't let the app read it.
    /// Static so non-isolated code can read it.
    static var developerModeIsOn: Bool? {
        var value: Int32 = 0
        var size = MemoryLayout<Int32>.size
        guard sysctlbyname("security.mac.amfi.developer_mode_status", &value, &size, nil, 0) == 0,
              size == MemoryLayout<Int32>.size else { return nil }
        return value != 0
    }

    /// True when SideInstaller runs as a LiveContainer guest. iOS then applies
    /// LiveContainer's Info.plist to the process, not SideInstaller's.
    static var runsInLiveContainer: Bool { getenv("LC_HOME_PATH") != nil }

    /// False from iOS 26.4 on, where lockdownd hangs up on a connection that
    /// reaches it through a loopback VPN, on its first request. A lockdown pair
    /// record (jitterbugpair, “pymobiledevice3 lockdown pair”, idevice_pair's
    /// “Lockdown”) then can't open the tunnel however fresh it is, while an
    /// RPPairing one can. Reported from 26.4 beta 1 through 26.6.2, and the
    /// same reset is measured here on iOS 27. See NOTES.md ("iOS 26.4+:
    /// lockdownd hangs up on loopback connections").
    static var lockdownWorksOverLoopback: Bool {
        !ProcessInfo.processInfo.isOperatingSystemAtLeast(
            OperatingSystemVersion(majorVersion: 26, minorVersion: 4, patchVersion: 0))
    }

    /// False from iOS 26.4 on, where a classic lockdown pair record made here
    /// would be no use: lockdownd hangs up on it through the loopback VPN, for
    /// this app and for every app it's handed to (`lockdownWorksOverLoopback`).
    /// On iOS 27 it can't even be made: lockdownd answers `Pair` over the
    /// tunnel with `InvalidHostID` whatever the request carries. See NOTES.md
    /// ("lockdownd refuses it").
    static var canMintLockdownRecord: Bool { lockdownWorksOverLoopback }

    /// False when iOS is too old for the install tunnel, even with an imported
    /// pairing file.
    var osSupported: Bool {
        Engine.runsTunnel(on: ProcessInfo.processInfo.operatingSystemVersion)
    }

    /// True when there's a pairing file on disk to connect with.
    var hasPairingFile: Bool {
        fileExistsNonEmpty(pairingFilePath ?? PairingController.pairingFilePath())
    }

    /// This iPhone's iOS version, e.g. "18.5".
    var osVersionText: String {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        return "\(v.majorVersion).\(v.minorVersion)"
    }

    /// Filename of the imported pairing file, if the one on disk was imported.
    /// Persisted across launches.
    private(set) var importedPairingName: String? =
        UserDefaults.standard.string(forKey: Engine.importedPairingNameKey)
    /// True while a picked pairing file is being read in.
    private(set) var isImportingPairing = false

    static let importedPairingNameKey = "importedPairingFileName"
    var pairingStatus: String = L("not paired")
    var signInStatus: String = "signed out"

    // Path to the pairing file in use (generated by RPPairing or imported).
    var pairingFilePath: String?

    // MARK: One-click orchestration state

    /// Per-step status, behind the checklist and progress bar.
    var stepStates: [Step: StepState] = Dictionary(
        uniqueKeysWithValues: Step.allCases.map { ($0, .pending) })

    /// Install percentage (0…1) streamed from installation_proxy.
    var installProgress: Double = 0

    /// How much of the build's download has arrived (0…1). It starts under the
    /// steps before its own, which can so begin part-way.
    private(set) var downloadProgress: Double = 0

    /// The pairing PIN to display prominently, when one has been issued.
    var pairingPIN: String?

    /// True once the code typed into Settings wasn't the one shown, while this
    /// iPhone's pairing goes on: the steps then say how to get a new one.
    var pairingCodeRefused = false {
        didSet { if pairingCodeRefused, guide != nil { setGuide(Guides.pairing(codeRefused: true)) } }
    }

    /// Short human summary of the connected device, e.g. "iPhone · iOS 17.5".
    var deviceSummary: String?

    /// The connected iPhone's UDID and name, from the lockdown handshake.
    private(set) var deviceUDID: String?
    private(set) var deviceName: String?

    /// The current contextual instruction card (nil = none).
    var guide: Guide?

    /// True when signing stopped on error 7460, or iOS refused the certificate
    /// (`certRefused`); offers revoke-and-retry.
    var certConflict: Bool = false
    /// True when `certConflict` is about the certificate the app was signed
    /// with, which iOS no longer takes, and not one in the way of a new one.
    private(set) var certRefused = false

    /// True while SideInstaller installs a new copy over this one, which ends
    /// this process (`SelfReplacement`).
    private(set) var replacesItself = false
    /// In that new copy, until the popup that says so is closed.
    private(set) var isNewCopy = false

    /// True while the one-click pipeline is running.
    var isRunning: Bool = false

    /// True from a cancel until the run stops, which waits for the step in
    /// flight to reach a safe point.
    private(set) var isCancelling: Bool = false

    /// Set when the pipeline stops on an error; cleared on a new run.
    var lastError: String? {
        didSet { lastErrorWithoutFileName = nil }
    }

    /// `lastError` for a problem report, when it quotes the name of a pairing
    /// file: people name these after themselves, and a report can be public.
    /// Set after `lastError`, which clears it.
    private(set) var lastErrorWithoutFileName: String?

    /// Stands in for that name.
    private static let fileNameMarker = "‹file name›"

    private static func notAPairingFile(_ name: String) -> String {
        L("%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.", name)
    }

    /// Set once the whole pipeline has completed successfully.
    var finished: Bool = false

    /// What this run put into Madeira, so the last steps can say what's there.
    private var madeiraHandoff = MadeiraHandoff()
    /// True once this run put the pairing file into AltStore, whose Remote
    /// AltServer setup then skips pairing.
    private var altStoreHoldsPairing = false

    /// The guide a finished run ended on, if any: what `clearStartGuide`
    /// leaves up.
    @ObservationIgnored private var lastSteps: Guide?
    /// Set when the LiveContainer certificate popup is closed; a new run brings
    /// it back.
    private var liveContainerImportClosed = false

    /// True once the Local Network prompt has been raised this launch, so the
    /// imported-pairing path asks at most once.
    @ObservationIgnored private var askedLocalNetwork = false

    @ObservationIgnored private var pipelineTask: Task<Void, Never>?
    /// The IPA download a run starts as soon as the network is up, so it runs
    /// alongside pairing and sign-in instead of after them.
    @ObservationIgnored private var prefetch: (source: InstallSource, channel: ReleaseChannel, version: String?,
                           task: Task<String, Error>)?
    /// The Apple ID sign-in a run starts once pairing is settled, so it runs
    /// while the device link opens.
    @ObservationIgnored private var backgroundSignIn: Task<Void, Error>?
    /// Device work a run starts once the link is open, so it overlaps sign-in,
    /// download and signing; see `startDevicePreparation`.
    @ObservationIgnored private var devicePreparation: Task<PreparedPairing, Never>?
    /// The files signing won't change, copied to the device from the downloaded
    /// IPA while signing runs; see `startPrestage`.
    @ObservationIgnored private var prestage: Task<DeviceConnection.PrestagedBundle?, Never>?
    /// Runs that have ended. A background sign-in carries the count from when it
    /// started, so a 2FA request it makes after its run stopped can be declined.
    /// Main thread only.
    @ObservationIgnored private var finishedRuns = 0
    /// Held while a Trust prompt has the user's attention, so a 2FA sheet waits
    /// instead of covering it.
    let attention = AttentionGate()
    /// Poll that keeps `vpnConnected` live; NWPathMonitor never fires for a
    /// loopback tunnel, which carries no default route.
    @ObservationIgnored private var statusTimer: Timer?
    /// The last probe of a full-tunnel VPN, and the one running, if any; see
    /// `fullTunnelAnswer`. Main thread only.
    @ObservationIgnored private var lastFullTunnelProbe: (key: String, result: NetworkStatus.ProbeResult, date: Date)?
    @ObservationIgnored private var fullTunnelProbe: (key: String, task: Task<NetworkStatus.ProbeResult, Never>)?

    /// The build installed, or being installed: the one picked, or the build
    /// of SideInstaller's own that a custom IPA turned out to be, which is set
    /// up just like that build's download. An extra copy of LiveContainer is
    /// none of them, whatever it's made from: it has no SideStore in it.
    private var installedBuild: InstallSource {
        guard plan.copy == nil else { return .custom }
        let source = downloadedSource ?? installSource
        guard source == .custom else { return source }
        return recognizedSource ?? .custom
    }

    /// True when the installed build is LiveContainer + SideStore.
    var installedIsLiveContainer: Bool {
        installedBuild == .liveContainer
    }

    /// Name of the build that was installed, or is selected.
    var installedSourceName: String {
        if resignedItself { return signedDisplayName ?? "SideInstaller" }
        let source = installedBuild
        if source == .custom, let signed = signedDisplayName { return signed }
        return source.displayName
    }

    /// Home-screen name of the app that landed on the device.
    var installedAppName: String {
        if resignedItself { return signedDisplayName ?? "SideInstaller" }
        return installedBuild.pairingAppDisplayName
            ?? signedDisplayName
            ?? L("your app")
    }

    /// Overall fraction across all steps (0…1).
    var overallProgress: Double {
        let total = Double(Step.allCases.count)
        let done = Double(Step.allCases.filter { stepStates[$0] == .done }.count)
        // The app is on this iPhone while its Watch app follows.
        let partial = watchStep == nil ? Step.allCases.compactMap(progress(of:)).reduce(0, +) : 1
        return min(1, (done + partial) / total)
    }

    /// How far a step in flight has got (0…1), for the two that can tell: the
    /// download, once some of it has arrived, and the install.
    func progress(of step: Step) -> Double? {
        guard stepStates[step] == .active || stepStates[step] == .waiting else { return nil }
        switch step {
        case .download: return downloadProgress > 0 ? downloadProgress : nil
        case .install:  return watchStep == nil ? installProgress : nil
        default:        return nil
        }
    }

    // Long-lived device link over the loopback tunnel, serialized on deviceQueue.
    let connection = DeviceConnection()
    private let deviceQueue = DispatchQueue(label: "sideinstaller.device")

    // Apple ID sign-in and signing (isideload), serialized on signQueue.
    private let signQueue = DispatchQueue(label: "sideinstaller.sign")
    /// SignSession*. Used, replaced and freed on `signQueue` only
    /// (`withAppleSession`); the main thread goes by `hasAppleSession`.
    @ObservationIgnored private var signSession: OpaquePointer?
    /// The Apple ID `signSession` is signed in to; nil without one. A refresh
    /// signs in to each that signed one of the apps, whichever is in use.
    private var signedInAs: String?
    /// True while signed in to the Apple ID in use.
    private var hasAppleSession: Bool { isSignedIn(to: normalizedAppleID) }

    private func isSignedIn(to appleID: String) -> Bool {
        signedInAs.map { $0.caseInsensitiveCompare(appleID) == .orderedSame } ?? false
    }
    /// How often `forgetAppleSession` has run. A sign-in that began before the
    /// last time was for an Apple ID or team no longer in use.
    @ObservationIgnored private var forgottenSignIns = 0
    /// True while My apps or the Sideloaded apps page refreshes apps signed
    /// with the saved Apple ID.
    var refreshUsesSavedAccount = false
    /// True while Side by Side signs with an Apple ID saved here.
    var sideBySideUsesSavedAccount = false
    /// True while Tools › Apple TV works, which signs in this session too.
    var appleTVIsWorking = false
    /// True while something signs with a saved Apple ID. Changing the Apple ID
    /// would sign it out halfway, so Settings waits for it to end.
    var savedAccountInUse: Bool {
        (isRunning && runIdentity == nil) || refreshUsesSavedAccount || sideBySideUsesSavedAccount || appleTVIsWorking
    }
    /// Why nothing else may sign now, nil when it may: an install, a refresh and
    /// Tools › Apple TV share one session, and each may sign in to another
    /// Apple ID.
    @MainActor
    var signingIsBusy: String? {
        if isRunning { return L("An install is already running. Wait for it to finish, then try again.") }
        if SideloadedAppsManager.shared.isRefreshing {
            return L("Your apps are being refreshed. Wait for that to finish, then try again.")
        }
        return appleTVIsWorking ? L("SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.") : nil
    }
    /// Team ID of the last sign-in, parsed from its summary. Only apps signed by
    /// this team can be refreshed in place.
    private var signedInTeamID: String?
    /// The same for the Apple ID in use; nil until it's signed in.
    var signingTeamID: String? { hasAppleSession ? signedInTeamID : nil }
    /// The imported certificate the run going now signs with (Settings ›
    /// Signing, `SigningIdentityStore`), read when it started; nil when it
    /// signs with the Apple ID.
    private(set) var runIdentity: SigningFiles?
    /// The same for a refresh, read by `prepareRefresh`.
    @ObservationIgnored private var refreshIdentity: SigningFiles?

    /// True when Install signs with an imported certificate: the one the run
    /// going now started with, or, between runs, the one picked in Settings.
    var signsWithImportedCertificate: Bool {
        isRunning ? runIdentity != nil : SigningIdentityStore.shared.selected != nil
    }

    /// The team an installed app must be signed by for a refresh to replace
    /// it: the imported certificate's when one is picked, else that of the
    /// Apple ID `prepareRefresh` signed in to.
    var refreshTeamID: String? {
        SigningIdentityStore.shared.selected?.info.profile.teamID ?? signedInTeamID
    }

    /// The checklist's label for `step`.
    func stepTitle(_ step: Step) -> String {
        if resignedItself {
            switch step {
            case .download:     return resignedFromRelease ? L("Unpack the new version") : L("Copy SideInstaller")
            case .install:      return L("Install the new SideInstaller")
            case .writePairing: return L("Hand over your certificate")
            default:            break
            }
        }
        if step == .install, watchStep != nil { return L("Install its Apple Watch app") }
        return step == .signIn && signsWithImportedCertificate ? L("Use your certificate")
                                                               : step.title(for: installSource)
    }
    var downloadedIPAPath: String?
    // Source, channel and picked version (nil: latest) the current download
    // corresponds to.
    private var downloadedSource: InstallSource?
    private var downloadedChannel: ReleaseChannel?
    private var downloadedVersion: String?
    /// For a custom IPA, the build of SideInstaller's own it is, if it is one
    /// (`IPALibrary.knownSource`).
    private var recognizedSource: InstallSource?
    var signedAppPath: String?
    /// CFBundleDisplayName read off the signed bundle.
    private(set) var signedDisplayName: String?
    /// Which app a run signs, and what as.
    private struct SigningPlan {
        var signAs = SignAs()
        /// `AppSigning.original`, `.bundleID` and `.copy`.
        var original = ""
        var bundleID = ""
        var copy: LiveContainerCopy?
        var name = ""
        /// It comes with an Apple Watch app, which is wanted on the Watch.
        var wantsWatchApp = false
    }
    @ObservationIgnored private var plan = SigningPlan()
    /// What the signer says of the app it signed last.
    @ObservationIgnored private var signedApp: SignedApp?
    /// The apps on this iPhone as the run found them: they use App IDs. Nil when
    /// they couldn't be read.
    @ObservationIgnored private var appsOnDevice: Task<[DeviceApp]?, Never>?
    /// The Apple Watches paired with this iPhone, read with them for an app that
    /// goes onto one.
    @ObservationIgnored private var watches: Task<[String], Never>?
    /// What sending an app's Apple Watch app to the Watch has come to, once the
    /// app itself is on this iPhone.
    private(set) var watchStep: WatchApp.Step?
    /// Why the last run's Apple Watch app isn't on the Watch.
    private(set) var watchNote: String?
    @ObservationIgnored private var watchStop: StopFlag?
    /// Filename of the IPA imported for `InstallSource.custom`, if any.
    private(set) var customIPAName: String?
    /// The build of SideInstaller's own that the imported IPA is, if it is one.
    private(set) var customIPABuild: InstallSource?
    /// A custom IPA's install waiting on the Customize sheet: its icon, name,
    /// bundle ID and the rest, changed before signing (`CustomizeView`).
    var customizeRequest: CustomizeRequest?
    /// True while a picked IPA is being copied in.
    private(set) var isImportingIPA = false
    /// Download progress of a link import; nil for file imports.
    private(set) var importProgress: SideStoreDownloader.LinkProgress?
    /// The link import's download, for `cancelLinkImport`.
    @ObservationIgnored private var linkDownload: Task<URL, Error>?
    /// The release last picked on the Sources page, and its IPA's address,
    /// which tells its download from any other link's.
    @ObservationIgnored var sourceDownload: (link: URL, release: SourceRelease)?
    /// The App ID cost a custom IPA's run is waiting on the go-ahead for.
    private(set) var appIDCost: AppIDCost?
    /// The answer to the App ID question.
    enum AppIDAnswer: Equatable {
        case goAhead, stop
        /// The app takes this App ID in place of its own.
        case take(String)
    }
    /// Resumed with the answer to `appIDCost`.
    @ObservationIgnored private var appIDCostReply: CheckedContinuation<AppIDAnswer, Never>?
    /// What a run asks besides, waiting for one of its buttons.
    private(set) var runQuestion: RunQuestion?
    /// Resumed with the button's place, or nil to stop the run.
    @ObservationIgnored private var runQuestionReply: CheckedContinuation<Int?, Never>?
    /// True while a run waits for the user to switch to their own VPN
    /// (`pausesForVPNSwitch`).
    private(set) var vpnSwitchPrompt = false
    /// Resumed with the answer to `vpnSwitchPrompt`: true to go on.
    @ObservationIgnored private var vpnSwitchReply: CheckedContinuation<Bool, Never>?
    /// The `sideinstaller://` link waiting for the go-ahead.
    private(set) var pendingLink: DeepLink?
    /// A source a link brought, for `RootView`'s manager to add.
    var sourceToAdd: URL?
    /// True for a run that re-signs SideInstaller itself (`resignItself`),
    /// until the next run starts.
    private(set) var resignedItself = false
    /// True when that run signs a downloaded SideInstaller, an update, rather
    /// than a copy of this one.
    private(set) var resignedFromRelease = false
    /// The bundle ID SideInstaller was last re-signed and installed as, beside
    /// this copy, which is still on a free Apple ID's signature.
    private(set) var selfResignedBundleID: String? =
        UserDefaults.standard.string(forKey: Engine.selfResignedBundleIDKey)
    static let selfResignedBundleIDKey = "selfResignedBundleID"
    /// In the re-signed copy, the handover it took in at launch, offering to
    /// remove the copy it came from.
    private(set) var selfResignArrival: SelfResign.Arrival?
    private(set) var isRemovingOldCopy = false
    /// Why the old copy couldn't be removed, shown in its popup.
    private(set) var oldCopyError: String?
    /// True while a `sideinstaller://order` link's certificate downloads from
    /// sideinstaller.net, before its popup asks.
    private(set) var isFetchingStoreOrder = false
    @ObservationIgnored private var storeOrderTask: Task<Void, Never>?
    /// When SideStore was last asked for its pairing file, so the file it sends
    /// back can be told from one some other link brought.
    @ObservationIgnored private var sideStorePairingRequestedAt: Date?
    /// SideStore, asked for its certificate, which it sends back as a link.
    private struct SideStoreCertificateRequest {
        let at = Date()
        /// Runs the install that stopped on error 7460 again once it's in.
        let retryInstall: Bool
        /// Says that nothing came back. Called once; a certificate that comes
        /// after all is still taken.
        var unanswered: (@MainActor () -> Void)?
    }
    @ObservationIgnored private var sideStoreCertificateRequest: SideStoreCertificateRequest?
    /// True once SideStore had no certificate to send for the install that
    /// stopped on error 7460, so its popup stops recommending that way on.
    private(set) var sideStoreSentNoCertificate = false
    /// A certificate a link brought, for `RootView` to hand to the Certificates
    /// manager, which checks it against the Apple ID's own before using it.
    var certificateToImport: CertificateImport?

    /// Lets one Apple ID sign-in talk to Apple at a time, whichever feature
    /// started it.
    let appleSignIns = AppleSignInQueue { Engine.shared.log($0) }

    // 2FA bridge: a sign-in's FFI callback blocks until the sheet answers its
    // request.
    /// What the two-factor sheet shows; nil while no sign-in is asking.
    private(set) var twoFactor: TwoFactorPhase?
    private let twoFactorRequests = TwoFactorRequests(markingCancelled: { $0.markTwoFactorCancelled() })
    // Team bridge: likewise for which developer team signs, when the Apple ID
    // is on more than one and none of them was picked yet.
    /// What the team sheet shows; nil while no sign-in is asking.
    private(set) var teamQuestion: TeamQuestion?
    private let teamRequests = TeamRequests(markingCancelled: { $0.markTeamQuestionCancelled() })

    /// What sign-in tells Apple about the device, where it's set by hand
    /// (Settings › Anisette Server › Client config).
    private(set) var clientConfig = AnisetteClientConfig.saved

    /// Saves `config` for every sign-in from now on, and drops the ones open,
    /// which reported something else. Returns whether SideInstaller is another
    /// device to Apple with it: the next sign-in then starts anew, where it
    /// otherwise goes on with the saved token.
    @MainActor
    func setClientConfig(_ config: AnisetteClientConfig) -> Bool {
        let isAnother = config.isAnotherDevice(than: clientConfig)
        AnisetteClientConfig.saved = config
        clientConfig = AnisetteClientConfig.saved
        clientConfig.use()
        AccountStore.shared.dropSignIns()
        return isAnother
    }

    private init() {
        installLogging()
        clientConfig.use()
        // Which build and iOS a log someone sends came from.
        log("SideInstaller \(ProblemReport.appVersion) ready, on \(ProblemReport.deviceModel) with iOS \(ProblemReport.osVersion).")
        // Self-test of the Rust tracing -> FFI callback -> console path.
        ping()
        // Show the tunnel/Wi-Fi status on launch, then keep it live.
        checkVPNAndWifi()
        startStatusMonitor()
        // WireGuard as the loopback: SideInstaller answers it while in use.
        Task { @MainActor in WireGuardServer.shared.begin() }
        // Refresh the anisette server picker from the live community list.
        loadAnisetteServers()
        // Reflect an IPA imported in an earlier run.
        showCustomImport(IPALibrary.customImport()?.url)
        // A Madeira CI build from before Madeira had channels is its nightly.
        IPALibrary.moveMadeiraCIBuildsToNightly()
        // What's installed may have changed while the app was away, and the user
        // may be back from SideStore, asked for its certificate.
        NotificationCenter.default.addObserver(forName: UIApplication.didBecomeActiveNotification,
                                               object: nil, queue: .main) { [weak self] _ in
            self?.foregroundVisits += 1
            Task { @MainActor in await self?.noticeMissingSideStoreCertificate() }
        }
    }

    // MARK: - Anisette servers

    /// Swap the bundled anisette list for the live one, keeping it on failure.
    func loadAnisetteServers() {
        Task { @MainActor in
            do {
                let servers = try await AnisetteServer.fetchList()
                guard !servers.isEmpty else { return }
                self.anisetteServers = servers
                log("Loaded \(servers.count) anisette servers.")
            } catch {
                log("Couldn't refresh anisette servers (\(short(error))); using \(self.anisetteServers.count) bundled.")
            }
        }
    }

    // MARK: - Logging

    private func installLogging() {
        // Before init, so the first idevice line is already filtered.
        si_log_set_verbose(verboseLogging ? 1 : 0)
        let rc = si_log_init(siLogCallback, nil)
        if rc == 0 {
            log("si_log_init: OK — idevice tracing is now piped into this console.")
        } else {
            log("si_log_init: already initialised (rc=\(rc)).")
        }
        if verboseLogging {
            log("Verbose logging is on: idevice's DEBUG lines are included.")
        }
    }

    /// Append a line from Swift to the activity log (`LogStore`). Safe to call
    /// from any thread.
    func log(_ message: String) {
        LogStore.shared.append(message)
    }

    // MARK: - Step / guide helpers

    private func setStep(_ step: Step, _ state: StepState) {
        setMain { self.stepStates[step] = state }
    }

    private func setGuide(_ guide: Guide?) {
        setMain { self.guide = guide }
    }

    /// Puts up a guide a page offers, such as `Guides.refreshDaily`. Not over a
    /// run, which puts up its own.
    @MainActor
    func showGuide(_ guide: Guide) {
        guard !isRunning else { return }
        self.guide = guide
    }

    private func resetRun() {
        setMain {
            for s in Step.allCases { self.stepStates[s] = .pending }
            self.installProgress = 0
            self.downloadProgress = 0
            self.pairingPIN = nil
            self.guide = nil
            self.deviceSummary = nil
            self.deviceUDID = nil
            self.deviceName = nil
            self.lastError = nil
            self.finished = false
            self.lastSteps = nil
            self.liveContainerImportClosed = false
            self.resignedItself = false
            self.resignedFromRelease = false
            self.certConflict = false
            self.certRefused = false
            self.replacesItself = false
            self.isNewCopy = false
            self.appIDCost = nil
            self.runQuestion = nil
            self.plan = SigningPlan()
            self.signedApp = nil
            self.watchNote = nil
            self.vpnSwitchPrompt = false
            self.madeiraHandoff = MadeiraHandoff()
            self.altStoreHoldsPairing = false
        }
    }

    /// Clears the steps a run was refused with, but not the last steps of one
    /// that finished: those stay up until they're closed or another run gets
    /// going (`resetRun`).
    @MainActor
    private func clearStartGuide() {
        if guide != lastSteps { guide = nil }
    }

    /// Move whichever step is active or waiting into a terminal state.
    private func failActiveStep(to state: StepState) {
        setMain {
            for s in Step.allCases where self.stepStates[s] == .active || self.stepStates[s] == .waiting {
                self.stepStates[s] = state
            }
        }
    }

    // MARK: - One-click pipeline (the default flow)

    /// Run every install step in order, stopping at the first failure.
    /// `customize` opens the Customize sheet first for a custom IPA, once
    /// nothing else stands in the way; its Install starts the run. Retries and
    /// Shortcuts leave it off and sign with the saved choices.
    @MainActor
    func runOneClick(customize: Bool = false) {
        guard !isRunning else { return }
        // What stopped an earlier run isn't why this one can't start.
        lastError = nil
        clearStartGuide()
        if let busy = signingIsBusy {
            lastError = ErrorHelp.explained(busy)
            log("⛔️ Not installing yet: a refresh or the Apple TV is using the Apple ID.")
            return
        }
        // Nothing downstream works on an older iOS.
        guard osSupported else {
            lastError = ErrorHelp.explained(L("iOS %@ isn't supported — SideInstaller needs iOS %@ or later.",
                                              osVersionText, Engine.minimumTunnelOSText))
            log("⛔️ iOS \(osVersionText) isn't supported — SideInstaller needs iOS \(Engine.minimumTunnelOSText) or later.")
            return
        }
        // Below iOS 27 this iPhone can't pair with itself, so the run needs a
        // pairing file made elsewhere and imported.
        guard canSelfPair || hasPairingFile else {
            setGuide(Guides.importPairing)
            log("⛔️ iOS \(osVersionText) can't create its own pairing file. Import one under “Pairing file”, then tap Install again.")
            return
        }
        // A certificate imported under Settings › Signing signs in place of the
        // Apple ID, which then needn't be there.
        let identity: SigningFiles?
        if let imported = SigningIdentityStore.shared.selected {
            do {
                identity = try usableIdentity(imported)
            } catch {
                let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                lastError = ErrorHelp.explained(message)
                log("⛔️ \(message)")
                return
            }
        } else {
            guard !normalizedAppleID.isEmpty, !applePassword.isEmpty else {
                setGuide(Guides.account)
                log("⛔️ No Apple ID saved. Add one in Settings › Account, then tap Install again.")
                return
            }
            identity = nil
        }
        // Installing a build this iOS can't run would only use up an App ID.
        if let needed = installSource.minimumOSMajorVersion,
           !ProcessInfo.processInfo.isOperatingSystemAtLeast(
               OperatingSystemVersion(majorVersion: needed, minorVersion: 0, patchVersion: 0)) {
            lastError = ErrorHelp.explained(L("%@ needs iOS %@ or later. This iPhone runs iOS %@.",
                                              installSource.displayName, "\(needed)", osVersionText))
            log("⛔️ \(installSource.displayName) needs iOS \(needed) or later; this iPhone runs iOS \(osVersionText).")
            return
        }
        // SideStore signed with a profile that grants it no app group stops at
        // "App Group Container Inaccessible" every time it's opened.
        if let identity, installSource == .sideStore, !identity.info.canSignSideStore {
            lastError = ErrorHelp.explained(L("SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again."))
            log("⛔️ The profile “\(identity.info.profile.name)” grants no app group SideStore accepts, so SideStore wouldn't start. Not installing it with this certificate: pick your Apple ID under Settings › Signing, then tap Install again.")
            return
        }
        // A custom install needs its IPA before anything else runs.
        if installSource == .custom, IPALibrary.customImport() == nil {
            setGuide(Guides.customIPA)
            log("⛔️ No IPA imported yet. Tap “Import .ipa” and pick one, then tap Install again.")
            return
        }
        // Without Wi-Fi or Personal Hotspot the run still starts: its first
        // step says what to turn on, and goes on by itself once it is
        // (`ensureNetwork`).
        // SideInstaller itself, an update say, signed with a certificate from
        // another team than this copy's: iOS won't take it as an update, so it
        // installs beside this copy and takes over from it.
        if let identity, installSource == .custom, let ipa = IPALibrary.customImport()?.url,
           let id = IPALibrary.appInfo(at: ipa)?.bundleID, SelfResign.isSideInstaller(bundleID: id),
           SelfResign.placement(for: identity.info) == .besideThisCopy {
            log("This is SideInstaller, and your certificate's team didn't sign this copy, so it installs beside it.")
            resignItself(release: ipa)
            return
        }
        // SideInstaller's own builds are set up like their download, so only
        // other apps are offered the sheet.
        if customize, installSource == .custom, let ipa = IPALibrary.customImport()?.url,
           IPALibrary.knownSource(ofIPAAt: ipa) == nil {
            customizeRequest = CustomizeRequest(ipa: ipa)
            return
        }
        // iOS refuses an app made for a newer one, but only once it's signed
        // and uploaded. The Customize sheet can lower what the app asks for.
        if installSource == .custom, let ipa = IPALibrary.customImport()?.url,
           let info = IPALibrary.appInfo(at: ipa)
               .map({ IPACustomizationStore.forInstall(of: ipa).effectiveInfo(of: $0, ipa: ipa) }),
           let needed = info.minimumOS,
           !SideStoreDownloader.runs(on: ProcessInfo.processInfo.operatingSystemVersion, from: needed, to: nil) {
            lastError = ErrorHelp.explained(L("%@ needs iOS %@ or later. This iPhone runs iOS %@.",
                                              info.name, needed, osVersionText))
            log("⛔️ \(info.name) needs iOS \(needed) or later; this iPhone runs iOS \(osVersionText).")
            return
        }
        resetRun()
        runIdentity = identity
        isRunning = true
        log("=== Starting one-click install ===")
        // Its progress outside the app, and background time to carry on there.
        InstallActivity.shared.runStarted()

        pipelineTask = Task { @MainActor in
          await MobileDataMode.shared.run(.install) {
            var outcome = InstallActivity.Outcome.cancelled
            do {
                try await ensureNetwork()
                // On mobile data alone the device link may need Airplane Mode
                // (`MobileDataMode`), which takes the internet away, so the
                // download and the sign-in wait until it's off again.
                let mobileDataOnly = NetworkStatus.links().mobileDataOnly
                // With "Pause to switch VPNs" on, nothing asks Apple or the
                // internet until the device link shows whether Loopback is in
                // the way of the user's own VPN (`waitForOwnVPN`).
                let maySwitchVPN = Engine.runPausesForVPNSwitch(setting: pausesForVPNSwitch,
                                                                importedCertificate: runIdentity != nil,
                                                                mobileDataOnly: mobileDataOnly)
                // The download needs neither the device nor the Apple ID, so it
                // starts now and runs while those steps do.
                if !mobileDataOnly, !maySwitchVPN { startPrefetch() }
                try await pairAndConnect(signsInEarly: !mobileDataOnly && !maySwitchVPN)
                let switchesVPN = maySwitchVPN && connection.route == .backup
                if mobileDataOnly {
                    try await MobileDataMode.shared.requireInternet(.install)
                    startPrefetch()
                    startBackgroundSignIn()
                }
                startReadingApps()
                // Device work that doesn't need the signed app starts on the fresh
                // link and runs through sign-in, download and signing.
                startDevicePreparation()
                if switchesVPN {
                    try await waitForOwnVPN()
                } else if maySwitchVPN {
                    log("Pause to switch VPNs: this iPhone was reached without using a VPN.")
                }
                if maySwitchVPN { startPrefetch() }
                try await signInStep()
                try await download()
                // Signing registers App IDs, which a free Apple ID has few of,
                // so a run cancelled during the sign-in, which only ends once
                // Apple has answered, goes no further.
                try Task.checkCancellation()
                // An imported IPA waits for the go-ahead first, unless it's one
                // of SideInstaller's own builds, installed like its download.
                try await planSigning()
                if installedBuild == .custom {
                    try await confirmAppIDCost()
                }
                // Most of the app is the same signed or not, so that part goes
                // to the device while signing runs. Not while the user's own
                // VPN is on, which leaves no device link to send it over.
                if !switchesVPN { startPrestage() }
                try await signApp()
                // The certificate hand-off is built on the sign queue, which the
                // install doesn't use, so it's ready once the install is done.
                let accountConfig = startAccountConfig()
                if switchesVPN {
                    // The hand-off is the last thing that asks Apple, so it
                    // ends before Loopback takes the user's VPN's place.
                    setStep(.install, .active)
                    _ = await accountConfig.value
                    try Task.checkCancellation()
                    log("Pause to switch VPNs: Apple's part is done. On to the install.")
                    try await ensureNetwork(holding: .install, direct: !directConnectionFailed)
                }
                // Both share the device queue with the install.
                let prepared = await devicePreparation?.value
                let staged = await prestage?.value
                try Task.checkCancellation()
                do {
                    try await install(prestaged: staged)
                } catch EngineError.extensionsRefused(let why) {
                    try await signWithExtensionIDs(after: why, switchesVPN: switchesVPN)
                    try await install()
                }
                try await writePairing(accountConfig: accountConfig, prepared: prepared)
                finishSuccess()
                outcome = .installed
            } catch is CancellationError {
                log("Install cancelled.")
                // A cancelled run leaves no progress behind, so the Install
                // tab goes back to its button.
                for s in Step.allCases { stepStates[s] = .pending }
                installProgress = 0
                setGuide(nil)
            } catch {
                let msg = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                lastError = msg
                log("⛔️ Stopped: \(msg)")
                failActiveStep(to: .failed)
                outcome = .stopped
            }
            stopBackgroundWork()
            discardSignedApp()
            runIdentity = nil
            isRunning = false
            isCancelling = false
            pairingPIN = nil
            InstallActivity.shared.runEnded(outcome)
          }
        }
    }

    // MARK: - Re-signing SideInstaller itself

    /// The certificate SideInstaller can move onto, when this copy runs on a
    /// free Apple ID's seven-day signature: the one picked under Settings ›
    /// Signing, if it's a paid one that's good and covers this iPhone.
    var selfResignCertificate: ImportedCertificate? {
        guard SelfResign.freeSignatureExpiry != nil, !Self.runsInLiveContainer,
              let certificate = SigningIdentityStore.shared.selected,
              certificate.info.problem == nil, !certificate.info.isExpired,
              !certificate.info.isFreeAccountProfile else { return nil }
        if let udid = deviceUDID, certificate.info.profile.kind != .enterprise,
           !certificate.info.covers(udid: udid) { return nil }
        return certificate
    }

    /// Re-signs this copy of SideInstaller with the imported certificate and
    /// installs it beside this one (`SelfResign`), handing it the certificate
    /// and the pairing file. Runs on the Install tab's progress like Install.
    /// With `release`, a downloaded SideInstaller, an update, is signed in
    /// place of this copy: how an update reaches a copy another team signed.
    @MainActor
    func resignItself(release: URL? = nil) {
        let candidate = release == nil ? selfResignCertificate : SigningIdentityStore.shared.selected
        guard !isRunning, let certificate = candidate, !Self.runsInLiveContainer,
              let current = Bundle.main.bundleIdentifier else { return }
        lastError = nil
        clearStartGuide()
        guard canSelfPair || hasPairingFile else {
            setGuide(Guides.importPairing)
            log("⛔️ iOS \(osVersionText) can't create its own pairing file. Import one under “Pairing file”, then try again.")
            return
        }
        let identity: SigningFiles
        do {
            identity = try usableIdentity(certificate)
        } catch {
            let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
            lastError = ErrorHelp.explained(message)
            log("⛔️ \(message)")
            return
        }
        let newID = SelfResign.bundleID(replacing: current, oldTeam: InstalledSigner.teamID,
                                        newTeam: certificate.info.profile.teamID)
        resetRun()
        runIdentity = identity
        resignedItself = true
        resignedFromRelease = release != nil
        isRunning = true
        let what = release.map { "the downloaded \($0.lastPathComponent)" } ?? "SideInstaller"
        log("=== Signing \(what) with your certificate, as \(newID) beside this copy (\(current)) ===")
        InstallActivity.shared.runStarted()

        pipelineTask = Task { @MainActor in
          await MobileDataMode.shared.run(.install) {
            var outcome = InstallActivity.Outcome.cancelled
            /// The copy to sign, once it's made.
            var copy: URL?
            do {
                try await ensureNetwork()
                // Nothing is downloaded or asked of Apple: the device link is all
                // this needs from the network.
                try await pairAndConnect(signsInEarly: false)
                try await signInStep()
                setStep(.download, .active)
                let app = try await Task.detached(priority: .userInitiated) {
                    if let release { return try SelfResign.unpack(release, renamingTo: newID) }
                    return try SelfResign.copyOfThisApp(renaming: current, to: newID)
                }.value
                copy = app
                downloadedIPAPath = app.path
                setStep(.download, .done)
                try await signApp()
                try Task.checkCancellation()
                try await install()
                let installed = signedAppBundleID() ?? newID
                try await handOver(identity, to: installed, from: current)
                selfResignedBundleID = installed
                UserDefaults.standard.set(installed, forKey: Self.selfResignedBundleIDKey)
                finished = true
                setGuide(Guides.selfResigned(certificate.info, oldCopyIsFree: SelfResign.freeSignatureExpiry != nil))
                lastSteps = guide
                let until = certificate.info.expires.formatted(.iso8601.year().month().day())
                log("✅ Done — the new SideInstaller (\(installed)) is installed, signed with your certificate until \(until). Open it: it offers to remove this copy.")
                outcome = .installed
            } catch is CancellationError {
                log("Re-signing cancelled.")
                for s in Step.allCases { stepStates[s] = .pending }
                installProgress = 0
                setGuide(nil)
            } catch {
                let msg = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                lastError = msg
                log("⛔️ Stopped: \(msg)")
                failActiveStep(to: .failed)
                outcome = .stopped
            }
            // The copy goes with the folder it's in, and is never taken for a
            // download by the next Install. Only the copy: until it's made,
            // `downloadedIPAPath` is an earlier run's download, in Documents.
            if let copy {
                let folder = Self.unpackFolder(of: copy.path) ?? copy.deletingLastPathComponent()
                try? FileManager.default.removeItem(at: folder)
                downloadedIPAPath = nil
            }
            signedAppPath = nil
            stopBackgroundWork()
            runIdentity = nil
            isRunning = false
            isCancelling = false
            pairingPIN = nil
            InstallActivity.shared.runEnded(outcome)
          }
        }
    }

    /// Leaves the certificate, its password and the pairing file in the new
    /// copy's Documents, where it takes them in at launch (`takeInHandoff`).
    @MainActor
    private func handOver(_ identity: SigningFiles, to bundleID: String, from oldID: String) async throws {
        setStep(.writePairing, .active)
        let p12 = try Data(contentsOf: URL(fileURLWithPath: identity.p12Path))
        let profile = try Data(contentsOf: URL(fileURLWithPath: identity.profilePath))
        let pairingPath = pairingFilePath ?? PairingController.pairingFilePath()
        let pairing = try? Data(contentsOf: URL(fileURLWithPath: pairingPath))
        let info = try PropertyListEncoder().encode(
            SelfResign.HandoffInfo(password: identity.password, oldBundleID: oldID, pairingName: importedPairingName,
                                   oldCopyWasFree: SelfResign.freeSignatureExpiry != nil))
        try await onDeviceQueue {
            // Every name a write was started for, so a failure takes back
            // those and asks the link for nothing else.
            var started: [String] = []
            func write(_ name: String, _ data: Data) throws {
                started.append(name)
                _ = try self.connection.writeFile(intoBundleID: bundleID, remoteRelativePath: name, data: data)
            }
            do {
                try write(SelfResign.HandoffFile.certificate, p12)
                try write(SelfResign.HandoffFile.profile, profile)
                if let pairing, !pairing.isEmpty { try write(SelfResign.HandoffFile.pairing, pairing) }
                // Last: with it there, the rest is.
                try write(SelfResign.HandoffFile.info, info)
            } catch {
                // A handover that stopped halfway leaves a certificate or a
                // pairing file nothing will take in. Whatever got there goes,
                // as far as the link still allows; the new copy removes the
                // rest at a later launch (`SelfResign.takeHandoff`).
                for name in started {
                    try? self.connection.removeFile(inBundleID: bundleID, containerPath: "Documents/\(name)")
                }
                throw error
            }
        }
        log("Handed the certificate\(pairing == nil ? "" : " and the pairing file") to \(bundleID).")
        setStep(.writePairing, .done)
    }

    /// At launch, in a copy that SideInstaller installed over itself: says so,
    /// as all the old one could do was close.
    @MainActor
    func welcomeNewCopy() {
        guard SelfReplacement.tookPlace() else { return }
        isNewCopy = true
        log("This is the new SideInstaller, \(SelfReplacement.version): iOS closed the old copy to put it in place.")
    }

    /// In the re-signed copy, at launch: takes in what the old copy handed
    /// over, signs with that certificate from now on, and offers to remove
    /// the old copy.
    @MainActor
    func takeInHandoff() {
        guard let handoff = SelfResign.takeHandoff() else { return }
        do {
            let info = try SigningIdentityStore.inspect(p12: handoff.p12, password: handoff.info.password,
                                                        profile: handoff.profile)
            let certificate = try SigningIdentityStore.shared.add(p12: handoff.p12, password: handoff.info.password,
                                                                  profile: handoff.profile, info: info)
            logImportedCertificate(info, from: "the SideInstaller this one replaces")
            if let pairing = handoff.pairing, !hasPairingFile {
                try? importPairingFile(data: pairing, name: handoff.info.pairingName ?? "SideInstaller")
            }
            selfResignArrival = SelfResign.Arrival(oldBundleID: handoff.info.oldBundleID,
                                                   oldCopyWasFree: handoff.info.oldCopyWasFree ?? true,
                                                   certificateName: certificate.info.displayName,
                                                   until: certificate.info.expires)
        } catch {
            let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
            lastError = L("Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.",
                          message)
            log("⛔️ \(lastError ?? "")")
        }
    }

    /// At launch, in a SideInstaller that sideinstaller.net's order page
    /// installed: takes in the certificate it came with, once, and signs with
    /// it from now on, as Feather does with the same files. Nothing is shown:
    /// it's there under Settings › Signing, and the log says so.
    @MainActor
    func takeInBundledCertificate() async {
        guard let files = BundledCertificate.untaken() else { return }
        do {
            let found = try await Task.detached(priority: .userInitiated) {
                try BundledCertificate.inspect(files)
            }.value
            try SigningIdentityStore.shared.add(p12: files.p12, password: found.password,
                                                profile: files.profile, info: found.info)
            BundledCertificate.markTaken(files)
            logImportedCertificate(found.info, from: "the certificate SideInstaller was installed with")
        } catch {
            // Once per certificate, unless saving it failed: the next launch
            // tries that again.
            var saveFailed = false
            if case .storage? = error as? SigningIdentityError { saveFailed = true }
            if !saveFailed { BundledCertificate.markTaken(files) }
            let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
            log("⛔️ Couldn't import the certificate SideInstaller was installed with: \(message). Import it under Settings › Signing.")
        }
    }

    /// Uninstalls the copy this one was re-signed from, over the tunnel.
    @MainActor
    func removeOldCopy() {
        guard let arrival = selfResignArrival, !isRemovingOldCopy, !isRunning else { return }
        refreshNetworkStatus()
        guard canConnect else {
            oldCopyError = connectionAdvice
            return
        }
        guard canSelfPair || hasPairingFile else {
            oldCopyError = L("SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.")
            return
        }
        isRemovingOldCopy = true
        oldCopyError = nil
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        Task { @MainActor in
            do {
                try await openDeviceLink { ip in try self.connection.connect(deviceIP: ip, pairingFilePath: path) }
                try await onDeviceQueue { try self.connection.uninstallApp(bundleID: arrival.oldBundleID) }
                log("Removed the old SideInstaller (\(arrival.oldBundleID)).")
                selfResignArrival = nil
            } catch {
                oldCopyError = L("Couldn't remove the old copy: %@. Delete it from the Home Screen instead.",
                                 short(error))
                log("⛔️ Removing the old SideInstaller: \(error)")
            }
            isRemovingOldCopy = false
        }
    }

    /// True while Advanced › Customize fetches the selected build to show it.
    var isPreparingBuildCustomize = false
    /// Why Advanced › Customize couldn't open, shown under it.
    var buildCustomizeError: String?

    /// Advanced › Customize for SideStore, LiveContainer + SideStore, Madeira
    /// or AltStore: opens the Customize sheet on the selected build, fetching
    /// it first when no copy is at hand. Its choices are saved for that app
    /// (`IPACustomizationStore.knownBuilds`) and applied when it's signed, by
    /// Install and by refreshes alike.
    @MainActor
    func customizeSelectedBuild() async {
        let src = installSource
        guard src != .custom, !isRunning, !isPreparingBuildCustomize else { return }
        let channel = selectedChannel
        let version = selectedVersion
        isPreparingBuildCustomize = true
        buildCustomizeError = nil
        defer { isPreparingBuildCustomize = false }
        let url: URL
        if let p = downloadedIPAPath, downloadedSource == src, downloadedChannel == channel,
           downloadedVersion == version?.tag, FileManager.default.fileExists(atPath: p) {
            url = URL(fileURLWithPath: p)
        } else if version == nil, let onDisk = IPALibrary.entry(source: src, channel: channel) {
            url = onDisk.url
        } else if let version, let cached = IPALibrary.pickedDownload(version.tag, source: src, channel: channel) {
            url = cached
        } else {
            do {
                log("Customize: fetching \(buildName(src, channel, version)) to show it …")
                let path = try await downloadBuild(source: src, channel: channel, version: version)
                url = URL(fileURLWithPath: path)
                // The next install takes this copy rather than fetching it again.
                adopt(url, source: src, channel: channel, version: version?.tag)
            } catch {
                if Task.isCancelled { return }
                buildCustomizeError = L("Couldn't download %@: %@", src.displayName, short(error))
                log("⛔️ Customize: \(buildCustomizeError ?? "")")
                return
            }
        }
        // Changed or picked by another run in the meantime.
        guard installSource == src, !isRunning else { return }
        customizeRequest = CustomizeRequest(ipa: url, store: .knownBuilds, purpose: .save)
    }

    /// True when Advanced › Customize has choices saved for `source`.
    func hasBuildCustomization(for source: InstallSource) -> Bool {
        guard let id = source.pairingBundleIDBase,
              let saved = IPACustomizationStore.knownBuilds.load(bundleID: id) else { return false }
        return !saved.changesNothing
    }

    /// The Customize sheet's Install: closes it and starts the run, which
    /// signs with the choices just saved.
    @MainActor
    func startCustomizedInstall() {
        customizeRequest = nil
        runOneClick()
    }

    /// Stop the pipeline at the next safe point.
    @MainActor
    func cancelOneClick() {
        guard isRunning else { return }
        isCancelling = true
        pipelineTask?.cancel()
        prefetch?.task.cancel()                 // stop the download now, not at its step
        devicePreparation?.cancel()             // skip its ahead-of-install write
        prestage?.cancel()
        PairingController.shared.softCancel()   // unblock a pending pairing wait
    }

    // MARK: Popups

    /// One of the Install tab's popups. Each was a card under the progress
    /// before; they stack in this order, which the copy relies on ("Revoke and
    /// retry above", "see the steps above"). Each carries what it shows, so
    /// it keeps its content while it closes.
    enum Popup: Hashable {
        /// The code Settings asks for while this iPhone pairs.
        case pairingCode(String)
        /// Revoke-and-retry, after Apple error 7460.
        case certConflict
        case guide(Guide)
        case error(String, stoppedRun: Bool)
        /// LiveContainer still needs SideStore's certificate imported.
        case liveContainerImport
        /// What signing an imported IPA costs in App IDs, before it's signed.
        case appIDCost(AppIDCost)
        /// Anything else a run asks on its way.
        case question(RunQuestion)
        /// The Apple Watch asks whether to trust SideInstaller.
        case watchTrust
        /// Why the app's Apple Watch app isn't on the Watch.
        case watchNote(String)
        /// The wait for the user's own VPN, with "Pause to switch VPNs" on.
        case vpnSwitch
        /// A `sideinstaller://` link, asking before it's acted on.
        case link(DeepLink)
        /// A certificate bought on sideinstaller.net, downloading.
        case storeOrder
        /// The re-signed SideInstaller, opened for the first time, offering
        /// to remove the copy it came from.
        case oldCopy(SelfResign.Arrival)
        /// The new copy that SideInstaller installed over itself, opened for
        /// the first time.
        case newCopy
    }

    /// True while the run is held up on the user — joining Wi-Fi, turning on
    /// the backup connection, or pairing in Settings.
    var isWaitingOnUser: Bool {
        isRunning && stepStates.values.contains(.waiting)
    }

    /// The Install tab's popups up now, top to bottom. While the run goes, only
    /// what it's waiting on shows; the rest waits for it to end.
    var popups: [Popup] {
        if isRunning {
            guard isWaitingOnUser else { return [] }
            return [pairingPIN.map(Popup.pairingCode), guide.map(Popup.guide),
                    appIDCost.map(Popup.appIDCost), runQuestion.map(Popup.question),
                    watchStep == .trust ? Popup.watchTrust : nil,
                    vpnSwitchPrompt ? Popup.vpnSwitch : nil].compactMap { $0 }
        }
        // Tools › Apple TV asks these too, and waits for the answer.
        let asked = [appIDCost.map(Popup.appIDCost), runQuestion.map(Popup.question)].compactMap { $0 }
        if !asked.isEmpty { return asked }
        // A link that came in during a run asks once the run is over.
        let link = pendingLink.map(Popup.link)
        let order: Popup? = isFetchingStoreOrder ? .storeOrder : nil
        let oldCopy = selfResignArrival.map(Popup.oldCopy)
        var shown: [Popup] = [oldCopy, isNewCopy ? .newCopy : nil, link, order].compactMap { $0 }
        if finished {
            // Not the run's own error, as it had none: why the next one can't
            // start, or what an import since ran into.
            if let lastError { shown.append(.error(lastError, stoppedRun: false)) }
            return shown + finishedPopups
        }
        if certConflict { shown.append(.certConflict) }
        if let guide { shown.append(.guide(guide)) }
        if let lastError {
            shown.append(.error(lastError, stoppedRun: stepStates.values.contains(.failed)))
        }
        return shown
    }

    /// A finished run's popups, the steps it leaves to the user: the trust
    /// step, then LiveContainer's certificate import, and what became of an
    /// Apple Watch app that didn't get there. That it's installed is for the
    /// progress card to say, so with nothing left there are none.
    private var finishedPopups: [Popup] {
        let certificate: Popup? = installedIsLiveContainer && !liveContainerImportClosed
            ? .liveContainerImport : nil
        return [guide.map(Popup.guide), certificate, watchNote.map(Popup.watchNote)].compactMap { $0 }
    }

    /// True for a popup the run is waiting on: closing it cancels the install.
    /// Outside a run, only Tools › Apple TV asks an App ID question, and it
    /// waits too.
    func blocks(_ popup: Popup) -> Bool {
        switch popup {
        case .pairingCode, .guide, .vpnSwitch: return isWaitingOnUser
        case .appIDCost, .question:            return isWaitingOnUser || !isRunning
        default:                               return false
        }
    }

    /// Closes one of the Install tab's popups. The run can't go on without one
    /// it's waiting on, so closing that cancels the install, taking the other
    /// popups it was waiting on along; any other just clears its message.
    @MainActor
    func closePopup(_ popup: Popup) {
        if blocks(popup), isRunning {
            cancelOneClick()
            pairingPIN = nil
            guide = nil
            return
        }
        switch popup {
        // The steps hang under the code and close with it.
        case .pairingCode:         pairingPIN = nil; guide = nil
        case .certConflict:        certConflict = false
        case .guide:               guide = nil
        case .error:               lastError = nil
        case .liveContainerImport: liveContainerImportClosed = true
        case .appIDCost:           answerAppIDCost(.stop)
        case .question:            answerRunQuestion(nil)
        case .watchTrust:          skipWatchApp()
        case .watchNote:           watchNote = nil
        case .vpnSwitch:           answerVPNSwitch(false)
        case .link:                answerLink(false)
        case .storeOrder:          cancelStoreOrder()
        case .oldCopy:             selfResignArrival = nil; oldCopyError = nil
        case .newCopy:             isNewCopy = false
        }
    }

    /// Deletes the bundle the run signed, which is on the iPhone now or isn't
    /// going to be: nothing reads it once a run is over.
    @MainActor
    private func discardSignedApp() {
        guard let path = signedAppPath else { return }
        signedAppPath = nil
        Self.discardUnpackedApp(at: path)
    }

    /// Cancel whatever the run started early and never got to use.
    @MainActor
    private func stopBackgroundWork() {
        prefetch?.task.cancel()
        prefetch = nil
        backgroundSignIn?.cancel()
        backgroundSignIn = nil
        devicePreparation?.cancel()
        devicePreparation = nil
        prestage?.cancel()
        prestage = nil
        appsOnDevice?.cancel()
        appsOnDevice = nil
        watches?.cancel()
        watches = nil
        // A sign-in this run left running now declines any 2FA request.
        finishedRuns += 1
    }

    // MARK: Step 1 — network (waits for a way to this iPhone)

    /// True when this run must pair from scratch.
    var needsFreshPairing: Bool {
        !fileExistsNonEmpty(pairingFilePath ?? PairingController.pairingFilePath())
    }

    /// Waits until this iPhone can be reached: over the direct lockdown route,
    /// which takes Wi-Fi or Personal Hotspot and asks for one of them, or over
    /// the backup connection, once the direct route didn't open.
    ///
    /// `step` is the checklist row that shows the wait: the first one, or the
    /// one a run comes back to it at, which then goes on from that row: Install
    /// after the user's own VPN (`pausesForVPNSwitch`), or the one whose device
    /// link didn't open (`openDeviceLink`). `direct` is false once the direct
    /// route was tried and didn't open it: from then on it counts only on
    /// another network, Wi-Fi joined meanwhile say.
    @MainActor
    private func ensureNetwork(holding step: Step = .network, direct: Bool = true) async throws {
        setStep(step, .active)
        await settleNetworkStatus()
        // With “Start LocalDevVPN when needed” on, the backup is started now,
        // but only when it's what's left: with no network, the wait below asks
        // for Wi-Fi or Personal Hotspot.
        if !(direct && directConnectionAvailable), loopbackIsNext { _ = await tunnelUp() }
        // Said once each: WireGuard's port taken, nothing back through it.
        var wireGuardSaid: WireGuardProblem?
        // The blocker last logged, so each one is announced once.
        var announced: Reach?
        while true {
            try Task.checkCancellation()
            // Waits for a full-tunnel VPN's probe when there's no fresh answer.
            let (vpn, wifi, detail) = await readNetworkSettled()
            publishNetwork(vpn: vpn, wifi: wifi, vpnText: vpn ? "on" : "off")
            // On Wi-Fi or Personal Hotspot. `connect` tries this route first
            // whether a VPN is on or not, so nothing about one is checked here.
            if direct ? directConnectionAvailable : connectsDirectly {
                log("Network OK: \(detail)")
                setStep(step, step == .network ? .done : .active)
                setGuide(nil)
                return
            }
            // On mobile data alone, the steps that need a new connection offer
            // Mobile Data Mode.
            if backupWorksHere {
                guard deviceIPIsUsable() else {
                    setGuide(Guides.deviceIPMismatch)
                    throw EngineError.message(L("Wrong device IP"))
                }
                // WireGuard is up by its route alone; only an answer at
                // 127.0.0.1:51820 brings anything back.
                if let problem = await wireGuardProblem() {
                    setStep(step, .waiting)
                    if wireGuardSaid != problem {
                        log(problem.logText)
                        wireGuardSaid = problem
                    }
                    setGuide(problem == .portTaken ? Guides.wireGuardTaken : Guides.backup)
                    try await Task.sleep(nanoseconds: 1_500_000_000)
                    continue
                }
                log("Network OK, over the backup connection: \(detail)")
                setStep(step, step == .network ? .done : .active)
                setGuide(nil)
                return
            }
            setStep(step, .waiting)
            let missing: Reach = reach == .needsNetwork || reach == .needsLoopback ? reach : .needsBackup
            if announced != missing {
                switch missing {
                case .needsNetwork:
                    log("Waiting for Wi-Fi\(pairingOpensDirectly ? " or Personal Hotspot" : ""), which SideInstaller connects to this iPhone over…")
                case .needsLoopback:
                    log("\(Self.noLockdownRecord) Waiting for Loopback in WireGuard, or LocalDevVPN…")
                default:
                    log("This iPhone couldn't be reached directly. Waiting for another network, or for the backup connection: Loopback in WireGuard, or LocalDevVPN…")
                }
                announced = missing
            }
            switch missing {
            case .needsNetwork:  setGuide(Guides.network(hotspotHelps: pairingOpensDirectly))
            case .needsLoopback: setGuide(Guides.loopback)
            default:             setGuide(Guides.backup)
            }
            try await Task.sleep(nanoseconds: 1_500_000_000)
        }
    }

    // MARK: Step 2+3 — pair, then connect (with a one-shot re-pair fallback)

    /// `signsInEarly` starts the Apple ID sign-in while the link opens; false
    /// on mobile data alone, where the link may need Airplane Mode.
    @MainActor
    private func pairAndConnect(signsInEarly: Bool = true) async throws {
        let path = PairingController.pairingFilePath()
        let reused = fileExistsNonEmpty(path)
        if reused {
            log(importedPairingName == nil
                ? "Found an existing pairing file — trying it first."
                : "Using the pairing file you imported.")
            pairingFilePath = path
            setStep(.pair, .done)
        } else {
            try await pair()
        }

        await ensureLocalNetworkForImportedPairing()

        // Pairing is settled, so sign in while the link opens. Not sooner: Apple
        // sends its own 2FA alert to this iPhone before SideInstaller is asked
        // for the code, and it would land on the user typing the pairing code.
        if signsInEarly { startBackgroundSignIn() }

        do {
            try await connect()
        } catch {
            // From iOS 26.4 on, lockdownd hangs up on a lockdown-only file
            // through the loopback. Below iOS 27 the way on is a remote pairing
            // file made on a computer, which the guide walks through.
            let lockdownClosed = (error as? DeviceConnection.TunnelError)?.lockdownRouteClosed == true
            if lockdownClosed, !canSelfPair {
                setGuide(Guides.remotePairingNeeded)
                throw EngineError.message(ErrorHelp.explained(L("This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.")))
            }
            // A reused pairing file may be stale: re-pair once and retry.
            // Only possible when this iPhone can self-pair (iOS 27+).
            guard reused, canSelfPair else { throw error }
            // Don't re-pair if the tunnel never reached the device: the pairing
            // file isn't the problem, and a new PIN wouldn't fix it.
            if let tunnel = error as? DeviceConnection.TunnelError,
               !tunnel.repairingCouldHelp {
                throw error
            }
            log(lockdownClosed
                ? "The pairing file holds only a lockdown record, and lockdownd hangs up on those through the loopback from iOS 26.4 on. Pairing this iPhone with itself instead, for an RPPairing record…"
                : "Saved pairing didn't work (\(short(error))). Pairing fresh…")
            // Pairing has the user type a code into Settings. Let a sign-in that
            // may be asking for a 2FA code finish first, so the two never overlap.
            if let signingIn = backgroundSignIn { _ = await signingIn.result }
            try Task.checkCancellation()
            try await pair()
            try await connect()
        }
    }

    @MainActor
    private func pair() async throws {
        guard canSelfPair else {
            setGuide(Guides.importPairing)
            throw EngineError.message(
                L("iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.",
                  osVersionText, Engine.minimumOSText))
        }
        // On mobile data alone, Mobile Data Mode can try pairing in Airplane
        // Mode: the connection after it needs Airplane Mode anyway.
        if NetworkStatus.links().mobileDataOnly {
            try await MobileDataMode.shared.prepareNewTunnel(forPairing: true)
            MobileDataMode.shared.dialEnded(opened: false)
        }
        setStep(.pair, .waiting)
        setGuide(Guides.pairing())
        log("Pairing: starting on-device pairing service…")
        let path = try await PairingController.shared.startAndWait()
        pairingFilePath = path
        pairingPIN = nil
        setStep(.pair, .done)
        setGuide(nil)
    }

    /// Triggers the Local Network permission prompt when an imported pairing
    /// file is used (always below iOS 27, optionally from 27 on).
    ///
    /// Connecting to lockdownd over the tunnel counts as local-network access,
    /// which iOS silently blocks until granted. When the iPhone pairs itself the
    /// RPPairing host already triggers the prompt, but an imported file skips
    /// that step. Best-effort: if denied, the connect still runs and reports its
    /// own error.
    @MainActor
    private func ensureLocalNetworkForImportedPairing() async {
        guard !canSelfPair || importedPairingName != nil, !askedLocalNetwork else { return }
        askedLocalNetwork = true
        log("Checking Local Network permission — the device link needs it…")
        // Held only for the call; the browser and listener die with it.
        let localNetwork = LocalNetworkAuthorization()
        if await localNetwork.request(timeout: 8) {
            log("Local Network OK.")
        } else {
            log("⚠️ Local Network didn't confirm. If the link won't open, turn it on in Settings › SideInstaller › Local Network.")
        }
    }

    @MainActor
    private func connect() async throws {
        setStep(.connect, .active)
        setGuide(nil)
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        let device = try await openDeviceLink(holding: .connect) { ip in
            try self.performConnect(ip: ip, pairingPath: path)
        }
        deviceSummary = device.summary
        deviceUDID = device.udid
        deviceName = device.name
        pairingStatus = L("connected")
        setStep(.connect, .done)
    }

    /// A connected device's summary line and identifiers.
    private struct ConnectedDevice {
        let summary: String
        let udid: String?
        let name: String?
    }

    private func performConnect(ip: String, pairingPath path: String) throws -> ConnectedDevice {
        // A missing or empty pairing file surfaces as a confusing Socket(ENOENT).
        let size = fileSize(path)
        guard FileManager.default.fileExists(atPath: path), size > 0 else {
            throw EngineError.message(L("Pairing didn't finish — no pairing file yet."))
        }
        log("Pairing file OK (\(size) bytes). Connecting over TCP/RSD \(ip):\(DeviceConnection.rsdPort) …")
        try connection.connect(deviceIP: ip, pairingFilePath: path)
        log("Tunnel + RSD handshake established.")
        log(try connection.rsdSummary())
        let info = try connection.deviceInfo()
        var dict: [String: String] = [:]
        if info.isEmpty {
            log("Device info: (lockdownd returned no values)")
        } else {
            log("Device info:")
            for (k, v) in info { dict[k] = v; log("  \(k) = \(v)") }
        }
        let name = dict["DeviceName"] ?? L("device")
        let summary: String
        if let version = dict["ProductVersion"] {
            summary = "\(name) · iOS \(version)"
        } else {
            summary = name
        }
        return ConnectedDevice(summary: summary,
                               udid: dict["UniqueDeviceID"],
                               name: dict["DeviceName"])
    }

    // MARK: Step 4 — Apple ID sign-in

    /// The Apple ID as typed, trimmed: a stray space breaks the SRP proof.
    /// rust-core sends it to Apple in lower case (`apple_session::normalize_id`).
    var normalizedAppleID: String {
        appleID.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Frees the cached sign-in session so the next run signs in as the active
    /// account. Called when credentials change. A sign-in still going ends
    /// without leaving one.
    @MainActor
    func forgetAppleSession() {
        forgottenSignIns += 1
        signedInAs = nil
        freeSignSession()
    }

    /// Ends a sign-in begun when `forgottenSignIns` was `began` if the Apple ID
    /// or its team changed since: it was for the old one.
    @MainActor
    private func checkAppleIDUnchanged(since began: Int) throws {
        guard forgottenSignIns != began else { return }
        log("The Apple ID or its team changed during this sign-in — stopping it.")
        throw CancellationError()
    }

    /// Frees the session on `signQueue`, once the call using it there is done.
    private func freeSignSession() {
        signQueue.async { [weak self] in
            guard let self, let session = self.signSession else { return }
            si_sign_session_free(session)
            self.signSession = nil
            self.setMain {
                self.signInStatus = "signed out"
                self.signedInTeamID = nil
            }
            self.log("Signed out of the previous sign-in.")
        }
    }

    /// The checklist's sign-in step: waits for the sign-in started alongside the
    /// device link, or signs in now when none was.
    @MainActor
    private func signInStep() async throws {
        if let identity = runIdentity {
            log("Signing with your certificate \(identity.info.certificate.name) and the profile “\(identity.info.profile.name)”: no Apple ID sign-in.")
            setStep(.signIn, .done)
            return
        }
        do {
            guard let started = backgroundSignIn else { return try await signIn() }
            backgroundSignIn = nil
            try Task.checkCancellation()
            setStep(.signIn, .active)
            try await withTaskCancellationHandler {
                try await started.value
            } onCancel: {
                started.cancel()
            }
            setStep(.signIn, .done)
        } catch {
            // Only the account's owner can unlock it, so show them how.
            if case EngineError.accountLocked = error {
                setGuide(Guides.accountLocked)
            }
            if case EngineError.underage = error {
                setGuide(Guides.underage)
            }
            if case EngineError.emailUnverified = error {
                setGuide(Guides.emailUnverified)
            }
            throw error
        }
    }

    /// Starts the Apple ID sign-in without touching the checklist, unless this
    /// session is already signed in. It runs on the sign queue, apart from the
    /// device link.
    @MainActor
    private func startBackgroundSignIn() {
        guard backgroundSignIn == nil, !hasAppleSession, runIdentity == nil else { return }
        let run = finishedRuns
        backgroundSignIn = Task { @MainActor in
            try await self.signIn(updatingChecklist: false, run: run)
        }
    }

    /// Signs in to the Apple ID in use, or to `account`, trying each anisette
    /// server in turn, once the sign-ins queued ahead of it are done
    /// (`AppleSignInQueue`).
    /// Pass `updatingChecklist: false` from flows outside the Install tab (e.g.
    /// app refresh) so they don't change its checklist. `run` tags a run's
    /// background sign-in; see `finishedRuns`.
    @MainActor
    private func signIn(updatingChecklist: Bool = true, run: Int? = nil,
                        purpose: AppleSignInPurpose = .install, account: SavedAccount? = nil) async throws {
        let id = account?.normalized ?? normalizedAppleID
        let pw = account.map(AccountStore.shared.password(for:)) ?? applePassword
        if isSignedIn(to: id) {
            log("Already signed in this session — skipping.")
            if updatingChecklist { setStep(.signIn, .done) }
            return
        }
        guard !id.isEmpty, !pw.isEmpty else {
            throw EngineError.message(L("No Apple ID saved. Add one in Settings › Account."))
        }
        if updatingChecklist { setStep(.signIn, .active) }

        let dir = storageDir
        let began = forgottenSignIns
        let ticket = try await appleSignIns.waitForTurn(purpose, appleID: id, run: run)
        defer { appleSignIns.finished(ticket) }
        try checkAppleIDUnchanged(since: began)
        // A sign-in that went first may have signed this session in.
        if isSignedIn(to: id) {
            log("Already signed in this session — skipping.")
            if updatingChecklist { setStep(.signIn, .done) }
            return
        }
        // Read once its turn has come, since the one ahead may have picked it.
        let team = AccountStore.shared.team(for: id)?.teamId

        // The session that's open is another Apple ID's, and goes as soon as
        // this one's is there.
        signedInAs = nil
        // Anisette servers go down often, so with Auto on try each one before
        // giving up. A server picked in Settings is the only one tried.
        let servers = anisetteCandidates()
        var failures = AnisetteServer.SignInFailures()
        var appleRefusals = AnisetteServer.AppleRefusals(servers: anisetteServers)
        var appleUnreachable = 0

        for (idx, ani) in servers.enumerated() {
            try Task.checkCancellation()
            try checkAppleIDUnchanged(since: began)
            let name = anisetteName(for: ani)
            if appleRefusals.rulesOut(ani) {
                log("Skipping anisette \(name): Apple has refused the device sign-in reports through it.")
                failures.skip()
                continue
            }
            signInStatus = servers.count > 1
                ? "signing in via \(name) (\(idx + 1)/\(servers.count))…"
                : "signing in…"
            if servers.count > 1 {
                log("Sign-in attempt \(idx + 1)/\(servers.count) — anisette \(name).")
            }
            do {
                let summary = try await onSignQueue {
                    try self.performSignIn(id: id, pw: pw, ani: ani, dir: dir, team: team, ticket: ticket)
                }
                // The next sign-in waits for this one's turn to end, so what's
                // freed is the old Apple ID's session, never the new one's.
                if forgottenSignIns != began { freeSignSession() }
                try checkAppleIDUnchanged(since: began)
                signedInAs = id
                anisetteSignedIn(ani)
                AccountStore.shared.signedIn(id, withTeam: Self.teamID(inSummary: summary))
                signInStatus = "signed in (\(summary))"
                if updatingChecklist { setStep(.signIn, .done) }
                return
            } catch let error as EngineError {
                try checkAppleIDUnchanged(since: began)
                let failure = error.errorDescription ?? "sign-in failed"

                // A cancelled 2FA prompt isn't the server's fault.
                if ticket.twoFactorWasCancelled {
                    log("Two-factor verification cancelled — stopping.")
                    signInStatus = "signed out"
                    throw EngineError.message(L("Two-factor verification was cancelled."))
                }
                // Nor is a team question closed unanswered.
                if ticket.teamQuestionWasCancelled {
                    log("No developer team picked — stopping.")
                    signInStatus = "signed out"
                    throw EngineError.message(Self.noTeamPickedMessage)
                }
                // A locked account fails everywhere, and retrying keeps it locked.
                if Self.isAccountLocked(failure) {
                    signInStatus = "sign-in failed"
                    log("Apple has locked this Apple Account: \(failure)")
                    throw EngineError.accountLocked
                }
                // Apple turns the account down for its owner's age through
                // every anisette server alike.
                if Self.isUnderageError(failure) {
                    signInStatus = "sign-in failed"
                    log("Apple won't let this Apple Account use developer services: \(failure)")
                    throw EngineError.underage
                }
                // So does an email address Apple hasn't seen verified, and
                // signing in again only meets the same refusal.
                if Self.isEmailUnverifiedError(failure) {
                    signInStatus = "sign-in failed"
                    log("Apple wants this Apple Account's email address verified first: \(failure)")
                    throw EngineError.emailUnverified
                }
                // Bad credentials fail everywhere, and retrying risks a lockout.
                if Self.isCredentialError(failure) {
                    signInStatus = "sign-in failed"
                    log("Apple ID credentials rejected: \(failure)")
                    throw EngineError.message(Self.credentialErrorMessage(for: failure))
                }
                // Not logged in through a server on Apple's Android library
                // (-80046): nothing reached Apple, and the server isn't at fault.
                if Self.isAndroidADISkip(failure) {
                    log("Skipping anisette \(name): Apple refuses the sign-in token for anisette from its Android library (-80046).")
                    appleRefusals.recordTokenRefusal(ani)
                    failures.skip()
                    if failures.tried == 0, appleRefusals.rulesOutAll(servers[(idx + 1)...]) {
                        signInStatus = "sign-in failed"
                        throw EngineError.message(androidADIRefusalMessage(server: ani))
                    }
                    continue
                }
                log("Anisette \(name) failed: \(failure)")
                failures.failed(ani, error: failure)
                anisetteFailed(ani, error: failure)
                if Self.isAppleRateLimit(failure) {
                    signInStatus = "sign-in failed"
                    log("Apple is rate-limiting sign-in (HTTP 429) — not trying more anisette servers.")
                    throw EngineError.message(Self.appleRateLimitMessage)
                }
                // Apple calling the reported Mac too old rules out the servers
                // left that report it (`AnisetteServer.AppleRefusals`).
                if Self.isAppleOutdatedMacRefusal(failure) {
                    appleRefusals.recordOutdated(ani)
                }
                // Every anisette identity offered through this server was refused.
                if Self.isAppleEnvironmentMismatch(failure) {
                    appleRefusals.recordMismatch(ani)
                }
                // So does Apple refusing the sign-in token for the anisette the
                // servers of that library share.
                if Self.isAppleTokenRefusal(failure) {
                    appleRefusals.recordTokenRefusal(ani)
                    if appleRefusals.rulesOutAll(servers[(idx + 1)...]) {
                        signInStatus = "sign-in failed"
                        log("Apple refused the sign-in token (-80046) — no anisette server of another kind left to try.")
                        throw EngineError.message(appleTokenRefusalMessage(through: ani))
                    }
                }
                // Apple refusing the device sign-in reports looks the same
                // through every server reporting it: after two refusals those
                // are skipped, and the loop ends when no other server is left
                // (`AnisetteServer.AppleRefusals`).
                if Self.isAppleServiceRefusal(failure) {
                    appleRefusals.record(ani)
                    if appleRefusals.endsSignIn(remaining: servers[(idx + 1)...]) {
                        signInStatus = "sign-in failed"
                        log("Apple's sign-in server refused \(appleRefusals.count) attempts with HTTP 503 — not trying more anisette servers.")
                        throw EngineError.message(Self.appleServiceRefusalMessage)
                    }
                }
                // Every anisette server starts with the same request to Apple, so
                // when that can't even be sent, more of them won't help.
                if Self.isAppleUnreachable(failure) {
                    appleUnreachable += 1
                    if let message = await appleUnreachableStop(failures: appleUnreachable, failure: failure) {
                        signInStatus = "sign-in failed"
                        throw EngineError.message(message)
                    }
                } else {
                    appleUnreachable = 0
                }
                if idx < servers.count - 1 { log("Trying the next anisette server…") }
            }
        }

        signInStatus = "sign-in failed"
        throw EngineError.message(anisetteSignInFailure(failures))
    }

    /// One sign-in attempt against a specific anisette server. `team` is the
    /// team picked for this Apple ID, if one was; without it, or when the
    /// account is no longer on it, Rust asks (`answerTeam`) when there's more
    /// than one.
    private func performSignIn(id: String, pw: String, ani: String, dir: String,
                               team: String?, ticket: AppleSignInTicket) throws -> String {
        defer { endSignInQuestions(for: ticket) }
        log("Apple ID sign-in for \(LogRedactor.maskAppleID(id)) via anisette \(Self.oneLine(ani)) …")
        var session: OpaquePointer?
        var summary: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        // 1 = save and reuse the developer session, so repeat sign-ins skip
        // Apple authentication until the token expires.
        let rc = si_apple_signin(id, pw, ani, "SideInstaller", dir, 1, team ?? "",
                                 appleSignInTwoFactorCallback, appleSignInTeamCallback, ticket.context,
                                 &session, &summary, &error)
        if rc == 0 {
            if let old = self.signSession { si_sign_session_free(old) }
            self.signSession = session
            let s = summary.map { String(cString: $0) } ?? ""
            summary.map { si_string_free($0) }
            let team = Self.teamID(inSummary: s)
            setMain { self.signedInTeamID = team }
            log("Sign-in OK. \(s)")
            return s
        } else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(msg)
        }
    }

    /// Parses the 10-character team ID from a summary like "team: Name (ABCDE12345)".
    /// Returns nil if it can't be read, so the refresh flow doesn't skip any apps.
    static func teamID(inSummary summary: String) -> String? {
        guard let open = summary.lastIndex(of: "("),
              let close = summary.lastIndex(of: ")"), open < close else { return nil }
        let id = summary[summary.index(after: open)..<close]
        guard id.count == 10, id.allSatisfy({ $0.isLetter || $0.isNumber }) else { return nil }
        return String(id)
    }

    /// Squeeze a value onto one line, since the console renders one per entry.
    static func oneLine(_ value: String) -> String {
        value.split(whereSeparator: \.isNewline)
            .joined(separator: " ")
            .trimmingCharacters(in: .whitespaces)
    }

    /// Anisette addresses a sign-in tries. With Auto on, every server, most
    /// likely to work first (`AnisetteServer.candidates`): the last one that
    /// signed in, then the macOS-ADI servers, then the rest, each group's
    /// recent failures after the others. Off, only the server picked in
    /// Settings.
    func anisetteCandidates() -> [String] {
        guard anisetteAuto else {
            let pick = anisetteURL.trimmingCharacters(in: .whitespacesAndNewlines)
            return pick.isEmpty ? [] : [pick]
        }
        return AnisetteServer.candidates(pick: anisetteURL, servers: anisetteServers,
                                         failing: AnisetteServer.RecentFailures.addresses())
    }

    /// Notes that a sign-in through `address` worked. With Auto on, it's the
    /// one tried first from now on, since it keeps the anisette identity, and
    /// with it the saved developer token.
    func anisetteSignedIn(_ address: String) {
        if anisetteAuto { anisetteURL = address }
        AnisetteServer.RecentFailures.clear(address)
    }

    /// Notes that a sign-in through `address` failed with `error`, so that
    /// Auto tries it after the others for a while if the server was at fault.
    func anisetteFailed(_ address: String, error: String) {
        AnisetteServer.RecentFailures.record(address, error: error)
    }

    /// The error for a sign-in that failed on every server it tried. It shows
    /// the error saying most about why (`AnisetteServer.SignInFailures`), and
    /// with several servers tried, the one it came through. It counts the
    /// servers tried, apart from those skipped. With a server picked in
    /// Settings, the only one tried, it names that server and points to Auto,
    /// which would have tried the others.
    func anisetteSignInFailure(_ failures: AnisetteServer.SignInFailures) -> String {
        // No server got a better answer than this one, which reads as the
        // Apple ID being wrong when shown raw.
        if let shown = failures.shown, Self.isAppleEnvironmentMismatch(shown.error) {
            return Self.appleEnvironmentMismatchFailure(auto: anisetteAuto)
        }
        let error = failures.shown?.error ?? "no anisette servers configured"
        guard anisetteAuto else {
            return L("Apple ID sign-in failed on %@. Error: %@", anisetteName(for: anisetteURL), error)
                + " " + L("Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.")
        }
        guard let shown = failures.shown, failures.tried > 1 else {
            return L("Apple ID sign-in failed on %@. Error: %@", L("the anisette server"), error)
        }
        let servers = failures.skipped == 0
            ? L("all %d anisette servers", failures.tried)
            : L("%d anisette servers (%d skipped)", failures.tried, failures.skipped)
        return L("Apple ID sign-in failed on %@. Error via %@: %@", servers, anisetteName(for: shown.server), shown.error)
    }

    /// Friendly name for an anisette address (falls back to the address itself).
    private func anisetteName(for address: String) -> String {
        anisetteServers.first { $0.address == address }?.name ?? address
    }

    /// GrandSlam codes meaning the credentials themselves were rejected.
    private static let credentialErrorCodes = [
        "-20101",   // invalid username/password
        "-20970",   // "Your account information was entered incorrectly." (no such Apple ID since 2026-10-15, when it was -20101; also for right ones since 2026-12-25)
        "-22406",   // "Enter the correct password for this Apple Account."
    ]

    /// Shown when Apple rejects the credentials, from the raw error. Includes a
    /// rate-limit hint because Apple can also return -22406 for a correct
    /// password while throttling. -20970 gets its own text: it answers the first
    /// request, which carries the address and not the password, and since
    /// 2026-12-25 Apple gives it to addresses that are right as well. With the
    /// serial number Apple refuses set by hand (`config`), that's the reason.
    static func credentialErrorMessage(for raw: String, config: AnisetteClientConfig = .saved) -> String {
        if raw.contains("-20970") {
            return L("Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.")
                + (config[.customSerialNumber] == SideStoreAnisetteHandoff.retiredSerialNumber ? setByHandHint : "")
        }
        return L("Incorrect Apple ID or password. Check your Apple Account email and password, then try again.")
            + " " + L("If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.")
    }

    /// What the user sees when Apple is throttling sign-ins.
    static var appleRateLimitMessage: String {
        L("Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.")
    }

    /// Detects an HTTP 429 from Apple (GrandSlam or the developer portal).
    /// Switching anisette servers doesn't avoid Apple's limit, so sign-in stops.
    /// 429s from anisette servers don't mention apple.com and still fall through.
    static func isAppleRateLimit(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("apple.com") && m.contains("429 too many requests")
    }

    /// Detects GrandSlam -20209, "This Apple Account has been locked for security
    /// reasons. Visit iForgot to reset your account". Only a reset unlocks it.
    static func isAccountLocked(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("-20209")
            || m.contains("locked for security reasons")
            || m.contains("iforgot")
    }

    /// Detect a credential failure, which no anisette server can fix.
    static func isCredentialError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        if credentialErrorCodes.contains(where: m.contains) { return true }
        // Wording fallbacks, covering both "Apple ID" and "Apple Account".
        return m.contains("apple id or password")
            || m.contains("apple account or password")
            || m.contains("password was incorrect")
            || m.contains("incorrect apple id")
            || m.contains("correct password")
            || (m.contains("password") && m.contains("incorrect"))
    }

    /// What the user sees when Apple's sign-in server refuses the request itself.
    static var appleServiceRefusalMessage: String {
        L("Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.")
            + clientConfigHint
    }

    /// Added to what says Apple refused the device: with values set by hand,
    /// they're the likeliest reason. "" with none.
    static var clientConfigHint: String {
        AnisetteClientConfig.saved.isEmpty ? "" : setByHandHint
    }

    private static var setByHandHint: String {
        " " + L("You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.")
    }

    /// Detects an HTTP 503 from gsa.apple.com. Apple rejects the request before
    /// checking anisette data, so other anisette servers would fail the same way.
    static func isAppleServiceRefusal(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("gsa.apple.com") && m.contains("503")
    }

    /// Detects GrandSlam -23782, "A Mac with macOS version 10.13 or later is
    /// required to sign in with this Apple Account": Apple turning down the
    /// macOS 10.12.6 the macOS-ADI servers report (issue #89, 2026-10). Every
    /// one of them reports it, so the rest are skipped
    /// (`AnisetteServer.AppleRefusals`); the other servers report a Windows PC.
    static func isAppleOutdatedMacRefusal(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("-23782") || m.contains("a mac with macos version")
    }

    /// Detects GrandSlam -80046, "This action cannot be completed at this
    /// time", at the sign-in token request: Apple took the password and the
    /// code, then turned down the anisette (from its Android library, since
    /// 2026-10-21). Also isideload's skip of a sign-in through such a server
    /// (`isAndroidADISkip`), which names the code. Every server on that
    /// library shares the identity, so the rest of them are skipped
    /// (`AnisetteServer.AppleRefusals`).
    static func isAppleTokenRefusal(_ raw: String) -> Bool {
        raw.contains("-80046")
    }

    /// Detects GrandSlam -29004, "This action could not be completed due to
    /// possible environment mismatch": Apple turning down the first sign-in
    /// request, before the password is checked (#223). It says nothing about
    /// the account: since December 2026 Apple refuses most new anisette
    /// identities made without a serial number. isideload makes them with one
    /// and replaces a refused one by itself, so this is what's left after
    /// several (`AnisetteServer.AppleRefusals`).
    static func isAppleEnvironmentMismatch(_ raw: String) -> Bool {
        raw.contains("-29004") || raw.lowercased().contains("environment mismatch")
    }

    static var appleEnvironmentMismatchMessage: String {
        L("Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.")
            + clientConfigHint
    }

    /// The -29004 message for a sign-in that failed on every server it tried.
    /// With a server picked in Settings only that one was tried, so the
    /// message also points to Auto, which goes on to another server when
    /// Apple refuses every identity of the first (#235, #236).
    static func appleEnvironmentMismatchFailure(auto: Bool) -> String {
        guard !auto else { return appleEnvironmentMismatchMessage }
        return appleEnvironmentMismatchMessage
            + " " + L("Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.")
    }

    /// Detects isideload's `ANDROID_ADI_SKIP`: a sign-in through a server on
    /// Apple's Android ADI library wasn't started, so nothing reached Apple.
    static func isAndroidADISkip(_ raw: String) -> Bool {
        raw.hasPrefix("login skipped") && raw.contains("-80046")
    }

    /// The error when the anisette server picked in Settings, the only one
    /// tried, runs Apple's Android library.
    func androidADIRefusalMessage(server: String) -> String {
        L("“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.",
          anisetteName(for: server))
    }

    /// The error when Apple refused the sign-in token through `server` and no
    /// server of another kind is left.
    func appleTokenRefusalMessage(through server: String) -> String {
        if AnisetteServer.library(of: server, in: anisetteServers).isMacOS {
            return L("Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.")
        }
        return L("Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.",
                 anisetteName(for: server))
    }

    /// Detects a sign-in that never reached Apple: sending GrandSlam's URL-bag
    /// request to gsa.apple.com failed. It's the first request of a sign-in and
    /// uses no anisette data, so every anisette server would fail it the same way.
    static func isAppleUnreachable(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("failed to fetch url bag") && m.contains("error sending request")
    }

    /// Called after `failures` sign-in attempts in a row that couldn't reach
    /// Apple. Logs how iOS sees this app's internet access, and returns the
    /// message to stop the sign-in with, or nil to try once more.
    @MainActor
    func appleUnreachableStop(failures: Int, failure: String, logPrefix: String = "") async -> String? {
        let path = await NetworkStatus.internetPath()
        log("\(logPrefix)Couldn't reach Apple's sign-in server (gsa.apple.com). iOS reports this app's internet path as: \(path.debugDescription)")
        guard let message = Self.appleUnreachableMessage(
            satisfied: path.status == .satisfied, reason: path.unsatisfiedReason, failures: failures)
        else { return nil }
        log("\(logPrefix)Stopping: the anisette server isn't the problem, so trying more of them won't help.")
        // With internet up, the cause is what tells a DNS filter from a
        // firewall, and the message is what reaches a problem report.
        if path.status == .satisfied, let cause = Self.appleUnreachableCause(failure) {
            return message + "\n\n(" + cause + ")"
        }
        return message
    }

    /// The reason the request to Apple never got out, as Rust appended it
    /// ("↳ cause: …"): a DNS, connection or TLS error. Nil when there's none.
    static func appleUnreachableCause(_ raw: String) -> String? {
        guard let marker = raw.range(of: "↳ cause: ") else { return nil }
        let line = raw[marker.upperBound...].prefix { !$0.isNewline }
        let cause = line.trimmingCharacters(in: .whitespaces)
        return cause.isEmpty ? nil : String(cause.prefix(200))
    }

    /// iOS saying this app has no usable internet is conclusive, so that stops
    /// at the first failure. With internet up, the first failure may be a
    /// blip; a second means something is blocking Apple.
    static func appleUnreachableMessage(satisfied: Bool, reason: NWPath.UnsatisfiedReason,
                                        failures: Int) -> String? {
        guard !satisfied else {
            guard failures >= 2 else { return nil }
            return L("SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.")
        }
        switch reason {
        case .cellularDenied:
            return L("SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.")
        case .wifiDenied:
            return L("SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.")
        case .vpnInactive:
            return L("SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.")
        default:
            return L("SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.")
        }
    }

    // MARK: Step 5 — download the IPA

    @MainActor
    private func download() async throws {
        let src = installSource
        let channel = selectedChannel
        // A custom IPA has no versions to pick from.
        let version = src == .custom ? nil : selectedVersion
        // Keyed on source, channel and version, so changing any re-fetches.
        if let p = downloadedIPAPath, downloadedSource == src, downloadedChannel == channel,
           downloadedVersion == version?.tag, FileManager.default.fileExists(atPath: p) {
            log("\(buildName(src, channel, version)) IPA already downloaded — skipping.")
            setStep(.download, .done)
            return
        }
        setStep(.download, .active)

        // A picked version must be that exact release, so only the latest build
        // takes a file already in Documents.
        let onDisk = version == nil ? IPALibrary.entry(source: src, channel: channel) : nil

        // A custom install has no fallback: the imported file is the input.
        if src == .custom {
            guard let imported = onDisk else {
                setGuide(Guides.customIPA)
                throw EngineError.message(L("No IPA imported yet. Tap “Import .ipa” and pick one."))
            }
            try adoptImported(imported, source: src, channel: channel)
            return
        }

        // An IPA the user placed in Documents is used as-is, never overwritten.
        if let imported = onDisk, imported.isImported {
            try adoptImported(imported, source: src, channel: channel)
            return
        }

        do {
            let path = try await fetchBuild(source: src, channel: channel, version: version)
            adopt(URL(fileURLWithPath: path), source: src, channel: channel, version: version?.tag)
            log("\(src.displayName) IPA ready at \(path)")
            setStep(.download, .done)
        } catch {
            // Stopping the install isn't a failed download: no cached copy stands in.
            if Task.isCancelled { throw CancellationError() }
            // Offline or blocked: fall back to a copy an earlier run left behind,
            // which for a picked version must be that version.
            let cached: URL?
            if let version {
                cached = IPALibrary.pickedDownload(version.tag, source: src, channel: channel)
            } else {
                cached = onDisk?.url
            }
            if let cached {
                log("⚠️ Download failed (\(short(error))) — using \(cached.lastPathComponent) already in Documents instead.")
                adopt(cached, source: src, channel: channel, version: version?.tag)
                setStep(.download, .done)
                return
            }
            if let failure = error as? SideStoreDownloader.DownloadError {
                if failure.isRepoUnavailable {
                    // With the repository gone, the user's own copy is the only way in.
                    setGuide(Guides.repoUnavailable(source: src, saveAs: src.fileName(channel)))
                } else if failure.manualSideloadHelps,
                          let link = Self.manualDownloadLink(source: src, channel: channel, version: version) {
                    // Where GitHub can't be reached, a copy fetched another way
                    // goes in as a custom IPA.
                    setGuide(Guides.githubUnreachable(source: src, link: link, loopbackOn: vpnConnected))
                }
            }
            // Renaming a file to the build's name helps only the latest build.
            if version == nil { logImportHint(for: error, source: src, channel: channel) }
            throw error
        }
    }

    /// Starts downloading the selected build when the download step would fetch
    /// it from GitHub, so the transfer overlaps pairing and sign-in. A build
    /// already at hand (this session's download, an imported or custom IPA) is
    /// left to the download step, exactly as before.
    @MainActor
    private func startPrefetch() {
        prefetch?.task.cancel()
        prefetch = nil
        let src = installSource
        let channel = selectedChannel
        guard src != .custom else { return }
        let version = selectedVersion
        if let p = downloadedIPAPath, downloadedSource == src, downloadedChannel == channel,
           downloadedVersion == version?.tag, FileManager.default.fileExists(atPath: p) {
            return
        }
        if version == nil, let onDisk = IPALibrary.entry(source: src, channel: channel),
           onDisk.isImported { return }

        log("Fetching \(buildName(src, channel, version)) release in the background…")
        let task = Task { try await self.downloadBuild(source: src, channel: channel, version: version) }
        prefetch = (src, channel, version?.tag, task)
    }

    /// The selected build's download: the one this run started early when there
    /// is one, otherwise a new one. Cancelling the caller cancels either.
    @MainActor
    private func fetchBuild(source: InstallSource, channel: ReleaseChannel,
                            version: ReleaseVersion?) async throws -> String {
        guard let started = prefetch, started.source == source, started.channel == channel,
              started.version == version?.tag else {
            log("Fetching \(buildName(source, channel, version)) release…")
            return try await downloadBuild(source: source, channel: channel, version: version)
        }
        prefetch = nil
        let task = started.task
        return try await withTaskCancellationHandler {
            try await task.value
        } onCancel: {
            task.cancel()
        }
    }

    /// Downloads the picked version, or else the channel's latest release.
    @MainActor
    private func downloadBuild(source: InstallSource, channel: ReleaseChannel,
                               version: ReleaseVersion?) async throws -> String {
        let log: (String) -> Void = { line in self.log(line) }
        downloadProgress = 0
        let report: @Sendable (Double) -> Void = { fraction in
            Task { @MainActor in
                // A percent at a time, as all that shows the run redraws with it.
                guard fraction == 1 || abs(fraction - self.downloadProgress) >= 0.01 else { return }
                self.downloadProgress = fraction
            }
        }
        return try await SideStoreDownloader.$reportProgress.withValue(report) {
            guard let version else {
                return try await SideStoreDownloader.downloadLatest(source: source, channel: channel, log: log)
            }
            return try await SideStoreDownloader.download(version, source: source, channel: channel, log: log)
        }
    }

    /// A build as the log names it: "Nightly SideStore", or "SideStore 0.6.3".
    private func buildName(_ source: InstallSource, _ channel: ReleaseChannel,
                           _ version: ReleaseVersion?) -> String {
        guard let version else { return "\(channel.displayName) \(source.displayName)" }
        return "\(source.displayName) \(version.title)"
    }

    /// Point the rest of the pipeline at an IPA on disk, whatever its origin.
    @MainActor
    private func adopt(_ url: URL, source: InstallSource, channel: ReleaseChannel,
                       version: String? = nil) {
        downloadedIPAPath = url.path
        downloadedSource = source
        downloadedChannel = channel
        downloadedVersion = version
        recognizedSource = source == .custom ? IPALibrary.knownSource(ofIPAAt: url) : nil
    }

    // MARK: Versions to pick from (Advanced)

    /// Asks GitHub whether `source`'s stable channel has its first release yet,
    /// for a build whose stable channel waits for one (Madeira). One request
    /// to the website, which has no hourly limit; no answer keeps what was
    /// known. Not applied during a run, which has already picked its channel.
    @MainActor
    func checkStableRelease(for source: InstallSource) async {
        guard source.firstStableVersion != nil,
              let released = await SideStoreDownloader.hasStableRelease(source),
              released != stableReleased.contains(source), !isRunning else { return }
        if released { stableReleased.insert(source) } else { stableReleased.remove(source) }
        UserDefaults.standard.set(stableReleased.map(\.rawValue).sorted(), forKey: Self.stableReleasedKey)
        log(released
            ? "\(source.displayName) has a stable release now — offering Stable and Nightly."
            : "\(source.displayName) has no stable release yet — offering its nightly builds only.")
    }

    /// Lists `source`'s releases for the version picker, unless a list from the
    /// last 15 minutes is at hand. One GitHub API call, which counts against the
    /// same hourly limit as the download's fallbacks.
    @MainActor
    func loadReleaseCatalog(for source: InstallSource, force: Bool = false) async {
        guard source != .custom, loadingCatalog != source else { return }
        if !force, let cached = releaseCatalogs[source],
           Date().timeIntervalSince(cached.fetched) < 15 * 60 { return }
        loadingCatalog = source
        catalogErrors[source] = nil
        // Checked, since a newer load for another build may have started since.
        defer { if loadingCatalog == source { loadingCatalog = nil } }
        do {
            let catalog = try await SideStoreDownloader.releaseCatalog(source: source)
            releaseCatalogs[source] = catalog
            log("Versions: \(source.displayName) has \(catalog.others[.stable]?.count ?? 0) stable and \(catalog.others[.nightly]?.count ?? 0) nightly builds besides the latest.")
        } catch is CancellationError {
            // The picker closed mid-fetch; opening it again retries.
        } catch {
            catalogErrors[source] = short(error)
            log("⚠️ Couldn't list \(source.displayName) releases: \(short(error))")
        }
    }

    /// Take a user-supplied IPA as the download step's result, if it is one.
    @MainActor
    private func adoptImported(_ entry: IPALibrary.Entry,
                               source: InstallSource,
                               channel: ReleaseChannel) throws {
        guard IPALibrary.looksLikeIPA(entry.url) else {
            throw EngineError.message(
                L("%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.",
                  entry.url.lastPathComponent))
        }
        adopt(entry.url, source: source, channel: channel)
        log("Using your own \(entry.url.lastPathComponent) — skipping the download.")
        if let known = recognizedSource {
            log("\(entry.url.lastPathComponent) is \(known.displayName): it's set up the same way as SideInstaller's own download.")
        }
        setStep(.download, .done)
    }

    /// Copy a picked IPA in as the custom import, replacing any previous one.
    @MainActor
    func importCustomIPA(from url: URL) async {
        guard !isImportingIPA else { return }
        isImportingIPA = true
        // Delete the picker's temporary copy once the import is done.
        defer { isImportingIPA = false; Self.discardInboxCopy(url) }
        lastError = nil
        log("Importing \(url.lastPathComponent) …")
        do {
            let dest = try await Self.copyImport(from: url)
            showCustomImport(dest)
            // Clear the cached path so the next run uses the new file.
            if downloadedSource == .custom { downloadedIPAPath = nil }
            clearStartGuide()
            log("Imported \(dest.lastPathComponent) (\(ByteCountFormatter.string(fromByteCount: Int64(fileSize(dest.path)), countStyle: .file))).")
        } catch IPALibrary.ImportError.forAppleTV(let name) {
            keptForAppleTV(name)
        } catch IPALibrary.ImportError.notAnIPA {
            // The picker accepts any file. Validation runs on a staged copy, so
            // the previous import is kept.
            refreshCustomIPA()
            lastError = ErrorHelp.explained(L("%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.",
                                              url.lastPathComponent))
            log("⛔️ Import: \(lastError ?? "")")
        } catch {
            // Re-read the import from disk to update the button label.
            refreshCustomIPA()
            lastError = L("Couldn't import %@: %@", url.lastPathComponent, error.localizedDescription)
            log("⛔️ Import: \(lastError ?? "")")
        }
    }

    /// The IPA just picked holds an Apple TV app, which is there now for Tools ›
    /// Apple TV. The one the Install tab had stays its pick.
    @MainActor
    private func keptForAppleTV(_ name: String) {
        AppleTVManager.shared.readPick()
        lastError = IPALibrary.forAppleTVMessage(name)
        log("\(name) is an Apple TV app: kept for Tools › Apple TV.")
    }

    /// Takes in a file opened with SideInstaller, from the share sheet, “Open
    /// with” or another app: `.mobiledevicepairing` and `.plist` are pairing
    /// files, anything else is treated as an IPA. False, with the file left
    /// out, while an install or a refresh goes: they read both as they go, and
    /// a new pairing file closes the link they use.
    @MainActor
    func open(_ file: URL) -> Bool {
        let isPairingFile = ["mobiledevicepairing", "plist"].contains(file.pathExtension.lowercased())
        guard signingIsBusy == nil else {
            // A pairing file goes unnamed in the log, as in a report: people
            // name these after themselves.
            log("⛔️ Didn't take in \(isPairingFile ? "a pairing file" : file.lastPathComponent), opened with SideInstaller while an install was running.")
            Self.discardInboxCopy(file)
            return false
        }
        if isPairingFile {
            Task { await importPairingFile(from: file) }
        } else {
            installSource = .custom
            Task { await importCustomIPA(from: file) }
        }
        return true
    }

    /// Stops the download of a link import, which leaves the last import as it
    /// was.
    @MainActor
    func cancelLinkImport() {
        linkDownload?.cancel()
    }

    /// Downloads an IPA from a pasted link and stores it as the custom import.
    /// Returns true once it's in.
    @MainActor
    @discardableResult
    func importCustomIPA(fromLink text: String) async -> Bool {
        guard !isImportingIPA else { return false }
        guard let url = Self.downloadLink(text) else {
            lastError = ErrorHelp.explained(L("That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from."))
            log("⛔️ Import: \(lastError ?? "")")
            return false
        }
        isImportingIPA = true
        importProgress = .fraction(0)
        defer { isImportingIPA = false; importProgress = nil; linkDownload = nil }
        lastError = nil
        log("Downloading \(url.absoluteString) …")
        let download = Task {
            try await SideStoreDownloader.fetchDirect(url, named: Self.importFileName(for: url)) { progress in
                Task { @MainActor in
                    // The last of these can come after the import is over.
                    if self.linkDownload != nil { self.importProgress = progress }
                }
            }
        }
        linkDownload = download
        do {
            let downloaded = try await withTaskCancellationHandler {
                try await download.value
            } onCancel: {
                download.cancel()
            }
            // The download lives in its own staging directory; remove all of it.
            defer { try? FileManager.default.removeItem(at: downloaded.deletingLastPathComponent()) }
            let dest = try await Self.copyImport(from: downloaded)
            if let picked = sourceDownload, picked.link.absoluteString == url.absoluteString {
                SourceReleaseLedger.recordDownload(dest, of: picked.release)
                sourceDownload = nil
            }
            showCustomImport(dest)
            // Clear the cached path so the next run uses the new file.
            if downloadedSource == .custom { downloadedIPAPath = nil }
            clearStartGuide()
            log("Imported \(dest.lastPathComponent) (\(ByteCountFormatter.string(fromByteCount: Int64(fileSize(dest.path)), countStyle: .file))).")
            return true
        } catch IPALibrary.ImportError.forAppleTV(let name) {
            keptForAppleTV(name)
        } catch IPALibrary.ImportError.notAnIPA {
            refreshCustomIPA()
            lastError = ErrorHelp.explained(L("That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page."))
            log("⛔️ Import: \(lastError ?? "")")
        } catch is CancellationError {
            refreshCustomIPA()
            log("Import cancelled.")
        } catch {
            refreshCustomIPA()
            lastError = L("Couldn't download that link: %@", short(error))
            log("⛔️ Import: \(lastError ?? "")")
        }
        return false
    }

    /// Downloads a source's release for the app installed as `bundleID` and
    /// keeps it among the imported IPAs, which the app is refreshed from. The
    /// one the Install tab has picked stays its pick. `accepts` turns down one
    /// that isn't wanted after all; then, as when it isn't an IPA of that app,
    /// nothing is kept.
    @MainActor
    func fetchSourceIPA(_ download: SourceDownload, for bundleID: String, named name: String, signing: AppSigning?,
                        accepts: @escaping @Sendable (URL, IPALibrary.AppInfo) -> Bool = { _, _ in true }) async throws -> URL {
        let url = download.version.downloadURL
        log("Downloading \(name) \(download.version.version) from \(url.absoluteString) …")
        final class Transfer { var isGoing = true }
        let transfer = Transfer()
        installProgress = 0
        defer {
            transfer.isGoing = false
            installProgress = 0
        }
        let file = try await SideStoreDownloader.fetchDirect(url, named: Self.importFileName(for: url)) { progress in
            guard case .fraction(let fraction) = progress else { return }
            // The last of these can come after the download is over.
            Task { @MainActor in if transfer.isGoing { self.installProgress = fraction } }
        }
        defer { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
        let read = await Task.detached(priority: .userInitiated) {
            () -> (info: IPALibrary.AppInfo, installs: IPALibrary.AppInfo, accepted: Bool)? in
            guard IPALibrary.looksLikeIPA(file), let info = IPALibrary.appInfo(at: file) else { return nil }
            let installs = IPACustomizationStore.forInstall(of: file)
                .effectiveInfo(of: info, ipa: file, copy: signing?.copy)
            return (info, installs, accepts(file, installs))
        }.value
        guard let (info, installs, accepted) = read else {
            throw EngineError.message(L("What the source has for %@ isn't an IPA.", name))
        }
        guard SourceDownloads.isSameApp(info, installs: installs, as: bundleID, signing: signing), accepted else {
            throw EngineError.message(L("The source has another app there now (%@).", info.bundleID))
        }
        if let needed = installs.minimumOS,
           !SideStoreDownloader.runs(on: ProcessInfo.processInfo.operatingSystemVersion, from: needed, to: nil) {
            throw EngineError.message(L("%@ needs iOS %@ or later. This iPhone runs iOS %@.", name, needed, osVersionText))
        }
        let dest = try await Self.copyImport(from: file, isPick: false)
        SourceReleaseLedger.recordDownload(dest, of: download.release)
        refreshCustomIPA()
        log("Imported \(dest.lastPathComponent) for \(name).")
        return dest
    }

    /// The IPA of an installed app that isn't here any more, downloaded again
    /// from a source that still has that version; nil when none does.
    @MainActor
    private func fetchMissingIPA(of installed: SideloadedAppStatus, signing: AppSigning?,
                                 named name: String) async throws -> URL? {
        let release = SourceReleaseLedger.installed()[installed.id]
        let build = InstalledBuildLedger.all()[installed.id]
        let facts = installed.app.facts
        // The source it came from is asked anew; the others say what they had.
        var sources: [(url: URL, source: AppSource)] = []
        for url in SourcesManager.savedURLs where url != release?.source {
            if let kept = SourcesManager.kept(of: url) { sources.append((url, kept)) }
        }
        if let url = release?.source,
           let own = (try? await SourcesManager.fetch(url, retrying: true).0) ?? SourcesManager.kept(of: url) {
            sources.insert((url, own), at: 0)
        }
        let original = signing?.original ?? sources.lazy.flatMap(\.source.apps).map(\.bundleIdentifier)
            .first { ProfileMatcher.installed(installed.ownID, isBuiltFrom: $0, teamID: nil) }
        guard let original else { return nil }
        for download in SourceDownloads.again(original, facts: facts, release: release, in: sources) {
            try Task.checkCancellation()
            let isItsRelease = download.release == release
            do {
                return try await fetchSourceIPA(download, for: installed.id, named: name, signing: signing) { ipa, installs in
                    SourceDownloads.isOwn(ipa, installs, of: facts, build: build, isItsRelease: isItsRelease)
                }
            } catch is CancellationError {
                throw CancellationError()
            } catch {
                log("⚠️ \(download.source.absoluteString) didn't give \(name)'s IPA again: \(short(error))")
            }
        }
        return nil
    }

    /// Turns pasted text into a download URL: trims whitespace and adds `https://`
    /// when no scheme is given. Returns nil for non-http(s) schemes.
    static func downloadLink(_ text: String) -> URL? {
        var trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        let lowered = trimmed.lowercased()
        let hadScheme = lowered.hasPrefix("http://") || lowered.hasPrefix("https://")
        if !hadScheme {
            guard !trimmed.contains("://") else { return nil }
            trimmed = "https://" + trimmed
        }
        guard let url = URL(string: trimmed), let host = url.host, !host.isEmpty else { return nil }
        // Without an explicit scheme, require a dotted hostname to reject plain
        // text. With one, allow bare hosts like `http://nas/App.ipa`.
        guard hadScheme || (host.contains(".") && !host.hasPrefix(".") && !host.hasSuffix("."))
        else { return nil }
        return url
    }

    /// Filename for a linked IPA: the URL's last path component (without its
    /// extension) plus `.ipa`, or the host name when that component is empty.
    static func importFileName(for url: URL) -> String {
        let base = url.deletingPathExtension().lastPathComponent
            .replacingOccurrences(of: "/", with: "-")
            .replacingOccurrences(of: ":", with: "-")
            .trimmingCharacters(in: .whitespaces)
        let name = base.isEmpty ? (url.host ?? "Custom") : base
        return name + ".ipa"
    }

    /// Deletes a picked or opened file only if it's a copy iOS made for this
    /// app: in its temp directory (the picker's), or in Documents/Inbox (one
    /// another app handed over). Files opened in place are left alone.
    static func discardInboxCopy(_ url: URL) {
        let copies = [FileManager.default.temporaryDirectory,
                      URL.documentsDirectory.appendingPathComponent("Inbox")]
        let path = url.resolvingSymlinksInPath().path
        guard copies.contains(where: { path.hasPrefix($0.resolvingSymlinksInPath().path + "/") }) else { return }
        try? FileManager.default.removeItem(at: url)
    }

    /// Copies a picked IPA into the custom import slot on a background queue.
    private static func copyImport(from url: URL, isPick: Bool = true) async throws -> URL {
        try await withCheckedThrowingContinuation { cont in
            DispatchQueue.global(qos: .userInitiated).async {
                let scoped = url.startAccessingSecurityScopedResource()
                defer { if scoped { url.stopAccessingSecurityScopedResource() } }
                do { cont.resume(returning: try IPALibrary.replaceCustomImport(with: url, isPick: isPick)) }
                catch { cont.resume(throwing: error) }
            }
        }
    }

    /// Re-read the custom import from disk.
    @MainActor
    func refreshCustomIPA() {
        showCustomImport(IPALibrary.customImport()?.url)
    }

    /// Shows the custom import at `url`, or none, on the Install tab: its name,
    /// and the build of SideInstaller's own it is.
    private func showCustomImport(_ url: URL?) {
        customIPAName = url?.lastPathComponent
        customIPABuild = url.flatMap(IPALibrary.knownSource(ofIPAAt:))
    }

    /// Log the way past a failed download: rename a stray IPA, or fetch one
    /// elsewhere when the network is the obstacle.
    @MainActor
    private func logImportHint(for error: Error, source: InstallSource, channel: ReleaseChannel) {
        let wanted = source.fileName(channel)
        let strays = IPALibrary.unrecognized()
        if !strays.isEmpty {
            log("Found \(strays.joined(separator: ", ")) in Documents, but the name doesn't say which build it is. Rename it to \(wanted) and tap Install again.")
            return
        }
        if (error as? SideStoreDownloader.DownloadError)?.isRepoUnavailable == true {
            log("\(source.displayName)'s repository is gone from GitHub. Have its IPA from somewhere else? Save it as \(wanted) in Files › On My iPhone › SideInstaller, then tap Install again.")
            return
        }
        guard (error as? SideStoreDownloader.DownloadError)?.manualSideloadHelps ?? true else { return }
        log("Can't reach \(source.feed?.name ?? "GitHub")? Download \(source.displayName) on another device or through a proxy, then import it under Custom .ipa (it's recognized and set up the same way), or rename it to \(wanted) and copy it into Files › On My iPhone › SideInstaller. Then tap Install again.")
    }

    /// Where to get the build in a browser when SideInstaller can't download
    /// it: the file itself when it has a fixed link, otherwise the releases page.
    /// None for a build from an AltStore source: the card it's for is about
    /// reaching GitHub.
    private static func manualDownloadLink(source: InstallSource, channel: ReleaseChannel,
                                           version: ReleaseVersion?) -> URL? {
        guard source.feed == nil else { return nil }
        let releases = source.repo.flatMap { URL(string: "https://github.com/\($0)/releases") }
        // A GitHub Actions build comes zipped, so the releases page stands in.
        if let version { return version.artifactSHA256 == nil ? version.assetURL : releases }
        return source.downloadURL(channel) ?? releases
    }

    // MARK: Step 6 — sign the IPA

    /// Reads which apps are on this iPhone, on the link just opened: they use
    /// App IDs, and one may be the app this run installs, under another's. And
    /// the Apple Watches paired with it, for an app that goes onto one.
    @MainActor
    private func startReadingApps() {
        guard runIdentity == nil else { return }
        appsOnDevice = Task { @MainActor in
            do {
                return try await self.onDeviceQueue {
                    try self.connection.installedAppPlists().compactMap(DeviceApp.init(plist:))
                }
            } catch {
                self.log("⚠️ Couldn't read this iPhone's apps (\(self.short(error))), so which App IDs are free isn't known.")
                return nil
            }
        }
        guard installSource == .custom, let ipa = IPALibrary.customImport()?.url else { return }
        watches = Task { @MainActor in
            let isWanted = await Task.detached(priority: .userInitiated) { Self.wantsWatchApp(of: ipa) }.value
            return isWanted ? await self.pairedWatches() : []
        }
    }

    /// Whether the app of `ipa` comes with an Apple Watch app, which Customize
    /// has go onto the Watch. Blocking.
    private nonisolated static func wantsWatchApp(of ipa: URL) -> Bool {
        guard let info = IPALibrary.appInfo(at: ipa),
              IPACustomizationStore.forInstall(of: ipa).choices(for: info, ipa: ipa)?.installsOnWatch == true
        else { return false }
        return !IPALibrary.watchApps(in: ipa).isEmpty
    }

    /// The UDIDs of the Apple Watches paired with this iPhone; none when they
    /// can't be read.
    @MainActor
    private func pairedWatches() async -> [String] {
        do {
            let found = try await onDeviceQueue { try self.connection.pairedWatches() }
            log("Apple Watches paired with this iPhone: \(found.count).")
            return found
        } catch {
            log("⚠️ Couldn't read the Apple Watches paired with this iPhone: \(short(error))")
            return []
        }
    }

    /// Settles which app the run signs and what as: the way Customize says, and
    /// in its own place where it runs under another app's App ID already.
    @MainActor
    private func planSigning() async throws {
        guard let path = downloadedIPAPath else { return }
        let ipa = URL(fileURLWithPath: path)
        let store = IPACustomizationStore.forInstall(of: ipa)
        guard let info = await Task.detached(priority: .userInitiated, operation: { IPALibrary.appInfo(at: ipa) }).value
        else { return }
        let choices = store.choices(for: info, ipa: ipa)
        let copy = info.bundleID == LiveContainerCopy.original ? choices?.liveContainerCopy : nil
        let installs = store.effectiveInfo(of: info, ipa: ipa, copy: copy)
        plan = SigningPlan(original: info.bundleID, bundleID: installs.bundleID, copy: copy, name: installs.name)
        if copy != nil {
            setStep(.sign, .active)
            guard runIdentity == nil else { throw Self.copiesNeedAppleID }
            plan.signAs.appGroups = try await liveContainerGroups()
        }
        // An imported certificate's profile says what it signs as.
        guard runIdentity == nil, installedBuild == .custom else { return }
        defer {
            // Said this early, there's time to read it before iOS closes the app.
            let signsAs = plan.signAs.appID ?? "\(plan.bundleID).\(signingTeamID ?? "")"
            replacesItself = signsAs == Bundle.main.bundleIdentifier
        }
        // A copy of LiveContainer has no extensions.
        plan.signAs.extensionIDs = copy == nil && choices?.extensionIDs == true
        plan.wantsWatchApp = await Task.detached(priority: .userInitiated) { Self.wantsWatchApp(of: ipa) }.value
        if plan.wantsWatchApp { plan.signAs.watches = await watches?.value ?? [] }
        await planInPlace()
    }

    /// The app groups through which LiveContainer's copies share its apps.
    @MainActor
    private func liveContainerGroups() async throws -> [String] {
        guard let team = signingTeamID,
              let groups = LiveContainerCopy.sharedGroups(team: team, onDevice: await appsOnDevice?.value,
                                                          builds: InstalledBuildLedger.all()) else {
            throw EngineError.message(ErrorHelp.explained(
                L("Install LiveContainer with this Apple ID first: its copies share its apps.")))
        }
        return groups
    }

    /// An imported certificate's profile is for apps of its own, and a copy has
    /// to be in LiveContainer's app group.
    private static var copiesNeedAppleID: EngineError {
        .message(ErrorHelp.explained(
            L("SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.")))
    }

    /// An imported IPA whose app is on this iPhone under another app's App ID is
    /// signed under that one again, so it updates the copy that's there.
    @MainActor
    private func planInPlace() async {
        guard let team = signingTeamID, let apps = await appsOnDevice?.value else { return }
        let onDevice = Set(apps.filter { $0.team == team }.map(\.bundleID))
        guard let (bundleID, signing) = InstalledBuildLedger.underAnother(plan.original, copy: plan.copy,
                                                                          onDevice: onDevice, team: team)
        else { return }
        log("\(plan.name) is on this iPhone under the App ID \(bundleID): signing it as that one again.")
        planAgain(bundleID, signing)
    }

    /// Signs the run's app as the one installed as `bundleID`.
    @MainActor
    private func planAgain(_ bundleID: String, _ signing: AppSigning) {
        let planned = plan.signAs
        plan.signAs = signing.again(bundleID)
        if planned.extensionIDs { plan.signAs.extensionIDs = true }
        plan.signAs.watches = planned.watches
        if !planned.appGroups.isEmpty { plan.signAs.appGroups = planned.appGroups }
    }

    /// The apps that use App IDs of the Apple ID signed in to: this iPhone's and
    /// those on other devices. Nil when this iPhone's couldn't be read.
    @MainActor
    private func otherApps() async -> [DeviceApp]? {
        guard let team = signingTeamID, let here = await appsOnDevice?.value else { return nil }
        return (here + OtherDeviceApps.deviceApps()).filter { $0.team == team }
    }

    /// Shows what signing the imported IPA costs in App IDs and how many the
    /// Apple ID has left, and waits for the go-ahead. Signing registers one for
    /// the app if the Apple ID doesn't have it yet (its extensions are signed
    /// with the app's profile and need none, unless each gets one), and a free
    /// Apple ID gets 10 a week. With too few left, the app can take one that no
    /// app uses any more. If Apple can't be asked, signing goes ahead: it asks
    /// the same thing first and stops on a shortfall itself. `onlyIfShort` asks
    /// nothing while there are enough.
    @MainActor
    private func confirmAppIDCost(onlyIfShort: Bool = false) async throws {
        // An imported certificate's profile has its App ID already.
        guard runIdentity == nil, hasAppleSession, let ipa = downloadedIPAPath else { return }
        guard !plan.bundleID.isEmpty else {
            log("⚠️ Couldn't read the IPA's bundle ID, so its App ID cost isn't known; signing goes ahead.")
            return
        }
        setStep(.sign, .active)
        let plan = plan
        let ownIDs = await Task.detached { () -> [String] in
            let url = URL(fileURLWithPath: ipa)
            // Its Watch app and that one's extensions can't use the app's.
            return (plan.signAs.extensionIDs ? Self.keptExtensionIDs(in: url, store: .forInstall(of: url)) : [])
                + (plan.signAs.watches.isEmpty ? [] : WatchApp.identifiers(
                    of: IPALibrary.watchApps(in: url), original: plan.original, bundleID: plan.bundleID))
        }.value
        self.plan.signAs = try await settleAppIDs(of: plan, withOwn: ownIDs, onlyIfShort: onlyIfShort,
                                                  apps: { await self.otherApps() },
                                                  step: { self.setStep(.sign, $0) })
    }

    /// The bundle IDs of the extensions in the IPA at `url` that Customize,
    /// whose choices `store` keeps, leaves in the app.
    private nonisolated static func keptExtensionIDs(in url: URL, store: IPACustomizationStore) -> [String] {
        let removed = IPALibrary.appInfo(at: url).flatMap { store.choices(for: $0, ipa: url)?.removedFiles }
        return IPALibrary.extensionIDs(in: url, without: removed ?? [])
    }

    /// `confirmAppIDCost`'s question, for an app on this iPhone or an Apple TV.
    /// `ownIDs` are the identifiers in its IPA that get an App ID besides the
    /// app's, and `apps` returns those that use the team's App IDs, or nil when
    /// that isn't known. `step` hears when it waits. Returns what to sign it as.
    @MainActor
    private func settleAppIDs(of plan: SigningPlan, withOwn ownIDs: [String], onlyIfShort: Bool,
                              apps: @MainActor () async -> [DeviceApp]?,
                              step: @MainActor (StepState) -> Void) async throws -> SignAs {
        var signAs = plan.signAs
        while true {
            // As the Customize sheet left it: a new bundle ID is a new App ID.
            let ids = [plan.bundleID] + ownIDs.map { id in
                id.hasPrefix(plan.original + ".") ? plan.bundleID + id.dropFirst(plan.original.count) : id
            }
            var cost: AppIDCost
            do {
                let appID = signAs.appID
                cost = try await withAppleSession {
                    try self.performAppIDQuota(session: $0, bundleIDs: ids, appID: appID)
                }
            } catch {
                log("⚠️ Couldn't check this Apple ID's App IDs (\(short(error))); signing goes ahead.")
                return signAs
            }
            cost.appID = signAs.appID ?? AppSigning.usualID(plan.bundleID, team: cost.teamID)
            cost.extensions = ownIDs.count
            if !AppIDUse.renewsItself(plan.original), let apps = await apps() {
                cost.free = AppIDUse.free(cost.listed, apps: apps, team: cost.teamID)
            }
            try Task.checkCancellation()
            if onlyIfShort, cost.isAffordable { return signAs }
            let left = cost.available.map(String.init) ?? "unknown"
            log("App IDs: this app needs \(cost.cost) new (\(cost.newIDs.joined(separator: ", "))); \(left) left. Waiting for the go-ahead.")
            appIDCost = cost
            step(.waiting)
            let answer = await withTaskCancellationHandler {
                await withCheckedContinuation { appIDCostReply = $0 }
            } onCancel: {
                Task { @MainActor in self.answerAppIDCost(.stop) }
            }
            appIDCost = nil
            switch answer {
            case .stop:
                throw CancellationError()
            case .goAhead:
                log("App IDs: going ahead.")
                step(.active)
                return signAs
            case .take(let identifier):
                log("App IDs: \(plan.name) takes \(identifier), which no app uses.")
                signAs.appID = identifier
                step(.active)
                // Its extensions may still need some of their own.
                if ownIDs.isEmpty { return signAs }
            }
        }
    }

    /// Answers the App ID cost popup: signs and installs, under another app's
    /// App ID if one was picked, or stops the run. Does nothing once answered.
    @MainActor
    func answerAppIDCost(_ answer: AppIDAnswer) {
        guard let reply = appIDCostReply else { return }
        appIDCostReply = nil
        reply.resume(returning: answer)
        // The run ends cancelled, the same as closing the popup.
        if answer == .stop { cancelOneClick() }
    }

    /// Asks `question` and waits for one of its buttons, whose place it returns.
    /// Cancelling stops the run, which is at `step`, or what else asks.
    @MainActor
    private func ask(_ question: RunQuestion, at step: Step? = nil) async throws -> Int {
        runQuestion = question
        if let step { setStep(step, .waiting) }
        let answer = await withTaskCancellationHandler {
            await withCheckedContinuation { runQuestionReply = $0 }
        } onCancel: {
            Task { @MainActor in self.answerRunQuestion(nil) }
        }
        runQuestion = nil
        guard let answer else { throw CancellationError() }
        if let step { setStep(step, .active) }
        return answer
    }

    /// Answers the question a run waits on: with one of its buttons, or nil to
    /// stop the run. Does nothing once answered.
    @MainActor
    func answerRunQuestion(_ answer: Int?) {
        guard let reply = runQuestionReply else { return }
        runQuestionReply = nil
        reply.resume(returning: answer)
        if answer == nil { cancelOneClick() }
    }

    /// Signs the app again with an App ID for each extension, if the user wants
    /// that, after iOS refused them on the app's own profile.
    @MainActor
    private func signWithExtensionIDs(after why: String, switchesVPN: Bool) async throws {
        try await askForExtensionIDs(of: plan.name, sharing: signedApp?.sharing ?? 0, after: why, at: .install)
        Self.rememberExtensionIDs(of: plan.original, in: .installs)
        plan.signAs.extensionIDs = true
        setStep(.install, .pending)
        discardSignedApp()
        if switchesVPN { try await waitForOwnVPN() }
        try await MobileDataMode.shared.requireInternet(.signing)
        try await signInStep()
        try await confirmAppIDCost(onlyIfShort: true)
        try await signApp()
        if switchesVPN { try await ensureNetwork(holding: .install, direct: !directConnectionFailed) }
    }

    /// Asks whether the `count` extensions of the app called `name`, which was
    /// refused with them on its own profile, are to get an App ID each.
    @MainActor
    private func askForExtensionIDs(of name: String, sharing count: Int, after why: String,
                                    at step: Step? = nil) async throws {
        log("installd refused \(name) with \(count) extension(s) on the app's profile: \(why)")
        let intro = count == 1
            ? L("%@ has an extension signed with the app's own profile, and it was refused that way.", name)
            : L("%@ has %d extensions signed with the app's own profile, and it was refused that way.", name, count)
        _ = try await ask(RunQuestion(
            title: L("Its extensions were refused"), systemImage: "puzzlepiece.extension",
            message: intro + " " + (count == 1
                ? L("With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.")
                : L("With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.", count)),
            options: [L("Give each an App ID")]), at: step)
        log("Signing \(name) again, with an App ID for each extension.")
    }

    /// Keeps "an App ID for each extension" under Customize, whose choices
    /// `store` has, for the next install of the app `original`.
    private static func rememberExtensionIDs(of original: String, in store: IPACustomizationStore) {
        var choices = store.load(bundleID: original) ?? IPACustomization()
        choices.extensionIDs = true
        store.saveSigning(choices, bundleID: original)
    }

    /// With "Pause to switch VPNs" on: waits for the user to turn on the VPN
    /// they reach Apple with, once the device work on the fresh link has ended,
    /// as Loopback goes when that VPN comes on. The sign-in, the download and
    /// the signing follow.
    @MainActor
    private func waitForOwnVPN() async throws {
        _ = await devicePreparation?.value
        try Task.checkCancellation()
        log("Pause to switch VPNs: done with this iPhone for now. Waiting for Continue, once your own VPN is on.")
        vpnSwitchPrompt = true
        setStep(.signIn, .waiting)
        let proceed = await withTaskCancellationHandler {
            await withCheckedContinuation { vpnSwitchReply = $0 }
        } onCancel: {
            Task { @MainActor in self.answerVPNSwitch(false) }
        }
        vpnSwitchPrompt = false
        guard proceed else { throw CancellationError() }
        log("Pause to switch VPNs: going on with the sign-in, download and signing.")
        setStep(.signIn, .active)
    }

    /// Answers the switch-VPN popup: true goes on with the run, false stops
    /// it. Does nothing once answered.
    @MainActor
    func answerVPNSwitch(_ proceed: Bool) {
        guard let reply = vpnSwitchReply else { return }
        vpnSwitchReply = nil
        reply.resume(returning: proceed)
        // The run ends cancelled, the same as closing the popup.
        if !proceed { cancelOneClick() }
    }

    /// `si_appid_quota`: the App IDs that signing the app and extensions with
    /// the IPA's own `bundleIDs` takes, the app's under `appID` when that's one
    /// it's to use, and every App ID the team has.
    private func performAppIDQuota(session: OpaquePointer, bundleIDs: [String], appID: String?) throws -> AppIDCost {
        struct Quota: Decodable {
            struct AppID: Decodable {
                let identifier: String
                let name: String
                let expires: Double?
            }
            let new_ids: [String]
            let available: Int?
            let max: Int?
            let next_expiry: Double?
            let team_id: String
            let app_ids: [AppID]
        }
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_appid_quota(session, bundleIDs.joined(separator: ","), appID, &json, &error)
        guard rc == 0 else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(msg)
        }
        let text = json.map { String(cString: $0) } ?? ""
        json.map { si_string_free($0) }
        let quota = try JSONDecoder().decode(Quota.self, from: Data(text.utf8))
        return AppIDCost(newIDs: quota.new_ids, available: quota.available, limit: quota.max,
                         nextExpiry: quota.next_expiry.map(Date.init(timeIntervalSince1970:)),
                         listed: quota.app_ids.map {
                             TeamAppID(identifier: $0.identifier, name: $0.name,
                                       expires: $0.expires.map(Date.init(timeIntervalSince1970:)))
                         }, teamID: quota.team_id)
    }

    @MainActor
    private func signApp() async throws {
        if let identity = runIdentity { return try await signApp(with: identity) }
        guard let ipa = downloadedIPAPath else { throw EngineError.message(L("No SideStore IPA downloaded.")) }
        // The signer registers this UDID with the team first, or Apple refuses
        // the provisioning profile with error 8220.
        let udid = deviceUDID ?? ""
        let name = deviceName ?? ""
        if udid.isEmpty {
            log("⚠️ No device UDID captured — run the Connect step first, or signing may fail with error 8220.")
        }
        // Bundled into AltStore for its Remote AltServer setup, which only
        // AltStore 2.3 reads there; 2.3.1 and later, like the other apps, get
        // the pairing file after the install instead.
        let pairingPath = pairingFilePath ?? PairingController.pairingFilePath()
        let source = downloadedSource ?? installSource
        setStep(.sign, .active)
        do {
            let signAs = plan.signAs, copy = plan.copy, team = signingTeamID ?? ""
            let signed = try await withAppleSession {
                try self.performSign(session: $0, ipa: ipa, udid: udid, deviceName: name,
                                     pairingFilePath: pairingPath,
                                     forMadeira: source == .madeira || Self.isMadeira(ipaPath: ipa), as: signAs,
                                     copy: copy, team: team)
            }
            signedApp = signed
            signedAppPath = signed.path
            // Read the app's name from the signed bundle (imported IPAs have none before this).
            signedDisplayName = signedAppName()
            setStep(.sign, .done)
        } catch {
            // User-fixable failures get an explanatory card. A certificate that
            // already exists offers revoke-and-retry, never revoked automatically.
            if case EngineError.certExists = error {
                setGuide(Guides.certExists(sideStoreCertificate: canUseSideStoreCertificate))
                sideStoreSentNoCertificate = false
                certConflict = true
            }
            if case let EngineError.deviceRegistration(udid, raw) = error {
                setGuide(Guides.deviceRegistration(udid: udid, raw: raw))
            }
            if case EngineError.appIDLimit = error {
                setGuide(Guides.appIDLimit)
            }
            if case EngineError.underage = error {
                setGuide(Guides.underage)
            }
            if case EngineError.emailUnverified = error {
                setGuide(Guides.emailUnverified)
            }
            throw error
        }
    }

    /// Signs the run's app with an imported certificate and its profile.
    /// Nothing is asked of Apple, so there's no App ID, device or certificate
    /// to register.
    @MainActor
    private func signApp(with identity: SigningFiles) async throws {
        guard let ipa = downloadedIPAPath else { throw EngineError.message(L("No SideStore IPA downloaded.")) }
        let udid = deviceUDID ?? ""
        setStep(.sign, .active)
        let customizes = !resignedItself
        let path = try await onSignQueue {
            try self.performSign(with: identity, ipa: ipa, udid: udid, customizes: customizes)
        }
        signedAppPath = path
        signedDisplayName = signedAppName()
        setStep(.sign, .done)
    }

    /// `performSign` with an imported certificate (`si_sign_ipa_with_identity`):
    /// the profile has to list `udid`, unless it's an enterprise one.
    private func performSign(with identity: SigningFiles, ipa: String, udid: String,
                             customizes: Bool = true) throws -> String {
        // As the Customize sheet left it: changed, and with its entitlements.
        // SideInstaller's own copy, re-signing itself, is signed as it is.
        let customized = customizes
            ? try IPACustomizer.prepare(ipa: ipa, store: .forInstall(of: URL(fileURLWithPath: ipa))) { log($0) }
            : nil
        var ipa = customized?.app ?? ipa
        // What was unpacked to be changed goes again unless it gets signed.
        var isSigned = false
        defer { if !isSigned { Self.discardUnpackedApp(at: ipa) } }
        if customizes, let renamed = try signsOverThisCopy(ipa, identity: identity) { ipa = renamed }
        log("Signing \(ipa) with your certificate …")
        var signed: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_sign_ipa_with_identity(ipa, identity.p12Path, identity.password, identity.profilePath,
                                           udid, customized?.entitlements, &signed, &error)
        if rc == 0 {
            isSigned = true
            let path = signed.map { String(cString: $0) } ?? ""
            signed.map { si_string_free($0) }
            log("Signed bundle at \(path)")
            return path
        }
        let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        log("Sign FAILED: \(msg)")
        switch rc {
        case 3:
            throw EngineError.message(ErrorHelp.explained(L("The saved password no longer opens your certificate. Import it again under Settings › Signing.")))
        case 5:
            throw EngineError.message(ErrorHelp.explained(L("Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.",
                                                            identity.info.profile.name, udid)))
        default:
            throw EngineError.message(L("Signing failed: %@", msg))
        }
    }

    /// For a build of SideInstaller signed over this copy (`SelfResign
    /// .placement`), the `.app` to sign, moved to this copy's bundle ID so
    /// iOS takes it as an update rather than a second SideInstaller. Nil for
    /// any other app, which is signed as it is.
    private func signsOverThisCopy(_ path: String, identity: SigningFiles) throws -> String? {
        let url = URL(fileURLWithPath: path)
        let isApp = url.pathExtension == "app"
        guard let id = isApp ? SelfResign.bundleID(ofAppAt: url) : IPALibrary.appInfo(at: url)?.bundleID,
              SelfResign.isSideInstaller(bundleID: id),
              case .overThisCopy(let current)? = SelfResign.placement(for: identity.info) else { return nil }
        guard id != current else { return nil }
        log("This is SideInstaller, signed by the same team as this copy: signing it as \(current) (it was \(id)) so it updates this copy.")
        if isApp {
            try SelfResign.renameBundle(at: url, from: id, to: current)
            return path
        }
        return try SelfResign.unpack(url, renamingTo: current).path
    }

    /// The files to sign with `imported`, once it's known to be good still.
    private func usableIdentity(_ imported: ImportedCertificate) throws -> SigningFiles {
        guard !imported.info.isExpired else {
            throw EngineError.message(ErrorHelp.explained(L("“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.",
                                                            imported.info.displayName)))
        }
        return try SigningIdentityStore.shared.files(for: imported)
    }

    /// Logs a certificate just imported, as it will sign.
    func logImportedCertificate(_ info: SigningIdentityInfo, from source: String) {
        let until = info.expires.formatted(.iso8601.year().month().day())
        let devices = info.profile.allDevices ? "any device" : "\(info.profile.devices.count) device(s)"
        log("Imported \(source): \(info.certificate.name), team \(info.profile.teamID), profile “\(info.profile.name)” (\(info.profile.kind.rawValue), App ID \(info.profile.appID), \(devices)), good until \(until). Install and refreshes sign with it now, in place of the Apple ID.")
    }

    /// Every app gets Increased Memory Limit on its App ID before the profile is
    /// requested, as iLoader 2.4.1 does, unless it's an app store that refreshes
    /// itself, such as SideStore and LiveContainer + SideStore: SideStore registers
    /// their App IDs again each week without it, so their next profiles would grant
    /// less than they're signed with (isideload's `MemoryLimit`). A refusal from
    /// Apple only leaves it out.
    ///
    /// `forMadeira` signs the way Madeira needs: with that capability required,
    /// and without an app group. Madeira renews its own profile and registers
    /// its App ID again when it runs out; it can restore the first on a new App
    /// ID, not the second.
    ///
    /// `signAs` says what it's signed as where that isn't the usual: under
    /// another app's App ID, or with one for each extension. `copy` makes
    /// LiveContainer into that copy of it first, for `team`. `store` has its
    /// Customize choices, where those aren't the Install tab's.
    private func performSign(session: OpaquePointer, ipa: String, udid: String, deviceName: String,
                             pairingFilePath: String, forMadeira: Bool, as signAs: SignAs = SignAs(),
                             copy: LiveContainerCopy? = nil, team: String = "",
                             store: IPACustomizationStore? = nil) throws -> SignedApp {
        // As the Customize sheet left it: changed, and with its entitlements.
        let customized = try IPACustomizer.prepare(ipa: ipa, store: store ?? .forInstall(of: URL(fileURLWithPath: ipa)),
                                                   copy: copy, team: team, keepsWatch: !signAs.watches.isEmpty) {
            log($0)
        }
        let ipa = customized?.app ?? ipa
        log("Signing \(ipa) …")
        if forMadeira {
            log("Signing for Madeira: Increased Memory Limit on its App ID (it shows as Memory+), and no app group.")
        }
        var signed: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        // Memory limit: 1 = required, 2 = where it's safe (see sideinstaller.h).
        let rc = si_sign_ipa(session, ipa, udid, deviceName, pairingFilePath,
                             forMadeira ? 1 : 2, forMadeira ? 0 : 1, customized?.entitlements, signAs.json,
                             &signed, &error)
        if rc == 0 {
            let json = signed.map { String(cString: $0) } ?? ""
            signed.map { si_string_free($0) }
            let app = try JSONDecoder().decode(SignedApp.self, from: Data(json.utf8))
            log("Signed bundle at \(app.path), as \(app.bundleID)"
                + (app.ownIDs.isEmpty ? "" : ", with App IDs of their own for \(app.ownIDs.keys.sorted().joined(separator: ", "))"))
            return app
        } else {
            // What was unpacked to be changed isn't getting signed.
            Self.discardUnpackedApp(at: ipa)
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            log("Sign FAILED: \(msg)")
            // First: a request that never reached Apple names the step it
            // was on, which the checks below would read as that step failing.
            if Self.isSigningUnreachableError(msg) { throw EngineError.message(Self.signingUnreachableMessage) }
            if Self.isCertExistsError(msg) { throw EngineError.certExists }
            if Self.isAppIDLimitError(msg) { throw EngineError.appIDLimit }
            if Self.isUnderageError(msg) { throw EngineError.underage }
            if Self.isEmailUnverifiedError(msg) { throw EngineError.emailUnverified }
            // Carry the UDID so the guide can show it for manual entry.
            if Self.isDeviceRegistrationError(msg) {
                throw EngineError.deviceRegistration(udid: udid, raw: msg)
            }
            throw EngineError.message(L("Signing failed: %@", msg))
        }
    }

    /// True when the IPA at `ipaPath` is Madeira, whichever way it got here: the
    /// download, an import, or a copy kept for refreshing.
    private static func isMadeira(ipaPath: String) -> Bool {
        IPALibrary.appInfo(at: URL(fileURLWithPath: ipaPath)).map {
            MadeiraPairingHandoff.isMadeira(bundleID: $0.bundleID)
        } ?? false
    }

    /// Detect a signing request that never reached Apple's developer server:
    /// no connection, or no answer in time. Trying again is the fix.
    static func isSigningUnreachableError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        guard m.contains("error sending request") else { return false }
        return m.contains("(connect)") || m.contains("timed out") || m.contains("dns error")
            || m.contains("connection reset") || m.contains("network is unreachable")
    }

    /// What a signing run says when `isSigningUnreachableError`.
    static var signingUnreachableMessage: String {
        ErrorHelp.explained(L("SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable."))
    }

    /// Detect Apple error 7460 in a raw signing error, by code or wording.
    static func isCertExistsError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("7460")
            || m.contains("maximum number of certificates")
            || (m.contains("certificate") && (m.contains("maximum") || m.contains("limit")))
    }

    /// Detect a failed device registration, or the 8220 it leads to.
    static func isDeviceRegistrationError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("device registration failed")
            || m.contains("8220")
            || m.contains("no devices")
            || m.contains("has no devices")
    }

    /// Tell a device-limit rejection from other registration failures.
    static func isDeviceLimitError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("maximum number of devices")
            || (m.contains("device") && (m.contains("maximum") || m.contains("too many")
                || (m.contains("limit") && !m.contains("no devices"))))
    }

    /// Detect Apple developer error 1102, sent when the Apple Account's owner is
    /// under the age Apple requires for developer services.
    static func isUnderageError(_ raw: String) -> Bool {
        raw.lowercased().contains("developer error 1102")
    }

    /// Detect Apple developer error 2160, sent until the Apple Account's email
    /// address is verified.
    static func isEmailUnverifiedError(_ raw: String) -> Bool {
        raw.lowercased().contains("developer error 2160")
    }

    /// Detect running out of App IDs: Apple's error 9120 from `addAppId`, or the
    /// signer's check before it registers any.
    static func isAppIDLimitError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("developer error 9120")
            || m.contains("not enough available app ids")
    }

    /// Whether installd's refusal of an app can come from extensions signed with
    /// the app's own profile, so that an App ID for each may help.
    static func mayBeSharedProfiles(_ raw: String) -> Bool {
        // A certificate that's no longer good, or a banned profile, is refused
        // whatever it signed.
        guard !isRefusedCertificate(raw), !isBannedProfile(raw) else { return false }
        let m = raw.lowercased()
        return ["verif", "entitlement", "identifier", "profile", "signature", "plugin", "extension", "appex"]
            .contains(where: m.contains)
    }

    /// Detect installd refusing an app because a free Apple ID's three are
    /// already installed. Xcode words the same refusal differently.
    static func isAppLimitError(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("maximum number of installed apps")
            || m.contains("maximum number of apps for free development profiles")
    }

    /// Detect installd refusing an app because the certificate that signed it
    /// was revoked or has run out, as far as the iPhone knows.
    static func isRefusedCertificate(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("0xe8008018")
            || m.contains("identity used to sign the executable is no longer valid")
    }

    /// Detect installd refusing an app because the provisioning profile it was
    /// signed with is banned. Another certificate or more App IDs don't help.
    static func isBannedProfile(_ raw: String) -> Bool {
        let m = raw.lowercased()
        return m.contains("0xe8008024")
            || m.contains("provisioning profile is banned")
    }

    /// What to say when installd refused a banned profile: `identity`'s, an
    /// imported certificate, or else one Apple made for an Apple ID. It names
    /// no device, as the Apple TV's and someone else's iPhone refuse them too.
    static func bannedProfile(of identity: SigningFiles? = nil) -> EngineError {
        guard let identity else {
            return .message(ErrorHelp.explained(
                L("This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.")))
        }
        return .message(ErrorHelp.explained(
            L("Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.",
              identity.info.profile.name)))
    }

    /// What to say when installd refused `identity`, an imported certificate.
    private static func refusedCertificate(_ identity: SigningFiles) -> EngineError {
        .message(ErrorHelp.explained(
            L("iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.",
              identity.info.certificate.name)))
    }

    // MARK: Step 7 — install over AFC + installation_proxy

    @MainActor
    private func install(prestaged: DeviceConnection.PrestagedBundle? = nil) async throws {
        guard let bundle = signedAppPath else { throw EngineError.message(L("No signed bundle to install.")) }
        setStep(.install, .active)
        installProgress = 0
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        // So My apps can tell it from apps other tools installed. SideInstaller
        // installing itself is noted first: iOS ends this process as it
        // replaces the app, before anything after the install runs (#194).
        let installed = signedAppBundleID()
        replacesItself = installed != nil && installed == Bundle.main.bundleIdentifier
        let replacesItself = self.replacesItself
        let ipa = downloadedIPAPath.map { URL(fileURLWithPath: $0) }
        let signing = plan.original.isEmpty ? nil : AppSigning(
            original: plan.original, bundleID: plan.bundleID, ownIDs: signedApp?.ownIDs ?? [:],
            appGroups: signedApp?.appGroups ?? [], copy: plan.copy)
        let build = await Self.installedBuild(signedAt: bundle, from: ipa, signing: signing)
        if replacesItself, let installed {
            InstalledAppsLedger.record(installed, flush: true)
            SourceReleaseLedger.recordInstall(installed, from: ipa, flush: true)
            InstalledBuildLedger.record(installed, build, flush: true)
        }
        do {
            // iOS drops the idle tunnel during sign-in and signing, and
            // `isConnected` doesn't detect it, so reconnect first. Mobile Data
            // Mode reuses the tunnel it kept while that still answers.
            log("Refreshing device link before install (tunnel was idle during sign-in/download/sign) …")
            try await openDeviceLink(holding: .install) { ip in
                try self.connection.connect(deviceIP: ip, pairingFilePath: path)
            }
            try await onDeviceQueue {
                guard self.connection.isConnected else { throw EngineError.message(L("Device link dropped — reconnect.")) }
                self.log("Installing signed bundle via AFC + installation_proxy …")
                try self.connection.installSignedApp(bundlePath: bundle, prestaged: prestaged,
                                                     uploaded: replacesItself ? Self.aboutToBeReplaced : nil)
                self.log("Install request completed.")
            }
        } catch {
            if replacesItself { replacementFailed() }
            throw installError(error)
        }
        installProgress = 1
        if !replacesItself, let installed {
            InstalledAppsLedger.record(installed)
            SourceReleaseLedger.recordInstall(installed, from: ipa)
            InstalledBuildLedger.record(installed, build)
        }
        if plan.copy != nil, let ipa {
            IPACustomizationStore.forInstall(of: ipa).forgetOneTimeChoices(bundleID: plan.original)
        }
        if plan.wantsWatchApp, let signedApp, let installed { await installOnWatch(signedApp, as: installed) }
        setStep(.install, .done)
    }

    /// What to stop on after `install` failed with `error`, with the card or the
    /// popup that goes with it.
    @MainActor
    private func installError(_ error: Error) -> Error {
        let raw = String(describing: error)
        if Self.isAppLimitError(raw) {
            log("installd refused the app: \(error)")
            setGuide(Guides.appLimit)
            return EngineError.appLimit
        }
        if Self.isRefusedCertificate(raw) {
            log("installd refused the certificate: \(error)")
            if let identity = runIdentity { return Self.refusedCertificate(identity) }
            certRefused = true
            certConflict = true
            return EngineError.certRefused
        }
        if Self.isBannedProfile(raw) {
            log("installd refused the provisioning profile: \(error)")
            return Self.bannedProfile(of: runIdentity)
        }
        if installedBuild == .custom, (signedApp?.sharing ?? 0) > 0, Self.mayBeSharedProfiles(raw) {
            return EngineError.extensionsRefused(short(error))
        }
        return error
    }

    /// Called on the device queue once a new copy of SideInstaller is uploaded,
    /// right before installd is asked to put it in this one's place.
    private static func aboutToBeReplaced() {
        SelfReplacement.begin()
        // Waited for, but not for long: a busy main thread is no reason to stop.
        let done = DispatchSemaphore(value: 0)
        DispatchQueue.main.async {
            InstallActivity.shared.thisAppIsBeingReplaced()
            done.signal()
        }
        _ = done.wait(timeout: .now() + 2)
    }

    /// The new copy of SideInstaller didn't get to take this one's place.
    @MainActor
    private func replacementFailed() {
        replacesItself = false
        SelfReplacement.end()
    }

    /// Sends the Apple Watch app of what the run just installed to the Watch.
    /// The app is on this iPhone whatever comes of it.
    @MainActor
    private func installOnWatch(_ app: SignedApp, as bundleID: String) async {
        guard app.hasWatchApp else {
            log("\(plan.name)'s Apple Watch app was left out: no paired Apple Watch was found.")
            watchNote = L("Its Apple Watch app was left out: no paired Apple Watch was found.")
            InstalledBuildLedger.recordWatchApp(of: bundleID, until: WatchApp.notThereYet)
            return
        }
        InstalledBuildLedger.recordWatchApp(of: bundleID, until: WatchApp.notThereYet)
        let sent = await sendWatchApp(of: app, named: plan.name) { step in
            self.setStep(.install, step == .trust ? .waiting : .active)
        }
        InstalledBuildLedger.recordWatchApp(of: bundleID, until: sent.until)
        watchNote = sent.note
    }

    /// Sends the Apple Watch app of `app`, which is on this iPhone, to the
    /// paired Watch, over the device link. Returns what to note of it
    /// (`AppSigning.watchUntil`), and what to tell when it didn't get there.
    /// `isAlone` says that the app itself wasn't installed with it. `told` hears
    /// what it has come to.
    @MainActor
    private func sendWatchApp(of app: SignedApp, named name: String, isAlone: Bool = false,
                              told: @escaping @MainActor (WatchApp.Step) -> Void) async -> (until: Date?, note: String?) {
        guard isAlone || WatchApp.goesFromHere(expires: app.expires) else {
            log("\(name)'s Apple Watch app gets to the Watch by itself, from this iPhone.")
            return (app.expires, nil)
        }
        let stop = StopFlag()
        watchStop = stop
        watchStep = .installing
        told(.installing)
        defer { (watchStop, watchStep) = (nil, nil) }
        log("Sending \(name)'s Apple Watch app to the Watch …")
        do {
            try await withTaskCancellationHandler {
                try await onDeviceQueue {
                    try self.connection.installWatchApp(bundlePath: app.path, pairings: PrivateStore.watchPairings) { step in
                        DispatchQueue.main.async {
                            guard self.watchStop === stop, self.watchStep != step else { return }
                            self.watchStep = step
                            told(step)
                        }
                        return !stop.isStopped
                    }
                }
            } onCancel: { stop.set() }
            log("\(name)'s Apple Watch app is on the Watch.")
            return (app.expires, nil)
        } catch WatchApp.Failure.skipped {
            log("\(name)'s Apple Watch app was skipped.")
            return (nil, nil)
        } catch WatchApp.Failure.tooOld {
            log("⚠️ \(name)'s Apple Watch app doesn't run on this Watch.")
            return (nil, L("Its Apple Watch app doesn't run on this Watch."))
        } catch {
            let why = if case WatchApp.Failure.failed(let why) = error { why } else { short(error) }
            log("⚠️ \(name)'s Apple Watch app wasn't installed: \(why)")
            return (WatchApp.notThereYet,
                    L("Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again."))
        }
    }

    /// Goes on without the Apple Watch app that waits for Trust.
    @MainActor
    func skipWatchApp() { watchStop?.set() }

    /// Which build the signed app at `bundle` is, for `InstalledBuildLedger`.
    /// `ipa` is what it was signed from, and `signing` how. Read off the main
    /// thread.
    static func installedBuild(signedAt bundle: String, from ipa: URL?, signing: AppSigning?) async -> InstalledBuild {
        await Task.detached(priority: .userInitiated) {
            InstalledBuild(ipa: ipa.flatMap { IPALibrary.contentID(of: $0) },
                           line: ipa.flatMap { IPALibrary.line(of: $0) },
                           facts: BuildFacts(plist: bundlePlist(at: bundle) ?? [:]), signing: signing)
        }.value
    }

    /// Starts copying the files signing won't change from the downloaded IPA
    /// into /PublicStaging, on the device queue while signing runs on its own.
    /// A failure only means the install uploads everything, as it used to.
    @MainActor
    private func startPrestage() {
        guard let ipa = downloadedIPAPath else { return }
        let ip = deviceHost
        let rpPath = pairingFilePath ?? PairingController.pairingFilePath()
        let copy = plan.copy, hasWatchApp = !plan.signAs.watches.isEmpty
        prestage = Task { @MainActor in
            guard !Task.isCancelled else { return nil }
            do {
                return try await self.onDeviceQueue { () -> DeviceConnection.PrestagedBundle? in
                    let started = Date()
                    // The link may have sat idle since it opened, and iOS drops idle tunnels.
                    try self.connection.connect(deviceIP: ip, pairingFilePath: rpPath)
                    // What the Customize sheet leaves out needn't go over.
                    let ipaURL = URL(fileURLWithPath: ipa)
                    let leftOut = (IPACustomizationStore.forInstall(of: ipaURL).applicable(to: ipaURL)?
                        .customization.removedFiles ?? []) + (copy == nil ? [] : LiveContainerCopy.leavesOut)
                        + (hasWatchApp ? [] : ["Watch"])
                    let staged = try self.connection.prestageUnsignedBundle(ipaPath: ipa, leavingOut: leftOut)
                    self.log(String(format: "Staged %d files signing won't change, straight from the IPA, in %.2f s.",
                                    staged.files.count, Date().timeIntervalSince(started)))
                    return staged
                }
            } catch {
                self.log("⚠️ Couldn't stage the app ahead of signing (\(self.short(error))); the install uploads all of it.")
                return nil
            }
        }
    }

    // MARK: Step 8 — write the pairing file into SideStore

    /// What a run did on the device link before the install.
    private struct PreparedPairing {
        /// The pairing file to hand over, with the lockdown record when that worked.
        let placement: String
        /// The app the file was already written into, if any.
        let writtenInto: String?
    }

    /// Starts the device work that doesn't need the signed app, on the link just
    /// opened: adding the lockdown record to the pairing file (a Trust prompt the
    /// user can answer while signing runs), then, when the app being installed is
    /// already on the iPhone, writing the pairing file into it now. Installing
    /// over an app keeps its Documents, so that write needn't wait for the install.
    @MainActor
    private func startDevicePreparation() {
        let rpPath = pairingFilePath ?? PairingController.pairingFilePath()
        let udid = deviceUDID
        let ip = deviceHost
        let source = installSource
        let signingIn = backgroundSignIn
        let importedCertificate = runIdentity != nil
        devicePreparation = Task { @MainActor in
            // Never throws; the fallback is only there for the queue's signature.
            let placement = (try? await self.onDeviceQueue {
                self.placementPairingFile(rpPairingPath: rpPath, udid: udid)
            }) ?? rpPath

            // Only SideStore reads the file as it's written here; Madeira takes
            // the RPPairing record on its own, after the install. Signing names
            // the app "<base>.<team ID>", so the team has to be known.
            guard source.sideStoreHome != nil, let base = source.pairingBundleIDBase,
                  !importedCertificate else {
                return PreparedPairing(placement: placement, writtenInto: nil)
            }
            if let signingIn { _ = await signingIn.result }
            guard !Task.isCancelled, let team = self.signingTeamID else {
                return PreparedPairing(placement: placement, writtenInto: nil)
            }
            let bundleID = "\(base).\(team)"
            // Any failure leaves the write to after the install, as before.
            let written: String? = (try? await self.onDeviceQueue {
                try self.writePairingAheadOfInstall(bundleID: bundleID, source: source,
                                                    placement: placement, ip: ip, rpPath: rpPath)
            }) ?? nil
            return PreparedPairing(placement: placement, writtenInto: written)
        }
    }

    /// Writes the pairing file into `bundleID` if that app is installed already,
    /// returning the bundle ID written into, or nil when it isn't installed yet.
    /// Runs on `deviceQueue`.
    private func writePairingAheadOfInstall(bundleID: String, source: InstallSource,
                                            placement: String, ip: String, rpPath: String) throws -> String? {
        // The link sat idle while the sign-in finished, and iOS drops idle tunnels.
        try connection.connect(deviceIP: ip, pairingFilePath: rpPath)
        guard try connection.isInstalled(bundleID: bundleID) else { return nil }
        let remoteRel = source.pairingRemoteRelativePath
        log("\(bundleID) is already installed — writing the pairing file into it ahead of the install …")
        let written = try connection.writePairingFile(intoBundleID: bundleID,
                                                       remoteRelativePath: remoteRel,
                                                       pairingFilePath: placement)
        log("Pairing file written into \(bundleID) and read-back VERIFIED (\(written) bytes); installing over the app keeps it.")
        return bundleID
    }

    @MainActor
    private func writePairing(accountConfig handOff: Task<String?, Never>? = nil,
                              prepared: PreparedPairing? = nil) async throws {
        setStep(.writePairing, .active)
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        // The installed build decides the host app and where the file lands.
        let source = installedBuild
        // Built on the sign queue, where all isideload calls run, before the
        // device-queue write below; a run starts it during the install.
        let accountConfig: String?
        if let handOff {
            accountConfig = await handOff.value
        } else {
            accountConfig = await accountConfigJSON(source: source)
        }
        let udid = deviceUDID
        do {
            let handed = try await onDeviceQueue {
                try self.performWritePairing(path: path, udid: udid, source: source,
                                             accountConfig: accountConfig, prepared: prepared)
            }
            madeiraHandoff = handed.madeira
            altStoreHoldsPairing = handed.altStorePairing
        } catch {
            // SideStore can't work without this file. Madeira can pair itself or
            // use StikDebug, AltStore pairs as its Remote AltServer is set up,
            // and an imported IPA may not want one at all.
            guard source.pairingIsOptional else { throw error }
            if signedAppIsMadeira(source) {
                log("⚠️ Couldn't reach Madeira's container (\(short(error))). It's installed: set up JIT in Madeira, and refresh it under Tools › Sideloaded apps.")
            } else if source == .altStore {
                log("⚠️ Couldn't put the pairing file into AltStore (\(short(error))). It's installed: setting up its Remote AltServer pairs it instead.")
            } else {
                log("⚠️ Couldn't seed the pairing file into \(installedAppName) (\(short(error))). It's installed and ready — only AltStore-family apps need that file.")
            }
        }
        setStep(.writePairing, .done)
    }

    /// What step 8 handed to the app it installed, for the last steps' card.
    private struct Handed {
        var madeira = MadeiraHandoff()
        /// AltStore got the pairing file.
        var altStorePairing = false
    }

    /// Returns what Madeira was handed, when the app is Madeira, and whether
    /// AltStore got the pairing file, when it's AltStore.
    private func performWritePairing(path: String, udid: String?, source: InstallSource,
                                     accountConfig: String?,
                                     prepared: PreparedPairing? = nil) throws -> Handed {
        guard connection.isConnected else { throw EngineError.message(L("Device link dropped — reconnect.")) }
        let size = fileSize(path)
        guard FileManager.default.fileExists(atPath: path), size > 0 else {
            throw EngineError.message(L("Pairing file missing — pairing must run first."))
        }
        // Add a lockdown record so AltStore-family apps can read the file. A run
        // has already done this right after opening the link.
        let placement = prepared?.placement ?? placementPairingFile(rpPairingPath: path, udid: udid)

        let appName = source.pairingAppDisplayName ?? signedAppName() ?? source.displayName
        let bundleID: String
        if prepared != nil, let signed = signedAppBundleID() {
            // A run has just installed the signed bundle, so its ID is the app's.
            bundleID = signed
        } else if let displayName = source.pairingAppDisplayName,
                  let base = source.pairingBundleIDBase,
                  let found = try connection.resolveInstalledBundleID(displayName: displayName, bundleIDBase: base) {
            // Otherwise resolve the host app from installation_proxy, by display
            // name then base id, falling back to the signed bundle's own id.
            bundleID = found
        } else if let signed = signedAppBundleID() {
            bundleID = signed
            if source.pairingAppDisplayName != nil {
                log("\(appName) not found via installation_proxy; using signed bundle id \(signed).")
            }
        } else {
            throw EngineError.message(L("%@ isn't installed yet — install must run first.", source.displayName))
        }
        log("Resolved \(appName) bundle id: \(bundleID)")
        // An imported IPA that isn't an app known to read the pairing file is
        // left without it, and without everything else this step hands over.
        guard source.receivesPairingFile(signedBundleID: signedAppBundleID()) else {
            log("\(appName) isn't an app SideInstaller knows to read a pairing file, so it wasn't given this iPhone's. Tools › Pairing puts it into the apps that use one.")
            return Handed()
        }
        if signedAppIsMadeira(source) {
            // Neither hand-off depends on the other, and Madeira works without both.
            var handed = MadeiraHandoff()
            do {
                handed.pairing = try handOffMadeiraPairing(placementPath: placement, bundleID: bundleID)
            } catch {
                log("⚠️ Couldn't hand Madeira the pairing file (\(short(error))). Pair it under its Settings › JIT › JIT setup, or write the file again from Tools › Pairing.")
            }
            handed.signIn = handOffMadeiraSignIn(accountConfig, bundleID: bundleID)
            return Handed(madeira: handed)
        }
        if source == .altStore {
            return Handed(altStorePairing: try handOffAltStorePairing(placementPath: placement,
                                                                      bundleID: bundleID))
        }
        // SideStore reads the file at its Documents root, LiveContainer deeper.
        let remoteRel = source.pairingRemoteRelativePath
        if prepared?.writtenInto == bundleID {
            log("Pairing file was already written into \(appName) before the install.")
        } else {
            log("Writing pairing file into \(bundleID) /Documents/\(remoteRel) …")
            let written = try connection.writePairingFile(intoBundleID: bundleID,
                                                           remoteRelativePath: remoteRel,
                                                           pairingFilePath: placement)
            log("Pairing file written into \(appName) and read-back VERIFIED (\(written) bytes).")
        }
        // Always after the install: it's the reinstall that makes iOS read the
        // settings this edits, so they can't go in ahead of it.
        let signedSideStore = signedAppBundleID()?.hasPrefix("com.SideStore.SideStore") == true
        if let home = source.sideStoreHome ?? (signedSideStore ? .standalone : nil) {
            handOffSplitPairing(placementPath: placement, bundleID: bundleID,
                                appName: appName, home: home, udid: udid)
            handOffSideStoreAnisette(bundleID: bundleID, appName: appName, home: home,
                                     accountConfig: accountConfig)
        }

        // Give SideStore the signing certificate so its first sign-in reuses it
        // instead of creating a new one and asking to resign. Failures only log.
        if let accountConfig, let remoteRel = accountConfigRemoteRelativePath(source: source) {
            do {
                let handed = try connection.writeFile(intoBundleID: bundleID,
                                                      remoteRelativePath: remoteRel,
                                                      data: Data(accountConfig.utf8))
                log("Certificate handed to \(appName): /Documents/\(remoteRel) written and read-back VERIFIED (\(handed) bytes). SideStore imports and deletes it on first launch.")
            } catch {
                log("⚠️ Couldn't hand \(appName) the signing certificate (\(short(error))). It's installed and ready, but it will ask to resign itself on first sign-in.")
            }
        }
        return Handed()
    }

    /// Gives AltStore the RPPairing record on its own, where AltServer puts it
    /// (see `AltStorePairingHandoff`). Returns false, writing nothing, when the
    /// pairing file has none. Runs on `deviceQueue`.
    private func handOffAltStorePairing(placementPath: String, bundleID: String) throws -> Bool {
        let file = try Data(contentsOf: URL(fileURLWithPath: placementPath))
        guard let record = AltStorePairingHandoff.record(from: file) else {
            log("This pairing file has no RPPairing record, the only kind AltStore connects with, so none was written. Setting up AltStore's Remote AltServer pairs it instead.")
            return false
        }
        let rel = AltStorePairingHandoff.remoteRelativePath
        log("Writing the RPPairing record into \(bundleID) /Documents/\(rel) …")
        let written = try connection.writeFile(intoBundleID: bundleID, remoteRelativePath: rel, data: record)
        log("Pairing file written into AltStore and read-back VERIFIED (\(written) bytes). AltStore takes it in when its Remote AltServer is set up, which then skips pairing.")
        return true
    }

    /// Gives Madeira the RPPairing record on its own (see
    /// `MadeiraPairingHandoff`). Returns false, writing nothing, when the
    /// pairing file has none. Runs on `deviceQueue`.
    private func handOffMadeiraPairing(placementPath: String, bundleID: String) throws -> Bool {
        let file = try Data(contentsOf: URL(fileURLWithPath: placementPath))
        guard let record = MadeiraPairingHandoff.record(from: file) else {
            log("⚠️ This pairing file has no RPPairing record, the only kind Madeira's built-in JIT reads, so nothing was written. Pair in Madeira (iOS 27), import an RPPairing file there, or use StikDebug.")
            return false
        }
        let rel = MadeiraPairingHandoff.remoteRelativePath
        log("Writing the RPPairing record into \(bundleID) /Documents/\(rel) …")
        let written = try connection.writeFile(intoBundleID: bundleID, remoteRelativePath: rel, data: record)
        log("Pairing file written into Madeira and read-back VERIFIED (\(written) bytes). Madeira moves it into its Keychain the next time it looks for one.")
        return true
    }

    /// Gives ARMSX3 the RPPairing record on its own (see
    /// `ARMSX3PairingHandoff`). Returns false, writing nothing, when the
    /// pairing file has none. Runs on `deviceQueue`.
    private func handOffARMSX3Pairing(placementPath: String, bundleID: String) throws -> Bool {
        let file = try Data(contentsOf: URL(fileURLWithPath: placementPath))
        guard let record = ARMSX3PairingHandoff.record(from: file) else {
            log("⚠️ This pairing file has no RPPairing record, the only kind ARMSX3's JIT reads, so nothing was written. Import a remote pairing file (from idevice_pair or iLoader) here, or generate one on iOS 27, then try again.")
            return false
        }
        let rel = ARMSX3PairingHandoff.remoteRelativePath
        log("Writing the RPPairing record into \(bundleID) /Documents/\(rel) …")
        let written = try connection.writeFile(intoBundleID: bundleID, remoteRelativePath: rel, data: record)
        log("Pairing file written into ARMSX3 and read-back VERIFIED (\(written) bytes). ARMSX3 takes it in the next time it opens; if it's open now, close it in the app switcher first.")
        return true
    }

    /// Gives Madeira the sign-in it renews its own signing with (see
    /// `MadeiraSigningHandoff`), as `madeiraSigningAccountJSON` built it. Returns
    /// whether it's there; failures only log. Runs on `deviceQueue`.
    private func handOffMadeiraSignIn(_ account: String?, bundleID: String) -> Bool {
        guard let account else { return false }
        guard let handoff = MadeiraSigningHandoff.plist(from: account) else {
            log("⚠️ The sign-in for Madeira is incomplete, or the anisette server in use isn't reached over HTTPS, so it wasn't handed over. Refresh Madeira under Tools › Sideloaded apps.")
            return false
        }
        let path = MadeiraSigningHandoff.containerPath
        do {
            let written = try connection.updatePlist(inBundleID: bundleID, containerPath: path) { $0 = handoff }
            log("Sign-in handed to Madeira: /\(path) written and read-back VERIFIED (\(written) bytes). It holds a developer-portal token and the anisette identity, not the Apple ID password. Madeira moves it into its Keychain when it next starts, and renews its own signing from then on.")
            return true
        } catch {
            log("⚠️ Couldn't hand Madeira the sign-in (\(short(error))). It's installed and ready, but won't renew its own signing: refresh it under Tools › Sideloaded apps.")
            return false
        }
    }

    /// Starts building the certificate hand-off for the build just signed.
    @MainActor
    private func startAccountConfig() -> Task<String?, Never> {
        let source = installedBuild
        return Task { @MainActor in await self.accountConfigJSON(source: source) }
    }

    /// What the install hands over besides the pairing file, or nil for nothing:
    /// SideStore's `Account.sideconf` JSON, or the sign-in Madeira renews its own
    /// signing with. Errors are logged, never thrown.
    @MainActor
    private func accountConfigJSON(source: InstallSource) async -> String? {
        if runIdentity != nil {
            if signedAppIsMadeira(source) || accountConfigRemoteRelativePath(source: source) != nil {
                log("Signed with your certificate, so no Apple ID sign-in is handed to \(source.displayName).")
            }
            return nil
        }
        if signedAppIsMadeira(source) { return await madeiraSigningAccountJSON() }
        guard accountConfigRemoteRelativePath(source: source) != nil else { return nil }
        guard hasAppleSession else {
            log("No Apple ID session to build the account config from — skipping the certificate hand-off.")
            return nil
        }
        let app = signedAppPath
        do {
            return try await withAppleSession { session -> String? in
                guard self.importsAccountConfigSilently(signedApp: app) else {
                    self.log("This SideStore build asks for a file password before importing Account.sideconf, "
                             + "and re-asks on every launch until one decrypts — so nothing is handed over, "
                             + "the same as iLoader. It will offer to resign itself on first sign-in instead.")
                    return nil
                }
                return try self.buildAccountConfig(session: session)
            }
        } catch {
            log("⚠️ Couldn't build the certificate hand-off (\(short(error))). SideStore will ask to resign itself on first sign-in.")
            return nil
        }
    }

    /// The sign-in for Madeira as JSON: what `si_signing_account` reads off the
    /// session, plus the anisette servers a sign-in here tries. Nil, with nothing
    /// read, for a Madeira build that doesn't renew its own signing: a
    /// credential isn't left where nothing takes it in.
    @MainActor
    private func madeiraSigningAccountJSON() async -> String? {
        guard signedMadeiraRenewsItself() else {
            log("This Madeira build doesn't renew its own signing, so no sign-in is handed to it. Refresh it under Tools › Sideloaded apps.")
            return nil
        }
        guard hasAppleSession else {
            log("No Apple ID session to hand to Madeira — it won't renew its own signing. Refresh it under Tools › Sideloaded apps.")
            return nil
        }
        // Only servers that can use the identity the hand-off carries.
        let servers = AnisetteServer.sameLibrary(asFirstOf: anisetteCandidates(), in: anisetteServers)
        do {
            return try await withAppleSession { session -> String? in
                var json: UnsafeMutablePointer<CChar>?
                var error: UnsafeMutablePointer<CChar>?
                let rc = si_signing_account(session, &json, &error)
                guard rc == 0 else {
                    let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
                    error.map { si_string_free($0) }
                    throw EngineError.message(msg)
                }
                let account = json.map { String(cString: $0) } ?? ""
                json.map { si_string_free($0) }
                return MadeiraSigningHandoff.adding(anisetteServers: servers, to: account)
            }
        } catch {
            log("⚠️ Couldn't read the sign-in to hand to Madeira (\(short(error))). It won't renew its own signing: refresh it under Tools › Sideloaded apps.")
            return nil
        }
    }

    /// String found only in SideStore binaries whose account importer prompts
    /// for a password (the `UserDefaults.acctFileChecksum` key).
    private static let promptingImporterMarker = Data("acctFileChecksum".utf8)

    /// Whether the SideStore build being installed imports `Account.sideconf`
    /// silently.
    ///
    /// Silent builds read the file, adopt the certificate, and delete it on first
    /// launch. Builds with `ImportAccountAlertController` instead ask for a file
    /// password, accept only their own encrypted format, and keep the file, so
    /// our plaintext JSON would trigger that alert on every launch. Those builds
    /// get no file (same as iLoader).
    ///
    /// Detected by scanning the binary for `promptingImporterMarker`, because
    /// version numbers don't reliably tell the two apart.
    private func importsAccountConfigSilently(signedApp: String?) -> Bool {
        guard let exec = signedApp.flatMap(sideStoreExecutablePath) else {
            log("Couldn't find SideStore's binary in the signed bundle to check how it imports Account.sideconf.")
            return false
        }
        guard let binary = try? Data(contentsOf: URL(fileURLWithPath: exec), options: .mappedIfSafe) else {
            log("Couldn't read \(exec) to check how SideStore imports Account.sideconf.")
            return false
        }
        return binary.range(of: Engine.promptingImporterMarker) == nil
    }

    /// Path to the SideStore executable in the signed bundle at `app`: the
    /// `Frameworks/SideStoreApp.framework` copy under LiveContainer, otherwise the
    /// .app itself. Nil unless the bundle ID starts with `com.SideStore.SideStore`
    /// (isideload only appends ".<teamID>").
    private func sideStoreExecutablePath(in app: String) -> String? {
        let framework = (app as NSString).appendingPathComponent("Frameworks/SideStoreApp.framework")
        return sideStoreExecutable(inBundle: framework) ?? sideStoreExecutable(inBundle: app)
    }

    private func sideStoreExecutable(inBundle bundlePath: String) -> String? {
        guard let plist = Self.bundlePlist(at: bundlePath),
              let id = plist["CFBundleIdentifier"] as? String,
              id.hasPrefix("com.SideStore.SideStore"),
              let name = plist["CFBundleExecutable"] as? String
        else { return nil }
        let exec = (bundlePath as NSString).appendingPathComponent(name)
        return FileManager.default.fileExists(atPath: exec) ? exec : nil
    }

    /// Container-relative path for `Account.sideconf`, or nil if the install isn't
    /// SideStore. LiveContainer nests SideStore's Documents folder; a custom IPA
    /// counts only if its signed bundle ID starts with `com.SideStore.SideStore`.
    private func accountConfigRemoteRelativePath(source: InstallSource) -> String? {
        switch source {
        case .sideStore:          return "Account.sideconf"
        case .liveContainer:      return "SideStore/Documents/Account.sideconf"
        case .madeira, .altStore: return nil
        case .custom:
            guard signedAppBundleID()?.hasPrefix("com.SideStore.SideStore") == true else { return nil }
            return "Account.sideconf"
        }
    }

    private func buildAccountConfig(session: OpaquePointer) throws -> String {
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_account_config(session, &json, &error)
        guard rc == 0 else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(msg)
        }
        let payload = json.map { String(cString: $0) } ?? ""
        json.map { si_string_free($0) }
        guard !payload.isEmpty else { throw EngineError.message("empty account config") }
        return payload
    }

    // MARK: Success

    @MainActor
    private func finishSuccess() {
        finished = true
        defer { lastSteps = guide }
        let source = installedBuild
        // iOS checks a paid account's apps itself; an enterprise one's
        // developer is trusted once, under its own heading.
        if let identity = runIdentity, !identity.info.isFreeAccountProfile {
            setGuide(Guides.afterImportedSigning(
                identity.info, appName: installedAppName,
                madeira: signedAppIsMadeira(source) ? madeiraHandoff : nil,
                altStorePairing: source == .altStore ? altStoreHoldsPairing : nil))
            let needsTrust = identity.info.profile.kind == .enterprise
            let until = identity.info.expires.formatted(.iso8601.year().month().day())
            log("✅ Done — \(installedSourceName) is installed, signed with your certificate until \(until).\(needsTrust ? " One trust step left (see the card)." : "")")
            return
        }
        if signedAppIsMadeira(source) {
            setGuide(Guides.trustMadeira(holding: madeiraHandoff))
        } else if source == .altStore {
            setGuide(Guides.trustAltStore(holdingPairing: altStoreHoldsPairing))
        } else {
            setGuide(Guides.trust(appName: installedAppName))
        }
        log("✅ Done — \(installedSourceName) is installed. One trust step left (see the card).")
    }

    // MARK: - FFI liveness check

    func ping() {
        runInBackground("ping") {
            guard let raw = si_ping() else {
                self.log("si_ping returned null")
                return
            }
            let msg = String(cString: raw)
            si_string_free(raw)
            self.log("si_ping -> \(msg)")
        }
    }

    // MARK: - Advanced section: individual steps
    //
    // Run single pipeline steps on demand. Errors are logged instead of stopping
    // a run or showing a guide.

    func checkVPNAndWifi() {
        let (vpn, wifi, detail) = readNetwork()
        publishNetwork(vpn: vpn, wifi: wifi,
                       vpnText: vpn ? "on" : "off")
        log("Network: \(detail)")
        log("Wi-Fi=\(wifiStatus), backup connection=\(vpnStatus) (\(deviceHost)).")
        switch reach {
        case .direct:
            log("SideInstaller can connect to this iPhone directly, with no VPN.")
        case .backup:
            log("SideInstaller connects over the backup connection\(loopbackApp.map { " (\($0.name))" } ?? "").")
        case .needsNetwork:
            log(pairingOpensDirectly
                ? "⚠️ Neither Wi-Fi nor Personal Hotspot is on — SideInstaller connects to this iPhone over one of them."
                : "⚠️ Wi-Fi is off — SideInstaller connects to this iPhone over it, through Loopback.")
        case .needsLoopback:
            log("⚠️ \(Self.noLockdownRecord) Loopback isn't on.")
        case .needsBackup:
            log("⚠️ This iPhone couldn't be reached directly on this network — try another one, or the backup connection.")
        }
    }

    /// Poll the interface list so the readouts track the tunnel while the app is
    /// open. Runs in `.common` mode so it keeps firing during scrolling.
    private func startStatusMonitor() {
        statusTimer?.invalidate()
        let timer = Timer(timeInterval: 2.0, repeats: true) { [weak self] _ in
            self?.refreshNetworkStatus()
        }
        RunLoop.main.add(timer, forMode: .common)
        statusTimer = timer
    }

    /// One quiet re-scan of the tunnel and Wi-Fi state. A full-tunnel VPN gets
    /// its cached probe answer, and a probe is started when that's stale.
    func refreshNetworkStatus() {
        let (vpn, wifi, _) = readNetwork()
        publishNetwork(vpn: vpn, wifi: wifi,
                       vpnText: vpn ? "on" : "off")
        // This poll runs only while the app does: in the background, the
        // WireGuard server stops once nothing needs it.
        WireGuardServer.shared.keepUp()
    }

    /// Wait for the current route's probe if there is no fresh answer.
    @MainActor
    func settleNetworkStatus() async {
        // What settles is about to use the tunnel, which WireGuard brings
        // back only through SideInstaller's server.
        WireGuardServer.shared.start()
        let (vpn, wifi, _) = await readNetworkSettled()
        publishNetwork(vpn: vpn, wifi: wifi,
                       vpnText: vpn ? "on" : "off")
    }

    // MARK: Optional LAN loopback

    @ObservationIgnored private var lanProbe: (target: NetworkStatus.LANLoopbackTarget, task: Task<Void, Never>, finished: Date?)?

    /// Keep VPN detection and its cache independent. A change of route or
    /// disabling the setting discards both cached and in-flight LAN answers.
    @discardableResult
    private func updateLANProbe(for scan: NetworkStatus.Scan) -> Task<Void, Never>? {
        let throughVPN = scan.route != .other
        if vpnCarriesDeviceIP != throughVPN { vpnCarriesDeviceIP = throughVPN }
        if currentLAN != scan.lanTarget?.network { currentLAN = scan.lanTarget?.network }
        let target = checkLANLoopback ? scan.lanTarget : nil
        if lanProbe?.target != target {
            lanProbe?.task.cancel()
            lanProbe = nil
            if lanLoopbackConnected { lanLoopbackConnected = false }
        }
        guard let target else { return nil }
        if let probe = lanProbe {
            guard let finished = probe.finished else { return probe.task }
            if Date().timeIntervalSince(finished) < Self.fullTunnelProbeLifetime { return nil }
        }
        let task = Task { @MainActor [weak self] in
            guard let self, !Task.isCancelled else { return }
            let allowed = Self.allowedLANLoopbackTarget(deviceIP: self.deviceHost) == target
            let returned = allowed
                ? await Loopback.loopsBack(target.deviceIP, wait: NetworkStatus.lanLoopbackTimeoutMS) : false
            guard !Task.isCancelled else { return }
            guard allowed, Self.allowedLANLoopbackTarget(deviceIP: self.deviceHost) == target else {
                self.selectedLAN = Self.savedLANNetwork
                self.lanProbe?.finished = .distantPast
                self.refreshNetworkStatus()
                return
            }
            self.lanProbe?.finished = Date()
            if self.lanLoopbackConnected != returned {
                self.lanLoopbackConnected = returned
                self.refreshNetworkStatus()
            }
        }
        lanProbe = (target, task, nil)
        return task
    }

    // MARK: Full-tunnel probe
    //
    // A full-tunnel VPN (case (c) in `NetworkStatus`) is judged by a TCP probe
    // of Device IP. It runs off the main thread, one at a time, and its answer
    // is kept for `fullTunnelProbeLifetime` per Device IP and tunnel address.
    // LocalDevVPN, and no VPN at all, never get here.

    private static let fullTunnelProbeLifetime: TimeInterval = 5

    private typealias NetworkReading = (vpn: Bool, wifi: Bool, detail: String)

    /// The tunnel and Wi-Fi state now. A full-tunnel VPN counts as up by its
    /// last probe, and as down until one has answered.
    private func readNetwork() -> NetworkReading {
        let scan = NetworkStatus.scan(deviceIP: deviceHost)
        updateLANProbe(for: scan)
        return reading(of: scan)
    }

    private func reading(of scan: NetworkStatus.Scan) -> NetworkReading {
        let probe = scan.probeTarget.flatMap { fullTunnelAnswer(for: $0) }
        let vpn = NetworkStatus.tunnelIsUp(route: scan.route,
                                           fallbackMatch: scan.fallbackMatch, probe: probe,
                                           viaLAN: selectedLAN != nil && scan.lanTarget != nil)
        return (vpn, scan.wifi, scan.detail)
    }

    /// When LAN checks are enabled, allow one more pass if the route changes
    /// while waiting. Otherwise the new probe could still be pending at handover.
    @MainActor
    private func readNetworkSettled() async -> NetworkReading {
        let passes = selectedLAN != nil ? 2 : 1
        for _ in 0..<passes {
            let scan = NetworkStatus.scan(deviceIP: deviceHost)
            if let task = updateLANProbe(for: scan) {
                await task.value
                continue
            }
            guard let target = scan.probeTarget, freshFullTunnelAnswer(for: target) == nil
            else { return reading(of: scan) }
            while let running = fullTunnelProbe, running.key != target.key {
                _ = await running.task.value
            }
            if let task = startFullTunnelProbe(target) { _ = await task.value }
        }
        return readNetwork()
    }

    /// The last answer for `target`, if it's recent.
    private func freshFullTunnelAnswer(for target: NetworkStatus.ProbeTarget) -> NetworkStatus.ProbeResult? {
        guard let last = lastFullTunnelProbe, last.key == target.key,
              Date().timeIntervalSince(last.date) < Self.fullTunnelProbeLifetime
        else { return nil }
        return last.result
    }

    /// The probe answer to judge `target` by: the cached one, possibly stale,
    /// or nil when there's none. Starts a probe when it's stale, and drops it
    /// once Device IP or the VPN has changed.
    private func fullTunnelAnswer(for target: NetworkStatus.ProbeTarget) -> NetworkStatus.ProbeResult? {
        if let last = lastFullTunnelProbe, last.key != target.key { lastFullTunnelProbe = nil }
        if let fresh = freshFullTunnelAnswer(for: target) { return fresh }
        startFullTunnelProbe(target)
        return lastFullTunnelProbe?.result
    }

    /// Starts a probe of `target`, or returns the one already running for it.
    /// Nil while one for another target runs; the next look starts this one.
    @discardableResult
    private func startFullTunnelProbe(_ target: NetworkStatus.ProbeTarget) -> Task<NetworkStatus.ProbeResult, Never>? {
        if let running = fullTunnelProbe {
            return running.key == target.key ? running.task : nil
        }
        let task = Task { @MainActor [weak self] () -> NetworkStatus.ProbeResult in
            let result = await NetworkStatus.probe(host: target.deviceIP, port: DeviceConnection.rsdPort)
            self?.finishFullTunnelProbe(target, result: result)
            return result
        }
        fullTunnelProbe = (target.key, task)
        return task
    }

    /// Keeps the answer, and publishes it when it turns the tunnel up or down.
    @MainActor
    private func finishFullTunnelProbe(_ target: NetworkStatus.ProbeTarget,
                                       result: NetworkStatus.ProbeResult) {
        fullTunnelProbe = nil
        let previous = lastFullTunnelProbe.flatMap { $0.key == target.key ? $0.result : nil }
        lastFullTunnelProbe = (target.key, result, Date())
        let wasUp = previous?.answered ?? false
        guard result.answered != wasUp else { return }
        if result.answered {
            log("Tunnel: the full-tunnel VPN on \(target.interface) loops \(target.deviceIP) back (probe \(result)).")
        }
        refreshNetworkStatus()
    }

    /// Publish only what changed, so the poll doesn't redraw every view.
    private func publishNetwork(vpn: Bool, wifi: Bool, vpnText: String) {
        let wifiText = wifi ? "on" : "off"
        var app = vpn ? Loopback.current(deviceIP: deviceHost) : nil
        // Other apps' VPNs have Clash Mi's address too.
        if app == .clashMi, !mayBeInstalled(scheme: Loopback.clashMiScheme) { app = nil }
        if loopbackApp != app { loopbackApp = app }
        let taken = app == .wireGuard && WireGuardServer.status().state == .taken
        if wireGuardTaken != taken { wireGuardTaken = taken }
        if vpnConnected != vpn { vpnConnected = vpn }
        let opens = readPairingOpensDirectly()
        if pairingOpensDirectly != opens { pairingOpensDirectly = opens }
        let direct = opens && DirectLockdownTransport.isAvailable
        if directConnectionAvailable != direct { directConnectionAvailable = direct }
        let failed = direct && DirectLockdownTransport.failedHere()
        if directConnectionFailed != failed { directConnectionFailed = failed }
        if wifiConnected != wifi { wifiConnected = wifi }
        let backupText = lanLoopbackConnected ? "on" : vpnText
        if vpnStatus != backupText { vpnStatus = backupText }
        if wifiStatus != wifiText { wifiStatus = wifiText }
    }

    // MARK: - Starting LocalDevVPN
    //
    // An app can't enable another app's VPN. Instead we open
    // `localdevvpn://enable?scheme=sideinstaller`; LocalDevVPN connects its tunnel
    // and then opens `sideinstaller://` to return here.

    private static let localDevVPNScheme = "localdevvpn"
    /// The scheme LocalDevVPN is asked to return to, registered in Info.plist.
    private static let callbackScheme = DeepLink.scheme

    /// True unless LocalDevVPN is known to be missing. Inside LiveContainer
    /// `canOpenURL` can't see it (see `appPresence`), so it counts as
    /// installed there and opening it is what tells.
    var localDevVPNInstalled: Bool {
        mayBeInstalled(scheme: Self.localDevVPNScheme)
    }

    /// Time of the last handover, so a second caller waits for it instead of
    /// opening LocalDevVPN again.
    @ObservationIgnored private var lastVPNStartAttempt: Date?

    /// Opens LocalDevVPN to connect its tunnel and return. Returns false if
    /// nothing opened, so it isn't installed; whether the tunnel connects
    /// isn't visible from here.
    @MainActor
    @discardableResult
    func startLocalDevVPN() async -> Bool {
        guard localDevVPNInstalled,
              let url = URL(string: "\(Self.localDevVPNScheme)://enable?scheme=\(Self.callbackScheme)")
        else {
            log("⛔️ LocalDevVPN isn't installed — nothing to start.")
            return false
        }
        lastVPNStartAttempt = Date()
        log("Handing over to LocalDevVPN to connect the tunnel …")
        // `open` says whether anything took the link, and unlike
        // `canOpenURL` needs no Info.plist entry.
        guard await UIApplication.shared.open(url) else {
            lastVPNStartAttempt = nil
            log("⛔️ LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: turn on Loopback in WireGuard instead.")
            return false
        }
        return true
    }

    // MARK: - Reaching this iPhone

    /// Whether a pairing file can connect to this iPhone with no VPN. lockdownd
    /// starts nothing without a lockdown record, which only a computer makes,
    /// and the listener that takes an RPPairing one, which is all iOS 27 makes
    /// when an iPhone pairs itself, resets every connection from the iPhone's
    /// own addresses (NOTES.md, "A VPN-free route to lockdownd"). With no file
    /// yet: iOS 27 makes that second kind, and below it the file is imported,
    /// so nothing is asked for before it's known.
    static func opensDirectly(_ kind: PairingFileKind, canSelfPair: Bool) -> Bool {
        kind.isUsable ? kind.hasLockdown : !canSelfPair
    }

    /// Why this iPhone isn't dialled directly, for the log.
    static let noLockdownRecord = "The pairing file has no lockdown record, so this connection requires loopback."

    /// `opensDirectly` for the file in use, read again only when it changed:
    /// this runs with every look at the network.
    private func readPairingOpensDirectly() -> Bool {
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        let attributes = try? FileManager.default.attributesOfItem(atPath: path)
        let stamp = "\(path) \(attributes?[.size] ?? 0) \(attributes?[.modificationDate] ?? 0)"
        if let last = lastPairingKind, last.stamp == stamp {
            return Self.opensDirectly(last.kind, canSelfPair: canSelfPair)
        }
        let kind = PairingFileKind.of(path: path)
        lastPairingKind = (stamp, kind)
        return Self.opensDirectly(kind, canSelfPair: canSelfPair)
    }
    @ObservationIgnored private var lastPairingKind: (stamp: String, kind: PairingFileKind)?

    /// How things stand between SideInstaller and this iPhone, as the pages
    /// show it. With a pairing file that allows it, it connects by itself on
    /// Wi-Fi or Personal Hotspot, and the backup connection (the loopback VPN)
    /// is for where that doesn't open. With any other, the loopback is the way.
    enum Reach: Equatable {
        /// Connects by itself: over Wi-Fi or Personal Hotspot, with no VPN.
        case direct
        /// Over the loopback, which is on.
        case backup
        /// Nothing to connect over is on: Wi-Fi, or Personal Hotspot where the
        /// pairing file connects directly.
        case needsNetwork
        /// The pairing file only connects through the loopback, which isn't on.
        case needsLoopback
        /// The direct connection didn't open on this network, and the backup
        /// isn't on.
        case needsBackup
    }

    /// The rule. A Wi-Fi that gives this iPhone no IPv4 address leaves nothing
    /// to join, so it's down to the backup there.
    static func reach(direct: Bool, directFailed: Bool, backup: Bool, wifi: Bool, opensDirectly: Bool) -> Reach {
        if direct, !directFailed { return .direct }
        if backup { return .backup }
        guard opensDirectly else { return wifi ? .needsLoopback : .needsNetwork }
        return direct || wifi ? .needsBackup : .needsNetwork
    }

    var reach: Reach {
        Self.reach(direct: directConnectionAvailable, directFailed: directConnectionFailed,
                   backup: backupWorksHere, wifi: wifiConnected, opensDirectly: pairingOpensDirectly)
    }

    /// True while the backup connection is on and can carry anything here:
    /// WireGuard can't without Wi-Fi, since iOS refuses the connection on
    /// mobile data and WireGuard stops in Airplane Mode.
    var backupWorksHere: Bool { backupConnected && (loopbackApp != .wireGuard || wifiConnected) }

    /// True when what didn't get through directly starts LocalDevVPN itself, so
    /// the UI needn't ask for the backup connection.
    var startsVPNWhenNeeded: Bool { autoStartVPN && localDevVPNInstalled }

    /// True when a device connection can be opened as things are: directly
    /// (`directConnectionAvailable`), or over the backup connection.
    var deviceReachable: Bool { directConnectionAvailable || backupWorksHere }

    /// True when what the user taps can open one: the iPhone can be reached as
    /// things are, or LocalDevVPN is started for it.
    var canConnect: Bool { deviceReachable || (loopbackIsNext && startsVPNWhenNeeded) }

    /// True when the loopback is what's left to turn on. LocalDevVPN works
    /// without Wi-Fi too (`MobileDataMode`), so where it's started when needed
    /// and nothing connects directly, no network is waited for.
    var loopbackIsNext: Bool {
        switch reach {
        case .direct, .backup: false
        case .needsBackup, .needsLoopback: true
        case .needsNetwork: !pairingOpensDirectly && startsVPNWhenNeeded
        }
    }

    /// True when this iPhone is reached with no VPN: it was when last dialled
    /// here, or hasn't been dialled yet.
    var connectsDirectly: Bool { reach == .direct }

    /// True when a page says what to turn on (`ConnectionNote`).
    var showsConnectionNote: Bool { reach == .needsNetwork || asksForBackup }

    /// True when the pages offer the loopback. What they do stays usable while
    /// `canConnect`, since the direct route may open this time.
    var asksForBackup: Bool { loopbackIsNext && !startsVPNWhenNeeded }

    /// What to do before this iPhone can be reached, where only a message fits.
    var connectionAdvice: String {
        reach == .needsNetwork ? ConnectionHelp.noNetwork(hotspotHelps: pairingOpensDirectly,
                                                               onMobileData: NetworkStatus.links().mobileDataOnly)
                               : Loopback.notOnMessage(deviceIP: deviceHost, opensDirectly: pairingOpensDirectly)
    }

    /// Whether a page may read this iPhone by itself as it opens, with nothing
    /// turned on, started or asked for.
    @MainActor
    var readsDeviceQuietly: Bool {
        Self.readsDeviceQuietly(direct: directConnectionAvailable, tunnel: backupWorksHere,
                                mobileDataOnly: NetworkStatus.links().mobileDataOnly,
                                keptTunnel: MobileDataMode.shared.mayHaveOpenTunnel)
    }

    /// The rule: over the direct route always, over the loopback while it's up.
    /// On mobile data alone a new connection through the loopback needs Mobile
    /// Data Mode, which only asks for what the user starts, so then only a
    /// tunnel that mode kept open will do.
    static func readsDeviceQuietly(direct: Bool, tunnel: Bool, mobileDataOnly: Bool, keptTunnel: Bool) -> Bool {
        direct || (tunnel && (!mobileDataOnly || keptTunnel))
    }

    /// Makes sure there's a way to this iPhone for something about to use it:
    /// the direct lockdown route, or else the backup connection. With no
    /// network, throws to turn on Wi-Fi or Personal Hotspot; LocalDevVPN isn't
    /// started in their place.
    @MainActor
    func ensureReachable() async throws {
        await settleNetworkStatus()
        guard !directConnectionAvailable else { return }
        guard reach != .needsNetwork || loopbackIsNext else { throw EngineError.message(connectionAdvice) }
        try await ensureLoopback()
    }

    /// Makes sure the backup connection is on, starting LocalDevVPN when that's
    /// set, and that Device IP is its other end. Throws what to put right.
    @MainActor
    private func ensureLoopback() async throws {
        guard await tunnelUp() else {
            throw EngineError.message(Loopback.notOnMessage(deviceIP: deviceHost, opensDirectly: pairingOpensDirectly))
        }
        // Install checks this before it starts; every other page comes here.
        guard deviceIPIsUsable() else {
            throw EngineError.message(ErrorHelp.explained(L("Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.",
                                                            deviceHost)))
        }
    }

    /// Whether the loopback is on and brings Device IP back, as things are:
    /// nothing is started or asked for.
    @MainActor
    private func loopbackWorks() async -> Bool {
        // A failed dial can contradict a cached LAN success. Reuse any probe in flight.
        if lanLoopbackConnected, lanProbe?.finished != nil { lanProbe?.finished = .distantPast }
        await settleNetworkStatus()
        guard backupWorksHere, !NetworkStatus.isOwnAddress(deviceHost) else { return false }
        return await wireGuardProblem() == nil
    }

    /// Makes sure the tunnel is up for something about to use it. With “Start
    /// LocalDevVPN when needed” on and no tunnel, hands over to LocalDevVPN and
    /// waits for the tunnel once SideInstaller is back. Returns whether it's up.
    @MainActor
    func tunnelUp() async -> Bool {
        var handingOver: Bool { lastVPNStartAttempt.map { Date().timeIntervalSince($0) < 5 } ?? false }
        // The router may have recovered without a route change. Check before starting LocalDevVPN.
        let checkingLAN = !lanLoopbackConnected && lanProbe != nil
        if checkingLAN, lanProbe?.finished != nil, !handingOver, startsVPNWhenNeeded {
            lanProbe?.finished = .distantPast
        }
        // A full-tunnel VPN that loops Device IP back is already the tunnel, so
        // its probe answers before LocalDevVPN is opened over it.
        await settleNetworkStatus()
        if backupConnected {
            guard let problem = await wireGuardProblem() else { return true }
            log(problem.logText)
            return false
        }
        guard startsVPNWhenNeeded else { return false }
        // A handover a moment ago is still under way: wait for it, don't
        // open LocalDevVPN again.
        if !handingOver {
            if checkingLAN && Task.isCancelled { return false }
            guard await startLocalDevVPN() else { return false }
        }
        // Only time back in SideInstaller counts, so a while spent in
        // LocalDevVPN (its VPN permission prompt, say) doesn't use up the wait.
        var waited = 0.0
        while waited < 15 {
            try? await Task.sleep(nanoseconds: 500_000_000)
            if Task.isCancelled { return false }
            refreshNetworkStatus()
            if backupConnected {
                log("Tunnel up.")
                return true
            }
            if UIApplication.shared.applicationState == .active { waited += 0.5 }
        }
        log("⚠️ LocalDevVPN didn't connect its tunnel.")
        return false
    }

    /// Why WireGuard, up by its route, brings nothing back.
    enum WireGuardProblem: Equatable {
        /// Another app holds 127.0.0.1:51820 and doesn't answer.
        case portTaken
        /// The server answers, but nothing comes back: another tunnel.
        case nothingBack

        var logText: String {
            switch self {
            case .portTaken:
                "⚠️ WireGuard is on, but another app holds 127.0.0.1:51820 (SideStore or siboot), so SideInstaller can't answer it, and nothing comes back. Close that app."
            case .nothingBack:
                "⚠️ WireGuard is on, but nothing comes back through it: its tunnel has to be Loopback.conf (or SideStore.conf), whose server SideInstaller is."
            }
        }
    }

    /// With WireGuard carrying the loopback, whether something keeps a
    /// connection from coming back through it; nil otherwise, and when one
    /// does. Waits for up to 3 s: a handshake comes first.
    @MainActor
    func wireGuardProblem() async -> WireGuardProblem? {
        guard !lanLoopbackConnected, Loopback.current(deviceIP: deviceHost) == .wireGuard else { return nil }
        await WireGuardServer.shared.ready()
        if await Loopback.loopsBack(deviceHost, wait: 3000) { return nil }
        return WireGuardServer.status().state == .taken ? .portTaken : .nothingBack
    }

    /// False when Device IP is one of this iPhone's own addresses, which iOS
    /// won't let an app connect to (EPERM). LocalDevVPN shows one on its main
    /// screen: “Connected to 10.7.1.1/32” is its own end of the tunnel, while
    /// the address to connect to is the 10.7.0.1 under its Settings › Device
    /// IP. When the tunnel carries the default address, Device IP goes back to
    /// it instead. Only tells anything while the tunnel is up.
    @MainActor
    func deviceIPIsUsable() -> Bool {
        let host = deviceHost
        guard NetworkStatus.isOwnAddress(host) else { return true }
        let fallback = Self.defaultDeviceIP
        if host != fallback, !NetworkStatus.isOwnAddress(fallback),
           NetworkStatus.loopbackTunnelUp(deviceIP: fallback) {
            log("Device IP \(host) is one of this iPhone's own addresses (the tunnel's own end, like LocalDevVPN's “Connected to” address), and iOS won't let an app connect to those. Using \(fallback), the address the tunnel carries.")
            deviceIP = fallback
            return true
        }
        log("⛔️ Device IP \(host) is an address this iPhone already holds — that's the tunnel's own end, not the one to connect to. Check Settings › Backup connection › Device IP (the default is \(fallback)).")
        return false
    }

    /// Read CFBundleIdentifier from the signed .app's Info.plist.
    private func signedAppBundleID() -> String? {
        signedAppPlist()?["CFBundleIdentifier"] as? String
    }

    /// True when what was installed is Madeira: picked as such, or imported as
    /// a custom IPA, which only the signed bundle id (Madeira's, with the team
    /// id appended) can tell.
    private func signedAppIsMadeira(_ source: InstallSource) -> Bool {
        if source == .madeira { return true }
        guard source == .custom, let signed = signedAppBundleID() else { return false }
        return MadeiraPairingHandoff.isMadeira(bundleID: signed)
    }

    /// True when the signed Madeira takes in the sign-in it renews its own
    /// signing with: its Info.plist says which version of the hand-over it reads.
    private func signedMadeiraRenewsItself() -> Bool {
        (signedAppPlist()?[MadeiraSigningHandoff.infoKey] as? Int ?? 0) >= MadeiraSigningHandoff.version
    }

    /// The signed app's home-screen name; an app carries only one of the two.
    private func signedAppName() -> String? {
        guard let plist = signedAppPlist() else { return nil }
        return (plist["CFBundleDisplayName"] as? String) ?? (plist["CFBundleName"] as? String)
    }

    private func signedAppPlist() -> [String: Any]? {
        guard let app = signedAppPath else { return nil }
        return Self.bundlePlist(at: app)
    }

    /// Read the Info.plist of any bundle directory, not just the signed .app —
    /// LiveContainer carries SideStore as a nested framework with its own.
    private nonisolated static func bundlePlist(at bundlePath: String) -> [String: Any]? {
        let plistPath = (bundlePath as NSString).appendingPathComponent("Info.plist")
        guard let data = FileManager.default.contents(atPath: plistPath),
              let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any]
        else { return nil }
        return plist
    }

    // MARK: - Pairing tab
    //
    // Pairing-file management outside the one-click install: generate or import
    // the file, then write it into installed apps via house_arrest/AFC.

    /// Imports a pairing file made elsewhere (jitterbugpair, pymobiledevice3,
    /// idevicepair, …), replacing the one on disk. Required below iOS 27;
    /// optional (under Advanced) from 27 on.
    @MainActor
    func importPairingFile(from url: URL) async {
        guard !isImportingPairing else { return }
        isImportingPairing = true
        // Delete the picker's temporary copy once the import is done.
        defer { isImportingPairing = false; Self.discardInboxCopy(url) }
        lastError = nil
        log("Importing a pairing file …")
        do {
            let data = try Self.readImport(from: url)
            let kind = PairingFileKind.of(data: data)
            guard kind.isUsable else {
                lastError = ErrorHelp.explained(Self.notAPairingFile(url.lastPathComponent))
                lastErrorWithoutFileName = Self.notAPairingFile(Self.fileNameMarker)
                // The log leaves the file's name out, as a report does:
                // people name these after themselves.
                log("⛔️ Pairing import: the file picked isn't a pairing file.")
                return
            }
            try adoptPairingFile(data, kind: kind, name: url.lastPathComponent)
        } catch {
            lastError = L("Couldn't import %@: %@", url.lastPathComponent, error.localizedDescription)
            // Foundation's description quotes the file's name, so the log
            // carries the error's domain and code instead.
            let reason = error as NSError
            lastErrorWithoutFileName = L("Couldn't import %@: %@", Self.fileNameMarker, "\(reason.domain) \(reason.code)")
            log("⛔️ Pairing import: couldn't read or keep the file (\(reason.domain) \(reason.code)).")
        }
    }

    /// Imports a pairing file a Shortcuts action was handed, as the picker's
    /// import does, throwing what the picker would show.
    @MainActor
    func importPairingFile(data: Data, name: String) throws {
        guard !isRunning else {
            throw EngineError.message(L("An install is already running. Wait for it to finish, then try again."))
        }
        let kind = PairingFileKind.of(data: data)
        guard data.count <= 1 << 20, kind.isUsable else {
            throw ShortcutError(Self.notAPairingFile(name), logged: Self.notAPairingFile(Self.fileNameMarker))
        }
        log("Importing a pairing file from Shortcuts …")
        try adoptPairingFile(data, kind: kind, name: name)
    }

    /// Makes a checked pairing file the one in use, replacing the one on disk,
    /// and shows it under `name` as the imported file.
    @MainActor
    private func adoptPairingFile(_ data: Data, kind: PairingFileKind, name: String) throws {
        try data.write(to: PrivateStore.pairingFile, options: .atomic)
        // Drop the cached merged file; it was built from the old record.
        CompositePairingFile.invalidateMerged()
        pairingFilePath = PrivateStore.pairingFile.path
        importedPairingName = name
        UserDefaults.standard.set(name, forKey: Engine.importedPairingNameKey)
        closeDeviceLink()
        deviceSummary = nil
        pairingStatus = L("imported pairing file")
        clearStartGuide()
        let records = [kind.hasLockdown ? "lockdown" : nil,
                       kind.hasRemotePairing ? "remote-pairing" : nil]
            .compactMap { $0 }.joined(separator: " + ")
        log("Imported the pairing file (\(data.count) bytes, \(records) record\(records.contains("+") ? "s" : "")\(kind.udid.map { ", UDID \($0)" } ?? "")).")
        if Self.lockdownWorksOverLoopback {
            if !kind.hasLockdown {
                log("⚠️ No lockdown record in that file — SideStore and Feather can't read it, though the install itself will work.")
            }
        } else if !kind.hasRemotePairing {
            // Nothing stops the import: the connect explains it with advice.
            log(Self.deviceCanSelfPair
                ? "⚠️ That file holds only a lockdown record. SideInstaller connects with it directly, with no VPN, but from iOS 26.4 on SideStore and other apps that go through a VPN can't use it. If SideInstaller can't connect with it, Install pairs this iPhone with itself instead."
                : "⚠️ That file holds only a lockdown record. SideInstaller connects with it directly, with no VPN, but from iOS 26.4 on SideStore and other apps that go through a VPN can't use it. For those, use iLoader's exported file, which holds both records.")
        }
    }

    // MARK: - Links
    //
    // `sideinstaller://install?url=`, `sideinstaller://pairingFile?data=` and
    // `sideinstaller://certificate?data=` (see `DeepLink`). Each puts up a popup
    // first; only its yes acts. SideStore's certificate, sent back because
    // SideInstaller asked for it, is one exception: SideStore has just asked
    // whether to export it. `sideinstaller://refresh` is the other, once
    // `refreshLinksRunUnasked` is on.

    /// How long after asking SideStore a pairing file counts as its reply.
    private static let sideStoreReplyWindow: TimeInterval = 5 * 60

    /// Reads a `sideinstaller://` link and puts up its popup. Nothing is
    /// downloaded or imported yet.
    @MainActor
    func receiveLink(_ url: URL) {
        let answersSideStore = sideStorePairingRequestedAt
            .map { Date().timeIntervalSince($0) < Self.sideStoreReplyWindow } ?? false
        let answersCertificateRequest = sideStoreCertificateRequest
            .map { Date().timeIntervalSince($0.at) < Self.sideStoreReplyWindow } ?? false
        switch DeepLink.parse(url, answersSideStore: answersSideStore,
                              answersCertificateRequest: answersCertificateRequest) {
        case .ignored(let action):
            // LocalDevVPN comes back with a bare `sideinstaller://`.
            if let action { log("Ignored a sideinstaller://\(action) link: this version has no such action.") }
        case .invalid(let message):
            // SideStore answered, if with something that can't be read.
            if url.host()?.lowercased() == "certificate" { sideStoreCertificateRequest = nil }
            log("⛔️ Link: \(message)")
            // A run's own popups come first; the log keeps the reason.
            if !isRunning { lastError = message }
        case .storeOrder(let id):
            fetchStoreOrder(id)
        case .link(let link):
            if case .signingIdentity(let pair) = link {
                readLinkedSigningIdentity(pair)
                return
            }
            // The tap on the icon was the go-ahead.
            if case .openWithJIT(let id) = link {
                log("Link: \(link.logDescription).")
                JITManager.shared.openFromLink(id)
                return
            }
            if case .pairingFile = link { sideStorePairingRequestedAt = nil }
            if case .certificate(let cert) = link, cert.fromSideStore {
                let retryInstall = sideStoreCertificateRequest?.retryInstall ?? false
                sideStoreCertificateRequest = nil
                log("Link: \(link.logDescription).")
                certificateToImport = CertificateImport(certificate: cert, retryInstall: retryInstall)
                return
            }
            if Self.linkRunsUnasked(link, setting: refreshLinksRunUnasked, isRunning: isRunning) {
                log("Link: \(link.logDescription). Not asking first, as set under Settings › Advanced.")
                SideloadedAppsManager.shared.refreshFromLink()
                return
            }
            pendingLink = link
            log("Link: \(link.logDescription). \(isRunning ? "It asks once this install ends." : "Waiting for the go-ahead.")")
        }
    }

    /// Answers the link popup: true downloads and installs the IPA, or imports
    /// the pairing file; false drops the link.
    @MainActor
    func answerLink(_ accept: Bool) {
        guard let link = pendingLink else { return }
        pendingLink = nil
        guard accept else {
            log("Link dismissed.")
            return
        }
        lastError = nil
        switch link {
        case .install(let url):
            installLinkedIPA(url)
        case .source(let url):
            sourceToAdd = url
        case .openWithJIT(let id):
            JITManager.shared.openFromLink(id)
        case .pairingFile(let file):
            do {
                try adoptPairingFile(file.data, kind: file.kind, name: file.displayName)
            } catch {
                lastError = L("Couldn't import %@: %@", file.displayName, error.localizedDescription)
                let reason = error as NSError
                lastErrorWithoutFileName = L("Couldn't import %@: %@", Self.fileNameMarker, "\(reason.domain) \(reason.code)")
                log("⛔️ Pairing import: couldn't keep the file (\(reason.domain) \(reason.code)).")
            }
        case .certificate(let cert):
            certificateToImport = CertificateImport(certificate: cert, retryInstall: false)
        case .signingIdentity(let pair):
            guard let info = pair.info, let password = pair.password else { return }
            do {
                try SigningIdentityStore.shared.add(p12: pair.p12, password: password,
                                                    profile: pair.profile, info: info)
                logImportedCertificate(info, from: pair.fromStore ? "sideinstaller.net" : "a link")
            } catch {
                let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                lastError = pair.fromStore ? L("Couldn't get your certificate from sideinstaller.net: %@", message)
                    : L("Couldn't import the certificate from that link: %@", message)
                log("⛔️ Link: \(lastError ?? "")")
            }
        case .refresh:
            SideloadedAppsManager.shared.refreshFromLink()
        }
    }

    /// Downloads the certificate of a sideinstaller.net order, then asks
    /// about it as about any certificate a link brings. The popup it shows
    /// meanwhile cancels it.
    @MainActor
    private func fetchStoreOrder(_ id: String) {
        storeOrderTask?.cancel()
        isFetchingStoreOrder = true
        // Never the order's id: it's all it takes to download the certificate.
        log("Link: a certificate bought on sideinstaller.net. Downloading it.")
        storeOrderTask = Task { @MainActor in
            do {
                let zip = try await CertificateStore.certificate(forOrder: id)
                try Task.checkCancellation()
                isFetchingStoreOrder = false
                log("Downloaded \(zip.p12Name) and \(zip.profileName) from sideinstaller.net.")
                readLinkedSigningIdentity(LinkedSigningIdentity(p12: zip.p12, profile: zip.profile,
                                                                passwords: zip.passwords, fromStore: true))
            } catch is CancellationError {
                log("Stopped downloading the certificate from sideinstaller.net.")
            } catch {
                isFetchingStoreOrder = false
                let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                let text = L("Couldn't get your certificate from sideinstaller.net: %@", message)
                log("⛔️ Link: \(text)")
                if !isRunning { lastError = ErrorHelp.explained(text) }
            }
        }
    }

    @MainActor
    private func cancelStoreOrder() {
        storeOrderTask?.cancel()
        storeOrderTask = nil
        isFetchingStoreOrder = false
    }

    /// Reads the certificate and profile a link carried, off the main thread,
    /// trying its passwords in turn, then asks whether to import them. A pair
    /// that can't sign is turned away, saying why.
    @MainActor
    private func readLinkedSigningIdentity(_ pair: LinkedSigningIdentity) {
        Task { @MainActor in
            let result = await Task.detached(priority: .userInitiated) { () -> Result<LinkedSigningIdentity, Error> in
                for password in pair.passwords {
                    do {
                        var read = pair
                        read.info = try SigningIdentityStore.inspect(p12: pair.p12, password: password,
                                                                     profile: pair.profile)
                        read.password = password
                        return .success(read)
                    } catch SigningIdentityError.wrongPassword {
                        continue
                    } catch {
                        return .failure(error)
                    }
                }
                return .failure(SigningIdentityError.wrongPassword)
            }.value
            switch result {
            case .success(let read):
                pendingLink = .signingIdentity(read)
                log("Link: \(DeepLink.signingIdentity(read).logDescription). \(isRunning ? "It asks once this install ends." : "Waiting for the go-ahead.")")
            case .failure(let error):
                let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                let text = pair.fromStore ? L("Couldn't get your certificate from sideinstaller.net: %@", message)
                    : L("Couldn't import the certificate from that link: %@", message)
                log("⛔️ Link: \(text)")
                if !isRunning { lastError = ErrorHelp.explained(text) }
            }
        }
    }

    /// Downloads the IPA at `url` as the custom build, then installs it signed
    /// with the Apple ID's certificate. Used by `sideinstaller://install` links
    /// (Sources too), which open the Customize sheet first, and the update
    /// banner, which installs SideInstaller as it is.
    @MainActor
    func installLinkedIPA(_ url: URL, customize: Bool = true) {
        guard !isRunning, !isImportingIPA else { return }
        lastError = nil
        installSource = .custom
        Task { @MainActor in
            // Installs only what the link brought: a failed download leaves
            // its error up instead of installing the previous import.
            guard await self.importCustomIPA(fromLink: url.absoluteString) else { return }
            self.runOneClick(customize: customize)
        }
    }

    /// True unless SideStore is known to be missing (see `appPresence`).
    /// Opening it reports when it isn't there.
    var sideStoreInstalled: Bool {
        mayBeInstalled(scheme: "sidestore")
    }

    /// True when “Use SideStore's certificate” has somewhere to get it: SideStore
    /// is on this iPhone, or SideInstaller runs inside LiveContainer, which
    /// keeps SideStore's certificate itself (`LiveContainerCertificate`).
    var canUseSideStoreCertificate: Bool {
        Self.runsInLiveContainer || sideStoreInstalled
    }

    /// True unless LiveContainer is known to be missing (see `appPresence`).
    /// Opening it reports when it isn't there.
    var liveContainerInstalled: Bool {
        mayBeInstalled(scheme: "livecontainer")
    }

    /// Bumped each time SideInstaller comes back to the front. Apps installed
    /// or deleted meanwhile aren't observed, so what looks them up reads this
    /// first, and the views showing it redraw then.
    private(set) var foregroundVisits = 0

    /// True unless the app opening `scheme://` links is known to be missing,
    /// read again each time SideInstaller is back in front.
    private func mayBeInstalled(scheme: String) -> Bool {
        _ = foregroundVisits
        return Self.appPresence(scheme: scheme) != .missing
    }

    // Is another app installed?
    //
    // `canOpenURL` only answers for the schemes listed under
    // `LSApplicationQueriesSchemes` in the Info.plist of the app this process
    // really is, and says false for every other one. Inside LiveContainer
    // that's LiveContainer's Info.plist, not ours, the same trap as the Bonjour
    // types in issue #38. It lists sidestore and livecontainer but not
    // localdevvpn, so there LocalDevVPN always read as missing (issue #69).

    enum AppPresence { case installed, missing, unknown }

    /// Whether an app that opens `scheme://` links is installed, as far as
    /// `canOpenURL` can tell. `.unknown` when it isn't allowed to ask.
    static func appPresence(scheme: String) -> AppPresence {
        guard let url = URL(string: "\(scheme)://") else { return .unknown }
        if UIApplication.shared.canOpenURL(url) { return .installed }
        return queryableSchemes?.contains(scheme.lowercased()) == true ? .missing : .unknown
    }

    /// The schemes `canOpenURL` answers for, or nil when they can't be read.
    /// LiveContainer swaps `Bundle.main` for the guest's bundle and keeps its
    /// own as `UserDefaults.lcMainBundle`.
    private static let queryableSchemes: Set<String>? = {
        let host: Bundle
        if getenv("LC_HOME_PATH") == nil {
            host = .main
        } else if let liveContainer = liveContainerBundle() {
            host = liveContainer
        } else {
            return nil
        }
        let schemes = host.object(forInfoDictionaryKey: "LSApplicationQueriesSchemes") as? [String] ?? []
        return Set(schemes.map { $0.lowercased() })
    }()

    /// LiveContainer's name on the Home Screen, which the Files app gives its
    /// folder too; nil outside LiveContainer.
    static var liveContainerName: String? {
        guard runsInLiveContainer, let bundle = liveContainerBundle() else { return nil }
        return bundle.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
            ?? bundle.object(forInfoDictionaryKey: "CFBundleName") as? String
    }

    /// The bundle ID of the LiveContainer SideInstaller runs in; nil outside
    /// LiveContainer.
    static var liveContainerBundleID: String? {
        runsInLiveContainer ? liveContainerBundle()?.bundleIdentifier : nil
    }

    /// LiveContainer's own bundle, from the `+[NSUserDefaults lcMainBundle]`
    /// it adds for the guest app.
    private static func liveContainerBundle() -> Bundle? {
        let selector = NSSelectorFromString("lcMainBundle")
        let defaults = UserDefaults.self as AnyObject
        guard defaults.responds(to: selector) else { return nil }
        return defaults.perform(selector)?.takeUnretainedValue() as? Bundle
    }

    /// Opens `livecontainer://install?url=`, which has LiveContainer download
    /// the IPA and install it inside itself. LiveContainer asks before
    /// replacing an app with the same bundle ID.
    @MainActor
    func installInLiveContainer(_ ipa: URL) {
        guard let url = LiveContainerInstall.link(for: ipa) else { return }
        lastError = nil
        log("Asking LiveContainer to install \(ipa.lastPathComponent) …")
        UIApplication.shared.open(url) { opened in
            Task { @MainActor in
                guard !opened else { return }
                self.lastError = ErrorHelp.explained(L("LiveContainer isn't installed on this iPhone."))
                self.log("⛔️ LiveContainer: \(self.lastError ?? "")")
            }
        }
    }

    /// True when “Get it from SideStore” has somewhere to get the pairing file:
    /// SideStore is on this iPhone, or, inside LiveContainer, LiveContainer
    /// carries the built-in SideStore whose file is read instead. A SideStore
    /// installed on its own can't hand its file to a LiveContainer guest.
    var canGetSideStorePairing: Bool {
        _ = foregroundVisits
        return Self.runsInLiveContainer
            ? LiveContainerSideStorePairing.hasBuiltInSideStore != false
            : sideStoreInstalled
    }

    /// Opens SideStore, which sends back the pairing file it has as a
    /// `sideinstaller://pairingFile` link. That link asks before importing.
    /// Inside LiveContainer, which the link can't reach, the pairing file the
    /// built-in SideStore keeps is read instead, and the same popup asks.
    @MainActor
    func requestSideStorePairing() {
        if Self.runsInLiveContainer {
            offerBuiltInSideStorePairing()
            return
        }
        guard let url = URL(string: "sidestore://pairing?urlname=\(DeepLink.scheme)") else { return }
        lastError = nil
        sideStorePairingRequestedAt = Date()
        log("Asking SideStore for its pairing file …")
        UIApplication.shared.open(url) { opened in
            Task { @MainActor in
                guard !opened else { return }
                self.sideStorePairingRequestedAt = nil
                self.lastError = ErrorHelp.explained(L("SideStore isn't installed on this iPhone, so there's no pairing file to get from it."))
                self.log("⛔️ Pairing import: \(self.lastError ?? "")")
            }
        }
    }

    /// Puts up the link popup with the pairing file LiveContainer's built-in
    /// SideStore keeps (see `LiveContainerSideStorePairing`), or says what to
    /// do when there's none to be had.
    @MainActor
    private func offerBuiltInSideStorePairing() {
        lastError = nil
        log("Pairing import: inside LiveContainer, SideStore can't send its pairing file back, so SideInstaller reads the one LiveContainer's built-in SideStore keeps.")
        switch LiveContainerSideStorePairing.find(log: { self.log($0) }) {
        case let .found(file, from: names):
            let link = DeepLink.pairingFile(file)
            pendingLink = link
            log("Pairing import: \(link.logDescription), from \(names.joined(separator: " + ")). Waiting for the go-ahead.")
        case .unreachable:
            lastError = ErrorHelp.explained(L("In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made."))
            log("⛔️ Pairing import: \(lastError ?? "")")
        case .notFound:
            lastError = ErrorHelp.explained(L("Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here."))
            log("⛔️ Pairing import: \(lastError ?? "")")
        }
    }

    /// Opens SideStore, which asks whether to export its certificate and sends
    /// it back as a `sideinstaller://certificate` link. `retryInstall` runs the
    /// install again once the certificate is in. Calls `failed` when SideStore
    /// can't be opened, and `unanswered` when the user comes back from it
    /// without a certificate.
    @MainActor
    func requestSideStoreCertificate(retryInstall: Bool, failed: @escaping @MainActor () -> Void,
                                     unanswered: @escaping @MainActor () -> Void) {
        // SideStore takes the template percent-decoded, so all of it is encoded.
        let template = DeepLink.certificateCallbackTemplate
            .addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? ""
        guard let url = URL(string: "sidestore://certificate?callback_template=\(template)") else { return }
        sideStoreCertificateRequest = SideStoreCertificateRequest(retryInstall: retryInstall,
                                                                  unanswered: unanswered)
        log("Asking SideStore for its certificate …")
        UIApplication.shared.open(url) { opened in
            Task { @MainActor in
                guard !opened else { return }
                self.sideStoreCertificateRequest = nil
                failed()
            }
        }
    }

    /// Says so when the user is back from SideStore and it sent no certificate.
    /// One nobody has signed in to has none: it tells the user on its own
    /// screen and sends nothing, so coming back without a link is all there is
    /// to go by here.
    @MainActor
    private func noticeMissingSideStoreCertificate() async {
        guard let request = sideStoreCertificateRequest, let unanswered = request.unanswered,
              Date().timeIntervalSince(request.at) < Self.sideStoreReplyWindow else { return }
        // The link comes in as SideInstaller gets to the front. It can also be
        // in front for a moment on the way to SideStore, once iOS has asked
        // whether to open it.
        let visit = foregroundVisits
        try? await Task.sleep(for: .seconds(1))
        guard visit == foregroundVisits, UIApplication.shared.applicationState == .active,
              sideStoreCertificateRequest?.at == request.at else { return }
        sideStoreCertificateRequest?.unanswered = nil
        if request.retryInstall { sideStoreSentNoCertificate = true }
        unanswered()
    }

    /// Forget that the pairing file was imported, once a fresh one has been
    /// paired on this iPhone and overwritten it.
    @MainActor
    func clearImportedPairingMark() {
        importedPairingName = nil
        UserDefaults.standard.removeObject(forKey: Engine.importedPairingNameKey)
    }

    /// Reads a picked file while holding its security-scoped access.
    private static func readImport(from url: URL) throws -> Data {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }
        return try Data(contentsOf: url)
    }

    /// List the supported pairing-target apps installed on the device.
    @MainActor
    func installedPairingTargets() async throws -> [InstalledPairingTarget] {
        try await ensurePairingConnection()
        let apps = try await onDeviceQueue { try self.connection.installedApps() }
        let targets = PairingTargets.match(installed: apps)
        log("Pairing: \(targets.count) supported app(s) installed\(targets.isEmpty ? "." : ": \(targets.map(\.name).joined(separator: ", "))")")
        return targets
    }

    /// Write the current pairing file into one installed target app's container.
    @MainActor
    func installPairing(into target: InstalledPairingTarget) async throws {
        try await ensurePairingConnection()
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        let udid = deviceUDID
        try await onDeviceQueue {
            let placement = try self.resolvePlacement(rpPairingPath: path, udid: udid)
            try self.performInstallPairing(target: target, placementPath: placement, udid: udid)
        }
    }

    /// Write the pairing file into every scanned target, as iLoader's
    /// "Place In All Apps" does. Connects once, then writes each in turn.
    @MainActor
    func installPairing(intoAll targets: [InstalledPairingTarget]) async throws {
        try await ensurePairingConnection()
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        let udid = deviceUDID
        // Resolved once for the whole run: minting the lockdown record can ask
        // the user to tap Trust, and every app is handed the same file anyway.
        let placement = try await onDeviceQueue {
            try self.resolvePlacement(rpPairingPath: path, udid: udid)
        }
        var written: [String] = [], failures: [String] = []
        for target in targets {
            let title = PairingTargets.title(of: target, among: targets)
            do {
                try await onDeviceQueue {
                    try self.performInstallPairing(target: target, placementPath: placement, udid: udid)
                }
                written.append(title)
            } catch {
                // One app refusing the write shouldn't cost the rest.
                log("⚠️ Couldn't write into \(title) (\(short(error))).")
                failures.append(title)
            }
        }
        guard failures.isEmpty else {
            let failed = failures.joined(separator: ", ")
            guard !written.isEmpty else { throw EngineError.message(L("Couldn't write into %@.", failed)) }
            throw EngineError.message(L("Couldn't write into %@. The pairing file went into %@.",
                                        failed, written.joined(separator: ", ")))
        }
    }

    /// Bring up the device link for a standalone pairing operation, always with
    /// a fresh tunnel: `isConnected` still reads true after iOS tears one down.
    @MainActor
    private func ensurePairingConnection() async throws {
        try await ensureReachable()
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        guard fileExistsNonEmpty(path) else {
            throw EngineError.message(canSelfPair
                ? L("No pairing file yet — tap “Generate pairing file” first.")
                : L("No pairing file yet — tap “Import pairing file” first."))
        }
        pairingFilePath = path
        let device = try await openDeviceLink { ip in try self.performConnect(ip: ip, pairingPath: path) }
        deviceSummary = device.summary
        deviceUDID = device.udid
        deviceName = device.name
        pairingStatus = L("connected")
    }

    /// Opens the device link with `connect`, which is handed Device IP.
    ///
    /// This is where the backup connection comes in. While the direct route is
    /// there, nothing has asked for the loopback (`ensureReachable`,
    /// `ensureNetwork`). When it didn't get through and the loopback isn't on,
    /// it's asked for now and the link is dialled once more: a run waits for it
    /// at `step`, its checklist row; a page starts LocalDevVPN when that's set,
    /// or says what to do. A page's own quiet attempt just fails.
    @MainActor
    private func openDeviceLink<T>(holding step: Step? = nil,
                                   _ connect: @escaping (_ deviceIP: String) throws -> T) async throws -> T {
        let direct = directConnectionAvailable
        do {
            return try await dialDeviceLink(connect)
        } catch let error as DeviceConnection.TunnelError where error.neverReachedDevice {
            guard step != nil || MobileDataAction.current != nil,
                  await !loopbackWorks() else { throw error }
            log("This iPhone wasn't reached\(direct ? " directly" : ""), and the backup connection isn't on.")
            refreshNetworkStatus()
            if let step {
                try await ensureNetwork(holding: step, direct: !direct)
            } else {
                try await ensureLoopback()
            }
            return try await dialDeviceLink(connect)
        }
    }

    /// Dials the device link with `connect`, which opens a tunnel, or reuses
    /// the one Mobile Data Mode kept (`DeviceConnection.keepsOpenTunnel`), on
    /// the device queue. On mobile data alone a new tunnel through the loopback
    /// needs Airplane Mode, which `MobileDataMode.prepareNewTunnel` asks for
    /// first, unless one is kept already or the direct route is there; when the
    /// dial is refused all the same, because the kept tunnel had closed,
    /// Airplane Mode went off too soon or the direct route didn't open, it asks
    /// then and dials once more.
    @MainActor
    private func dialDeviceLink<T>(_ connect: @escaping (_ deviceIP: String) throws -> T) async throws -> T {
        let mode = MobileDataMode.shared
        let ip = deviceHost
        // A kept tunnel is tried first, inside `connect`. On Wi-Fi this turns
        // Mobile Data Mode off, and the tunnel opens the usual way.
        if !(mode.isOn && connection.isConnected && !NetworkStatus.links().wifi) {
            try await mode.prepareNewTunnel()
        }
        do {
            let result = try await onDeviceQueue { try connect(ip) }
            mode.dialEnded(opened: true)
            return result
        } catch let error as DeviceConnection.TunnelError where error.refusedOnMobileData {
            mode.dialEnded(opened: false)
            // Only with the mode on was a tunnel kept that can have closed.
            guard try await mode.prepareNewTunnel(again: mode.isOn, directFailed: true) else { throw error }
            do {
                let result = try await onDeviceQueue { try connect(ip) }
                mode.dialEnded(opened: true)
                return result
            } catch {
                mode.dialEnded(opened: false)
                throw error
            }
        } catch {
            mode.dialEnded(opened: false)
            throw error
        }
    }

    /// Write the resolved pairing file into `target`'s Documents, verifying
    /// the read-back.
    private func performInstallPairing(target: InstalledPairingTarget, placementPath: String,
                                       udid: String?) throws {
        guard connection.isConnected else { throw EngineError.message(L("Device link dropped — reconnect.")) }
        let bundleID = target.bundleID
        if target.app.takesRemoteRecordOnly {
            let handed = try target.name == ARMSX3PairingHandoff.appName
                ? handOffARMSX3Pairing(placementPath: placementPath, bundleID: bundleID)
                : handOffMadeiraPairing(placementPath: placementPath, bundleID: bundleID)
            guard handed else {
                throw EngineError.message(L("This pairing file has no RPPairing record, the only kind %@ reads.", target.name))
            }
            return
        }
        log("Writing pairing file into \(bundleID) /Documents/\(target.remoteRelativePath) …")
        let written = try connection.writePairingFile(intoBundleID: bundleID,
                                                       remoteRelativePath: target.remoteRelativePath,
                                                       pairingFilePath: placementPath)
        log("Pairing file written into \(bundleID) and read-back VERIFIED (\(written) bytes).")
        if let home = target.app.sideStoreHome {
            handOffSplitPairing(placementPath: placementPath, bundleID: bundleID,
                                appName: target.name, home: home, udid: udid)
            // iOS caches an app's settings once it has run and ignores the
            // edited file until the app is reinstalled or the iPhone restarts.
            log("If \(target.name) has been opened since it was installed, it picks up these settings once it's reinstalled or this iPhone restarts.")
        }
    }

    /// Hands the pairing to SideStore the way nightly 0.7.0-20260920 and later
    /// read it (see `SideStorePairingHandoff`): one file per protocol, plus the
    /// two settings its own import writes. Older builds read `ALTPairingFile`,
    /// written just before, so failures here only log. Runs on `deviceQueue`.
    private func handOffSplitPairing(placementPath: String, bundleID: String,
                                     appName: String, home: SideStoreHome, udid: String?) {
        do {
            let records = try SideStorePairingHandoff.split(
                Data(contentsOf: URL(fileURLWithPath: placementPath)), udid: udid)
            if !records.missingLockdownKeys.isEmpty {
                log("⚠️ The lockdown record lacks \(records.missingLockdownKeys.joined(separator: ", ")), which newer SideStore builds require — leaving it out of their files.")
            }
            guard let active = records.activeProtocol else {
                log("⚠️ Nothing in the pairing file that newer \(appName) builds can load.")
                return
            }
            for (name, data) in [(SideStorePairingHandoff.lockdownFileName, records.lockdown),
                                 (SideStorePairingHandoff.remoteFileName, records.remote)] {
                guard let data else { continue }
                let rel = home.documentsPrefix + name
                let written = try connection.writeFile(intoBundleID: bundleID,
                                                       remoteRelativePath: rel, data: data)
                log("Wrote /Documents/\(rel) into \(appName) (\(written) bytes, read-back VERIFIED).")
            }
            let prefsPath = home.preferencesPath(hostBundleID: bundleID)
            try connection.updatePlist(inBundleID: bundleID, containerPath: prefsPath) { prefs in
                SideStorePairingHandoff.applySettings(to: &prefs, activeProtocol: active)
            }
            log("Set \(appName) to load its \(active) pairing file (/\(prefsPath)), as its own import does.")
        } catch {
            log("⚠️ Couldn't hand \(appName) its pairing in the newer format (\(short(error))). SideStore nightlies from 20 September 2026 on may ask for the pairing file; older builds are set.")
        }
    }

    /// Sets SideStore up to sign in the way its users got past Apple's -80046
    /// and HTTP 503s (`SideStoreAnisetteHandoff`). After the install, as
    /// `handOffSplitPairing`; failures only log. Runs on `deviceQueue`.
    private func handOffSideStoreAnisette(bundleID: String, appName: String, home: SideStoreHome,
                                          accountConfig: String?) {
        let prefsPath = home.preferencesPath(hostBundleID: bundleID)
        let failsOver = signedAppPath.flatMap(sideStoreExecutablePath)
            .map(SideStoreAnisetteHandoff.hasSafeSignInFailover) ?? false
        do {
            var changes: [String] = []
            try connection.updatePlist(inBundleID: bundleID, containerPath: prefsPath) { prefs in
                changes = SideStoreAnisetteHandoff.applySettings(
                    to: &prefs,
                    accountConfig: accountConfig,
                    hasSafeSignInFailover: failsOver
                )
            }
            guard !changes.isEmpty else { return }
            log("Set \(appName)'s anisette the way SideStore's users get past Apple's -80046, -29004 and HTTP 503s: \(changes.joined(separator: ", ")) (/\(prefsPath)).")
            // -22410 after a change of client info, and -29004 with an identity
            // Apple has refused, until it's made again; unticking would put
            // back the default, which gets 503s.
            log("If \(appName)'s own sign-in still fails (-22410, -29004, -45061), open its Settings › User Customizations: save \(SideStoreAnisetteHandoff.serialNumber) as the serial number under Client Configuration if there's none, use Reset adi.pb with “Keep header customizations” ticked, then sign in again.")
        } catch {
            log("⚠️ Couldn't set \(appName)'s anisette settings (\(short(error))). If its sign-in fails with -80046 or HTTP 503, turn off \(SideStoreAnisetteHandoff.settingsToTurnOff(hasSafeSignInFailover: failsOver)) in its settings, pick “SideStore (New)”, and set its client info to say “Mac OS X” where it says “macOS”. If it fails with -29004, save \(SideStoreAnisetteHandoff.serialNumber) as its serial number and reset adi.pb.")
        }
    }

    /// The file to hand over, once the RPPairing record it's built from is known
    /// to be there. Runs on `deviceQueue`.
    private func resolvePlacement(rpPairingPath: String, udid: String?) throws -> String {
        guard FileManager.default.fileExists(atPath: rpPairingPath), fileSize(rpPairingPath) > 0 else {
            throw EngineError.message(Engine.deviceCanSelfPair
                ? L("Pairing file missing — generate it first.")
                : L("Pairing file missing — import it first."))
        }
        return placementPairingFile(rpPairingPath: rpPairingPath, udid: udid)
    }

    // MARK: - Sideloaded apps tab

    /// Installed apps and all provisioning profiles on the device, fetched
    /// together so the caller can match each app to its profile.
    @MainActor
    func sideloadedAppInventory() async throws -> (apps: [[String: Any]], profiles: [Data]) {
        try await ensurePairingConnection()
        let apps = try await onDeviceQueue { try self.connection.installedAppPlists() }
        let profiles = try await onDeviceQueue { try self.connection.provisioningProfiles() }
        log("Apps: \(apps.count) installed, \(profiles.count) provisioning profile(s) on the device.")
        return (apps, profiles)
    }

    // MARK: Refreshing what's already installed
    //
    // Free provisioning profiles expire after seven days. A refresh installs a
    // new one for the app or, where that can't do, re-signs the app and installs
    // it over itself, reusing the pipeline's sign and install steps without
    // touching the one-click checklist.

    /// Prepares for a refresh: checks iOS and credentials, opens the device link
    /// (which provides the UDID for signing), and signs in, to `account` when
    /// that isn't the Apple ID in use.
    @MainActor
    func prepareRefresh(account: SavedAccount? = nil) async throws {
        guard osSupported else {
            throw EngineError.message(L("iOS %@ isn't supported — SideInstaller needs iOS %@ or later.",
                                        osVersionText, Engine.minimumTunnelOSText))
        }
        // Signing with an imported certificate needs neither the Apple ID nor
        // the internet.
        if let imported = SigningIdentityStore.shared.selected {
            refreshIdentity = try usableIdentity(imported)
            try await ensurePairingConnection()
            log("Refreshing with your certificate \(imported.info.certificate.name) and the profile “\(imported.info.profile.name)”: no Apple ID sign-in.")
            return
        }
        refreshIdentity = nil
        guard account != nil || (!normalizedAppleID.isEmpty && !applePassword.isEmpty) else {
            throw EngineError.message(L("No Apple ID saved. Add one in Settings › Account."))
        }
        try await ensurePairingConnection()
        try await MobileDataMode.shared.requireInternet(.signIn)
        try await signIn(updatingChecklist: false, purpose: .refresh, account: account)
    }

    /// Deletes the app installed as `bundleID`, its data with it.
    @MainActor
    func deleteApp(bundleID: String, name: String) async throws {
        log("=== Deleting \(name) (\(bundleID)) ===")
        try await ensurePairingConnection()
        try await onDeviceQueue { try self.connection.uninstallApp(bundleID: bundleID) }
        InstalledAppsLedger.forget(bundleID)
        SourceReleaseLedger.forget(bundleID)
        InstalledBuildLedger.forget(bundleID)
        log("Deleted \(name).")
    }

    /// Removes the provisioning profiles of `teamID`, a free one, that a newer
    /// one on the iPhone stands in for whole (`ProfileRefresh.superseded`). iOS
    /// keeps each until it runs out, and dozens of them make Settings › General
    /// › VPN & Device Management slow to open. What fails is only logged.
    @MainActor
    func removeSupersededProfiles(teamID: String?) async {
        guard let teamID, !teamID.isEmpty else { return }
        do {
            try await onDeviceQueue { try self.removeSupersededProfiles(teamID: teamID, on: self.connection) }
        } catch {
            log("⚠️ Couldn't remove old provisioning profiles: \(short(error))")
        }
    }

    /// The same on the device `connection` is open to, blocking.
    func removeSupersededProfiles(teamID: String, on connection: DeviceConnection) throws {
        guard connection.isConnected else { return }
        let profiles = try connection.provisioningProfiles().compactMap(ProvisioningProfile.init(data:))
        let old = ProfileRefresh.superseded(profiles, teamID: teamID)
        for profile in old { try connection.removeProvisioningProfile(uuid: profile.uuid) }
        if !old.isEmpty { log("Removed \(old.count) old provisioning profile(s) that newer ones replaced.") }
    }

    /// Refreshes one app. With Refresh with profiles only on, and `installed`
    /// saying what the device has of the app, a new provisioning profile is all
    /// that is installed where that is safe (`refreshProfileOnly`).
    ///
    /// Otherwise re-signs `ipaPath` (issuing a new provisioning profile) and
    /// installs it over the existing copy. Bundle ID, team and certificate are
    /// unchanged, so installd treats it as an upgrade and app data is kept.
    ///
    /// With no `ipaPath`, no IPA here is known to be the app's, and another
    /// build with its bundle ID would replace it: it gets a new profile,
    /// whatever the setting. Where that can't do, its IPA is downloaded again,
    /// if a source still has it. `isUpdate` signs and installs `ipaPath`
    /// whatever is installed.
    ///
    /// Its Apple Watch app goes along, once it has few days left or when the app
    /// is signed again: `onWatch` hears what that has come to. Returns what went
    /// wrong with it.
    @MainActor
    @discardableResult
    func refreshInstalledApp(named name: String, bundleID: String, ipaPath: String?,
                             installed: SideloadedAppStatus? = nil, isUpdate: Bool = false,
                             onWatch: @escaping @MainActor (WatchApp.Step) -> Void = { _ in }) async throws -> String? {
        var ipaPath = ipaPath
        let identity = refreshIdentity
        guard identity != nil || signedInAs != nil else { throw EngineError.message(L("Not signed in.")) }
        let udid = deviceUDID ?? ""
        // How it was signed, so that it's signed the same way again.
        let signing = InstalledBuildLedger.all()[bundleID].flatMap { build in
            installed.map { build.signing(of: $0.app.facts) } ?? build.signing
        }
        log("=== Refreshing \(name) \(ipaPath.map { "from " + ($0 as NSString).lastPathComponent } ?? "without its IPA") ===")
        let path = pairingFilePath ?? PairingController.pairingFilePath()
        // The app before this one may have needed Airplane Mode again.
        if identity == nil { try await MobileDataMode.shared.requireInternet(.signing) }
        if identity == nil, !isUpdate, profileOnlyRefresh || ipaPath == nil, let installed {
            switch try await refreshProfileOnly(installed, signing: signing, named: name, ipaPath: ipaPath,
                                                on: thisIPhone(udid: udid, pairingFilePath: path)) {
            case .refreshed:
                guard let signing, WatchApp.isDue(signing) else { return nil }
                return await refreshWatchApp(of: installed, signing: signing, named: name, ipaPath: ipaPath,
                                             pairingFilePath: path, onWatch: onWatch)
            case .fullRefresh(let reason, let usedDeviceLink, let error):
                if ipaPath == nil {
                    log("\(name) can't be refreshed with a profile only (\(reason)), and no IPA here is known to be its own.")
                    // What failed may work the next time; signing the app
                    // again is for when it can't.
                    if let error { throw error }
                } else {
                    log("\(name) can't be refreshed with a profile only (\(reason)): signing and installing it again.")
                }
                // The device link may have needed Airplane Mode.
                if usedDeviceLink { try await MobileDataMode.shared.requireInternet(.signing) }
            }
        }
        if ipaPath == nil, let installed {
            ipaPath = try await fetchMissingIPA(of: installed, signing: signing, named: name)?.path
        }
        guard let ipaPath else {
            throw EngineError.message(L("%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.",
                                        name))
        }
        // Without its Watch app the one on the Watch would go.
        let watches = identity == nil ? await pairedWatches(for: signing, pairingFilePath: path) : []
        replacesItself = bundleID == Bundle.main.bundleIdentifier
        var isInstalled = false
        defer { if replacesItself, !isInstalled { replacementFailed() } }
        let signed: String
        var signedApp: SignedApp?
        var newSigning = signing
        do {
            if let identity {
                guard signing?.copy == nil else { throw Self.copiesNeedAppleID }
                signed = try await onSignQueue { try self.performSign(with: identity, ipa: ipaPath, udid: udid) }
            } else {
                let app = try await signAgain(ipaPath, as: bundleID, signing: signing, watches: watches,
                                              pairingFilePath: path)
                signed = app.path
                signedApp = app
                newSigning = await Self.signing(ofAppIn: URL(fileURLWithPath: ipaPath), as: app, before: signing)
                if !watches.isEmpty { newSigning?.watchUntil = app.hasWatchApp ? WatchApp.notThereYet : nil }
            }
        } catch EngineError.certExists {
            // Don't set `certConflict`: its retry button starts a full install
            // from the Install tab. Point to the Certificates page instead.
            throw EngineError.message(Self.certExistsOnRefresh)
        }
        defer { Self.discardUnpackedApp(at: signed) }
        installProgress = 0
        let ipa = URL(fileURLWithPath: ipaPath)
        let build = await Self.installedBuild(signedAt: signed, from: ipa, signing: newSigning)
        // As in `install`: nothing after it runs once it replaces itself.
        if replacesItself {
            SourceReleaseLedger.recordInstall(bundleID, from: ipa, flush: true)
            InstalledBuildLedger.record(bundleID, build, flush: true)
        }
        // iOS may drop the tunnel during signing and `isConnected` doesn't
        // detect it, so reconnect first (same as install).
        try await openDeviceLink { ip in try self.connection.connect(deviceIP: ip, pairingFilePath: path) }
        do {
            try await onDeviceQueue { [replacesItself] in
                guard self.connection.isConnected else { throw EngineError.message(L("Device link dropped — reconnect.")) }
                try self.connection.installSignedApp(bundlePath: signed,
                                                     uploaded: replacesItself ? Self.aboutToBeReplaced : nil)
            }
        } catch where Self.isRefusedCertificate(String(describing: error)) {
            log("installd refused the certificate: \(error)")
            throw identity.map(Self.refusedCertificate) ?? EngineError.certRefused
        } catch where Self.isBannedProfile(String(describing: error)) {
            log("installd refused the provisioning profile: \(error)")
            throw Self.bannedProfile(of: identity)
        }
        isInstalled = true
        // The IPA may be a newer download than the copy it replaced.
        SourceReleaseLedger.recordInstall(bundleID, from: ipa)
        InstalledBuildLedger.record(bundleID, build)
        installProgress = 1
        if let identity {
            log("\(name) refreshed with your certificate, good until \(identity.info.expires.formatted(.iso8601.year().month().day())).")
        } else {
            log("\(name) refreshed — its seven days start again now.")
        }
        guard let signedApp, signedApp.hasWatchApp else { return nil }
        let sent = await sendWatchApp(of: signedApp, named: name, told: onWatch)
        InstalledBuildLedger.recordWatchApp(of: bundleID, until: sent.until)
        return sent.note
    }

    private static var certExistsOnRefresh: String {
        L("Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.")
    }

    /// Signs the app installed as `bundleID` from the IPA at `ipaPath`, as
    /// `signing` says it was, for `watches` when it has a Watch app.
    @MainActor
    private func signAgain(_ ipaPath: String, as bundleID: String, signing: AppSigning?, watches: [String],
                           pairingFilePath path: String) async throws -> SignedApp {
        let signAs = signing?.again(bundleID, watches: watches) ?? SignAs()
        let copy = signing?.copy, team = signedInTeamID ?? ""
        let udid = deviceUDID ?? "", device = deviceName ?? ""
        return try await withAppleSession {
            try self.performSign(session: $0, ipa: ipaPath, udid: udid, deviceName: device, pairingFilePath: path,
                                 forMadeira: Self.isMadeira(ipaPath: ipaPath), as: signAs, copy: copy, team: team)
        }
    }

    /// The Apple Watches an app signed as `signing` goes onto, read on a link
    /// opened anew: iOS drops an idle one.
    @MainActor
    private func pairedWatches(for signing: AppSigning?, pairingFilePath path: String) async -> [String] {
        guard signing?.watchUntil != nil else { return [] }
        _ = try? await openDeviceLink { ip in try self.connection.connect(deviceIP: ip, pairingFilePath: path) }
        return await pairedWatches()
    }

    /// Signs the Apple Watch app of `installed` again and sends that alone to
    /// the Watch: watchOS takes no new profile without the app. The app on this
    /// iPhone, refreshed already, stays as it is. Returns what went wrong.
    @MainActor
    private func refreshWatchApp(of installed: SideloadedAppStatus, signing: AppSigning, named name: String,
                                 ipaPath: String?, pairingFilePath path: String,
                                 onWatch: @escaping @MainActor (WatchApp.Step) -> Void) async -> String? {
        let watches = await pairedWatches(for: signing, pairingFilePath: path)
        guard !watches.isEmpty else { return nil }
        let bundleID = installed.app.bundleID
        do {
            // The device link may have needed Airplane Mode.
            try await MobileDataMode.shared.requireInternet(.signing)
            var ipaPath = ipaPath
            if ipaPath == nil { ipaPath = try await fetchMissingIPA(of: installed, signing: signing, named: name)?.path }
            guard let ipaPath else { throw EngineError.message(L("SideInstaller doesn't have its IPA any more.")) }
            log("\(name)'s Apple Watch app is due: signing it again.")
            let app = try await signAgain(ipaPath, as: bundleID, signing: signing, watches: watches, pairingFilePath: path)
            defer { Self.discardUnpackedApp(at: app.path) }
            guard app.hasWatchApp else {
                InstalledBuildLedger.recordWatchApp(of: bundleID, until: nil)
                return nil
            }
            try await openDeviceLink { ip in try self.connection.connect(deviceIP: ip, pairingFilePath: path) }
            let sent = await sendWatchApp(of: app, named: name, isAlone: true, told: onWatch)
            InstalledBuildLedger.recordWatchApp(of: bundleID, until: sent.until)
            return sent.note
        } catch is CancellationError {
            return nil
        } catch {
            let why = if case EngineError.certExists = error { Self.certExistsOnRefresh } else { Self.logText(for: error) }
            log("⚠️ \(name)'s Apple Watch app wasn't refreshed: \(why)")
            return L("Its Apple Watch app wasn't refreshed: %@", why)
        }
    }

    /// What to note of `app`, signed from `ipa` in place of one signed as
    /// `before` says, or from before that was noted. Nil when the IPA can't be
    /// read.
    private static func signing(ofAppIn ipa: URL, as app: SignedApp, before: AppSigning?) async -> AppSigning? {
        await Task.detached(priority: .userInitiated) {
            guard let info = IPALibrary.appInfo(at: ipa) else { return before }
            let installs = IPACustomizationStore.forInstall(of: ipa)
                .effectiveInfo(of: info, ipa: ipa, copy: before?.copy)
            return AppSigning(original: info.bundleID, bundleID: installs.bundleID, ownIDs: app.ownIDs,
                              appGroups: app.appGroups, copy: before?.copy, watchUntil: before?.watchUntil)
        }.value
    }

    // MARK: Refreshing with a profile only
    //
    // An installed app keeps running as long as the device holds a profile
    // that covers it, so a refresh needs no more than a new profile from Apple,
    // installed through misagent: a few kilobytes, where signing and installing
    // the app again takes two to three times its size in free space. It is only
    // done where the new profile is known to stand in for the old one
    // (`ProfileRefresh`); anything else, and any error, leaves the app to the
    // full refresh.

    /// The device whose app a new profile refreshes: this iPhone, or an Apple TV.
    struct ProfileTarget {
        let udid: String
        /// tvOS takes profiles of its own only.
        var isAppleTV = false
        /// Where the Customize choices for the IPA there are kept.
        let store: (URL) -> IPACustomizationStore
        /// Opens the device link anew, as iOS may drop an idle one, and runs
        /// that on it.
        let link: @MainActor (@escaping (DeviceConnection) throws -> [Data]) async throws -> [Data]
    }

    @MainActor
    private func thisIPhone(udid: String, pairingFilePath path: String) -> ProfileTarget {
        ProfileTarget(udid: udid, store: { .forInstall(of: $0) }) { work in
            try await self.openDeviceLink { ip in try self.connection.connect(deviceIP: ip, pairingFilePath: path) }
            return try await self.onDeviceQueue {
                guard self.connection.isConnected else { throw EngineError.message(L("Device link dropped — reconnect.")) }
                return try work(self.connection)
            }
        }
    }

    /// How a refresh by profile alone ended.
    enum ProfileRefreshOutcome {
        /// `until` is when the first of the new profiles runs out.
        case refreshed(until: Date?)
        /// The app is to be signed and installed again, and why, for the log.
        /// `usedDeviceLink` is set once the device link was opened for it, and
        /// `error` when something went wrong rather than being ruled out.
        case fullRefresh(reason: String, usedDeviceLink: Bool, error: Error? = nil)
    }

    /// Refreshes `installed` by installing a new provisioning profile for it,
    /// leaving the app itself as it is. Throws only when the user stops it.
    @MainActor
    func refreshProfileOnly(_ installed: SideloadedAppStatus, signing: AppSigning?, named name: String,
                            ipaPath: String?, on device: ProfileTarget) async throws -> ProfileRefreshOutcome {
        // The IPA is read off the main thread.
        let ipa = await Task.detached(priority: .userInitiated) {
            ipaPath.map { path -> ProfileRefresh.IPAState in
                let ipa = URL(fileURLWithPath: path)
                return ProfileRefresh.IPAState(
                    version: IPALibrary.appInfo(at: ipa)?.version,
                    isCustomized: device.store(ipa).applicable(to: ipa, copy: signing?.copy) != nil)
            }
        }.value
        let extensionIDs = signing?.extensionIDs ?? []
        if let reason = ProfileRefresh.fullRefreshReason(for: installed, ipa: ipa, extensionIDs: extensionIDs) {
            return .fullRefresh(reason: reason, usedDeviceLink: false)
        }
        guard let old = installed.current else {
            return .fullRefresh(reason: "its current profile isn't known", usedDeviceLink: false)
        }

        // The app's, then one for each extension with an App ID of its own.
        var wanted = [(appID: installed.app.bundleID, old: old)]
        for id in extensionIDs {
            guard let its = installed.extensionProfiles.first(where: { $0.bundleIdentifier == id }) else {
                return .fullRefresh(reason: "the current profile of \(id) isn't known", usedDeviceLink: false)
            }
            wanted.append((id, its))
        }
        var fetched: [(data: Data, profile: ProvisioningProfile)] = []
        for (appID, old) in wanted {
            let data: Data
            do {
                data = try await withAppleSession {
                    try self.performFetchProfile(session: $0, appID: appID, name: name, replacing: old,
                                                 forAppleTV: device.isAppleTV)
                }
            } catch is CancellationError {
                throw CancellationError()
            } catch {
                return .fullRefresh(reason: "no new profile: \(Self.logText(for: error))", usedDeviceLink: false,
                                    error: error)
            }
            guard let new = ProvisioningProfile(data: data) else {
                return .fullRefresh(reason: "the new profile couldn't be read", usedDeviceLink: false)
            }
            if let problem = ProfileRefresh.replacementProblem(old: old, new: new, udid: device.udid, now: Date()) {
                return .fullRefresh(reason: problem, usedDeviceLink: false)
            }
            fetched.append((data, new))
        }

        let onDevice: [Data]
        do {
            onDevice = try await device.link { connection in
                for (data, _) in fetched { try connection.installProvisioningProfile(data) }
                return try connection.provisioningProfiles()
            }
        } catch is CancellationError {
            throw CancellationError()
        } catch {
            return .fullRefresh(reason: "the profile couldn't be installed: \(Self.logText(for: error))",
                                usedDeviceLink: true, error: error)
        }
        let listed = Set(onDevice.compactMap { ProvisioningProfile(data: $0)?.uuid })
        guard fetched.allSatisfy({ listed.contains($0.profile.uuid) }) else {
            return .fullRefresh(reason: "the device doesn't list the new profile", usedDeviceLink: true)
        }
        let until = fetched.compactMap(\.profile.expirationDate).min()
        log("\(name) refreshed with a new provisioning profile, good until \(until?.formatted(.iso8601.year().month().day()) ?? "?"). The app wasn't installed again.")
        return .refreshed(until: until)
    }

    /// A thrown error as a log line prints it.
    private static func logText(for error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    /// `si_fetch_profile`: a new provisioning profile for the installed app
    /// whose bundle ID is `appID`, or an extension of one, as the bytes of a `.mobileprovision` file.
    /// An App ID Apple has expired is registered again with the app groups and
    /// memory limit that `old`, the app's current profile, grants.
    private func performFetchProfile(session: OpaquePointer, appID: String, name: String,
                                     replacing old: ProvisioningProfile, forAppleTV: Bool) throws -> Data {
        log("Asking Apple for a new provisioning profile for \(appID) …")
        var profile: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_fetch_profile(session, appID, name, ProfileRefresh.appGroups(of: old).joined(separator: ","),
                                  ProfileRefresh.hasIncreasedMemoryLimit(old) ? 1 : 0, forAppleTV ? 1 : 0,
                                  &profile, &error)
        guard rc == 0 else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(msg)
        }
        let text = profile.map { String(cString: $0) } ?? ""
        profile.map { si_string_free($0) }
        guard let data = Data(base64Encoded: text), !data.isEmpty else {
            throw EngineError.message("the profile Apple sent couldn't be decoded")
        }
        return data
    }

    // MARK: Apple TV
    //
    // What Tools › Apple TV (`AppleTVManager`) signs with: this session's Apple
    // ID, and the same questions as on the Install tab. The Apple TV's own link
    // is the manager's.

    /// Signs in to `account`, or to the Apple ID in use, and returns the team
    /// that signs then.
    @MainActor
    func signInForAppleTV(account: SavedAccount? = nil) async throws -> String {
        guard account != nil || (!normalizedAppleID.isEmpty && !applePassword.isEmpty) else {
            throw EngineError.message(ErrorHelp.explained(L("No Apple ID saved. Add one in Settings › Account.")))
        }
        try await signIn(updatingChecklist: false, purpose: .appleTV, account: account)
        guard let team = signedInTeamID else { throw EngineError.message(L("Not signed in.")) }
        return team
    }

    /// Shows what installing `app`, from the IPA at `ipa`, on an Apple TV costs in
    /// App IDs, as `confirmAppIDCost` does, and returns what to sign it as. `apps`
    /// are those that use the team's App IDs, nil when that isn't known.
    @MainActor
    func confirmAppIDCost(of app: IPALibrary.AppInfo, from ipa: URL, as signAs: SignAs, apps: [DeviceApp]?,
                          onlyIfShort: Bool = false) async throws -> SignAs {
        let ownIDs = signAs.extensionIDs ? await Task.detached { Self.keptExtensionIDs(in: ipa, store: .appleTV) }.value : []
        var plan = SigningPlan()
        plan.signAs = signAs
        plan.original = app.original
        plan.bundleID = app.bundleID
        plan.name = app.name
        return try await settleAppIDs(of: plan, withOwn: ownIDs, onlyIfShort: onlyIfShort, apps: { apps }, step: { _ in })
    }

    /// Asks for an App ID for each extension of `app`, which the Apple TV refused
    /// without, and keeps that for its next install.
    @MainActor
    func askForExtensionIDs(of app: IPALibrary.AppInfo, sharing count: Int, after why: String) async throws {
        try await askForExtensionIDs(of: app.name, sharing: count, after: why)
        Self.rememberExtensionIDs(of: app.original, in: .appleTV)
    }

    /// Signs the IPA at `ipa` for the Apple TV `udid`, called `device`. The
    /// caller deletes what was signed (`discardUnpackedApp`).
    @MainActor
    func signForAppleTV(_ ipa: URL, udid: String, device: String, as signAs: SignAs) async throws -> SignedApp {
        do {
            return try await withAppleSession {
                try self.performSign(session: $0, ipa: ipa.path, udid: udid, deviceName: device, pairingFilePath: "",
                                     forMadeira: false, as: signAs, store: .appleTV)
            }
        } catch EngineError.certExists {
            throw EngineError.message(ErrorHelp.explained(Self.certExistsOnRefresh))
        } catch EngineError.deviceRegistration(_, let raw) {
            throw EngineError.message(L("Apple wouldn't register the Apple TV (%@).", raw))
        }
    }

    // MARK: Unpacked apps
    //
    // An IPA is unpacked into a folder of its own to be changed and signed,
    // `<temp>/<uuid>_extracted/Payload/X.app` (isideload's `Application::new`,
    // `si_extract_ipa`). It's as big as the app, so it goes as soon as the app
    // is installed or isn't going to be.

    private static let unpackFolderSuffix = "_extracted"

    /// Deletes the folder the `.app` at `path` was unpacked into, in the
    /// background. Any other path is left alone.
    static func discardUnpackedApp(at path: String) {
        guard let folder = unpackFolder(of: path) else { return }
        DispatchQueue.global(qos: .utility).async { try? FileManager.default.removeItem(at: folder) }
    }

    /// The folder the `.app` at `path` was unpacked into, or nil when it
    /// wasn't unpacked by the signer.
    static func unpackFolder(of path: String) -> URL? {
        let temp = URL(fileURLWithPath: NSTemporaryDirectory()).standardizedFileURL
        let folder = URL(fileURLWithPath: path).standardizedFileURL
            .deletingLastPathComponent()        // Payload
            .deletingLastPathComponent()        // <uuid>_extracted
        guard folder.deletingLastPathComponent().path == temp.path,
              folder.lastPathComponent.hasSuffix(unpackFolderSuffix) else { return nil }
        return folder
    }

    /// Deletes what runs that ended with the app left unpacked: a crash, or
    /// SideInstaller installing over itself. For launch, before anything new
    /// is unpacked.
    static func discardLeftoverUnpackedApps() {
        let left = ((try? FileManager.default.contentsOfDirectory(
            at: FileManager.default.temporaryDirectory, includingPropertiesForKeys: nil)) ?? [])
            .filter { $0.lastPathComponent.hasSuffix(unpackFolderSuffix) }
        guard !left.isEmpty else { return }
        DispatchQueue.global(qos: .utility).async {
            for folder in left { try? FileManager.default.removeItem(at: folder) }
        }
    }

    // MARK: - Location tab
    //
    // Location simulation is a DVT service. It needs a mounted developer disk
    // image and a session kept open while the location is simulated. Same
    // approach as StikDebug, over the RPPairing tunnel.

    /// Connect, put the developer disk image on the device unless it already
    /// has one, and open the location session. Returns true when the image
    /// went on now, so the UI can say so.
    @MainActor
    @discardableResult
    func prepareLocationSimulation(progress: @escaping (Double) -> Void) async throws -> Bool {
        let mounted = try await prepareDeveloperDiskImage(progress: progress)
        try await onDeviceQueue { try self.connection.beginLocationSimulation() }
        return mounted
    }

    /// Connect, and put the developer disk image on the device unless it
    /// already has one. Location simulation and JIT both need it: DVT and
    /// debugserver come with it. Returns true when it went on now.
    ///
    /// From iOS 26.4 it's installed as a cryptex, as StikDebug installs it,
    /// which newer iPhones than the personalized image knows take too; when
    /// that fails, the personalized image is mounted instead
    /// (`DeveloperDiskImage.variants`). A form not downloaded yet is
    /// downloaded first. `progress` follows the personalized mount, the one
    /// that reports any.
    @MainActor
    @discardableResult
    func prepareDeveloperDiskImage(progress: @escaping (Double) -> Void) async throws -> Bool {
        try await ensurePairingConnection()
        let checksCryptex = DeveloperDiskImage.installsAsCryptex
        let present = try await onDeviceQueue {
            try self.connection.developerImagePresence(checkingCryptex: checksCryptex)
        }
        if let present {
            log("Developer disk image already on the device (\(present)).")
            return false
        }
        // Apple signs the image for this iPhone as it goes on.
        try await MobileDataMode.shared.requireInternet(.diskImage)
        let variants = DeveloperDiskImage.variants
        var firstFailure: Error?
        for (index, variant) in variants.enumerated() {
            do {
                if !DeveloperDiskImage.isDownloaded(variant) {
                    try await DeveloperDiskImage.downloadMissing(variant) { _ in }
                }
                switch variant {
                case .cryptex:
                    log("No developer disk image on the device — installing it as a cryptex…")
                    let directory = DeveloperDiskImage.cryptexDirectory
                    let version = try await onDeviceQueue {
                        try self.connection.installCryptexDeveloperImage(directory: directory)
                    }
                    log("Developer disk image installed as a cryptex\(version.isEmpty ? "" : " (\(version))").")
                case .personalized:
                    log("No developer disk image on the device — mounting the personalized one…")
                    let image = DeveloperDiskImage.imagePath
                    let trustcache = DeveloperDiskImage.trustcachePath
                    let manifest = DeveloperDiskImage.manifestPath
                    try await onDeviceQueue {
                        try self.connection.mountPersonalizedDeveloperImage(imagePath: image,
                                                                           trustcachePath: trustcache,
                                                                           manifestPath: manifest,
                                                                           progress: progress)
                    }
                    log("Developer disk image mounted.")
                }
                return true
            } catch is CancellationError {
                throw CancellationError()
            } catch {
                // What the preferred form said is what's reported; the
                // fallback's failure is in the log.
                if firstFailure == nil { firstFailure = error }
                if index + 1 < variants.count {
                    log("The developer disk image didn't go on as a \(variant.logName) (\(short(error))). Trying the \(variants[index + 1].logName) …")
                } else if index > 0 {
                    log("The \(variant.logName) didn't go on either (\(short(error))).")
                }
            }
        }
        // `variants` is never empty, so the loop failed at least once here.
        throw firstFailure ?? CancellationError()
    }

    /// Push a coordinate to the device. The caller repeats this on a timer —
    /// iOS lets the simulated location lapse if nothing refreshes it.
    @MainActor
    func simulateLocation(latitude: Double, longitude: Double) async throws {
        guard connection.isSimulatingLocation else {
            throw EngineError.message(L("Location session closed — set it up again."))
        }
        try await onDeviceQueue {
            try self.connection.setSimulatedLocation(latitude: latitude, longitude: longitude)
        }
    }

    /// Give the device its real location back and close the session, which
    /// closes even when it can't be asked to: one that no longer answers is
    /// no use to the next location either.
    @MainActor
    func stopSimulatingLocation() async throws {
        guard connection.isSimulatingLocation else { return }
        try await onDeviceQueue {
            defer { self.connection.endLocationSimulation() }
            try self.connection.clearSimulatedLocation()
        }
        log("Simulated location cleared.")
    }

    /// Drop a location session that stopped answering, without asking it for
    /// anything, so the next setup opens a new one even over a tunnel Mobile
    /// Data Mode kept.
    func dropLocationSession() {
        deviceQueue.async { [connection] in connection.endLocationSimulation() }
    }

    // MARK: - JIT tab
    //
    // A JIT session runs over a tunnel of its own (`JITSession`), so only the
    // checks and the app list go through the shared connection.

    /// Every app installed on the device, as installation_proxy reports them
    /// (the JIT page keeps those that can be debugged). Opens the device link
    /// first.
    @MainActor
    func installedAppPlists() async throws -> [[String: Any]] {
        try await ensurePairingConnection()
        return try await onDeviceQueue { try self.connection.installedAppPlists() }
    }

    /// The apps inside LiveContainer, whose bundle ID on the device is `host`,
    /// over the link `installedAppPlists` has just opened.
    @MainActor
    func liveContainerApps(in host: String) async throws -> [LiveContainerApp] {
        try await onDeviceQueue { try self.connection.liveContainerApps(in: host) }
    }

    /// `app`'s icon, or LiveContainer's for an app in it that has none in a
    /// file. Nil when this iPhone can't be asked, which the log explains.
    @MainActor
    func appIcon(of app: JITApp) async -> Data? {
        do {
            try await ensurePairingConnection()
            return try await onDeviceQueue {
                if let guest = app.guest, let icon = try self.connection.liveContainerIcon(of: guest, in: app.bundleID) {
                    return icon
                }
                return try self.connection.appIcon(bundleID: app.bundleID)
            }
        } catch {
            log("JIT: \(app.name)'s icon wasn't read (\(error)).")
            return nil
        }
    }

    // MARK: - Crash logs (Report a problem)

    /// The crash logs this iPhone kept for SideStore, LiveContainer and
    /// Madeira (see `DeviceCrashLog.select`), redacted like the log. Opens the
    /// device link first.
    @MainActor
    func deviceCrashLogs() async throws -> [DeviceCrashLog] {
        guard !isRunning else {
            throw EngineError.message(L("An install is already running. Wait for it to finish, then try again."))
        }
        try await ensurePairingConnection()
        log("Crash logs: looking for SideStore's, LiveContainer's and Madeira's …")
        let logs = try await onDeviceQueue {
            try self.connection.crashReports(select: DeviceCrashLog.select)
                .map { DeviceCrashLog(path: $0.path, data: $0.data) }
        }
        log(logs.isEmpty ? "Crash logs: none on this iPhone from the last \(DeviceCrashLog.maxAgeDays) days."
                         : "Crash logs: \(logs.map(\.name).joined(separator: ", ")).")
        return logs
    }

    // MARK: - Developer Mode (Settings)
    //
    // AMFI can show Developer Mode in Settings, or turn it on. Both go over a
    // link to this iPhone that already works, so on iOS 27, where the link
    // itself needs Developer Mode, they can't bring a missing option back.

    /// What a Developer Mode request did.
    enum DeveloperModeOutcome {
        /// Developer Mode was already on, so nothing was sent.
        case alreadyOn
        /// The option now shows under Settings › Privacy & Security.
        case revealed
        /// Developer Mode is set to turn on, and the iPhone is restarting.
        case enabling
    }

    /// Opens the device link and sends `request` to AMFI, unless Developer Mode
    /// is already on. When the tunnel won't open (it may need Developer Mode
    /// itself), a classic pair record still reaches AMFI through lockdownd.
    @MainActor
    func requestDeveloperMode(_ request: DeviceConnection.DeveloperModeRequest) async throws -> DeveloperModeOutcome {
        guard !isRunning else {
            throw EngineError.message(L("An install is already running. Wait for it to finish, then try again."))
        }
        let outcome: DeveloperModeOutcome = request == .reveal ? .revealed : .enabling
        log("Developer Mode: \(request == .reveal ? "showing it in Settings" : "turning it on") …")
        do {
            try await ensurePairingConnection()
        } catch {
            // A classic record can reach lockdownd over either loopback path
            // on iOS versions before 26.4.
            let path = pairingFilePath ?? PairingController.pairingFilePath()
            guard backupConnected, PairingFileKind.of(path: path).hasLockdown,
                  !NetworkStatus.isOwnAddress(deviceHost),
                  Self.lockdownWorksOverLoopback else { throw error }
            log("Developer Mode: the tunnel didn't open (\(short(error))). Asking lockdownd directly …")
            let ip = deviceHost
            let lanTarget = lanLoopbackConnected ? lanProbe?.target : nil
            do {
                try await onDeviceQueue {
                    if let lanTarget {
                        guard Self.allowedLANLoopbackTarget(deviceIP: ip) == lanTarget else { throw error }
                    } else if Self.savedLANNetwork != nil, NetworkStatus.tunnelSource(to: ip) == nil {
                        throw error
                    }
                    try self.connection.requestDeveloperModeOverLockdown(request, deviceIP: ip,
                                                                         pairingFilePath: path)
                }
            } catch {
                throw developerModeFailure(error)
            }
            logDeveloperMode(outcome)
            return outcome
        }

        // Turning it on restarts the iPhone, so never send that needlessly.
        let enabled: Bool?
        do {
            enabled = try await onDeviceQueue { try self.connection.developerModeEnabled() }
        } catch {
            log("Developer Mode: couldn't read whether it's on (\(short(error))). Sending the request anyway.")
            enabled = nil
        }
        if enabled == true {
            logDeveloperMode(.alreadyOn)
            return .alreadyOn
        }
        if enabled == false { log("Developer Mode is off.") }
        do {
            try await onDeviceQueue { try self.connection.requestDeveloperMode(request) }
        } catch {
            throw developerModeFailure(error)
        }
        logDeveloperMode(outcome)
        return outcome
    }

    private func logDeveloperMode(_ outcome: DeveloperModeOutcome) {
        switch outcome {
        case .alreadyOn: log("Developer Mode is already on.")
        case .revealed:  log("Developer Mode: the option now shows under Settings › Privacy & Security.")
        case .enabling:  log("Developer Mode: set to turn on. This iPhone restarts now.")
        }
    }

    /// A failed AMFI request in words. The passcode refusal has a known way
    /// round it; anything else is passed on as the device said it.
    private func developerModeFailure(_ error: Error) -> Error {
        let raw = String(describing: error)
        log("Developer Mode request failed: \(raw)")
        // AMFI answers {Error: "Device has a passcode set"}.
        if raw.localizedCaseInsensitiveContains("passcode") {
            return EngineError.message(L("iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead."))
        }
        return EngineError.message(L("This iPhone didn't take the Developer Mode request: %@", short(error)))
    }

    // MARK: The file other apps actually read

    /// Returns the path of the pairing file to write into other apps.
    ///
    /// SideInstaller pairs via RPPairing, but minimuxer (SideStore, LiveContainer)
    /// and Feather need a classic lockdown record. This creates one over the open
    /// tunnel and merges both records into one file, as iLoader does. From iOS
    /// 26.4 on the RPPairing file goes alone: no app can use a lockdown record
    /// through the loopback there, and on iOS 27 lockdownd won't pair at all.
    ///
    /// Runs on `deviceQueue`. Never throws: on failure it returns the RPPairing
    /// file alone, which StikDebug can still use.
    private func placementPairingFile(rpPairingPath: String, udid: String?) -> String {
        // Imported files usually already contain a lockdown record: use them
        // as-is instead of pairing again.
        let kind = PairingFileKind.of(path: rpPairingPath)
        if kind.hasLockdown {
            // pymobiledevice3 and idevicepair omit the UDID, which minimuxer
            // needs, so add it when known.
            guard kind.udid == nil, let udid, !udid.isEmpty else {
                log("Pairing file already carries a lockdown record — handing it over as it is.")
                return rpPairingPath
            }
            do {
                let data = try Data(contentsOf: URL(fileURLWithPath: rpPairingPath))
                let path = try CompositePairingFile.store(
                    CompositePairingFile.stampingUDID(udid, into: data))
                log("Pairing file carries a lockdown record but no UDID — stamping in \(udid).")
                return path
            } catch {
                log("⚠️ Couldn't stamp the UDID into the pairing file (\(short(error))). Handing it over as it is.")
                return rpPairingPath
            }
        }
        do {
            let rpPairing = try Data(contentsOf: URL(fileURLWithPath: rpPairingPath))

            let lockdown: Data
            if let cached = CompositePairingFile.cachedLockdownRecord(forUDID: udid) {
                lockdown = cached
            } else if !Self.canMintLockdownRecord {
                log("Handing over the RPPairing record on its own: from iOS 26.4 on, lockdownd hangs up on lockdown records through the loopback, so no app could use one. StikDebug (sideloaded) and SideStore nightlies from 20 September 2026 on read the RPPairing record.")
                return rpPairingPath
            } else {
                log("Pairing with lockdown as well, so AltStore-family apps can read the file. Tap Trust if this iPhone asks, and unlock it if it's locked …")
                // A Trust prompt may appear: a 2FA sheet waits for it.
                attention.begin()
                defer { attention.end() }
                let record = try connection.lockdownPairRecord(hostID: CompositePairingFile.hostID,
                                                               systemBUID: CompositePairingFile.systemBUID)
                if let problem = record.wirelessLockdownError {
                    // The record still goes in: the setting may already be on.
                    log("⚠️ Couldn't turn on wireless lockdown (\(problem)). Apps read this file over a loopback, so they may still refuse it.")
                } else {
                    log("Lockdown pairing done, wireless lockdown enabled.")
                }
                lockdown = record.data
                try CompositePairingFile.storeLockdownRecord(lockdown, forUDID: udid)
            }

            let merged = try CompositePairingFile.merge(lockdown: lockdown,
                                                        rpPairing: rpPairing,
                                                        udid: udid)
            let path = try CompositePairingFile.store(merged)
            log("Pairing file carries both records (\(merged.count) bytes) — readable by SideStore, LiveContainer and Feather as well as StikDebug.")
            return path
        } catch {
            log("⚠️ Couldn't add the lockdown record to the pairing file (\(short(error))). Writing the RPPairing record on its own — StikDebug (sideloaded) and SideStore nightlies from 20 September 2026 on read that; older SideStore builds and Feather won't.")
            return rpPairingPath
        }
    }

    // MARK: 2FA bridge

    /// Called from a Rust worker thread with isideload's request as JSON; blocks
    /// until the sheet answers this request. Writes the JSON answer into
    /// `outBuf` and returns 1, or returns 0 to cancel.
    ///
    /// `ticket` is the sign-in asking. A request from an install's background
    /// sign-in whose run has ended is declined, so no sheet appears after an
    /// install stopped.
    func answerTwoFactor(request json: UnsafePointer<CChar>?, outBuf: UnsafeMutablePointer<CChar>?, len: Int,
                         for ticket: AppleSignInTicket) -> Int32 {
        guard let outBuf, len > 1 else { return 0 }
        let prompt = json.flatMap { TwoFactorPrompt(json: String(cString: $0)) } ?? .deviceOnly
        // Don't cover a Trust prompt; the wait blocks, so never on main.
        if !Thread.isMainThread { attention.waitUntilFree() }
        guard let request = twoFactorRequests.open(for: ticket) else {
            // The queue lets one sign-in ask at a time, so this shouldn't happen.
            // Declining stops the sign-in rather than leave it waiting on a
            // sheet that shows another request.
            ticket.markTwoFactorCancelled()
            log("⚠️ \(ticket.purpose.name): 2FA requested while another sign-in waits for a code — declined.")
            return 0
        }
        setMain {
            // A cancel can land between opening the request and this block running.
            guard self.twoFactorRequests.isWaiting(request.id) else { return }
            // Checked here, on main, where a stopping run has already counted
            // itself finished by the time this block runs.
            if let run = ticket.run, run < self.finishedRuns {
                self.log("2FA requested by the sign-in of an install that already stopped — declined.")
                self.twoFactorRequests.cancel(request.id)   // no answer, so the sign-in aborts
                return
            }
            self.twoFactor = TwoFactorPhase(request: request.id, signIn: ticket.id,
                                            appleID: ticket.appleID, prompt: prompt)
            self.log(prompt.logLine)
        }
        guard let answer = twoFactorRequests.wait(request),
              let bytes = answer.json.map({ Array($0.utf8) }), bytes.count < len else { return 0 }
        outBuf.withMemoryRebound(to: UInt8.self, capacity: len) { dst in
            for (i, b) in bytes.enumerated() { dst[i] = b }
            dst[bytes.count] = 0
        }
        return 1
    }

    /// Hand the sheet's choice to the request it shows. The sheet stays up
    /// showing progress until that sign-in's next prompt arrives or it returns.
    func answerTwoFactor(_ answer: TwoFactorAnswer, to phase: TwoFactorPhase) {
        // Not waiting anymore: answered already, or cancelled.
        guard twoFactorRequests.answer(phase.request, with: answer) else { return }
        if twoFactor?.request == phase.request { twoFactor?.answer = answer }
        log(answer.logLine)
    }

    /// Close the sheet showing `phase`. While Apple waits on the user this
    /// cancels that sign-in; mid-request it only hides, and the sign-in's next
    /// prompt brings it back.
    func cancelTwoFactor(_ phase: TwoFactorPhase) {
        // Already closed because the sign-in returned: nothing to cancel.
        guard twoFactor?.request == phase.request else { return }
        twoFactor = nil
        twoFactorRequests.cancel(phase.request)
    }

    /// Close the sheet once a sign-in attempt returns, however it went, if it
    /// shows that sign-in's 2FA request or team question. Safe from any thread.
    func endSignInQuestions(for ticket: AppleSignInTicket) {
        setMain {
            if self.twoFactor?.signIn == ticket.id { self.twoFactor = nil }
            if self.teamQuestion?.signIn == ticket.id { self.teamQuestion = nil }
        }
    }

    // MARK: Team bridge

    /// What a sign-in stopped with when its team question was closed unanswered.
    static var noTeamPickedMessage: String {
        L("No developer team was picked, so the sign-in stopped.")
    }

    /// Called from a Rust worker thread with the Apple Account's teams as JSON,
    /// when it's on more than one and none was picked for it; blocks until the
    /// sheet answers. Writes the picked team's ID into `outBuf` and returns 1,
    /// or returns 0 to stop the sign-in.
    ///
    /// Like a 2FA request, it waits while a Trust prompt has the user's
    /// attention, and a question from an install's background sign-in whose
    /// run has ended is declined.
    func answerTeam(request json: UnsafePointer<CChar>?, outBuf: UnsafeMutablePointer<CChar>?, len: Int,
                    for ticket: AppleSignInTicket) -> Int32 {
        guard let outBuf, len > 1 else { return 0 }
        guard let teams = json.flatMap({ DeveloperTeam.list(json: String(cString: $0)) }),
              let suggested = DeveloperTeam.suggested(in: teams) else {
            ticket.markTeamQuestionCancelled()
            log("⚠️ \(ticket.purpose.name): couldn't read the developer teams Apple listed — stopping.")
            return 0
        }
        // Don't cover a Trust prompt; the wait blocks, so never on main.
        if !Thread.isMainThread { attention.waitUntilFree() }
        guard let request = teamRequests.open(for: ticket) else {
            // The queue lets one sign-in ask at a time, so this shouldn't happen.
            ticket.markTeamQuestionCancelled()
            log("⚠️ \(ticket.purpose.name): asked which team signs while another sign-in waits for an answer — declined.")
            return 0
        }
        setMain {
            // A cancel can land between opening the request and this block running.
            guard self.teamRequests.isWaiting(request.id) else { return }
            // Checked here, on main, where a stopping run has already counted
            // itself finished by the time this block runs.
            if let run = ticket.run, run < self.finishedRuns {
                self.log("The sign-in of an install that already stopped asked which team signs — declined.")
                self.teamRequests.cancel(request.id)   // no answer, so the sign-in stops
                return
            }
            // The account got past two-factor, so the question takes the
            // sheet over from it.
            if self.twoFactor?.signIn == ticket.id { self.twoFactor = nil }
            self.teamQuestion = TeamQuestion(request: request.id, signIn: ticket.id,
                                             appleID: ticket.appleID, teams: teams,
                                             suggested: suggested,
                                             remembers: AccountStore.shared.isSaved(ticket.appleID))
            let kinds = teams.map(\.kind.rawValue).joined(separator: ", ")
            self.log("\(ticket.purpose.name): this Apple Account is on \(teams.count) developer teams (\(kinds)) — asking which signs.")
        }
        guard let answer = teamRequests.wait(request) else { return 0 }
        let bytes = Array(answer.utf8)
        guard bytes.count < len else { return 0 }
        outBuf.withMemoryRebound(to: UInt8.self, capacity: len) { dst in
            for (i, b) in bytes.enumerated() { dst[i] = b }
            dst[bytes.count] = 0
        }
        return 1
    }

    /// Hand the sheet's pick to the question it shows, and remember it for the
    /// Apple ID when the question says to.
    func answerTeamQuestion(_ team: DeveloperTeam, to question: TeamQuestion) {
        // Not waiting anymore: answered already, or cancelled.
        guard teamRequests.answer(question.request, with: team.teamId) else { return }
        if teamQuestion?.request == question.request { teamQuestion = nil }
        if question.remembers {
            AccountStore.shared.remember(team, for: question.appleID)
        }
        let kind = team.kind == .unknown ? "" : "\(team.kind.rawValue) "
        log("Signing with the \(kind)team \(team.named)\(question.remembers ? ", from now on for this Apple ID" : "").")
    }

    /// Close the team sheet showing `question`, which stops its sign-in.
    func cancelTeamQuestion(_ question: TeamQuestion) {
        // Already closed because the sign-in returned: nothing to cancel.
        guard teamQuestion?.request == question.request else { return }
        teamQuestion = nil
        teamRequests.cancel(question.request)
    }
    // MARK: - Storage

    /// isideload's storage, kept out of the file-sharing-visible Documents.
    private var storageDir: String {
        PrivateStore.isideload.path
    }

    // MARK: - Helpers

    private func fileSize(_ path: String) -> Int {
        ((try? FileManager.default.attributesOfItem(atPath: path)[.size]) as? Int) ?? 0
    }

    private func fileExistsNonEmpty(_ path: String) -> Bool {
        FileManager.default.fileExists(atPath: path) && fileSize(path) > 0
    }

    private func short(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    /// Closes the device link once the call using it is done, so the next one
    /// connects with the pairing file now in use.
    func closeDeviceLink() {
        deviceQueue.async { [connection] in connection.disconnect() }
    }

    /// Bridge a blocking deviceQueue body to async.
    private func onDeviceQueue<T>(_ work: @escaping () throws -> T) async throws -> T {
        try await withCheckedThrowingContinuation { cont in
            deviceQueue.async {
                do { cont.resume(returning: try work()) }
                catch { cont.resume(throwing: error) }
            }
        }
    }

    /// Bridge a blocking signQueue body to async.
    private func onSignQueue<T>(_ work: @escaping () throws -> T) async throws -> T {
        try await withCheckedThrowingContinuation { cont in
            signQueue.async {
                do { cont.resume(returning: try work()) }
                catch { cont.resume(throwing: error) }
            }
        }
    }

    /// Runs `work` on `signQueue` with the signed-in session, read there: one
    /// freed in the meantime (`forgetAppleSession`) is never used.
    private func withAppleSession<T>(_ work: @escaping (OpaquePointer) throws -> T) async throws -> T {
        try await onSignQueue {
            guard let session = self.signSession else { throw EngineError.message(L("Not signed in.")) }
            return try work(session)
        }
    }

    private func runInBackground(_ label: String, _ work: @escaping () -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            work()
        }
    }

    /// Run a closure on the main queue (for observed state changed off-thread).
    func setMain(_ work: @escaping () -> Void) {
        if Thread.isMainThread { work() } else { DispatchQueue.main.async(execute: work) }
    }
}

// MARK: - Predefined instruction cards

/// Computed so text is localized when read and follows language changes.
enum Guides {
    /// From My apps: the shortcut that refreshes every app on a schedule, with
    /// SideInstaller's own action (`RefreshAllAppsIntent`). The loopback is a
    /// step of it only where the pairing file needs one.
    static func refreshDaily(needsLoopback: Bool) -> Guide {
        Guide(
            title: L("Refresh every day"),
            systemImage: "clock.arrow.circlepath",
            steps: [L("In the Shortcuts app, make a new shortcut.")]
                + (needsLoopback ? [L("Add “Set VPN”, and have it connect to Loopback.")] : [])
                + [L("Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result."),
                   L("Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.")],
            actionLabel: L("Open Shortcuts"),
            actionURLString: "shortcuts://")
    }

    /// Shown while there's no network to connect to this iPhone over. Personal
    /// Hotspot does only where the pairing file connects directly
    /// (`Engine.pairingOpensDirectly`).
    static func network(hotspotHelps: Bool) -> Guide {
        Guide(
            title: L("Join Wi-Fi"),
            systemImage: "wifi",
            steps: [L("SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.")]
                + (hotspotHelps ? [L("No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.")] : [])
                + [L("Then come back here — this continues automatically.")],
            actionLabel: nil, actionURLString: nil,
            offersLocalDevVPN: true)
    }

    /// Loopback, for a pairing file that connects no other way: what every
    /// iPhone that pairs itself needs. Drawn as `LoopbackSetup`, like `backup`.
    static var loopback: Guide {
        Guide(
            title: L("Turn on Loopback"),
            systemImage: "arrow.triangle.branch",
            steps: [
                ConnectionHelp.whyLoopback,
                L("Get WireGuard from the App Store."),
                L("Add Loopback to it from SideInstaller: Settings › Backup connection."),
                L("Turn on Loopback in it. Then come back here — this continues automatically."),
            ],
            actionLabel: nil, actionURLString: nil,
            showsLoopbackSetup: true)
    }

    /// The backup connection, shown only once this iPhone wasn't reached
    /// directly: another network to try, then Loopback in WireGuard
    /// (`LoopbackSetup`, drawn in place of the steps), though any VPN that
    /// loops Device IP back works. The steps are for where only text goes, such
    /// as the Live Activity.
    static var backup: Guide {
        Guide(
            title: L("Couldn't connect to this iPhone"),
            systemImage: "arrow.triangle.branch",
            steps: [
                ConnectionHelp.tryOtherNetwork,
                L("Get WireGuard from the App Store."),
                L("Add Loopback to it from SideInstaller: Settings › Backup connection."),
                L("Turn on Loopback in it. Then come back here — this continues automatically."),
            ],
            actionLabel: nil, actionURLString: nil,
            showsLoopbackSetup: true)
    }

    /// Shown when WireGuard is the loopback but another app holds the port
    /// SideInstaller answers it on, and doesn't answer.
    static var wireGuardTaken: Guide {
        Guide(
            title: L("Close the other app"),
            systemImage: "xmark.app",
            steps: [
                L("WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't."),
                L("Swipe that app away in the App Switcher."),
                L("Then come back here — this continues automatically."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when Device IP holds an address this iPhone already has, usually
    /// the tunnel's own end copied off the VPN app's status line.
    static var deviceIPMismatch: Guide {
        Guide(
            title: L("Wrong device IP"),
            systemImage: "arrow.triangle.branch",
            steps: [
                L("The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to."),
                L("Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's."),
                L("If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when Apple has locked the Apple Account (GrandSlam -20209), which
    /// only a password reset at iForgot undoes.
    static var accountLocked: Guide {
        Guide(
            title: L("Reset your Apple Account password"),
            systemImage: "lock.trianglebadge.exclamationmark",
            steps: [
                L("Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet."),
                L("Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password."),
                L("Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password."),
                L("Then tap Install again."),
            ],
            actionLabel: L("Open iForgot"),
            actionURLString: "https://iforgot.apple.com")
    }

    /// Shown when Apple refuses developer services for the owner's age
    /// (developer error 1102).
    static var underage: Guide {
        Guide(
            title: L("This Apple Account can't sign apps"),
            systemImage: "person.crop.circle.badge.exclamationmark",
            steps: [
                L("Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102)."),
                L("Sign in with an adult's Apple Account instead: open Settings › Account and add it there."),
                L("Then tap Install again."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when Apple wants the Apple Account's email address verified before
    /// it allows developer services (developer error 2160).
    static var emailUnverified: Guide {
        Guide(
            title: L("Verify your Apple Account's email"),
            systemImage: "envelope.badge",
            steps: [
                L("Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that."),
                L("Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too."),
                L("Then tap Install again."),
            ],
            actionLabel: L("Open Apple Account"),
            actionURLString: "https://account.apple.com")
    }

    /// Shown when the Apple ID has no App IDs left this week (error 9120).
    static var appIDLimit: Guide {
        Guide(
            title: L("No App IDs left this week"),
            systemImage: "number.circle",
            steps: [
                L("Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days."),
                L("They can't be deleted sooner. Wait until some expire, then tap Install again."),
                L("Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when installd refuses a fourth app signed by a free Apple ID.
    static var appLimit: Guide {
        Guide(
            title: L("Three sideloaded apps already"),
            systemImage: "square.stack.3d.up.slash",
            steps: [
                L("iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth."),
                L("Expired apps count too. Delete one you no longer need from the Home Screen."),
                L("Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage."),
                L("Then tap Install again."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when no Apple ID is saved; points to Settings › Account.
    static var account: Guide {
        Guide(
            title: L("Add your Apple ID"),
            systemImage: "person.crop.circle.badge.plus",
            steps: [
                L("Open Settings with the gear at the top right."),
                L("Under Account, tap “Add Apple ID” and enter your email and password."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when Custom .ipa is selected but nothing has been imported yet.
    static var customIPA: Guide {
        Guide(
            title: L("Import an .ipa first"),
            systemImage: "square.and.arrow.down.on.square",
            steps: [
                L("Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive."),
                L("Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself."),
                L("Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker."),
                L("Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it."),
                L("This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when the build's GitHub repository is gone, so there's nothing to
    /// download. `fileName` is the name the download step looks for in Documents.
    static func repoUnavailable(source: InstallSource, saveAs fileName: String) -> Guide {
        Guide(
            title: L("Bring the .ipa yourself"),
            systemImage: "tray.and.arrow.down",
            steps: [
                L("%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.",
                  source.displayName),
                L("To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.",
                  fileName),
                L("Then tap Install again — SideInstaller uses your file instead of downloading one."),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when the build couldn't be downloaded because GitHub can't be
    /// reached from here: blocked, filtered or cut off. Where a VPN app is the
    /// way to GitHub, it can't carry the download while Loopback is on
    /// (`loopbackOn`) and holds the one VPN iOS runs. A copy fetched another way
    /// goes in as a custom IPA, which SideInstaller recognizes and sets up like
    /// its own download.
    static func githubUnreachable(source: InstallSource, link: URL, loopbackOn: Bool) -> Guide {
        Guide(
            title: L("Bring the .ipa yourself"),
            systemImage: "tray.and.arrow.down",
            steps: [
                loopbackOn
                    ? L("If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.")
                    : L("If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again."),
                L("Tap “Get the .ipa” below and save the file, or download it on another device and bring it over."),
                L("Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.",
                  source.displayName),
                loopbackOn ? L("Turn Loopback back on, then tap Install.") : L("Then tap Install."),
            ],
            actionLabel: L("Get the .ipa"), actionURLString: link.absoluteString)
    }

    static func pairing(codeRefused: Bool = false) -> Guide {
        if codeRefused {
            return Guide(
                title: L("That code didn't match"),
                systemImage: "lock.iphone",
                steps: [
                    L("In Settings, tap “Pair with SideInstaller” again."),
                    L("Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works."),
                ],
                actionLabel: nil, actionURLString: nil)
        }
        // The Live Activity, or the notification standing in for it, puts the
        // code over Settings; without either it's only in the app.
        let codeOverSettings = PairingLiveActivity.isAvailable || PairingNotification.mayShow
        var steps = [
            L("Open the Settings app, then go to Privacy & Security › Developer Mode."),
            L("Tap “Pair with SideInstaller”."),
            L("Enter your iPhone’s passcode if it asks for it."),
            codeOverSettings
                ? L("Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.")
                : L("Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings."),
        ]
        // The system's prompt gives no reason, and comes up with these steps.
        if PairingNotification.willAsk {
            steps.insert(L("Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings."), at: 0)
        }
        return Guide(
            title: L("Pair this iPhone in Settings"),
            systemImage: "lock.iphone",
            steps: steps,
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown on an iPhone below iOS 27, where the pairing file has to be made
    /// somewhere else and brought over. From iOS 26.4 on it has to be a remote
    /// pairing (RPPairing) file: lockdownd hangs up on apps that use a lockdown
    /// one (`Engine.lockdownWorksOverLoopback`).
    static var importPairing: Guide {
        let first = L("iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.", Engine.minimumOSText)
        let last = L("Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.", Engine.minimumOSText)
        guard Engine.lockdownWorksOverLoopback else {
            return Guide(
                title: L("Import a pairing file"),
                systemImage: "lock.doc",
                steps: [first,
                        L("From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.")]
                    + remotePairingSteps + [last],
                actionLabel: L("Get idevice_pair"),
                actionURLString: idevicePairURL)
        }
        return Guide(
            title: L("Import a pairing file"),
            systemImage: "lock.doc",
            steps: [
                first,
                L("On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”)."),
                L("Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable."),
                last,
            ],
            actionLabel: L("Get jitterbugpair"),
            actionURLString: "https://github.com/osy/Jitterbug/releases")
    }

    /// Shown from iOS 26.4 on, below iOS 27, when the imported pairing file
    /// holds only a lockdown record: lockdownd hangs up on an app that uses it,
    /// and would with a new one just the same.
    static var remotePairingNeeded: Guide {
        Guide(
            title: L("Make a remote pairing file"),
            systemImage: "lock.doc",
            steps: [L("The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.")]
                + remotePairingSteps
                + [L("Come back here, tap “Replace” on the Pairing file card, and pick it.")],
            actionLabel: L("Get idevice_pair"),
            actionURLString: idevicePairURL)
    }

    /// Making a remote pairing (RPPairing) file on a computer with idevice_pair
    /// and bringing it over. iLoader's exported file carries one as well,
    /// beside its lockdown record.
    private static var remotePairingSteps: [String] {
        [
            L("On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done."),
            L("Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too."),
        ]
    }

    private static let idevicePairURL = "https://github.com/jkcoxson/idevice_pair/releases/latest"

    /// Shown when Apple refuses a certificate because one exists (error 7460).
    /// When SideStore's certificate can be had, using it comes first.
    static func certExists(sideStoreCertificate: Bool) -> Guide {
        Guide(
            title: L("A signing certificate already exists"),
            systemImage: "exclamationmark.shield",
            steps: [
                L("Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending."),
                L("SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone."),
                sideStoreCertificate
                    ? L("If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.")
                    : nil,
                L("Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there."),
                L("Revoking is permanent: every app already signed with that certificate stops launching, on every device."),
                L("Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again."),
            ].compactMap { $0 },
            actionLabel: nil, actionURLString: nil)
    }

    /// Shown when the UDID couldn't be registered with the developer team, with
    /// separate advice for a device-limit rejection.
    static func deviceRegistration(udid: String, raw: String) -> Guide {
        var steps: [String] = []
        if Engine.isDeviceLimitError(raw) {
            steps.append(L("Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets."))
            steps.append(L("Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again."))
        } else {
            steps.append(L("SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable."))
        }
        if !udid.isEmpty {
            steps.append(L("If it keeps failing, add the device by hand. Its UDID is:"))
            steps.append(udid)
            steps.append(L("Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again."))
        }
        return Guide(
            title: L("Couldn't register this device"),
            systemImage: "iphone.badge.exclamationmark",
            steps: steps,
            actionLabel: udid.isEmpty ? nil : L("Open device list"),
            actionURLString: udid.isEmpty ? nil : "https://developer.apple.com/account/resources/devices/list")
    }

    static func trust(appName: String) -> Guide {
        Guide(
            title: L("Last step: trust %@", appName),
            systemImage: "checkmark.seal",
            steps: [
                L("Open Settings › General › VPN & Device Management."),
                L("Tap your Apple ID under “Developer App”, then tap Trust."),
                L("Open %@ from your Home Screen — you're done.", appName),
            ],
            actionLabel: nil, actionURLString: nil)
    }

    /// What's left after an install signed with an imported certificate. An
    /// enterprise certificate's developer is trusted once, under “Enterprise
    /// App”; a paid account's development and ad hoc apps need no trusting, as
    /// iOS checks them itself, so only the app's own setup is left, if any.
    /// Nil when nothing is.
    /// After SideInstaller was re-signed beside itself: switching to the new
    /// copy, which removes this one.
    static func selfResigned(_ info: SigningIdentityInfo, oldCopyIsFree: Bool) -> Guide {
        var steps = [
            L("Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library."),
            oldCopyIsFree
                ? L("It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.")
                : L("It already has your certificate and pairing file, and offers to remove this copy."),
        ]
        if info.profile.kind == .enterprise {
            let developer = info.certificate.teamName.isEmpty ? info.profile.teamName : info.certificate.teamName
            steps.insert(L("First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.",
                           developer), at: 0)
        }
        return Guide(title: L("Next: switch to the new SideInstaller"), systemImage: "arrow.left.arrow.right",
                     steps: steps)
    }

    static func afterImportedSigning(_ info: SigningIdentityInfo, appName: String,
                                     madeira: MadeiraHandoff?, altStorePairing: Bool?) -> Guide? {
        var guide: Guide
        if let madeira {
            guide = trustMadeira(holding: madeira)
            // Madeira renews its signing with an Apple ID's sign-in, which it
            // isn't given here.
            let until = info.expires.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
                .locale(Localizer.locale))
            guide.steps[guide.steps.count - 1] = L("Its signing lasts until %@, when your certificate or profile runs out.", until)
        } else if let altStorePairing {
            guide = trustAltStore(holdingPairing: altStorePairing)
        } else {
            guide = trust(appName: appName)
        }
        if info.profile.kind == .enterprise {
            let developer = info.certificate.teamName.isEmpty ? info.profile.teamName : info.certificate.teamName
            guide.steps[1] = L("Tap “%@” under “Enterprise App”, then tap Trust.", developer)
            return guide
        }
        guide.steps.removeFirst(2)
        // Only “Open it from your Home Screen”, which needs no popup.
        guard guide.steps.count > 1 else { return nil }
        guide.title = L("Next: set up %@", appName)
        guide.systemImage = "list.bullet"
        return guide
    }

    /// The trust step for Madeira, followed by what its own setup still asks
    /// for, and how its signing is kept alive. With the pairing file already
    /// inside, its setup shows that route as done. With the sign-in inside,
    /// Madeira renews its own signing; without, it's refreshed from the Tools
    /// tab like any other app.
    static func trustMadeira(holding handoff: MadeiraHandoff) -> Guide {
        var guide = trust(appName: MadeiraPairingHandoff.appName)
        guide.steps[guide.steps.count - 1] = L("Open Madeira from your Home Screen.")
        guide.steps.append(handoff.pairing
            ? L("In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.")
            : L("In its setup, under “Set up JIT”, pick how this iPhone gets JIT."))
        guide.steps.append(handoff.signIn
            ? L("Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.")
            : L("Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps."))
        return guide
    }

    /// The trust step for AltStore, then what it needs to install and refresh
    /// apps without a computer: its Remote AltServer, whose setup skips pairing
    /// when the pairing file is already inside.
    static func trustAltStore(holdingPairing: Bool) -> Guide {
        var guide = trust(appName: AltStorePairingHandoff.appName)
        guide.steps[guide.steps.count - 1] = L("Open AltStore from your Home Screen and sign in with your Apple ID.")
        guide.steps.append(holdingPairing
            ? L("To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.")
            : L("To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps."))
        return guide
    }

    /// Shown after a LiveContainer install, which needs SideStore's certificate.
    static var liveContainerImport: Guide {
        Guide(
            title: L("Import the certificate into LiveContainer"),
            systemImage: "arrow.down.doc",
            steps: [
                L("Open LiveContainer from your Home Screen."),
                L("Tap the Settings tab."),
                L("Tap “Import Certificate From SideStore”."),
            ],
            actionLabel: nil, actionURLString: nil)
    }
}

// MARK: - C logging callback

/// Forwards Rust log lines to the activity log, which redacts them off the
/// main thread.
private let siLogCallback: SILogCallback = { _, msg in
    guard let msg = msg else { return }
    LogStore.shared.append("[rust] " + String(cString: msg))
}

/// The 2FA callback every Apple ID sign-in hands Rust, with its
/// `AppleSignInTicket` as the context, so the sheet answers each request for
/// the sign-in that made it.
let appleSignInTwoFactorCallback: SITwoFactorCb = { ctx, request, outBuf, bufLen in
    guard let ticket = AppleSignInTicket.from(context: ctx) else { return 0 }
    return Engine.shared.answerTwoFactor(request: request, outBuf: outBuf, len: Int(bufLen), for: ticket)
}

/// Counts what currently has the user's attention — a Trust prompt — so a 2FA
/// sheet can wait for it to finish. Thread-safe.
final class AttentionGate {
    /// Posted on the main queue when something starts or stops holding the
    /// user's attention, for the install's Live Activity (`InstallActivity`).
    static let didChange = Notification.Name("AttentionGateDidChange")

    private let condition = NSCondition()
    private var holders = 0

    /// True while something holds the user's attention.
    var isHeld: Bool {
        condition.lock()
        defer { condition.unlock() }
        return holders > 0
    }

    func begin() {
        condition.lock()
        holders += 1
        let changed = holders == 1
        condition.unlock()
        if changed { announce() }
    }

    func end() {
        condition.lock()
        let changed = holders == 1
        holders = max(0, holders - 1)
        if holders == 0 { condition.broadcast() }
        condition.unlock()
        if changed { announce() }
    }

    private func announce() {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: Self.didChange, object: self)
        }
    }

    /// Blocks until nothing holds the user's attention. Never on the main thread.
    func waitUntilFree() {
        condition.lock()
        while holders > 0 { condition.wait() }
        condition.unlock()
    }
}

// MARK: - Two-factor prompt

/// What a sign-in is waiting for, decoded from the request Rust hands the 2FA
/// callback. `SITwoFactorCb` in sideinstaller.h documents the JSON.
struct TwoFactorPrompt: Decodable, Equatable {
    enum Method: String, Decodable {
        /// A code went to the account's trusted Apple devices.
        case device
        /// A code was texted to the selected number.
        case sms
        /// Apple is calling the selected number to read a code out.
        case voice
        /// The last method failed and nothing is pending, so the user picks one.
        case choose
    }

    struct Number: Decodable, Equatable, Identifiable {
        let id: UInt32
        /// Masked by Apple, as in "+39 ••• ••• ••89".
        let number: String
        /// "sms" or "voice", or empty when Apple doesn't say. A voice-only
        /// number, such as a landline, can't take a text.
        let pushMode: String

        var takesTexts: Bool { pushMode != "voice" }
    }

    let method: Method
    let selectedNumberId: UInt32?
    let lastError: String?
    let numbers: [Number]

    /// The errors isideload itself writes into `lastError` when Apple turns a
    /// way of getting the code away (`PHONE_CODE_REFUSED`,
    /// `DEVICE_CODE_UNCONFIRMED` in `apple_account.rs`); keep them in step.
    static let isideloadErrors: Set<String> = [
        "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.",
        "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.",
    ]

    /// `lastError` as the sheet shows it: Apple's own as it came, isideload's
    /// in the app's language.
    var shownError: String? {
        lastError.map { Self.isideloadErrors.contains($0) ? L($0) : $0 }
    }

    /// For a request that can't be read: the one prompt that always makes sense.
    static let deviceOnly = TwoFactorPrompt(method: .device, selectedNumberId: nil, lastError: nil, numbers: [])

    var selectedNumber: Number? { numbers.first { $0.id == selectedNumberId } }

    /// Whether a code is on its way, so the sheet should ask for it.
    var expectsCode: Bool { method != .choose }

    var logLine: String {
        let what = switch method {
        case .device: "2FA required — a code was sent to your trusted devices."
        case .sms:    "2FA: a code was texted to \(selectedNumber?.number ?? "your phone")."
        case .voice:  "2FA: Apple is calling \(selectedNumber?.number ?? "your phone") with a code."
        case .choose: "2FA: that method didn't work — choose another."
        }
        return lastError.map { "\(what) Apple said: \($0)" } ?? what
    }
}

extension TwoFactorPrompt {
    init?(json: String) {
        guard let prompt = try? JSONDecoder().decode(TwoFactorPrompt.self, from: Data(json.utf8)) else {
            return nil
        }
        self = prompt
    }
}

/// The sheet's reply, encoded as the JSON Rust's `TwoFactorAnswer` reads.
enum TwoFactorAnswer: Equatable {
    case code(String)
    case sms(UInt32)
    case voice(UInt32)
    case devices
    case resend

    var json: String? {
        struct Wire: Encodable {
            let action: String
            var code: String?
            var id: UInt32?
        }
        let wire = switch self {
        case .code(let code): Wire(action: "code", code: code)
        case .sms(let id):    Wire(action: "sms", id: id)
        case .voice(let id):  Wire(action: "voice", id: id)
        case .devices:        Wire(action: "devices")
        case .resend:         Wire(action: "resend")
        }
        return (try? JSONEncoder().encode(wire)).flatMap { String(data: $0, encoding: .utf8) }
    }

    /// For the console, which must never carry the code itself.
    var logLine: String {
        switch self {
        case .code:    "2FA: checking the code…"
        case .sms:     "2FA: asking Apple to text a code…"
        case .voice:   "2FA: asking Apple to call with a code…"
        case .devices: "2FA: asking Apple to send a code to your devices…"
        case .resend:  "2FA: asking Apple for a new code…"
        }
    }
}

/// The two-factor sheet's state: the request it shows, whose it is, and
/// where it stands.
struct TwoFactorPhase: Equatable {
    /// The request the sheet answers (`TwoFactorRequests`).
    let request: Int
    /// The sign-in that made it (`AppleSignInTicket.id`).
    let signIn: Int
    /// The Apple ID the code is for.
    let appleID: String
    let prompt: TwoFactorPrompt
    /// The answer the sign-in is acting on; nil while Apple waits on the user.
    var answer: TwoFactorAnswer?

    var isAsking: Bool { answer == nil }
}
