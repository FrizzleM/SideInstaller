import Foundation

/// One app that can receive the pairing file, as in iLoader's PAIRING_APPS
/// table, StikDebug's `pairingDestinationApps` and idevice_pair's
/// `known_apps.rs`. The file is written into its container over
/// house_arrest/AFC.
struct PairingTargetApp: Identifiable, Equatable {
    /// The display name the installed app reports, matched on and shown.
    let name: String
    /// Where the pairing file must land, relative to the app's Documents dir.
    let remoteRelativePath: String
    /// Restricts the entry to bundle ids containing this, which splits
    /// StikDebug's App Store and sideloaded builds, as iLoader's table does.
    /// Both read the same path now.
    let bundleIDContains: String?

    var id: String { name }

    /// Where SideStore lives in this app, for the apps that carry it.
    var sideStoreHome: SideStoreHome? {
        switch name {
        case "SideStore":     return .standalone
        case "LiveContainer": return .liveContainer
        default:              return nil
        }
    }

    /// True for an app that is handed the RPPairing record alone and nothing
    /// else; see `MadeiraPairingHandoff` and `ARMSX3PairingHandoff`.
    var takesRemoteRecordOnly: Bool {
        name == MadeiraPairingHandoff.appName || name == ARMSX3PairingHandoff.appName
    }

    /// The supported apps, in display order. `StikDebug (Sideloaded)` is
    /// reached only through the bundle-id check in `PairingTargets.match`.
    static let all: [PairingTargetApp] = [
        .init(name: "SideStore",
              remoteRelativePath: "ALTPairingFile.mobiledevicepairing",
              bundleIDContains: nil),
        .init(name: "LiveContainer",
              remoteRelativePath: "SideStore/Documents/ALTPairingFile.mobiledevicepairing",
              bundleIDContains: nil),
        .init(name: "Feather",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        // A signer like Feather; StikDebug and idevice_pair place it here.
        .init(name: "Ksign",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "StikDebug",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        // StikDebug reads Documents/pairingFile.plist in every build. It takes
        // rp_pairing_file.plist only as a leftover of older builds: moved in
        // when it has no pairing yet, deleted unread otherwise
        // (`PairingFileStore.prepareURL`). iLoader moved back on 2026-10-15.
        .init(name: "StikDebug (Sideloaded)",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: "com.stik.stikdebug"),
        // stossy11's debugger, which reads Documents/pairingFile.plist with
        // rp_pairing_file_read as StikDebug does (its `DeviceManager.swift`).
        .init(name: "StosDebug",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "StikTest",
              remoteRelativePath: "stiktest_pairing.plist",
              bundleIDContains: nil),
        .init(name: "Protokolle",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "Antrag",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "SparseBox",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "StikStore",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "ByeTunes",
              remoteRelativePath: "pairing file/pairingFile.plist",
              bundleIDContains: nil),
        .init(name: "Reynard",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        // Its own file name, as StikDebug and idevice_pair write it.
        .init(name: "Auto Capture",
              remoteRelativePath: "rpPairingFile.plist",
              bundleIDContains: nil),
        .init(name: "PanicAnalyzer",
              remoteRelativePath: "pairingFile.plist",
              bundleIDContains: nil),
        .init(name: MadeiraPairingHandoff.appName,
              remoteRelativePath: MadeiraPairingHandoff.remoteRelativePath,
              bundleIDContains: nil),
        .init(name: ARMSX3PairingHandoff.appName,
              remoteRelativePath: ARMSX3PairingHandoff.remoteRelativePath,
              bundleIDContains: nil),
    ]
}

/// A table entry paired with the bundle id installation_proxy reported for it.
struct InstalledPairingTarget: Identifiable, Equatable {
    let app: PairingTargetApp
    let bundleID: String

    var id: String { bundleID }
    var name: String { app.name }
    var remoteRelativePath: String { app.remoteRelativePath }
}

enum PairingTargets {

    /// Match the installed apps against `PairingTargetApp.all` by display name,
    /// mapping sideloaded StikDebug to its own entry. Keeps the table's order.
    /// An app installed more than once is listed once per copy: each has its
    /// own container, and its bundle ID under its name tells it apart.
    static func match(installed apps: [DeviceConnection.InstalledApp]) -> [InstalledPairingTarget] {
        var out: [InstalledPairingTarget] = []
        var seen = Set<String>()

        for app in apps {
            guard let display = app.displayName else { continue }

            let entry: PairingTargetApp?
            if display == "StikDebug" {
                let sideloaded = app.bundleID.contains("com.stik.stikdebug")
                entry = PairingTargetApp.all.first {
                    $0.name == (sideloaded ? "StikDebug (Sideloaded)" : "StikDebug")
                }
            } else {
                // Plain entries only, skipping the bundle-id-gated variant.
                entry = PairingTargetApp.all.first { $0.name == display && $0.bundleIDContains == nil }
            }

            guard let entry, seen.insert(app.bundleID).inserted else { continue }
            out.append(InstalledPairingTarget(app: entry, bundleID: app.bundleID))
        }

        return out.sorted {
            (PairingTargetApp.all.firstIndex(of: $0.app) ?? .max)
                < (PairingTargetApp.all.firstIndex(of: $1.app) ?? .max)
        }
    }

    /// What a message calls `target`: its name, and its bundle ID too when
    /// `targets` has another copy of the app.
    static func title(of target: InstalledPairingTarget,
                      among targets: [InstalledPairingTarget]) -> String {
        targets.filter { $0.name == target.name }.count > 1
            ? "\(target.name) (\(target.bundleID))" : target.name
    }
}

/// Which records a pairing file contains. Determines the tunnel route
/// (RPPairing, or CoreDeviceProxy over lockdown) and whether AltStore-family
/// apps can read the file as-is.
struct PairingFileKind: Hashable {

    /// RPPairing record (`public_key`, `private_key`, `identifier`), used by
    /// `tunnel_create_rppairing`. Created by on-device pairing (iOS 27+), and
    /// on a computer by idevice_pair's “Remote pairing” and iLoader: from iOS
    /// 26.4 on, the only kind that connects through the loopback VPN.
    let hasRemotePairing: Bool
    /// Lockdown record (`HostCertificate`, `HostPrivateKey`, `DeviceCertificate`),
    /// as written by jitterbugpair, pymobiledevice3 and idevicepair. Used by the
    /// CoreDeviceProxy route, and read by minimuxer (SideStore, LiveContainer)
    /// and Feather.
    let hasLockdown: Bool
    /// The device's UDID, if the file includes one.
    let udid: String?

    /// True when at least one record is there to connect with.
    var isUsable: Bool { hasRemotePairing || hasLockdown }

    /// Nothing at all — a file that isn't a pairing file, or isn't a plist.
    static let none = PairingFileKind(hasRemotePairing: false, hasLockdown: false, udid: nil)

    static func of(path: String) -> PairingFileKind {
        guard let data = try? Data(contentsOf: URL(fileURLWithPath: path)) else { return .none }
        return of(data: data)
    }

    static func of(data: Data) -> PairingFileKind {
        guard !data.isEmpty,
              let parsed = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil),
              let dict = parsed as? [String: Any]
        else { return .none }

        // idevice rejects a key that isn't exactly 32 bytes, so check the length
        // here too rather than calling a file usable that it will refuse.
        let ed25519 = { (key: String) in (dict[key] as? Data)?.count == 32 }
        let remote = ed25519("public_key") && ed25519("private_key")
            && (dict["identifier"] as? String)?.isEmpty == false

        let present = { (key: String) in
            // Both plist parsers accept these as data; XML plists from some
            // tools carry the PEM as a string instead.
            (dict[key] as? Data)?.isEmpty == false || (dict[key] as? String)?.isEmpty == false
        }
        let lockdown = present("HostCertificate") && present("HostPrivateKey")
            && present("DeviceCertificate")

        let udid = (dict["UDID"] as? String).flatMap { $0.isEmpty ? nil : $0 }
        return PairingFileKind(hasRemotePairing: remote, hasLockdown: lockdown, udid: udid)
    }
}

/// The pairing file given to other apps: RPPairing and lockdown records merged
/// into one plist.
///
/// SideInstaller's tunnel and StikDebug (sideloaded) use the RPPairing keys
/// (`public_key`, `private_key`, `identifier`, `alt_irk`). minimuxer (SideStore,
/// LiveContainer) and Feather use the lockdown record (HostID, SystemBUID,
/// certificates and keys, escrow bag, UDID).
///
/// As in iLoader, both go in one plist; each parser ignores keys it doesn't use.
enum CompositePairingFile {

    /// UDID the cached lockdown record belongs to, so a different (or wiped)
    /// device pairs again instead of reusing it.
    private static let udidKey = "lockdownPairRecordUDID"
    private static let hostIDKey = "lockdownHostID"
    private static let systemBUIDKey = "lockdownSystemBUID"

    enum BuildError: LocalizedError {
        case notAPlistDictionary(String)

        var errorDescription: String? {
            switch self {
            case let .notAPlistDictionary(what):
                return L("The %@ record isn't a plist dictionary.", what)
            }
        }
    }

    // MARK: Host identity

    /// This host's lockdown HostID and SystemBUID, generated once and persisted
    /// so re-pairing replaces the device's record instead of using another slot.
    /// Uppercase UUIDs, as usbmuxd uses.
    static var hostID: String { persistentUUID(forKey: hostIDKey) }
    static var systemBUID: String { persistentUUID(forKey: systemBUIDKey) }

    private static func persistentUUID(forKey key: String) -> String {
        if let stored = UserDefaults.standard.string(forKey: key), !stored.isEmpty {
            return stored
        }
        let fresh = UUID().uuidString      // already uppercase
        UserDefaults.standard.set(fresh, forKey: key)
        return fresh
    }

    // MARK: The cached classic half

    /// The stored lockdown record, if it belongs to `udid`. Only the record is
    /// cached (pairing needs a Trust tap); merging is cheap and redone each time.
    static func cachedLockdownRecord(forUDID udid: String?) -> Data? {
        guard let udid, !udid.isEmpty,
              UserDefaults.standard.string(forKey: udidKey) == udid,
              let data = try? Data(contentsOf: PrivateStore.lockdownPairRecord),
              !data.isEmpty
        else { return nil }
        return data
    }

    static func storeLockdownRecord(_ data: Data, forUDID udid: String?) throws {
        try data.write(to: PrivateStore.lockdownPairRecord, options: .atomic)
        UserDefaults.standard.set(udid ?? "", forKey: udidKey)
    }

    // MARK: Merging

    /// Merge a classic lockdown record with an RPPairing record and stamp in the
    /// UDID, which the classic `Pair` response doesn't carry and minimuxer needs.
    /// The RPPairing keys win on a collision, as in iLoader's
    /// `plist!(dict { :< lockdown_plist, :< rppairing_plist })`.
    static func merge(lockdown: Data, rpPairing: Data, udid: String?) throws -> Data {
        var merged = try dictionary(from: lockdown, describing: "lockdown")
        for (key, value) in try dictionary(from: rpPairing, describing: "RPPairing") {
            merged[key] = value
        }
        if let udid, !udid.isEmpty, (merged["UDID"] as? String)?.isEmpty != false {
            merged["UDID"] = udid
        }
        // XML, not binary: SideStore reads the file as a UTF-8 string and hands
        // that string, not the bytes, to minimuxer.
        return try PropertyListSerialization.data(fromPropertyList: merged,
                                                  format: .xml,
                                                  options: 0)
    }

    /// Adds `udid` to a record that has no UDID (minimuxer needs it). Returns the
    /// data unchanged if a UDID is already present.
    static func stampingUDID(_ udid: String, into data: Data) throws -> Data {
        var dict = try dictionary(from: data, describing: "pairing")
        guard (dict["UDID"] as? String)?.isEmpty != false else { return data }
        dict["UDID"] = udid
        // XML, for the same reason as in `merge`.
        return try PropertyListSerialization.data(fromPropertyList: dict, format: .xml, options: 0)
    }

    private static func dictionary(from data: Data, describing what: String) throws -> [String: Any] {
        let parsed = try PropertyListSerialization.propertyList(from: data, options: [], format: nil)
        guard let dict = parsed as? [String: Any] else {
            throw BuildError.notAPlistDictionary(what)
        }
        return dict
    }

    // MARK: The merged file on disk

    /// Write the merged record out and return its path.
    static func store(_ data: Data) throws -> String {
        try data.write(to: PrivateStore.combinedPairingFile, options: .atomic)
        return PrivateStore.combinedPairingFile.path
    }

    /// Path of the merged file, if it exists and isn't empty. Used by Export.
    static func existingPath() -> String? {
        let url = PrivateStore.combinedPairingFile
        let size = ((try? FileManager.default.attributesOfItem(atPath: url.path)[.size]) as? Int) ?? 0
        return size > 0 ? url.path : nil
    }

    /// Deletes the merged file (e.g. after a new RPPairing record). The cached
    /// lockdown record is kept.
    static func invalidateMerged() {
        try? FileManager.default.removeItem(at: PrivateStore.combinedPairingFile)
    }
}

/// The pairing hand-off Madeira reads.
///
/// Madeira's built-in JIT keeps this iPhone's RPPairing file in its Keychain,
/// which nothing outside the app can write to. Whenever it looks for that file
/// it first moves in one it finds at `Documents/StikJIT/pairingFile.plist`,
/// where its builds before the Keychain kept it, and deletes that copy
/// (`JITPairingFileStore.moveLegacyFile` in Madeira's `JITSetup.swift`). That
/// folder is reachable over house_arrest, so the record goes there.
///
/// Madeira takes the file only if it is an RPPairing record, and leaves
/// anything else lying in Documents, so a pairing file without one isn't
/// written at all, and one that also holds a lockdown record is cut down to
/// the RPPairing keys, as Madeira's own pairing writes them.
enum MadeiraPairingHandoff {

    /// Madeira's home-screen name, as installation_proxy reports it.
    static let appName = "Madeira"
    /// Its bundle id as published (spelled this way upstream), before signing
    /// appends the team id.
    static let bundleID = "com.willfaust.madeora"

    /// True for Madeira's bundle id and any under it: a build published with
    /// a suffix ("com.willfaust.madeora.test"), or a signed one, which has the
    /// team id appended.
    static func isMadeira(bundleID id: String) -> Bool {
        id == bundleID || id.hasPrefix(bundleID + ".")
    }
    /// Where the record goes, relative to Madeira's Documents.
    static let remoteRelativePath = "StikJIT/pairingFile.plist"

    /// The RPPairing record in `pairingFile` on its own, or nil if it holds
    /// none that Madeira would accept.
    static func record(from pairingFile: Data) -> Data? {
        // The same test Madeira runs: both keys 32 bytes, and an identifier.
        guard PairingFileKind.of(data: pairingFile).hasRemotePairing else { return nil }
        return (try? SideStorePairingHandoff.split(pairingFile, udid: nil))?.remote
    }
}

/// The pairing hand-off ARMSX3 reads.
///
/// ARMSX3's JIT keeps this iPhone's RPPairing file in its Library, at
/// `Application Support/StikJIT/pairingFile.plist`, which house_arrest can't
/// reach. Every time it opens, before `main()`, it moves in a
/// `pairingFile.plist` it finds at the top of its Documents, replacing the one
/// it had, and deletes that copy (`Armsx3TakeDocumentsDrop` in ARMSX3's
/// `ios/jit-enabler/StikJITExtensionLauncher.m`). That is the folder ARMSX3
/// tells its users to drop the file in from Files, and house_arrest reaches it.
///
/// ARMSX3 takes the file only if it is an RPPairing record (its JIT reaches
/// lockdownd through the RSD tunnel, never with a lockdown record), and leaves
/// anything else lying in Documents. So, as for Madeira, a pairing file without
/// one isn't written at all, and one that also holds a lockdown record is cut
/// down to the RPPairing keys.
enum ARMSX3PairingHandoff {

    /// ARMSX3's home-screen name, as installation_proxy reports it.
    static let appName = "ARMSX3"
    /// Where the record goes, relative to ARMSX3's Documents.
    static let remoteRelativePath = "pairingFile.plist"

    /// The RPPairing record in `pairingFile` on its own, or nil if it holds
    /// none that ARMSX3 would accept.
    static func record(from pairingFile: Data) -> Data? {
        // The same test ARMSX3 runs (`armsx3_pairing_shape_of`): both keys 32
        // bytes, and an identifier.
        guard PairingFileKind.of(data: pairingFile).hasRemotePairing else { return nil }
        return (try? SideStorePairingHandoff.split(pairingFile, udid: nil))?.remote
    }
}

/// What an install put into Madeira.
struct MadeiraHandoff: Equatable {
    /// The pairing file, for its built-in JIT.
    var pairing = false
    /// The sign-in it renews its own signing with.
    var signIn = false
}

/// The pairing hand-off AltStore Classic reads from 2.3.1 on: the RPPairing
/// record on its own, as an XML plist, at `Documents/ALTPairingFile.plist`,
/// where AltServer writes it after installing AltStore (altstoreio/AltStore
/// 5811912, 23 September 2026). AltStore takes it into its Keychain as its
/// Remote AltServer is set up, which then skips pairing.
///
/// Only an RPPairing record connects: AltStore's `OnDeviceClient` refuses one
/// without `private_key`. A lockdown record would be taken all the same and
/// then fail, so none is written without an RPPairing one, and AltStore pairs
/// during that setup instead. AltStore 2.3 read the record from its own bundle,
/// sealed with the signing certificate's machine ID (`ALTPairingFile.dat`),
/// which signing still adds for it (vendored isideload, change 9).
enum AltStorePairingHandoff {

    /// AltStore's home-screen name, as installation_proxy reports it.
    static let appName = "AltStore"
    /// AltStore Classic's bundle ID as published, before signing appends the
    /// team ID. Signing sets up only this one as AltStore, not the beta's
    /// ("com.rileytestut.AltStore.Beta").
    static let bundleID = "com.rileytestut.AltStore"
    /// Where the record goes, relative to AltStore's Documents.
    static let remoteRelativePath = "ALTPairingFile.plist"

    /// True for AltStore Classic's bundle ID, as published or with the team ID
    /// an earlier signing appended; false for the beta's.
    static func isAltStore(bundleID id: String) -> Bool {
        id == bundleID || (id.hasPrefix(bundleID + ".") && !id.hasPrefix(bundleID + ".Beta"))
    }

    /// The RPPairing record in `pairingFile` on its own, as idevice writes it
    /// for AltServer, or nil if it holds none AltStore could connect with.
    static func record(from pairingFile: Data) -> Data? {
        guard PairingFileKind.of(data: pairingFile).hasRemotePairing else { return nil }
        return (try? SideStorePairingHandoff.split(pairingFile, udid: nil))?.remote
    }
}

/// The sign-in Madeira renews its own signing with.
///
/// Madeira refreshes itself the way SideStore does: it asks Apple for a new
/// provisioning profile and installs it over its pairing. It never asks for an
/// Apple ID, though. SideInstaller leaves it the developer-portal token this
/// sign-in got and the anisette identity the token was issued to, with no
/// password: what SideStore keeps for the same purpose. Apple states an expiry
/// for the token; once it has passed, or the Apple ID's password changes, a new
/// install hands over a new one.
///
/// The file goes outside Documents, which the Files app shows, into Library.
/// Madeira moves it into its Keychain when it next starts and deletes it
/// (`SigningAccountStore.takeIn` in Madeira's `SigningRefresh.swift`). Only a
/// Madeira build that says it reads the file gets one, so the token is never
/// left where nothing takes it in.
enum MadeiraSigningHandoff {

    /// The Info.plist key under which a Madeira build names the version of
    /// the hand-over it reads.
    static let infoKey = "MadeiraSigningAccountVersion"
    static let version = 1
    /// Where the file goes, relative to Madeira's container.
    static let containerPath = "Library/Application Support/SigningAccount.plist"

    /// How many anisette servers Madeira is given at most.
    static let serverLimit = 6

    /// `account`, the JSON `si_signing_account` returns, with the anisette
    /// servers a sign-in tries added to it, the one in use first.
    static func adding(anisetteServers: [String], to account: String) -> String? {
        guard var fields = (try? JSONSerialization.jsonObject(with: Data(account.utf8))) as? [String: Any]
        else { return nil }
        fields["anisette_servers"] = anisetteServers
        return (try? JSONSerialization.data(withJSONObject: fields)).flatMap { String(data: $0, encoding: .utf8) }
    }

    /// The hand-over as Madeira decodes it (its `SigningAccount`), from the JSON
    /// `adding(anisetteServers:to:)` returns. Nil unless everything Madeira
    /// checks for is there, such as an identity of 16 bytes. Madeira refuses an
    /// anisette server not reached over HTTPS, so those are left out, and the
    /// one in use has to be one it takes: any server can serve the identity,
    /// but that one is the user's choice.
    static func plist(from account: String) -> [String: Any]? {
        guard let fields = (try? JSONSerialization.jsonObject(with: Data(account.utf8))) as? [String: Any]
        else { return nil }
        let text = { (key: String) in (fields[key] as? String).flatMap { $0.isEmpty ? nil : $0 } }
        let bytes = { (key: String) in text(key).flatMap { Data(base64Encoded: $0) } }
        let secure = { (server: String) in URL(string: server)?.scheme == "https" }
        guard let team = text("team_id"), let adsid = text("adsid"), let token = text("token"),
              let identifier = bytes("anisette_identifier"), identifier.count == 16,
              let provisioning = bytes("anisette_adi_pb"), !provisioning.isEmpty,
              let servers = fields["anisette_servers"] as? [String], let inUse = servers.first, secure(inUse)
        else { return nil }

        var handoff: [String: Any] = [
            "version": version,
            "teamID": team,
            "adsID": adsid,
            "token": token,
            "anisetteIdentifier": identifier,
            "anisetteProvisioning": provisioning,
            "anisetteServers": Array(servers.filter(secure).prefix(serverLimit)),
        ]
        // Zero when Apple stated no expiry: Madeira then shows none.
        if let expires = (fields["token_expires"] as? NSNumber)?.doubleValue, expires > 0 {
            handoff["tokenExpires"] = Date(timeIntervalSince1970: expires)
        }
        return handoff
    }
}

/// Where SideStore lives inside the app that receives the pairing file.
enum SideStoreHome {
    /// SideStore installed on its own.
    case standalone
    /// SideStore as LiveContainer's built-in guest, whose home folder is
    /// Documents/SideStore in LiveContainer's container.
    case liveContainer

    /// SideStore's Documents, relative to the host app's Documents.
    var documentsPrefix: String {
        switch self {
        case .standalone:    return ""
        case .liveContainer: return "SideStore/Documents/"
        }
    }

    /// SideStore's settings plist, relative to the host app's container root.
    /// LiveContainer keeps a guest's settings in the guest's home folder, named
    /// after its bundle id, which signing leaves unchanged for frameworks.
    func preferencesPath(hostBundleID: String) -> String {
        switch self {
        case .standalone:    return "Library/Preferences/\(hostBundleID).plist"
        case .liveContainer: return "Documents/SideStore/Library/Preferences/com.SideStore.SideStore.plist"
        }
    }
}

/// The pairing hand-off SideStore expects from nightly 0.7.0-20260920 on.
///
/// Those builds ignore `ALTPairingFile.mobiledevicepairing`, which older builds
/// (and LiveContainer's built-in SideStore, so far) still read. They keep one
/// file per protocol, reject a file holding both records as ambiguous, and load
/// neither until an import has turned `isPairingReset` off (it defaults to on)
/// and recorded the file's protocol in `activePairingProtocol`. So each record
/// goes in its own file, and both settings are written into SideStore's
/// preferences, as its own import does.
enum SideStorePairingHandoff {

    static let lockdownFileName = "PairingFile_Lockdown.plist"
    static let remoteFileName = "PairingFile_RemoteRP.plist"

    /// The keys minimuxer requires for each protocol (MinimuxerCommon's
    /// `PairingFile.swift`).
    private static let requiredLockdownKeys = [
        "WiFiMACAddress", "SystemBUID", "RootPrivateKey", "HostPrivateKey", "HostID",
        "RootCertificate", "UDID", "EscrowBag", "HostCertificate", "DeviceCertificate",
    ]
    private static let requiredRemoteKeys = ["private_key", "public_key", "identifier"]
    /// Every RPPairing key, including the optional `alt_irk`.
    static let remoteKeys: Set<String> = ["private_key", "public_key", "identifier", "alt_irk"]

    /// The records split out of the pairing file, each an XML plist (SideStore
    /// reads the file as a UTF-8 string).
    struct Records {
        /// The lockdown record alone, or nil if the file has no complete one.
        let lockdown: Data?
        /// The RPPairing record alone, or nil if the file has none.
        let remote: Data?
        /// Keys missing from a partial lockdown record, for the log.
        let missingLockdownKeys: [String]

        /// The protocol SideStore should load. Lockdown goes first: SideStore
        /// reaches lockdownd over the loopback VPN, while the RPPairing listener
        /// can refuse a tunnel from the device itself.
        var activeProtocol: String? {
            if lockdown != nil { return "lockdown" }
            if remote != nil { return "rppairing" }
            return nil
        }
    }

    /// Splits a pairing file (lockdown, RPPairing, or both merged) into one
    /// record per protocol, adding the UDID the lockdown record needs if missing.
    static func split(_ data: Data, udid: String?) throws -> Records {
        let parsed = try PropertyListSerialization.propertyList(from: data, options: [], format: nil)
        guard let dict = parsed as? [String: Any] else {
            throw CompositePairingFile.BuildError.notAPlistDictionary("pairing")
        }

        var lockdownDict = dict.filter { !remoteKeys.contains($0.key) }
        if let udid, !udid.isEmpty, (lockdownDict["UDID"] as? String)?.isEmpty != false {
            lockdownDict["UDID"] = udid
        }
        let missingLockdown = requiredLockdownKeys.filter { lockdownDict[$0] == nil }
        // A file with no lockdown keys at all isn't missing anything worth logging.
        let hasAnyLockdown = requiredLockdownKeys.contains { $0 != "UDID" && lockdownDict[$0] != nil }

        let remoteDict = dict.filter { remoteKeys.contains($0.key) }
        let hasRemote = requiredRemoteKeys.allSatisfy { remoteDict[$0] != nil }

        return Records(
            lockdown: missingLockdown.isEmpty ? try xml(lockdownDict) : nil,
            remote: hasRemote ? try xml(remoteDict) : nil,
            missingLockdownKeys: hasAnyLockdown ? missingLockdown : []
        )
    }

    /// Sets what SideStore's own import sets: pairing no longer reset, and the
    /// protocol whose file to load. A protocol picked in SideStore's settings
    /// lives in `preferredPairingProtocol`, which is left alone.
    static func applySettings(to prefs: inout [String: Any], activeProtocol: String) {
        prefs["isPairingReset"] = false
        prefs["activePairingProtocol"] = activeProtocol
    }

    private static func xml(_ dict: [String: Any]) throws -> Data {
        try PropertyListSerialization.data(fromPropertyList: dict, format: .xml, options: 0)
    }
}

/// The pairing file LiveContainer's built-in SideStore keeps, which “Get it
/// from SideStore” imports while SideInstaller runs inside LiveContainer.
///
/// Asking SideStore can't work there. iOS opens only the URL schemes in
/// LiveContainer's Info.plist, which has no `sideinstaller`, so the link
/// SideStore sends back goes nowhere. LiveContainer's own links don't help
/// either: while a guest app runs it drops every `livecontainer://` link it
/// doesn't handle itself, and its `open-url` forwarding wants the whole link
/// base64-encoded, which SideStore's reply can't produce.
///
/// SideInstaller runs in LiveContainer's own process, though, and the built-in
/// SideStore's home is the `SideStore` folder in LiveContainer's Documents
/// (`SideStoreHome.liveContainer`), so its files are read where they lie. The
/// SideStore that LiveContainer carries keeps one file per protocol, as
/// SideStore's nightlies do (`SideStorePairingHandoff`); its builds before
/// those kept one legacy file. The records found go into one file, as in
/// SideInstaller's own pairing file.
enum LiveContainerSideStorePairing {

    /// What looking for the built-in SideStore's pairing file came to.
    enum Outcome {
        /// A pairing file to import, and the files it was made from.
        case found(LinkedPairingFile, from: [String])
        /// SideInstaller runs in a LiveContainer Multitask Mode window: an app
        /// extension, which isn't let into LiveContainer's Documents.
        case unreachable
        /// No pairing file to be had.
        case notFound
    }

    /// The file SideStore read before it kept one per protocol. It can hold
    /// either record, or both.
    static let legacyFileName = "ALTPairingFile.mobiledevicepairing"

    /// A pairing file is a few KB; anything far bigger isn't one.
    private static let maxBytes = 1 << 20

    /// `+[NSUserDefaults sideStoreExist]`, which LiveContainer adds for its
    /// guest apps: whether it carries a built-in SideStore. Nil when it can't
    /// be asked (outside LiveContainer, or an older one).
    static var hasBuiltInSideStore: Bool? { liveContainerFlag("sideStoreExist") }

    /// Reads the built-in SideStore's pairing files. `log` gets a line for
    /// each one that is there but can't be used, and for why none was found.
    static func find(log: (String) -> Void) -> Outcome {
        guard let folder = documentsFolder else {
            log("Pairing import: LiveContainer's home folder isn't known.")
            return .notFound
        }
        guard hasBuiltInSideStore != false else {
            log("Pairing import: this LiveContainer has no built-in SideStore.")
            return .notFound
        }

        // Each protocol's own file, then the legacy one.
        var files: [(name: String, data: Data, kind: PairingFileKind)] = []
        var denied = false
        for name in [SideStorePairingHandoff.remoteFileName,
                     SideStorePairingHandoff.lockdownFileName, legacyFileName] {
            switch read(folder.appendingPathComponent(name)) {
            case .missing:
                continue
            case .denied:
                denied = true
            case .unusable(let reason):
                log("Pairing import: the built-in SideStore's \(name) \(reason).")
            case .file(let data):
                let kind = PairingFileKind.of(data: data)
                guard kind.isUsable else {
                    log("Pairing import: the built-in SideStore's \(name) isn't a pairing file.")
                    continue
                }
                files.append((name, data, kind))
            }
        }

        // Each record from its own protocol's file when that has it: SideStore
        // keeps a file it imported whole, so one can carry both records.
        let remote = files.first { $0.kind.hasRemotePairing }
        let lockdown = files.first { $0.name == SideStorePairingHandoff.lockdownFileName && $0.kind.hasLockdown }
            ?? files.first { $0.kind.hasLockdown }
        switch (remote, lockdown) {
        case (nil, nil):
            guard !denied else {
                log("Pairing import: the built-in SideStore's files can't be opened from here\(runsInMultitaskWindow ? " (a Multitask Mode window)" : "").")
                return runsInMultitaskWindow ? .unreachable : .notFound
            }
            log("Pairing import: the built-in SideStore has no pairing file.")
            return .notFound
        case let (one?, nil), let (nil, one?):
            return found(one.data, kind: one.kind, from: [one.name])
        case let (remote?, lockdown?) where remote.name == lockdown.name:
            return found(remote.data, kind: remote.kind, from: [remote.name])
        case let (remote?, lockdown?):
            do {
                let merged = try merge(lockdown: lockdown.data, remote: remote.data)
                return found(merged, kind: PairingFileKind.of(data: merged),
                             from: [lockdown.name, remote.name])
            } catch {
                // Then the one record this iOS connects with best.
                let one = Engine.lockdownWorksOverLoopback ? lockdown : remote
                log("Pairing import: couldn't merge \(lockdown.name) with \(remote.name) (\(error.localizedDescription)), so only \(one.name) is used.")
                return found(one.data, kind: one.kind, from: [one.name])
            }
        }
    }

    private static func found(_ data: Data, kind: PairingFileKind, from names: [String]) -> Outcome {
        .found(LinkedPairingFile(data: data, kind: kind, fromSideStore: true), from: names)
    }

    /// `lockdown`'s lockdown record and `remote`'s RPPairing record in one
    /// plist, as `CompositePairingFile` merges SideInstaller's own. Each file's
    /// other record is left out, so nothing comes from another pairing.
    private static func merge(lockdown: Data, remote: Data) throws -> Data {
        let remoteKeys = SideStorePairingHandoff.remoteKeys
        var merged = try dictionary(lockdown).filter { !remoteKeys.contains($0.key) }
        for (key, value) in try dictionary(remote) where remoteKeys.contains(key) {
            merged[key] = value
        }
        return try PropertyListSerialization.data(fromPropertyList: merged, format: .xml, options: 0)
    }

    private static func dictionary(_ data: Data) throws -> [String: Any] {
        let parsed = try PropertyListSerialization.propertyList(from: data, options: [], format: nil)
        guard let dict = parsed as? [String: Any] else {
            throw CompositePairingFile.BuildError.notAPlistDictionary("pairing")
        }
        return dict
    }

    // MARK: Reading

    /// The built-in SideStore's Documents. LiveContainer gives it the
    /// `SideStore` folder in its own Documents as its home; `LC_HOME_PATH` is
    /// LiveContainer's home, kept when it moves the guest app's.
    private static var documentsFolder: URL? {
        guard let home = getenv("LC_HOME_PATH").map({ String(cString: $0) }), !home.isEmpty
        else { return nil }
        return URL(fileURLWithPath: home, isDirectory: true)
            .appendingPathComponent("Documents/" + SideStoreHome.liveContainer.documentsPrefix,
                                    isDirectory: true)
    }

    private enum Read {
        case file(Data)
        case missing
        /// The sandbox keeps SideInstaller out.
        case denied
        /// There, but not to be read as a pairing file: why, for the log.
        case unusable(String)
    }

    private static func read(_ url: URL) -> Read {
        do {
            let size = (try FileManager.default.attributesOfItem(atPath: url.path)[.size] as? Int) ?? 0
            guard size > 0 else { return .unusable("is empty") }
            guard size <= maxBytes else { return .unusable("is too big to be a pairing file (\(size) bytes)") }
            return .file(try Data(contentsOf: url))
        } catch let error as CocoaError where error.code == .fileReadNoSuchFile || error.code == .fileNoSuchFile {
            return .missing
        } catch let error as CocoaError where error.code == .fileReadNoPermission {
            return .denied
        } catch {
            return .unusable("can't be read (\(error.localizedDescription))")
        }
    }

    /// `+[NSUserDefaults isLiveProcess]`: true in a Multitask Mode window,
    /// which LiveContainer runs as an app extension with a sandbox of its own.
    private static var runsInMultitaskWindow: Bool { liveContainerFlag("isLiveProcess") == true }

    /// One of the C `bool` class methods LiveContainer adds to NSUserDefaults
    /// for its guest apps, or nil when it has no such method.
    private static func liveContainerFlag(_ name: String) -> Bool? {
        let selector = NSSelectorFromString(name)
        guard let method = class_getClassMethod(UserDefaults.self, selector) else { return nil }
        typealias Getter = @convention(c) (AnyClass, Selector) -> Bool
        let get = unsafeBitCast(method_getImplementation(method), to: Getter.self)
        return get(UserDefaults.self, selector)
    }
}

/// The anisette settings SideStore signs in with, set when SideInstaller
/// installs it.
///
/// Older SideStore builds start on their own on-device anisette and on
/// ani.sidestore.io (Android ADI before December 2026), with auto-rotation
/// through the whole community list. Since 2026-10-21 Apple refuses the sign-in
/// token for Android-ADI anisette (-80046), and SideStore's users got past it
/// by turning on-device anisette and auto-rotation off, picking a macOS-ADI
/// server ("SideStore (New)" or "jkcoxson"), keeping the default headers and
/// resetting adi.pb (SideStore #1685, #1686). The reset can't be done from
/// here: adi.pb is in SideStore's keychain, and older SideStore builds don't
/// provision again by itself when a server refuses one made on another library.
///
/// Builds that carry `SignInFailover` (such as LiveContainer+SideStore nightly
/// from 2026-12-29 on) already probe `/v3/client_info`, skip Android-ADI and
/// dead servers, and fail over across macOS-ADI servers during sign-in — unless
/// `disableAnisetteRotation` is turned on, which locks `signInServers()` to the
/// single `menuAnisetteURL` so a transient `"server busy"` / 503 error aborts
/// sign-in immediately. For those builds, `applySettings` keeps auto-rotation
/// enabled (and re-enables it if an earlier SideInstaller hand-off disabled it)
/// while still disabling auto-rotation for older builds that lack safe
/// failover.
enum SideStoreAnisetteHandoff {
    /// "SideStore (New)" on SideStore's list (servers.sidestore.io), spelled
    /// as the list has it: SideStore starts on the first server when the one
    /// picked isn't on it.
    static let server = "https://new.ani.sidestore.io"
    /// Symbol / user-default key present only in SideStore binaries that ship
    /// `SignInFailover` (skips Android-ADI servers and rotates safely across
    /// macOS-ADI servers on sign-in).
    static let safeSignInFailoverMarker = Data("signInAnisetteClientInfo".utf8)
    /// The Mac SideInstaller reports through the macOS-ADI servers (isideload's
    /// `CURRENT_MAC_CLIENT_INFO`): SideStore's default (AnisetteKit's
    /// `defaultClientInfo`, `<MacBookPro18,3> <macOS;26.6;25F84>`) with its
    /// system spelled `Mac OS X`. Since 2026-11-20 Apple's edge answers a
    /// client that says `macOS` with HTTP 503, so SideStore's default no
    /// longer signs in (SideStore #1745), and its users get past that by
    /// changing the spelling. The user agent is AnisetteKit's
    /// `defaultUserAgent`.
    static let clientInfo = "<MacBookPro18,3> <Mac OS X;26.6;25F84> <com.apple.AuthKit/1 (com.apple.akd/1.0)>"
    static let userAgent = "AuthKit/1 (Macintosh; OS X 26.6) (com.apple.akd/1.0)"
    /// The serial number SideInstaller makes its anisette identities with
    /// (isideload's `PROVISIONING_SERIAL`). Since December 2026 Apple refuses
    /// most of those SideStore makes with none saved (-29004), and its users
    /// get past that by saving one (SideStore #1862). iLoader 2.4.9 sends the
    /// same (isideload `be83b0a`).
    static let serialNumber = "C02000010000"
    /// The one 2.7.3 and 2.7.4 used. Since 2027-01-01 Apple answers every
    /// sign-in that sends it with -20970, whatever the address. It's the number
    /// that's refused and not the identity made with it, which signs in with
    /// `serialNumber`, so it's never left in SideStore or given to it.
    static let retiredSerialNumber = "C02000000000"

    /// Sets SideStore's settings (`prefs`, its preferences plist) to sign in
    /// that way, and returns what changed, for the log. A macOS-ADI server
    /// already picked is kept (lillq's isn't any more: it's offline), and so
    /// is client info saved for a Mac that `keepsClientInfo`.
    /// Anything else (none saved, so SideStore's default; a Windows PC or an
    /// Android phone, as guides for -80045 had people save; a Mac spelled
    /// `macOS`, or older than macOS 10.13) becomes `clientInfo`. With no serial
    /// number saved it may get one (`serialToSave`). `accountConfig` is the
    /// `Account.sideconf` SideStore is given, nil for none. `hasSafeSignInFailover`
    /// is true when the installed SideStore binary already skips Android-ADI
    /// servers during sign-in failover, so `disableAnisetteRotation` is kept
    /// off (allowing failover past `"server busy"` / 503 responses) instead of
    /// pinning to one server. What's set by hand in SideInstaller (`config`)
    /// goes over it all: the anisette identity SideStore gets was made with
    /// it, and it has the same fields.
    static func applySettings(to prefs: inout [String: Any], accountConfig: String? = nil,
                              hasSafeSignInFailover: Bool = false,
                              config: AnisetteClientConfig = .saved) -> [String] {
        var changes: [String] = []
        if prefs["useOnDeviceAnisette"] as? Bool != false {
            prefs["useOnDeviceAnisette"] = false
            changes.append("on-device anisette off")
        }
        if hasSafeSignInFailover {
            // Builds with `SignInFailover` probe `/v3/client_info` and skip
            // Android-ADI servers on their own. Keeping rotation on lets them
            // fail over past a single server returning "server busy" / 503.
            if prefs["disableAnisetteRotation"] as? Bool == true {
                prefs["disableAnisetteRotation"] = false
                changes.append("auto-rotation on")
            }
        } else if prefs["disableAnisetteRotation"] as? Bool != true {
            prefs["disableAnisetteRotation"] = true
            changes.append("auto-rotation off")
        }
        let picked = (prefs["menuAnisetteURL"] as? String) ?? ""
        let pickedHost = URL(string: picked)?.host?.lowercased() ?? ""
        if !AnisetteServer.macADIHosts.contains(pickedHost),
           !AnisetteServer.newerMacADIHosts.contains(pickedHost),
           !AnisetteServer.upgradedSideStoreMacADIHosts.contains(pickedHost) {
            prefs["menuAnisetteURL"] = server
            changes.append("server “SideStore (New)”")
        }
        if !config[.clientInfo].isEmpty || !keepsClientInfo(prefs["customAnisetteClientInfo"] as? String ?? "") {
            prefs["customAnisetteClientInfo"] = clientInfo
            prefs["customAnisetteUserAgent"] = userAgent
            if config.isEmpty { changes.append("client info macOS 26.6, spelled “Mac OS X”") }
        }
        let savedSerial = prefs["customAnisetteSerialNumber"] as? String ?? ""
        let retired = savedSerial == retiredSerialNumber
        if config[.customSerialNumber].isEmpty, savedSerial.isEmpty || retired {
            let serial = serialToSave(in: prefs, accountConfig: accountConfig)
            if serial != nil || retired {
                prefs["customAnisetteSerialNumber"] = serial
                changes.append("serial number \(serial ?? "none")")
            }
        }
        if !config.isEmpty {
            for field in AnisetteClientConfig.Field.allCases where !config[field].isEmpty {
                prefs[field.sideStoreKey] = config[field]
            }
            changes.append("SideInstaller's client config")
        }
        return changes
    }

    /// The serial number to save in SideStore, nil to leave it with none, so
    /// that it signs in with the one its anisette identity was made with.
    ///
    /// An identity handed over in `accountConfig` says which that is; one from
    /// SideInstaller 2.7.2 or older has none. With nothing handed over SideStore
    /// makes its own, and needs `serialNumber` for it. One opened before
    /// (`firstLaunch`) may already be signed in with an identity made without,
    /// so it's left alone, unless it has `retiredSerialNumber`; a new one signs
    /// out when it first starts.
    private static func serialToSave(in prefs: [String: Any], accountConfig: String?) -> String? {
        guard let accountConfig else {
            let retired = prefs["customAnisetteSerialNumber"] as? String == retiredSerialNumber
            return prefs["firstLaunch"] == nil || retired ? serialNumber : nil
        }
        let fields = (try? JSONSerialization.jsonObject(with: Data(accountConfig.utf8))) as? [String: Any]
        let serial = fields?["anisetteSerialNumber"] as? String
        // That of a sign-in saved by 2.7.3 or 2.7.4.
        return serial == retiredSerialNumber ? serialNumber : serial
    }

    /// Whether client info SideStore has saved signs in as it is: a Mac
    /// spelled `Mac OS X`, which Apple's edge lets through, on macOS 10.13 or
    /// later. Older Macs, as the servers name, get -23782 for some accounts and
    /// a text message Apple then won't send for others (iLoader #1205).
    static func keepsClientInfo(_ saved: String) -> Bool {
        guard let marker = saved.range(of: "<Mac OS X;") else { return false }
        let version = saved[marker.upperBound...].prefix { $0 != ";" && $0 != ">" }
        let parts = version.split(separator: ".").map { Int($0.trimmingCharacters(in: .whitespaces)) }
        guard let major = parts.first ?? nil else { return false }
        let minor = parts.count > 1 ? (parts[1] ?? 0) : 0
        return (major, minor) >= (10, 13)
    }

    /// The switches to turn off by hand where these settings couldn't be
    /// written, for the log.
    static func settingsToTurnOff(hasSafeSignInFailover: Bool) -> String {
        hasSafeSignInFailover ? "On-device Anisette" : "On-device Anisette and Auto Rotation"
    }

    /// Whether the SideStore binary at `executablePath` carries `SignInFailover`
    /// and skips Android-ADI servers on its own, making auto-rotation safe.
    /// Outside sign-in such a build rotates too, but sends each server the
    /// identity it has: one on another library refuses it (-45061) and the next
    /// is asked, so rotating never swaps the identity.
    static func hasSafeSignInFailover(executablePath: String) -> Bool {
        guard let binary = try? Data(contentsOf: URL(fileURLWithPath: executablePath), options: .mappedIfSafe)
        else { return false }
        return binary.range(of: safeSignInFailoverMarker) != nil
    }
}
