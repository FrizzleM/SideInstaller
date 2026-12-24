import CryptoKit
import Foundation
import Observation
import Security
import SideInstallerFFI

// Signing with a certificate and provisioning profile the user imported, in
// place of the Apple ID: a paid developer account's development or
// distribution certificate, which lasts a year, or an enterprise one. They're
// imported in Settings › Signing or by a link (`DeepLink.signingIdentity`).
// Signing with one asks Apple nothing (`si_sign_ipa_with_identity`): there's no
// sign-in, App ID or device to register, and an app lasts until the profile or
// the certificate runs out, not seven days.

/// What `si_identity_inspect` reads off a certificate archive and a profile.
struct SigningIdentityInfo: Codable, Hashable {
    struct Certificate: Codable, Hashable {
        let name: String
        let teamID: String
        let teamName: String
        let serial: String
        let notBefore: Date
        let notAfter: Date
        let sha256: String

        enum CodingKeys: String, CodingKey {
            case name, serial, sha256
            case teamID = "team_id"
            case teamName = "team_name"
            case notBefore = "not_before"
            case notAfter = "not_after"
        }
    }

    /// What a profile lets apps signed with it be installed through.
    enum Kind: String, Codable {
        /// The devices it lists, debuggable.
        case development
        /// The devices it lists.
        case adhoc
        /// Any device: in-house distribution.
        case enterprise
        /// The App Store and TestFlight only, which SideInstaller can't use.
        case appstore

        var title: String {
            switch self {
            case .development: return L("Development")
            case .adhoc:       return L("Ad Hoc")
            case .enterprise:  return L("Enterprise")
            case .appstore:    return L("App Store")
            }
        }
    }

    struct Profile: Codable, Hashable {
        let name: String
        let uuid: String
        let teamID: String
        let teamName: String
        let appID: String
        /// The App ID without its team: `*`, `com.example.*` or one bundle ID.
        let bundleID: String
        let kind: Kind
        let created: Date?
        let expires: Date?
        let devices: [String]
        let allDevices: Bool
        let platforms: [String]
        let entitlements: [String]
        /// The app groups it grants. Nil for a certificate imported before
        /// they were recorded, or when the profile doesn't list them by name.
        let appGroups: [String]?

        enum CodingKeys: String, CodingKey {
            case name, uuid, kind, created, expires, devices, platforms, entitlements
            case appGroups = "app_groups"
            case teamID = "team_id"
            case teamName = "team_name"
            case appID = "app_id"
            case bundleID = "bundle_id"
            case allDevices = "all_devices"
        }
    }

    /// Why a pair can't sign anything iOS installs.
    enum Problem: String, Codable {
        case certificateNotInProfile = "certificate_not_in_profile"
        case appStoreProfile = "app_store_profile"
        case otherPlatform = "other_platform"
        case profileExpired = "profile_expired"
        case certificateExpired = "certificate_expired"
        case unknownIssuer = "unknown_issuer"

        var explanation: String {
            switch self {
            case .certificateNotInProfile:
                return L("This provisioning profile wasn't made for this certificate. Use the profile that lists it.")
            case .appStoreProfile:
                return L("This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.")
            case .otherPlatform:
                return L("This provisioning profile isn't for iOS.")
            case .profileExpired:
                return L("This provisioning profile has expired.")
            case .certificateExpired:
                return L("This certificate has expired.")
            case .unknownIssuer:
                return L("SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.")
            }
        }
    }

    let certificate: Certificate
    let profile: Profile
    let problem: Problem?

    /// When signing with it stops working: whichever runs out first.
    var expires: Date {
        min(certificate.notAfter, profile.expires ?? certificate.notAfter)
    }

    var isExpired: Bool { expires <= Date() }

    /// True when apps signed with it can be installed on the device `udid`.
    func covers(udid: String) -> Bool {
        profile.allDevices || profile.devices.contains { $0.caseInsensitiveCompare(udid) == .orderedSame }
    }

    /// True for a free Apple ID's seven-day profile, which a certificate
    /// exported from another app may come with: its apps need trusting the
    /// same way as SideInstaller's own.
    var isFreeAccountProfile: Bool {
        guard profile.kind == .development, let created = profile.created,
              let expires = profile.expires else { return false }
        return expires.timeIntervalSince(created) < 8 * 86_400
    }

    /// The bundle ID an app identified as `original` is signed as, as the
    /// Rust core decides it: its own, except under `com.example.*` for an app
    /// outside it, which goes under it whole. An explicit App ID keeps it too
    /// (signed with the profile's application-identifier, as Feather does).
    func bundleID(for original: String) -> String {
        let pattern = profile.bundleID
        guard pattern.hasSuffix("*") else { return original }
        let prefix = String(pattern.dropLast())
        if prefix.isEmpty || (original.hasPrefix(prefix) && original.count > prefix.count) { return original }
        return prefix + original
    }

    /// False when the profile is known to grant no app group SideStore takes
    /// as its own, one whose name contains "group.com.SideStore.SideStore":
    /// an app is signed with the profile's groups as they are, and SideStore
    /// won't start without that one. True whenever that can't be told.
    var canSignSideStore: Bool {
        guard let groups = profile.appGroups else {
            return profile.entitlements.contains("com.apple.security.application-groups")
        }
        return groups.contains { $0.contains("group.com.SideStore.SideStore") || $0.contains("*") }
    }

    /// The team, as Settings shows it.
    var teamText: String {
        profile.teamName.isEmpty ? profile.teamID : "\(profile.teamName) (\(profile.teamID))"
    }
}

/// A certificate and profile kept in `SigningIdentityStore`.
struct ImportedCertificate: Codable, Identifiable, Hashable {
    let id: UUID
    let info: SigningIdentityInfo
    let added: Date
}

/// What a run signs with: an imported certificate's files and password, read
/// once when it starts.
struct SigningFiles {
    let id: UUID
    let info: SigningIdentityInfo
    let p12Path: String
    let profilePath: String
    let password: String
}

enum SigningIdentityError: LocalizedError {
    case wrongPassword
    case unusable(SigningIdentityInfo.Problem?, String)
    case unreadable(String)
    case storage(String)
    /// A kept certificate's files or password are gone.
    case missing(String)

    var errorDescription: String? {
        switch self {
        case .wrongPassword:
            return L("That password doesn't open the .p12 file.")
        case .unusable(let problem, let raw):
            return problem?.explanation ?? raw
        case .unreadable(let raw):
            return L("Couldn't read the files: %@", raw)
        case .storage(let raw):
            return L("Couldn't save the certificate: %@", raw)
        case .missing(let name):
            return L("The certificate “%@” can't be read anymore. Import it again under Settings › Signing.", name)
        }
    }
}

/// The certificates imported to sign with, and which one Install and
/// refreshes use. Each is a folder under Application Support, which is kept
/// out of backups, holding the .p12 and the profile; its password is in the
/// Keychain, on this iPhone only. Used on the main thread.
@Observable
final class SigningIdentityStore {
    static let shared = SigningIdentityStore()

    private(set) var certificates: [ImportedCertificate] = []

    /// The certificate Install and refreshes sign with; nil for the Apple ID.
    var selectedID: UUID? {
        didSet {
            UserDefaults.standard.set(selectedID?.uuidString, forKey: Self.selectionKey)
        }
    }

    var selected: ImportedCertificate? {
        selectedID.flatMap { id in certificates.first { $0.id == id } }
    }

    private static let selectionKey = "signingCertificateID"
    private static let service = "com.frizzle.SideInstaller.signingCertificate"
    private static let accessibility = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

    private init() {
        if let data = try? Data(contentsOf: Self.index),
           let saved = try? Self.decoder.decode([ImportedCertificate].self, from: data) {
            certificates = saved
        }
        let saved = UserDefaults.standard.string(forKey: Self.selectionKey).flatMap(UUID.init(uuidString:))
        selectedID = saved.flatMap { id in certificates.contains { $0.id == id } ? id : nil }
    }

    // MARK: Reading a pair

    /// Reads `p12`, opened with `password`, and `profile` as signing would,
    /// refusing a pair iOS wouldn't install anything signed with. Blocks
    /// briefly: call it off the main thread.
    static func inspect(p12: Data, password: String, profile: Data) throws -> SigningIdentityInfo {
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = p12.withUnsafeBytes { p12Bytes in
            profile.withUnsafeBytes { profileBytes in
                si_identity_inspect(p12Bytes.bindMemory(to: UInt8.self).baseAddress, p12.count, password,
                                    profileBytes.bindMemory(to: UInt8.self).baseAddress, profile.count,
                                    &json, &error)
            }
        }
        let text = json.map { String(cString: $0) }
        json.map { si_string_free($0) }
        let message = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        let info = text.flatMap { try? decoder.decode(SigningIdentityInfo.self, from: Data($0.utf8)) }
        switch rc {
        case 0:
            guard let info else { throw SigningIdentityError.unreadable(message) }
            return info
        case 3:
            throw SigningIdentityError.wrongPassword
        case 4:
            throw SigningIdentityError.unusable(info?.problem, message)
        default:
            throw SigningIdentityError.unreadable(message)
        }
    }

    // MARK: Keeping them

    /// Keeps a pair `inspect` accepted, as `info`, and picks it to sign with.
    /// The same certificate imported again with a profile for the same App ID,
    /// a renewed one say, takes the earlier one's place.
    @discardableResult
    func add(p12: Data, password: String, profile: Data, info: SigningIdentityInfo) throws -> ImportedCertificate {
        let earlier = certificates.first {
            $0.info.certificate.sha256 == info.certificate.sha256 && $0.info.profile.appID == info.profile.appID
        }
        let id = earlier?.id ?? UUID()
        let folder = Self.folder(id)
        do {
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            try p12.write(to: Self.p12URL(id), options: .atomic)
            try profile.write(to: Self.profileURL(id), options: .atomic)
        } catch {
            if earlier == nil { try? FileManager.default.removeItem(at: folder) }
            throw SigningIdentityError.storage(error.localizedDescription)
        }
        if let status = Self.keychainWrite(password, for: id) {
            if earlier == nil { try? FileManager.default.removeItem(at: folder) }
            throw SigningIdentityError.storage("Keychain error \(status)")
        }
        let entry = ImportedCertificate(id: id, info: info, added: Date())
        certificates.removeAll { $0.id == id }
        certificates.insert(entry, at: 0)
        persist()
        selectedID = id
        return entry
    }

    func remove(_ certificate: ImportedCertificate) {
        try? FileManager.default.removeItem(at: Self.folder(certificate.id))
        Self.keychainDelete(certificate.id)
        certificates.removeAll { $0.id == certificate.id }
        persist()
        if selectedID == certificate.id { selectedID = nil }
    }

    /// The files to sign with `certificate`, and its password.
    func files(for certificate: ImportedCertificate) throws -> SigningFiles {
        let p12 = Self.p12URL(certificate.id), profile = Self.profileURL(certificate.id)
        let fm = FileManager.default
        guard fm.fileExists(atPath: p12.path), fm.fileExists(atPath: profile.path),
              let password = Self.keychainRead(certificate.id) else {
            throw SigningIdentityError.missing(certificate.info.certificate.name)
        }
        return SigningFiles(id: certificate.id, info: certificate.info, p12Path: p12.path,
                            profilePath: profile.path, password: password)
    }

    private func persist() {
        guard let data = try? Self.encoder.encode(certificates) else { return }
        try? data.write(to: Self.index, options: .atomic)
    }

    private static var index: URL {
        PrivateStore.signingCertificates.appendingPathComponent("certificates.json")
    }

    private static func folder(_ id: UUID) -> URL {
        PrivateStore.signingCertificates.appendingPathComponent(id.uuidString, isDirectory: true)
    }

    private static func p12URL(_ id: UUID) -> URL {
        folder(id).appendingPathComponent("certificate.p12")
    }

    private static func profileURL(_ id: UUID) -> URL {
        folder(id).appendingPathComponent("profile.mobileprovision")
    }

    /// Dates as the Rust core writes them, unix seconds.
    private static var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return decoder
    }

    private static var encoder: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .secondsSince1970
        return encoder
    }

    // MARK: Keychain

    private static func query(_ id: UUID) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: id.uuidString]
    }

    private static func keychainRead(_ id: UUID) -> String? {
        var q = query(id)
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess,
              let data = out as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    /// Returns nil on success, or the `OSStatus` that stopped the write.
    private static func keychainWrite(_ password: String, for id: UUID) -> OSStatus? {
        let data = Data(password.utf8)
        let update = SecItemUpdate(query(id) as CFDictionary,
                                   [kSecValueData as String: data,
                                    kSecAttrAccessible as String: accessibility] as CFDictionary)
        if update == errSecSuccess { return nil }
        guard update == errSecItemNotFound else { return update }
        var add = query(id)
        add[kSecValueData as String] = data
        add[kSecAttrAccessible as String] = accessibility
        let status = SecItemAdd(add as CFDictionary, nil)
        return status == errSecSuccess ? nil : status
    }

    private static func keychainDelete(_ id: UUID) {
        SecItemDelete(query(id) as CFDictionary)
    }
}

// MARK: - Certificate zips and sideinstaller.net orders

/// The .p12 and .mobileprovision a zip holds, the way sideinstaller.net's
/// store and most certificate sellers hand them out (`Distribution/` with a
/// `readme.txt` naming the password), and the passwords worth trying.
struct CertificateZip {
    let p12: Data
    let p12Name: String
    let profile: Data
    let profileName: String
    /// The password the readme names, if it names one.
    var passwords: [String]

    /// Reads the zip at `url`. Nil when it doesn't hold both files.
    static func read(at url: URL) -> CertificateZip? {
        guard let files = IPALibrary.archiveFiles(at: url) else { return nil }
        // macOS metadata and hidden files aside; nothing here is megabytes.
        let usable = files.filter { file in
            let name = (file.path as NSString).lastPathComponent
            return !file.path.hasPrefix("__MACOSX/") && !name.hasPrefix(".")
                && file.size > 0 && file.size <= 4 << 20
        }
        func first(_ extensions: Set<String>) -> IPALibrary.ArchiveFile? {
            usable.first { extensions.contains(($0.path as NSString).pathExtension.lowercased()) }
        }
        guard let p12File = first(["p12", "pfx"]), let profileFile = first(["mobileprovision"]),
              let p12 = IPALibrary.contents(of: p12File, in: url),
              let profile = IPALibrary.contents(of: profileFile, in: url)
        else { return nil }
        var passwords: [String] = []
        if let readme = first(["txt"]).flatMap({ IPALibrary.contents(of: $0, in: url) }),
           let text = String(data: readme, encoding: .utf8),
           let named = password(inReadme: text) {
            passwords.append(named)
        }
        return CertificateZip(p12: p12, p12Name: (p12File.path as NSString).lastPathComponent,
                              profile: profile, profileName: (profileFile.path as NSString).lastPathComponent,
                              passwords: passwords)
    }

    /// The password a seller's readme names, on a line such as
    /// "Password is sideinstaller", "Password: x" or "p12 password = x".
    static func password(inReadme text: String) -> String? {
        for line in text.split(whereSeparator: \.isNewline) {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard let label = trimmed.range(of: #"^(?:p12\s+|certificate\s+)?password\s*(?:is\b|:|=)\s*"#,
                                            options: [.regularExpression, .caseInsensitive])
            else { continue }
            var value = trimmed[label.upperBound...].trimmingCharacters(in: .whitespaces)
            for quote in ["\"", "'", "`", "“"] where value.hasPrefix(quote) {
                value = String(value.dropFirst())
                for end in ["\"", "'", "`", "”"] where value.hasSuffix(end) { value = String(value.dropLast()) }
            }
            if !value.isEmpty { return value }
        }
        return nil
    }
}

/// sideinstaller.net's certificate store, a Cloudflare Worker: an order's
/// status at `/order/<id>`, with the password once it's ready, and its
/// certificate's zip at `/order/<id>/zip`. An order's id is all it takes to
/// download its certificate, so it's never logged, and a link only ever names
/// the order: what's downloaded always comes from this address.
enum CertificateStore {
    static let api = URL(string: "https://api.sideinstaller.net")!

    /// The store's order ids: 26 lowercase base32 characters.
    static func isOrderID(_ id: String) -> Bool {
        id.range(of: #"^[a-z2-7]{26}$"#, options: .regularExpression) != nil
    }

    enum Failure: LocalizedError {
        /// The order has no certificate to give: why, as the store's page says it.
        case notReady(String)
        case unreachable(String)
        /// The store answered with something other than the certificate's zip.
        case downloadFailed
        case unreadableZip

        var errorDescription: String? {
            switch self {
            case .notReady(let why):     return why
            case .unreachable(let why):  return L("Couldn't reach sideinstaller.net: %@", why)
            case .downloadFailed:        return L("sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.")
            case .unreadableZip:         return L("That .zip doesn't hold a .p12 and a .mobileprovision.")
            }
        }
    }

    /// What `/order/<id>` answers, as far as the app needs it.
    private struct Order: Decodable {
        let status: String
        let password: String?
    }

    /// Why an order in `status` has no certificate, in the words of the
    /// store's own order page.
    static func explanation(forStatus status: String) -> String {
        switch status {
        case "unpaid", "expired": return L("This order hasn't been paid for, so it has no certificate.")
        case "paid", "issuing":   return L("Your certificate is still being made. Open the link again in a minute.")
        case "refunded":          return L("This order was refunded, so it has no certificate.")
        case "failed":            return L("This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.")
        case "disputed":          return L("This order's payment is disputed, so its certificate can't be downloaded.")
        default:                  return L("This order has no certificate to download yet.")
        }
    }

    /// Downloads order `id`'s certificate and reads its zip. The order's own
    /// password goes first among the ones to try, then the readme's, then none.
    static func certificate(forOrder id: String) async throws -> CertificateZip {
        let orderURL = api.appendingPathComponent("order").appendingPathComponent(id)
        let (statusData, statusResponse) = try await fetch(orderURL, accept: "application/json")
        let code = (statusResponse as? HTTPURLResponse)?.statusCode ?? 0
        if code == 404 {
            throw Failure.notReady(L("There's no order at that link. Open it again from the email Stripe sent you."))
        }
        guard code == 200, let order = try? JSONDecoder().decode(Order.self, from: statusData) else {
            throw Failure.unreachable("HTTP \(code)")
        }
        guard order.status == "ready" else { throw Failure.notReady(explanation(forStatus: order.status)) }

        // A download that fails is sent back to the order's web page, so
        // anything but a zip means it didn't work.
        let (zipData, zipResponse) = try await fetch(orderURL.appendingPathComponent("zip"), accept: "application/zip")
        guard (zipResponse as? HTTPURLResponse)?.statusCode == 200,
              zipData.starts(with: [0x50, 0x4B, 0x03, 0x04]) else { throw Failure.downloadFailed }
        let file = FileManager.default.temporaryDirectory
            .appendingPathComponent("certificate-\(UUID().uuidString).zip")
        defer { try? FileManager.default.removeItem(at: file) }
        do { try zipData.write(to: file) } catch { throw Failure.unreachable(error.localizedDescription) }
        guard var zip = CertificateZip.read(at: file) else { throw Failure.unreadableZip }
        var passwords = order.password.map { [$0] } ?? []
        for candidate in zip.passwords + [""] where !passwords.contains(candidate) {
            passwords.append(candidate)
        }
        zip.passwords = passwords
        return zip
    }

    private static func fetch(_ url: URL, accept: String) async throws -> (Data, URLResponse) {
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 45)
        request.setValue(accept, forHTTPHeaderField: "Accept")
        do {
            return try await URLSession.shared.data(for: request)
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch {
            throw Failure.unreachable(error.localizedDescription)
        }
    }
}

// MARK: - The certificate sideinstaller.net installs SideInstaller with

/// The certificate inside a SideInstaller that sideinstaller.net's order page
/// installed: it signs the app with the order's certificate and puts that
/// certificate in `signing-assets/SideInstaller/` (`cert.p12`,
/// `cert.mobileprovision`, and `cert.txt` holding the password), as Feather
/// takes it in. Taken in once, the first time this copy opens. The bundle
/// can't be changed, so the certificate taken is remembered by its hash: one
/// removed under Settings › Signing doesn't come back, and a new install with
/// another certificate brings that one in.
enum BundledCertificate {
    static let folder = "signing-assets/SideInstaller"
    /// The SHA-256 of the last bundled .p12 taken in, or that couldn't be.
    static let takenKey = "bundledCertificateTaken"

    struct Files {
        let p12: Data
        let profile: Data
        /// `cert.txt` without the line break around it, then as it is.
        let passwords: [String]

        var fingerprint: String {
            SHA256.hash(data: p12).map { String(format: "%02x", $0) }.joined()
        }
    }

    /// The three files in `app`, or nil without all of them.
    static func read(in app: URL = Bundle.main.bundleURL) -> Files? {
        let dir = app.appendingPathComponent(folder, isDirectory: true)
        func file(_ name: String) -> Data? {
            (try? Data(contentsOf: dir.appendingPathComponent(name))).flatMap { $0.isEmpty ? nil : $0 }
        }
        guard let p12 = file("cert.p12"), let profile = file("cert.mobileprovision"),
              let text = file("cert.txt").flatMap({ String(data: $0, encoding: .utf8) })
        else { return nil }
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return Files(p12: p12, profile: profile, passwords: trimmed == text ? [text] : [trimmed, text])
    }

    /// The bundled certificate, unless it has been taken in already.
    static func untaken(in app: URL = Bundle.main.bundleURL, defaults: UserDefaults = .standard) -> Files? {
        guard let files = read(in: app), defaults.string(forKey: takenKey) != files.fingerprint else { return nil }
        return files
    }

    static func markTaken(_ files: Files, defaults: UserDefaults = .standard) {
        defaults.set(files.fingerprint, forKey: takenKey)
    }

    /// Reads the pair as signing would, with the first password that opens
    /// the .p12. Blocks briefly: call it off the main thread.
    static func inspect(_ files: Files) throws -> (info: SigningIdentityInfo, password: String) {
        for password in files.passwords {
            do {
                return (try SigningIdentityStore.inspect(p12: files.p12, password: password, profile: files.profile),
                        password)
            } catch SigningIdentityError.wrongPassword {
                continue
            }
        }
        throw SigningIdentityError.wrongPassword
    }
}

// MARK: - Re-signing SideInstaller itself

/// SideInstaller's own signature, and moving it off a free Apple ID's
/// seven-day one onto an imported certificate. iOS won't replace an app with
/// a copy another team signed (its application-identifier would change), so
/// the re-signed SideInstaller installs beside this one under a bundle ID of
/// its own, and finds the certificate and the pairing file handed over in its
/// Documents. Once it has opened, it offers to remove the copy it came from.
enum SelfResign {
    /// This copy's provisioning profile; nil without one, as in the simulator.
    static let ownProfile: ProvisioningProfile? = {
        guard let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
              let data = try? Data(contentsOf: url) else { return nil }
        return ProvisioningProfile(data: data)
    }()

    /// When this copy stops opening, if a free Apple ID signed it: its
    /// profile lasts seven days. Nil for any other signature.
    static var freeSignatureExpiry: Date? {
        #if targetEnvironment(simulator)
        // The simulator has no profile to read: `-simulateFreeSignature YES`.
        if UserDefaults.standard.bool(forKey: "simulateFreeSignature") {
            return Date().addingTimeInterval(4 * 86_400 + 3_600)
        }
        #endif
        guard let profile = ownProfile, let created = profile.creationDate,
              let expires = profile.expirationDate,
              expires.timeIntervalSince(created) < 8 * 86_400 else { return nil }
        return expires
    }

    /// The bundle ID the re-signed copy installs as: this one's, with the
    /// signing team's ID at its end swapped for `newTeam`'s, the way
    /// SideStore and iLoader name it, or `newTeam`'s added.
    static func bundleID(replacing current: String, oldTeam: String?, newTeam: String) -> String {
        var base = current
        if let oldTeam, !oldTeam.isEmpty, base.hasSuffix("." + oldTeam) {
            base.removeLast(oldTeam.count + 1)
        }
        return base.hasSuffix("." + newTeam) ? base : base + "." + newTeam
    }

    /// `id` moved from under `from` to under `to`: the app's own, or one of
    /// its extensions' (`from.Something`). Anything else stays.
    static func renamed(_ id: String, from: String, to: String) -> String {
        if id == from { return to }
        if id.hasPrefix(from + ".") { return to + id.dropFirst(from.count) }
        return id
    }

    /// A copy of this app's bundle to sign, its bundle IDs (its extensions'
    /// too, and the background-task identifiers iOS checks against them)
    /// moved from `from` to `to`. Replaces the copy an earlier run made.
    static func copyOfThisApp(renaming from: String, to: String) throws -> URL {
        let fm = FileManager.default
        let folder = fm.temporaryDirectory.appendingPathComponent("self-resign", isDirectory: true)
        try? fm.removeItem(at: folder)
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        let app = folder.appendingPathComponent(Bundle.main.bundleURL.lastPathComponent, isDirectory: true)
        try fm.copyItem(at: Bundle.main.bundleURL, to: app)
        try renameBundle(at: app, from: from, to: to)
        return app
    }

    /// Moves the `.app` at `app`, its extensions and the background-task
    /// identifiers iOS checks against them, from bundle ID `from` to `to`.
    static func renameBundle(at app: URL, from: String, to: String) throws {
        let fm = FileManager.default
        var plists = [app.appendingPathComponent("Info.plist")]
        for container in ["PlugIns", "Extensions"] {
            let bundles = (try? fm.contentsOfDirectory(at: app.appendingPathComponent(container),
                                                       includingPropertiesForKeys: nil)) ?? []
            plists += bundles.filter { $0.pathExtension == "appex" }.map { $0.appendingPathComponent("Info.plist") }
        }
        for plist in plists where fm.fileExists(atPath: plist.path) {
            try renameIDs(inPlistAt: plist, from: from, to: to)
        }
    }

    /// The bundle ID of the `.app` at `app`.
    static func bundleID(ofAppAt app: URL) -> String? {
        NSDictionary(contentsOf: app.appendingPathComponent("Info.plist"))?["CFBundleIdentifier"] as? String
    }

    /// Unpacks a SideInstaller IPA, a release say, and moves it to bundle ID
    /// `to`, returning the `.app` to sign.
    static func unpack(_ ipa: URL, renamingTo to: String) throws -> URL {
        var out: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_extract_ipa(ipa.path, &out, &error)
        guard rc == 0, let out else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(L("Couldn't unpack %@ to change it: %@", ipa.lastPathComponent, msg))
        }
        let app = URL(fileURLWithPath: String(cString: out), isDirectory: true)
        si_string_free(out)
        do {
            guard let from = bundleID(ofAppAt: app) else { throw IPACustomizer.Failure.noInfoPlist }
            try renameBundle(at: app, from: from, to: to)
        } catch {
            Engine.discardUnpackedApp(at: app.path)
            throw error
        }
        return app
    }

    /// True for a build of SideInstaller: its bundle ID as published, or with
    /// a team ID an earlier signing added.
    static func isSideInstaller(bundleID: String) -> Bool {
        let published = SideBySideManager.sideInstallerBundleID
        return bundleID == published || bundleID.hasPrefix(published + ".")
    }

    /// Where a SideInstaller build signed with `info` lands. Over this copy
    /// when the same team signed it (or no profile says who did, as in the
    /// simulator): iOS then takes it as an update, so it's signed under this
    /// copy's bundle ID. Beside it otherwise, since iOS refuses an update
    /// from another team. Nil inside LiveContainer, where this process's
    /// bundle isn't SideInstaller's own.
    enum Placement: Equatable {
        case overThisCopy(bundleID: String)
        case besideThisCopy
    }

    static func placement(for info: SigningIdentityInfo) -> Placement? {
        guard !Engine.runsInLiveContainer, let current = Bundle.main.bundleIdentifier else { return nil }
        guard let team = InstalledSigner.teamID, team != info.profile.teamID else {
            return .overThisCopy(bundleID: current)
        }
        return .besideThisCopy
    }

    private static func renameIDs(inPlistAt url: URL, from: String, to: String) throws {
        var format = PropertyListSerialization.PropertyListFormat.binary
        guard var plist = try PropertyListSerialization.propertyList(from: Data(contentsOf: url), options: [],
                                                                     format: &format) as? [String: Any]
        else { return }
        if let id = plist["CFBundleIdentifier"] as? String {
            plist["CFBundleIdentifier"] = renamed(id, from: from, to: to)
        }
        if let ids = plist["BGTaskSchedulerPermittedIdentifiers"] as? [String] {
            plist["BGTaskSchedulerPermittedIdentifiers"] = ids.map { renamed($0, from: from, to: to) }
        }
        try PropertyListSerialization.data(fromPropertyList: plist, format: format, options: 0)
            .write(to: url, options: .atomic)
    }

    /// What the old copy leaves in the new one's Documents, hidden from Files
    /// by their leading dot. `info` goes last, so with it there the rest is.
    enum HandoffFile {
        static let certificate = ".sideinstaller-handoff.p12"
        static let profile = ".sideinstaller-handoff.mobileprovision"
        static let pairing = ".sideinstaller-handoff-pairing.plist"
        static let info = ".sideinstaller-handoff.plist"
        static let all = [certificate, profile, pairing, info]
    }

    struct HandoffInfo: Codable {
        var password: String
        /// The copy that handed over, for the new one to offer to remove.
        var oldBundleID: String
        /// The name the pairing file was imported under, if one was.
        var pairingName: String?
        /// False when the copy that handed over wasn't on a free Apple ID's
        /// seven days (an update signed beside it); nil from older builds.
        var oldCopyWasFree: Bool?
    }

    /// A handover taken in: the copy it came from, and what this one signs with.
    struct Arrival: Hashable {
        let oldBundleID: String
        let oldCopyWasFree: Bool
        let certificateName: String
        let until: Date
    }

    /// How long handover files with no `info` beside them are left alone. The
    /// old copy may still be writing: opening the new copy meanwhile mustn't
    /// take the certificate from under a handover that then completes, and a
    /// handover takes seconds.
    static let handoffGrace: TimeInterval = 5 * 60

    /// True when a handover file last written at `modified`, with no `info`
    /// beside it, is what a handover that stopped left behind and not one
    /// still being written. Both copies are on this iPhone, so they share its
    /// clock; a date the grace period ahead of it is a clock that was set
    /// back, and no date at all gives nothing to wait for.
    static func isLeftBehind(modified: Date?, now: Date) -> Bool {
        guard let modified else { return true }
        return abs(now.timeIntervalSince(modified)) >= handoffGrace
    }

    /// The handover the old copy left, read and removed: its certificate, its
    /// password and pairing file. Nil when there's none, or only part of one:
    /// `info` is written last, so a handover that stopped halfway has the
    /// certificate or the pairing file without it. Those are removed at the
    /// first launch after `handoffGrace`.
    static func takeHandoff() -> (info: HandoffInfo, p12: Data, profile: Data, pairing: Data?)? {
        let docs = IPALibrary.documentsDir
        func url(_ name: String) -> URL { docs.appendingPathComponent(name) }
        func remove(_ names: [String]) {
            for name in names { try? FileManager.default.removeItem(at: url(name)) }
        }
        guard let infoData = try? Data(contentsOf: url(HandoffFile.info)) else {
            let now = Date()
            remove(HandoffFile.all.filter { name in
                guard let attributes = try? FileManager.default.attributesOfItem(atPath: url(name).path) else {
                    return false
                }
                return isLeftBehind(modified: attributes[.modificationDate] as? Date, now: now)
            })
            return nil
        }
        // Whatever happens next, the password doesn't stay on disk.
        defer { remove(HandoffFile.all) }
        guard let info = try? PropertyListDecoder().decode(HandoffInfo.self, from: infoData),
              let p12 = try? Data(contentsOf: url(HandoffFile.certificate)),
              let profile = try? Data(contentsOf: url(HandoffFile.profile)) else { return nil }
        return (info, p12, profile, try? Data(contentsOf: url(HandoffFile.pairing)))
    }
}
