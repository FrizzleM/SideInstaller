import Foundation
import SideInstallerFFI

/// One iOS development certificate, decoded from `si_cert_list`'s JSON, where
/// Apple's optionals arrive flattened to "".
struct DevCert: Identifiable, Decodable, Equatable {
    let name: String
    let serialNumber: String
    let machineName: String
    let machineId: String
    let certificateId: String
    let platform: String
    let status: String
    /// RFC3339 expiry (e.g. `2027-01-01T00:00:00Z`), or "" if Apple omitted it.
    let expiration: String
    /// True for the certificate SideInstaller signs with.
    let signing: Bool?

    enum CodingKeys: String, CodingKey {
        case name
        case serialNumber = "serial_number"
        case machineName = "machine_name"
        case machineId = "machine_id"
        case certificateId = "certificate_id"
        case platform
        case status
        case expiration
        case signing
    }

    /// Stable identity: the serial revocation keys on, or the certificate id.
    var id: String { serialNumber.isEmpty ? certificateId : serialNumber }

    var displayName: String { name.isEmpty ? L("Unnamed certificate") : name }

    /// The machine Apple tagged the certificate with, if any.
    var machineLabel: String? {
        machineName.isEmpty ? nil : machineName
    }

    /// `expiration` parsed to a `Date`, if present and well-formed.
    var expiresAt: Date? {
        guard !expiration.isEmpty else { return nil }
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f.date(from: expiration)
            ?? ISO8601DateFormatter().date(from: expiration)
    }

    /// True once the expiry date is in the past.
    var isExpired: Bool {
        guard let date = expiresAt else { return false }
        return date < Date()
    }

    /// The certificate SideInstaller signs with: the only one whose private key
    /// is on this iPhone, so the only one it can export.
    var isSigning: Bool { signing == true }

    /// The certificate this copy of SideInstaller was signed with, by whatever
    /// installed it: revoking it stops SideInstaller from opening.
    var signedSideInstaller: Bool { signedSideInstaller(serials: InstalledSigner.certificateSerials) }

    /// `signedSideInstaller` against the serials of a signature's certificates.
    func signedSideInstaller(serials: Set<String>) -> Bool {
        !serialNumber.isEmpty && serials.contains(CodeSignature.portalSerial(serialNumber))
    }
}

/// What `si_cert_import` reports: the team's certificate SideInstaller now signs
/// with, and whether that took a new key.
private struct CertImportResult: Decodable {
    let certificate: DevCert
    let replacedKey: Bool

    enum CodingKeys: String, CodingKey {
        case certificate
        case replacedKey = "replaced_key"
    }
}

/// Lists, revokes and exports the Apple ID's development certificates, and
/// signs with SideStore's or one from a .p12 file instead when asked, using
/// the engine's credentials and 2FA prompt. Developer-portal only (no device);
/// blocking FFI calls run on a background queue.
final class CertManager: ObservableObject {

    /// The app's own, shared by the Certificates and Developer portal pages.
    static let shared = CertManager()

    @Published private(set) var certs: [DevCert] = []
    @Published private(set) var isSignedIn = false
    @Published private(set) var teamSummary: String?
    /// Sign-in or list in progress.
    @Published private(set) var isWorking = false
    /// `id` of the certificate currently being revoked, if any.
    @Published private(set) var revokingID: String?
    /// `id` of the certificate currently being exported, if any.
    @Published private(set) var exportingID: String?
    @Published var lastError: String?
    /// What the last certificate import did.
    @Published var lastSuccess: String?
    /// True once a list has been fetched (tells "not loaded" apart from "empty").
    @Published private(set) var hasLoaded = false
    /// True while a certificate SideStore sent is checked and put in place.
    @Published private(set) var isImporting = false

    /// CertSession*. Used, replaced and freed on `queue` only; the main thread
    /// goes by `isSignedIn`.
    private var session: OpaquePointer?
    private let queue = DispatchQueue(label: "sideinstaller.certs")
    /// How often `signOut` has run. What began before the last time was for
    /// the Apple ID signed out then, so its outcome is dropped.
    private var signOuts = 0
    /// What to do once the list is in, for whoever asked while it was already
    /// on its way.
    private var whenLoaded: (() -> Void)?

    private var engine: Engine { Engine.shared }

    /// Limits `autoLoad` to one attempt, so a failed sign-in or dismissed 2FA
    /// prompt doesn't come back every time the page opens.
    private var didAutoLoad = false

    deinit {
        if let session { si_cert_session_free(session) }
    }

    // MARK: - Popups

    /// What went wrong last, or what an import did, as popups `RootView` stacks
    /// over the app.
    var popups: [ToolPopup] {
        [lastError.map(ToolPopup.error), lastSuccess.map(ToolPopup.success)].compactMap { $0 }
    }

    func closePopup(_ popup: ToolPopup) {
        switch popup {
        case .error:   lastError = nil
        case .success: lastSuccess = nil
        }
    }

    /// True while signing in, listing, revoking, importing or exporting.
    var isBusy: Bool { isWorking || isImporting || revokingID != nil || exportingID != nil }

    // MARK: - Public actions

    /// Loads certificates when the page opens. Does nothing if no Apple ID is
    /// saved.
    @MainActor
    func autoLoad() {
        guard !didAutoLoad, !hasLoaded, !isWorking, revokingID == nil else { return }
        guard !engine.normalizedAppleID.isEmpty, !engine.applePassword.isEmpty else { return }
        didAutoLoad = true
        loadCerts()
    }

    /// Sign in if needed and reload the list; `then` runs only if it arrived.
    @MainActor
    func loadCerts(then: (() -> Void)? = nil) {
        guard !isWorking, revokingID == nil else {
            // A list is coming already, and `then` goes with that one.
            if let then { whenLoaded = then }
            return
        }
        let id = engine.normalizedAppleID, pw = engine.applePassword
        guard !id.isEmpty, !pw.isEmpty else {
            lastError = ErrorHelp.explained(L("No Apple ID saved. Add one in Settings › Account."))
            return
        }
        isWorking = true
        lastError = nil
        whenLoaded = then
        engine.log("=== Certificates: loading ===")
        let began = signOuts
        Task { @MainActor in
            var arrived = false
            do {
                if !isSignedIn { try await signIn(id: id, pw: pw) }
                let list = try await onQueue { try self.performList() }
                try checkNotSignedOut(since: began)
                certs = list
                hasLoaded = true
                arrived = true
                engine.log("Certificates: \(list.count) iOS development certificate(s).")
            } catch {
                // Signed out meanwhile, it's no concern of the next Apple ID's.
                if signOuts == began {
                    lastError = short(error)
                    engine.log("⛔️ Certificates: \(lastError ?? "failed")")
                }
            }
            isWorking = false
            loadEnded(arrived: arrived)
        }
    }

    /// Runs what was waiting for the list if it arrived, and forgets it if not.
    @MainActor
    private func loadEnded(arrived: Bool) {
        let next = whenLoaded
        whenLoaded = nil
        if arrived { next?() }
    }

    /// Throws when `signOut` has run since `signOuts` was `began`.
    @MainActor
    private func checkNotSignedOut(since began: Int) throws {
        guard signOuts == began else { throw CancellationError() }
    }

    /// Revokes a certificate and refreshes the list. `onSuccess` (e.g. retrying
    /// the install) runs only if Apple accepted the revocation.
    @MainActor
    func revoke(_ cert: DevCert, onSuccess: (() -> Void)? = nil) {
        guard isSignedIn, revokingID == nil, !isWorking else { return }
        let serial = cert.serialNumber
        guard !serial.isEmpty else {
            lastError = ErrorHelp.explained(L("This certificate has no serial number, so it can't be revoked."))
            return
        }
        revokingID = cert.id
        lastError = nil
        engine.log("Certificates: revoking \(cert.displayName) (\(serial)) …")
        let began = signOuts
        Task { @MainActor in
            do {
                try await onQueue { try self.performRevoke(serial: serial) }
            } catch {
                revokingID = nil
                loadEnded(arrived: false)
                guard signOuts == began else { return }
                lastError = short(error)
                engine.log("⛔️ Revoke failed: \(lastError ?? "")")
                return
            }
            engine.log("Certificates: revoked \(cert.displayName).")
            // Apple has revoked it, so a list that can't be read again is no
            // failed revoke: the certificate just leaves the one shown.
            do {
                let list = try await onQueue { try self.performList() }
                try checkNotSignedOut(since: began)
                certs = list
            } catch {
                if signOuts == began {
                    certs.removeAll { $0.id == cert.id }
                    engine.log("⚠️ Certificates: couldn't read the list again after the revoke (\(short(error))).")
                }
            }
            revokingID = nil
            loadEnded(arrived: signOuts == began)
            if signOuts == began { onSuccess?() }
        }
    }

    /// Writes the certificate SideInstaller signs with and its private key to a
    /// .p12 file protected by `password`, then hands the file to `share`. The
    /// file is alone in a temporary folder, for `share` to delete when done. An
    /// empty `password` makes a file that signing apps import without one, but
    /// a Mac doesn't (see `p12::archive` in rust-core).
    @MainActor
    func export(_ cert: DevCert, password: String, share: @escaping (URL) -> Void) {
        guard isSignedIn, !isBusy else { return }
        let serial = cert.serialNumber
        guard !serial.isEmpty else {
            lastError = ErrorHelp.explained(L("This certificate has no serial number, so it can't be exported."))
            return
        }
        exportingID = cert.id
        lastError = nil
        lastSuccess = nil
        engine.log("Certificates: exporting \(cert.displayName) (\(serial)) …")
        let began = signOuts
        Task { @MainActor in
            defer { exportingID = nil }
            do {
                let file = try Self.exportFile(for: cert)
                do {
                    try await onQueue { try self.performExport(serial: serial, password: password, to: file) }
                } catch {
                    try? FileManager.default.removeItem(at: file.deletingLastPathComponent())
                    throw error
                }
                engine.log("Certificates: exported \(cert.displayName) as a .p12 file.")
                share(file)
            } catch {
                guard signOuts == began else { return }
                lastError = short(error)
                engine.log("⛔️ Certificates: \(lastError ?? "export failed")")
            }
        }
    }

    /// Where an export goes: `<temporary>/Certificate export/<name>.p12`, the
    /// folder emptied first so no earlier export lingers.
    private static func exportFile(for cert: DevCert) throws -> URL {
        let folder = FileManager.default.temporaryDirectory
            .appendingPathComponent("Certificate export", isDirectory: true)
        try? FileManager.default.removeItem(at: folder)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        // Portal names read like "iOS Development: Name"; keep them file-safe.
        let name = cert.displayName
            .components(separatedBy: CharacterSet(charactersIn: "/\\:"))
            .joined(separator: " -")
            .trimmingCharacters(in: .whitespaces)
        return folder.appendingPathComponent(name.isEmpty ? "Development certificate" : name)
            .appendingPathExtension("p12")
    }

    // MARK: - SideStore's certificate

    /// True when there's a SideStore certificate to ask for (see
    /// `Engine.canUseSideStoreCertificate`).
    var canUseSideStoreCertificate: Bool { engine.canUseSideStoreCertificate }

    /// Asks SideStore for its certificate. SideStore asks whether to export it,
    /// then opens a `sideinstaller://certificate` link, which `RootView` hands
    /// to `importCertificate`. Inside LiveContainer, where that link can't come
    /// back, the certificate LiveContainer holds is imported instead.
    /// `retryInstall` runs the install again after. A SideStore with none to
    /// send sends nothing, which is said once the user is back.
    @MainActor
    func requestSideStoreCertificate(retryInstall: Bool) {
        guard !isBusy else { return }
        lastError = nil
        lastSuccess = nil
        if Engine.runsInLiveContainer {
            importFromLiveContainer(retryInstall: retryInstall)
            return
        }
        engine.requestSideStoreCertificate(retryInstall: retryInstall, failed: { [weak self] in
            self?.lastError = ErrorHelp.explained(L("SideStore isn't installed on this iPhone, so there's no certificate to get from it."))
            self?.engine.log("⛔️ Certificates: \(self?.lastError ?? "")")
        }, unanswered: { [weak self] in
            // Not once the user has gone on to something else, like revoking.
            guard let self, !self.isBusy else { return }
            self.lastError = ErrorHelp.explained(L("SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again."))
            self.engine.log("⛔️ Certificates: \(self.lastError ?? "")")
        })
    }

    /// Imports SideStore's certificate from where LiveContainer keeps it
    /// (issue #95, see `LiveContainerCertificate`).
    @MainActor
    private func importFromLiveContainer(retryInstall: Bool) {
        engine.log("Certificates: inside LiveContainer, SideStore can't send its certificate back, so SideInstaller reads the one LiveContainer holds.")
        let found = LiveContainerCertificate.find { engine.log($0) }
        guard !found.isEmpty else {
            lastError = ErrorHelp.explained(L("Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here."))
            engine.log("⛔️ Certificates: \(lastError ?? "")")
            return
        }
        runImport(found.map { ImportCandidate(certificate: $0.certificate, source: $0.source) },
                  title: "the certificate LiveContainer holds for SideStore",
                  retryInstall: retryInstall,
                  notOnTeam: L("The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here."))
    }

    /// Signs with the certificate a link brought from now on, once the Apple
    /// ID's own certificates include it: its key becomes the one isideload
    /// signs with, so SideInstaller stops asking Apple for a certificate of its
    /// own (error 7460 on a free account) and revoking SideStore's.
    @MainActor
    func importCertificate(_ request: CertificateImport) {
        let cert = request.certificate
        let source = cert.fromSideStore ? "SideStore's certificate" : "the certificate from the link"
        runImport([ImportCandidate(certificate: cert, source: source)], title: source,
                  retryInstall: request.retryInstall,
                  notOnTeam: L("That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed."))
    }

    /// What a picked file that isn't a .p12, or whose password is wrong, is
    /// answered with: the two can't be told apart.
    static var unopenedFileMessage: String {
        L("That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.")
    }

    /// Signs with the certificate in a .p12 picked on the Certificates page,
    /// e.g. one exported on another of the user's devices (issue #222), once
    /// the Apple ID's own certificates include it.
    @MainActor
    func importCertificateFile(_ data: Data, password: String) {
        guard !isBusy else { return }
        guard LinkedCertificate.isPlausibleArchive(data) else {
            lastSuccess = nil
            lastError = Self.unopenedFileMessage
            engine.log("⛔️ Certificates: the picked file isn't a .p12 (\(data.count) bytes).")
            return
        }
        let source = "the certificate from a file"
        let cert = LinkedCertificate(data: data, password: password, fromSideStore: false)
        runImport([ImportCandidate(certificate: cert, source: source)], title: source,
                  retryInstall: false,
                  notOnTeam: L("That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.")) { [weak self] outcome in
            // In place of the Rust core's own words for it.
            if outcome == .wrongPassword { self?.lastError = Self.unopenedFileMessage }
        }
    }

    // MARK: The certificate siboot hands over

    /// The certificate siboot leaves in this container when it installs
    /// SideInstaller (its `handoff.py`): the one it signed SideInstaller with.
    /// On a free Apple ID there's room for one, so without it SideInstaller
    /// would stop on error 7460, and revoking siboot's would stop SideInstaller
    /// itself from opening. Names as iLoader X and siboot X use them
    /// (iamgasgass/iLoaderX 64c1ad7, 03e0b91).
    static var handoffCertificateURL: URL {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("handoff_certificate.p12")
    }
    /// The password, as siboot also leaves it in this app's preferences.
    static let handoffCertificatePasswordKey = "handoffCertificatePassword"
    /// The password as a file beside the .p12: read first, since UserDefaults
    /// can hand back an earlier install's password that iOS's preferences
    /// daemon still has cached ("MAC tag mismatch" on iLoader X).
    static var handoffCertificatePasswordURL: URL {
        handoffCertificateURL.deletingPathExtension().appendingPathExtension("password")
    }

    /// Every password the handed-over certificate may have: the file beside
    /// it, the preferences file on disk (what siboot wrote, past any cache)
    /// and UserDefaults. Duplicates dropped, order kept.
    static func handoffCertificatePasswords() -> [String] {
        var found: [String] = []
        func add(_ value: String?) {
            guard let value = value?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !value.isEmpty, !found.contains(value) else { return }
            found.append(value)
        }
        if let data = try? Data(contentsOf: handoffCertificatePasswordURL) {
            add(String(data: data, encoding: .utf8))
        }
        if let bundleID = Bundle.main.bundleIdentifier,
           let library = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask).first,
           let data = try? Data(contentsOf: library.appendingPathComponent("Preferences/\(bundleID).plist")),
           let prefs = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any] {
            add(prefs[handoffCertificatePasswordKey] as? String)
        }
        add(UserDefaults.standard.string(forKey: handoffCertificatePasswordKey))
        return found
    }

    /// Removes the handed-over certificate, its password file and key.
    static func removeHandedOverCertificate() {
        try? FileManager.default.removeItem(at: handoffCertificateURL)
        try? FileManager.default.removeItem(at: handoffCertificatePasswordURL)
        UserDefaults.standard.removeObject(forKey: handoffCertificatePasswordKey)
    }

    /// Tried this launch already, so a failure doesn't come back as a popup.
    private var triedHandoffCertificate = false

    /// Imports the certificate siboot handed over, once an Apple ID is saved:
    /// from then on both sign with one certificate. Removed once imported, or
    /// when it isn't this Apple ID's or none of its passwords opens it; kept
    /// after any other failure, for the next launch. Runs at launch and when
    /// the Apple ID changes (`RootView`).
    @MainActor
    func importHandedOverCertificate() {
        let url = Self.handoffCertificateURL
        guard !triedHandoffCertificate, !isBusy,
              let data = try? Data(contentsOf: url),
              !engine.normalizedAppleID.isEmpty, !engine.applePassword.isEmpty
        else { return }
        let passwords = Self.handoffCertificatePasswords()
        triedHandoffCertificate = true
        guard !passwords.isEmpty, LinkedCertificate.isPlausibleArchive(data) else {
            Self.removeHandedOverCertificate()
            engine.log("Certificates: the certificate siboot left has no password or isn't a .p12; it is removed.")
            return
        }
        engine.log("Certificates: siboot left the certificate it signed SideInstaller with; importing it (\(passwords.count) password(s) to try).")
        let candidates = passwords.map {
            ImportCandidate(certificate: LinkedCertificate(data: data, password: $0, fromSideStore: false),
                            source: "siboot's certificate")
        }
        runImport(candidates, title: "siboot's certificate", retryInstall: false,
                  notOnTeam: L("The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed."),
                  passOverWrongPassword: true) { [weak self] outcome in
            switch outcome {
            case .imported, .notOnTeam:
                Self.removeHandedOverCertificate()
                self?.engine.log("Certificates: siboot's certificate was \(outcome == .imported ? "imported" : "not this Apple ID's"); its file is removed.")
            case .wrongPassword:
                // It can never open, so it goes, and the popup doesn't come back.
                Self.removeHandedOverCertificate()
                self?.lastError = L("The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.")
                self?.engine.log("Certificates: no password siboot left opened its certificate; its file is removed.")
            case .failed:
                break
            }
        }
    }

    /// The Rust core's error for a .p12 that doesn't open: a wrong password
    /// (MAC tag mismatch) reads the same as a damaged file.
    static func isWrongPassword(_ error: Error) -> Bool {
        let text = String(describing: error) + " " + error.localizedDescription
        return text.contains("couldn't open the PKCS#12 archive") || text.contains("MAC tag mismatch")
    }

    /// How an import ended, for whoever started it.
    enum ImportOutcome { case imported, notOnTeam, wrongPassword, failed }

    /// A certificate to check, and where it came from, for the log.
    private struct ImportCandidate {
        let certificate: LinkedCertificate
        let source: String
    }

    /// Signs with the first of `candidates` that the Apple ID's own
    /// certificates include. `notOnTeam` is the error when none is.
    /// `passOverWrongPassword` is for one archive tried with several
    /// passwords; `onDone` hears how it ended.
    @MainActor
    private func runImport(_ candidates: [ImportCandidate], title: String,
                           retryInstall: Bool, notOnTeam: String,
                           passOverWrongPassword: Bool = false,
                           onDone: ((ImportOutcome) -> Void)? = nil) {
        guard !isImporting, !candidates.isEmpty else { return }
        let id = engine.normalizedAppleID, pw = engine.applePassword
        guard !id.isEmpty, !pw.isEmpty else {
            lastError = ErrorHelp.explained(L("No Apple ID saved. Add one in Settings › Account."))
            onDone?(.failed)
            return
        }
        isImporting = true
        lastError = nil
        lastSuccess = nil
        engine.log("=== Certificates: checking \(title) ===")
        let began = signOuts
        Task { @MainActor in
            defer { isImporting = false }
            do {
                if !isSignedIn { try await signIn(id: id, pw: pw) }
                let result = try await importFirstOnTeam(candidates, passOverWrongPassword: passOverWrongPassword)
                try checkNotSignedOut(since: began)
                let name = result.certificate.machineLabel ?? result.certificate.displayName
                engine.log(result.replacedKey
                    ? "Certificates: signing with \(name) (\(result.certificate.serialNumber)) from now on; nothing was revoked."
                    : "Certificates: \(name) is the certificate SideInstaller signs with already.")
                if let list = try? await onQueue({ try self.performList() }), signOuts == began {
                    certs = list
                    hasLoaded = true
                }
                if retryInstall {
                    engine.log("Retrying the install with \(name).")
                    engine.runOneClick()
                } else {
                    lastSuccess = result.replacedKey
                        ? L("SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.", name)
                        : L("SideInstaller already signs with “%@”.", name)
                }
                onDone?(.imported)
            } catch {
                guard signOuts == began else {
                    engine.log("Certificates: the Apple ID changed while \(title) was being checked — dropped.")
                    onDone?(.failed)
                    return
                }
                lastError = error is ImportNotOnTeam ? notOnTeam : short(error)
                engine.log("⛔️ Certificates: \(lastError ?? "import failed")")
                onDone?(error is ImportNotOnTeam ? .notOnTeam
                        : Self.isWrongPassword(error) ? .wrongPassword : .failed)
            }
        }
    }

    /// Imports the first of `candidates` that is one of the Apple ID's
    /// certificates. One that isn't is passed over while others are left; any
    /// other failure stops. With `passOverWrongPassword` the candidates are
    /// one archive under several passwords: one that doesn't open it is passed
    /// over instead, and one that isn't the Apple ID's stops, since the rest
    /// would open the same certificate.
    @MainActor
    private func importFirstOnTeam(_ candidates: [ImportCandidate],
                                   passOverWrongPassword: Bool = false) async throws -> CertImportResult {
        for (index, candidate) in candidates.enumerated() {
            let last = index == candidates.count - 1
            if candidates.count > 1 {
                engine.log(passOverWrongPassword
                    ? "Certificates: trying password \(index + 1) of \(candidates.count) …"
                    : "Certificates: trying \(candidate.source) …")
            }
            do {
                return try await onQueue {
                    try self.performImport(p12: candidate.certificate.data,
                                           password: candidate.certificate.password)
                }
            } catch is ImportNotOnTeam where !last && !passOverWrongPassword {
                engine.log("Certificates: \(candidate.source) isn't one of this Apple ID's.")
            } catch let error where !last && passOverWrongPassword && Self.isWrongPassword(error) {
                engine.log("Certificates: password \(index + 1) of \(candidates.count) didn't open \(candidate.source).")
            }
        }
        throw ImportNotOnTeam()
    }

    /// Loads the list if needed, then runs `then`. Used by the Install screen's
    /// revoke chooser.
    @MainActor
    func ensureLoaded(then: @escaping () -> Void) {
        if hasLoaded, isSignedIn, !isWorking, revokingID == nil {
            then()
            return
        }
        loadCerts(then: then)
    }

    /// Frees the session and clears the list (e.g. when the Apple ID changes).
    /// A sign-in or a call to Apple still going carries on to its end, and
    /// then leaves nothing behind.
    @MainActor
    func signOut() {
        triedHandoffCertificate = false
        signOuts += 1
        whenLoaded = nil
        didAutoLoad = false
        freeSession()
        guard isSignedIn else { return }
        isSignedIn = false
        teamSummary = nil
        certs = []
        hasLoaded = false
        lastError = nil
        engine.log("Certificates: signed out.")
    }

    /// Frees the session on `queue`, once the call using it there is done.
    private func freeSession() {
        queue.async { [self] in
            guard let session else { return }
            si_cert_session_free(session)
            self.session = nil
        }
    }

    // MARK: - Sign-in

    @MainActor
    private func signIn(id: String, pw: String) async throws {
        let began = signOuts
        // One Apple ID sign-in at a time (`AppleSignInQueue`).
        let ticket = try await engine.appleSignIns.waitForTurn(.certificates, appleID: id)
        defer { engine.appleSignIns.finished(ticket) }
        try checkNotSignedOut(since: began)
        // A load and an import can both have been waiting; the first signed in.
        if isSignedIn { return }
        // The team picked for this Apple ID, so the page shows the
        // certificates of the team that signs.
        let team = AccountStore.shared.team(for: id)?.teamId

        // Try each anisette server (only the one picked in Settings with Auto
        // off); a credential or 2FA error stops the loop.
        let servers = anisetteCandidates()
        let dir = storageDir
        var failures = AnisetteServer.SignInFailures()
        var appleRefusals = AnisetteServer.AppleRefusals(servers: engine.anisetteServers)
        var appleUnreachable = 0

        for (idx, ani) in servers.enumerated() {
            try checkNotSignedOut(since: began)
            if appleRefusals.rulesOut(ani) {
                engine.log("Certificates: skipping anisette \(idx + 1)/\(servers.count): Apple has refused the device sign-in reports through it.")
                failures.skip()
                continue
            }
            do {
                let summary = try await onQueue {
                    try self.performSignIn(id: id, pw: pw, ani: ani, dir: dir, team: team, ticket: ticket)
                }
                // Signed out while Apple was answering: this is the session of
                // an Apple ID no longer in use. The next sign-in waits for this
                // one's turn to end, so it can't be freed instead.
                guard signOuts == began else {
                    freeSession()
                    throw CancellationError()
                }
                engine.anisetteSignedIn(ani)
                AccountStore.shared.signedIn(id, withTeam: Engine.teamID(inSummary: summary))
                teamSummary = summary
                isSignedIn = true
                engine.log("Certificates: signed in (\(summary)).")
                return
            } catch let error as EngineError {
                try checkNotSignedOut(since: began)
                let failure = error.errorDescription ?? "sign-in failed"
                if ticket.twoFactorWasCancelled {
                    engine.log("Two-factor verification cancelled — stopping.")
                    throw EngineError.message(L("Two-factor verification was cancelled."))
                }
                if ticket.teamQuestionWasCancelled {
                    engine.log("No developer team picked — stopping.")
                    throw EngineError.message(Engine.noTeamPickedMessage)
                }
                if Engine.isAccountLocked(failure) {
                    engine.log("Apple has locked this Apple Account: \(failure)")
                    throw EngineError.accountLocked
                }
                if Engine.isUnderageError(failure) {
                    engine.log("Apple won't let this Apple Account use developer services: \(failure)")
                    throw EngineError.underage
                }
                if Engine.isEmailUnverifiedError(failure) {
                    engine.log("Apple wants this Apple Account's email address verified first: \(failure)")
                    throw EngineError.emailUnverified
                }
                if Engine.isCredentialError(failure) {
                    engine.log("Apple ID credentials rejected: \(failure)")
                    throw EngineError.message(Engine.credentialErrorMessage(for: failure))
                }
                // Not logged in through an Android-ADI server (-80046).
                if Engine.isAndroidADISkip(failure) {
                    engine.log("Certificates: skipping anisette \(idx + 1)/\(servers.count): Apple refuses the sign-in token for anisette from its Android library (-80046).")
                    appleRefusals.recordTokenRefusal(ani)
                    failures.skip()
                    if failures.tried == 0, appleRefusals.rulesOutAll(servers[(idx + 1)...]) {
                        throw EngineError.message(engine.androidADIRefusalMessage(server: ani))
                    }
                    continue
                }
                engine.log("Certificates: anisette \(idx + 1)/\(servers.count) failed: \(failure)")
                failures.failed(ani, error: failure)
                engine.anisetteFailed(ani, error: failure)
                if Engine.isAppleRateLimit(failure) {
                    engine.log("Certificates: Apple is rate-limiting sign-in (HTTP 429) — stopping.")
                    throw EngineError.message(Engine.appleRateLimitMessage)
                }
                // Apple refuses a reported device through every server alike;
                // see `AnisetteServer.AppleRefusals`.
                if Engine.isAppleOutdatedMacRefusal(failure) {
                    appleRefusals.recordOutdated(ani)
                }
                // Every anisette identity offered through this server was refused.
                if Engine.isAppleEnvironmentMismatch(failure) {
                    appleRefusals.recordMismatch(ani)
                }
                if Engine.isAppleTokenRefusal(failure) {
                    appleRefusals.recordTokenRefusal(ani)
                    if appleRefusals.rulesOutAll(servers[(idx + 1)...]) {
                        engine.log("Certificates: Apple refused the sign-in token (-80046) — stopping.")
                        throw EngineError.message(engine.appleTokenRefusalMessage(through: ani))
                    }
                }
                if Engine.isAppleServiceRefusal(failure) {
                    appleRefusals.record(ani)
                    if appleRefusals.endsSignIn(remaining: servers[(idx + 1)...]) {
                        engine.log("Certificates: Apple's sign-in server refused \(appleRefusals.count) attempts with HTTP 503 — stopping.")
                        throw EngineError.message(Engine.appleServiceRefusalMessage)
                    }
                }
                // Every anisette server starts with the same request to Apple, so
                // when that can't even be sent, more of them won't help.
                if Engine.isAppleUnreachable(failure) {
                    appleUnreachable += 1
                    if let message = await engine.appleUnreachableStop(
                        failures: appleUnreachable, failure: failure, logPrefix: "Certificates: ") {
                        throw EngineError.message(message)
                    }
                } else {
                    appleUnreachable = 0
                }
            }
        }
        throw EngineError.message(engine.anisetteSignInFailure(failures))
    }

    /// One sign-in attempt against a specific anisette server, on `team` when
    /// one was picked for this Apple ID (see `Engine.answerTeam`).
    private func performSignIn(id: String, pw: String, ani: String, dir: String,
                               team: String?, ticket: AppleSignInTicket) throws -> String {
        defer { engine.endSignInQuestions(for: ticket) }
        var newSession: OpaquePointer?
        var summary: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_cert_signin(id, pw, ani, "SideInstaller", dir, team ?? "",
                                appleSignInTwoFactorCallback, appleSignInTeamCallback, ticket.context,
                                &newSession, &summary, &error)
        if rc == 0 {
            if let old = self.session { si_cert_session_free(old) }
            self.session = newSession
            let s = summary.map { String(cString: $0) } ?? ""
            summary.map { si_string_free($0) }
            return s
        } else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message(msg)
        }
    }

    // MARK: - List / revoke FFI

    private func performList() throws -> [DevCert] {
        guard let session = self.session else { throw EngineError.message("Not signed in.") }
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_cert_list(session, &json, &error)
        if rc == 0 {
            let s = json.map { String(cString: $0) } ?? "[]"
            json.map { si_string_free($0) }
            do {
                return try JSONDecoder().decode([DevCert].self, from: Data(s.utf8))
            } catch {
                throw EngineError.message("Couldn't read the certificate list: \(error)")
            }
        } else {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message("Listing certificates failed: \(msg)")
        }
    }

    private func performRevoke(serial: String) throws {
        guard let session = self.session else { throw EngineError.message("Not signed in.") }
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_cert_revoke(session, serial, &error)
        if rc != 0 {
            let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
            error.map { si_string_free($0) }
            throw EngineError.message("Revoke failed: \(msg)")
        }
    }

    /// Error 3 from `si_cert_export`: not the certificate SideInstaller signs with.
    private static let exportNotSigning: Int32 = 3

    private func performExport(serial: String, password: String, to file: URL) throws {
        guard let session = self.session else { throw EngineError.message("Not signed in.") }
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_cert_export(session, serial, password, file.path, &error)
        if rc == 0 { return }
        let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        engine.log("Certificate export: \(msg)")
        if rc == Self.exportNotSigning {
            throw EngineError.message(L("Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it."))
        }
        throw EngineError.message(L("Couldn't export the certificate: %@", msg))
    }

    /// Error 3 from `si_cert_import`: no certificate on the team has the key.
    private static let importNotOnTeam: Int32 = 3

    /// Thrown for error 3, which the import explains for where the
    /// certificate came from.
    private struct ImportNotOnTeam: Error {}

    private func performImport(p12: Data, password: String) throws -> CertImportResult {
        guard let session = self.session else { throw EngineError.message("Not signed in.") }
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = p12.withUnsafeBytes { bytes in
            si_cert_import(session, bytes.bindMemory(to: UInt8.self).baseAddress, bytes.count,
                           password, &json, &error)
        }
        if rc == 0 {
            let s = json.map { String(cString: $0) } ?? "{}"
            json.map { si_string_free($0) }
            do {
                return try JSONDecoder().decode(CertImportResult.self, from: Data(s.utf8))
            } catch {
                throw EngineError.message("Couldn't read what the import did: \(error)")
            }
        }
        let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        engine.log("Certificate import: \(msg)")
        if rc == Self.importNotOnTeam { throw ImportNotOnTeam() }
        throw EngineError.message(L("Couldn't use that certificate: %@", msg))
    }

    // MARK: - The Developer portal page

    /// Asks Apple's developer portal over this page's session, signing in
    /// first when there's none: `request` is `si_portal`'s JSON, and so is
    /// what comes back. A session Apple has ended meanwhile is replaced by a
    /// new sign-in, once.
    @MainActor
    func askPortal(_ request: Data) async throws -> Data {
        let id = engine.normalizedAppleID, pw = engine.applePassword
        guard !id.isEmpty, !pw.isEmpty else {
            throw EngineError.message(ErrorHelp.explained(L("No Apple ID saved. Add one in Settings › Account.")))
        }
        let began = signOuts
        if !isSignedIn { try await signIn(id: id, pw: pw) }
        do {
            let answer = try await onQueue { try self.performPortal(request) }
            try checkNotSignedOut(since: began)
            return answer
        } catch let error as EngineError where Self.isEndedSession(error.errorDescription ?? "") {
            try checkNotSignedOut(since: began)
            engine.log("Developer portal: Apple has ended the session; signing in again.")
            freeSession()
            isSignedIn = false
            try await signIn(id: id, pw: pw)
            let answer = try await onQueue { try self.performPortal(request) }
            try checkNotSignedOut(since: began)
            return answer
        }
    }

    /// Apple's error 1100, "Your session has expired. Please log in.", as
    /// rust-core's `portal.rs` words it.
    static func isEndedSession(_ failure: String) -> Bool {
        failure.contains("(Apple code 1100)")
    }

    private func performPortal(_ request: Data) throws -> Data {
        guard let session = self.session else { throw EngineError.message("Not signed in.") }
        var json: UnsafeMutablePointer<CChar>?
        var error: UnsafeMutablePointer<CChar>?
        let rc = si_portal(session, String(decoding: request, as: UTF8.self), &json, &error)
        if rc == 0 {
            defer { json.map { si_string_free($0) } }
            return Data((json.map { String(cString: $0) } ?? "{}").utf8)
        }
        let msg = error.map { String(cString: $0) } ?? "rc=\(rc)"
        error.map { si_string_free($0) }
        throw EngineError.message(msg)
    }

    // MARK: - Helpers

    /// Anisette addresses to try, in the engine's order.
    private func anisetteCandidates() -> [String] {
        engine.anisetteCandidates()
    }

    /// Same isideload storage as the install flow.
    private var storageDir: String {
        PrivateStore.isideload.path
    }

    private func short(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    /// Bridge a blocking FFI body on the cert queue to async.
    private func onQueue<T>(_ work: @escaping () throws -> T) async throws -> T {
        try await withCheckedThrowingContinuation { cont in
            queue.async {
                do { cont.resume(returning: try work()) }
                catch { cont.resume(throwing: error) }
            }
        }
    }
}
