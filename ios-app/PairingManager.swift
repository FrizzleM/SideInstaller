import Foundation

/// Drives the Pairing tab: generate the pairing file, export it, and write it
/// into a chosen installed app. Only UI state lives here — the shared `Engine`
/// owns the device connection and serializes the work.
///
/// One for the app, so the JIT page generates a missing pairing file with the
/// same popups as this page (`generateForPage`).
@MainActor
final class PairingManager: ObservableObject {

    static let shared = PairingManager()

    private init() {}

    // Pairing file state, for the status pill and the Export button.
    @Published private(set) var pairingFileExists = false
    @Published private(set) var pairingFileSize = 0
    @Published private(set) var pairingFileDate: Date?

    // In-flight flags.
    @Published private(set) var isGenerating = false
    @Published private(set) var isScanning = false
    /// `id` (bundle id) of the target currently being written, if any.
    @Published private(set) var installingTargetID: String?
    /// True while writing into every scanned target at once.
    @Published private(set) var isInstallingAll = false

    // Results.
    @Published private(set) var targets: [InstalledPairingTarget] = []
    /// True once a scan has completed, for the "no apps found" empty state.
    @Published private(set) var hasScanned = false
    @Published var lastError: String?
    @Published var lastSuccess: String?

    private var engine: Engine { Engine.shared }

    /// Limits `autoScan` to one attempt per pairing file, so reopening the page
    /// doesn't rescan or retry a failed scan.
    private var didAutoScan = false

    /// Any operation in flight, which disables the controls.
    var isBusy: Bool {
        isGenerating || isScanning || isInstallingAll || installingTargetID != nil || engine.isImportingPairing
    }

    /// File for the Export share sheet. Prefers the merged file (readable by all
    /// supported apps), which exists only after a write has built it.
    var exportURL: URL? {
        guard pairingFileExists else { return nil }
        if let merged = CompositePairingFile.existingPath() {
            return URL(fileURLWithPath: merged)
        }
        return URL(fileURLWithPath: PairingController.pairingFilePath())
    }

    // MARK: - Actions

    /// Re-stat the pairing file, cheap enough to call whenever the tab appears.
    func refresh() {
        let path = PairingController.pairingFilePath()
        let attrs = try? FileManager.default.attributesOfItem(atPath: path)
        let size = (attrs?[.size] as? Int) ?? 0
        pairingFileExists = FileManager.default.fileExists(atPath: path) && size > 0
        pairingFileSize = size
        pairingFileDate = attrs?[.modificationDate] as? Date
    }

    /// Run the RPPairing host for a fresh pairing file, showing the PIN through
    /// `Engine.pairingPIN`. Drops the device link, which a re-pair invalidates.
    func generate() {
        guard !isBusy else { return }
        lastError = nil
        lastSuccess = nil
        isGenerating = true
        Task {
            do {
                try await MobileDataMode.shared.run(.pairing) { try await pairThisDevice() }
                lastSuccess = L("Pairing file ready. You can export it or install it into an app below.")
            } catch is CancellationError {
                // User backed out — no error banner.
            } catch {
                lastError = message(error)
            }
            refresh()
            isGenerating = false
        }
    }

    /// Makes a pairing file made elsewhere (idevice_pair, iLoader, another
    /// iPhone's export) the one in use, as the Install tab's import does, with
    /// this page's popups.
    func importFile(from url: URL) {
        guard !isBusy, !engine.isRunning else { return }
        lastError = nil
        lastSuccess = nil
        Task {
            await engine.importPairingFile(from: url)
            refresh()
            if let error = engine.lastError {
                // Shown here, and not left for the Install tab as well.
                engine.lastError = nil
                lastError = error
                return
            }
            targets = []
            hasScanned = false
            // Allow an auto-scan again for the new pairing file.
            didAutoScan = false
            lastSuccess = L("Pairing file ready. You can export it or install it into an app below.")
        }
    }

    /// Generates the pairing file for another page that can't go on without
    /// one (JIT), with the same popups as Generate. That page reports how it
    /// went. Throws `CancellationError` when the popups are closed.
    func generateForPage() async throws {
        // A new pairing drops the device link, which an install may be using.
        guard !engine.isRunning else {
            throw EngineError.message(ErrorHelp.explained(L("An install is already running. Wait for it to finish, then try again.")))
        }
        guard !isBusy else { throw PairingController.PairingError.busy }
        isGenerating = true
        defer {
            refresh()
            isGenerating = false
        }
        try await pairThisDevice()
    }

    /// Pairs this iPhone with itself while `isGenerating` holds up the code and
    /// the steps for Settings.
    private func pairThisDevice() async throws {
        // On mobile data alone, Mobile Data Mode can try pairing in Airplane
        // Mode, as the connections after it need.
        if NetworkStatus.links().mobileDataOnly {
            try await MobileDataMode.shared.prepareNewTunnel(forPairing: true)
            MobileDataMode.shared.dialEnded(opened: false)
        }
        _ = try await PairingController.shared.startAndWait()
        engine.closeDeviceLink()
        targets = []
        hasScanned = false
        // Allow an auto-scan again for the new pairing file.
        didAutoScan = false
    }

    // MARK: - Popups

    /// One of this page's popups; they stack in this order. Each carries what
    /// it shows, so it keeps its content while it closes.
    enum Popup: Hashable {
        /// The code Settings asks for while the file is generated.
        case pairingCode(String)
        /// How to pair from Settings, while the file is generated.
        case pairInSettings
        case error(String)
        case success(String)
    }

    /// The popups up now, top to bottom.
    var popups: [Popup] {
        var shown: [Popup] = []
        if isGenerating {
            if let pin = engine.pairingPIN { shown.append(.pairingCode(pin)) }
            shown.append(.pairInSettings)
        }
        if let lastError { shown.append(.error(lastError)) }
        if let lastSuccess { shown.append(.success(lastSuccess)) }
        return shown
    }

    /// True for a popup generating waits on: closing it stops pairing.
    func blocks(_ popup: Popup) -> Bool {
        switch popup {
        case .pairingCode, .pairInSettings: return isGenerating
        case .error, .success:              return false
        }
    }

    /// Closes one popup. Generating can't go on without the pairing steps or
    /// the code, so closing either stops it, and both go.
    func closePopup(_ popup: Popup) {
        if blocks(popup) {
            PairingController.shared.softCancel()
            engine.pairingPIN = nil
            return
        }
        switch popup {
        case .error:                        lastError = nil
        case .success:                      lastSuccess = nil
        case .pairingCode, .pairInSettings: break
        }
    }

    /// Scans automatically when this iPhone is in reach and a pairing file
    /// exists, without showing errors. Does nothing otherwise.
    func autoScan() {
        // Refresh first, since the status poll only runs every 2 seconds.
        engine.refreshNetworkStatus()
        guard !didAutoScan, !hasScanned, !isBusy, !engine.isRunning,
              pairingFileExists, engine.readsDeviceQuietly else { return }
        didAutoScan = true
        scan(quiet: true)
    }

    /// Connect to this iPhone and list the supported apps on it. `quiet` logs
    /// failures instead of showing them.
    func scan(quiet: Bool = false) {
        guard !isBusy else { return }
        lastError = nil
        isScanning = true
        Task {
            do {
                // Only what the user asked for offers Mobile Data Mode.
                targets = quiet
                    ? try await engine.installedPairingTargets()
                    : try await MobileDataMode.shared.run(.pairing) { try await engine.installedPairingTargets() }
                hasScanned = true
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                if quiet {
                    engine.log("Pairing: apps not scanned yet (\(message(error)))")
                } else {
                    lastError = message(error)
                }
            }
            isScanning = false
        }
    }

    /// Write the pairing file into one installed target app.
    func install(into target: InstalledPairingTarget) {
        guard !isBusy else { return }
        lastError = nil
        lastSuccess = nil
        installingTargetID = target.id
        Task {
            do {
                try await MobileDataMode.shared.run(.pairing) {
                    try await engine.installPairing(into: target)
                }
                lastSuccess = L("Pairing file installed into %@.", target.name)
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                lastError = message(error)
            }
            installingTargetID = nil
        }
    }

    /// Write the pairing file into every scanned target, as iLoader's
    /// "Place In All Apps" does.
    func installIntoAll() {
        guard !isBusy, !targets.isEmpty else { return }
        lastError = nil
        lastSuccess = nil
        isInstallingAll = true
        let all = targets
        Task {
            do {
                try await MobileDataMode.shared.run(.pairing) {
                    try await engine.installPairing(intoAll: all)
                }
                lastSuccess = all.count == 1
                    ? L("Pairing file installed into %@.", all[0].name)
                    : L("Pairing file installed into all %d apps.", all.count)
            } catch is CancellationError {
                // Mobile Data Mode's popup was closed: nothing to report.
            } catch {
                lastError = message(error)
            }
            isInstallingAll = false
        }
    }

    // MARK: - Helpers

    /// Human-readable pairing-file size, e.g. "2 KB".
    var pairingFileSizeText: String {
        ByteCountFormatter.string(fromByteCount: Int64(pairingFileSize), countStyle: .file)
    }

    private func message(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }
}
