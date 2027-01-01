import UIKit

// MARK: - Installing into LiveContainer
//
// An app installed inside LiveContainer takes no App ID, needs no signature and
// isn't one of the three apps a free Apple ID gets. LiveContainer downloads an
// IPA from the address its `livecontainer://install?url=` link names: a source's
// own (`Engine.installInLiveContainer`), or, for an imported IPA, one this
// iPhone serves it from itself (`LocalShare`).

/// Hands the imported IPA to LiveContainer, and says how far that is.
@MainActor
@Observable
final class LiveContainerInstall {

    static let shared = LiveContainerInstall()

    /// What it waits for; nil while nothing is handed over.
    private(set) var status: String?
    /// How much of the IPA LiveContainer has, 0…1.
    private(set) var progress = 0.0
    /// How the last one went, when it did.
    private(set) var result: String?

    @ObservationIgnored private var task: Task<Void, Never>?
    /// Silent audio: with LiveContainer in front, iOS would suspend
    /// SideInstaller within seconds, and LiveContainer would get half an IPA.
    @ObservationIgnored private let keepAlive = KeepAlive()

    var isBusy: Bool { status != nil }

    private var engine: Engine { Engine.shared }

    /// How long LiveContainer has to ask for the IPA, and to go on reading it.
    private static let asksWithin: Duration = .seconds(120)
    private static let readsWithin: Duration = .seconds(60)

    /// Gives LiveContainer the IPA at `ipa`, as it is.
    func give(_ ipa: URL) {
        guard !isBusy else { return }
        let name = IPALibrary.appInfo(at: ipa)?.name ?? ipa.deletingPathExtension().lastPathComponent
        status = L("Opening LiveContainer")
        progress = 0
        result = nil
        engine.lastError = nil
        engine.log("=== Handing \(ipa.lastPathComponent) to LiveContainer ===")
        task = Task {
            keepAlive.startAudio()
            do {
                try await handOver(ipa, name: name)
                result = L("LiveContainer has %@ and installs it now.", name)
                engine.log("LiveContainer has \(name).")
            } catch is CancellationError {
                engine.log("LiveContainer: cancelled.")
            } catch {
                let message = (error as? LocalizedError)?.errorDescription ?? String(describing: error)
                engine.lastError = ErrorHelp.explained(message)
                engine.log("⛔️ LiveContainer: \(message)")
            }
            keepAlive.stopAudio()
            status = nil
        }
    }

    func cancel() { task?.cancel() }

    private func handOver(_ ipa: URL, name: String) async throws {
        let share = try await LocalShare.open(ipa, named: Self.fileName(name))
        defer { share.close() }
        guard let link = Self.link(for: share.url), await UIApplication.shared.open(link) else {
            throw EngineError.message(L("LiveContainer isn't installed on this iPhone."))
        }
        status = L("Waiting for LiveContainer to ask for %@", name)
        let clock = ContinuousClock()
        var last = share.progress, since = clock.now
        while share.progress.times == 0 {
            try await Task.sleep(for: .milliseconds(250))
            let now = share.progress
            if now != last {
                (last, since) = (now, clock.now)
                status = L("LiveContainer is getting %@", name)
                progress = share.size > 0 ? Double(now.sent) / Double(share.size) : 0
            } else if since.duration(to: clock.now) > (now.asked > 0 ? Self.readsWithin : Self.asksWithin) {
                throw EngineError.message(now.asked > 0
                    ? L("LiveContainer stopped reading the app. Try again.")
                    : L("LiveContainer didn't ask for the app. Open it, close what runs in it, then try again."))
            }
        }
    }

    /// LiveContainer's own link that has it download and install the IPA at
    /// `ipa`. It takes the address percent-decoded, so all of it is encoded.
    nonisolated static func link(for ipa: URL) -> URL? {
        ipa.absoluteString.addingPercentEncoding(withAllowedCharacters: .alphanumerics)
            .flatMap { URL(string: "livecontainer://install?url=\($0)") }
    }

    /// `name` as a file's, for the end of the address.
    nonisolated static func fileName(_ name: String, as kind: String = "ipa") -> String {
        let plain = name.map { $0.isLetter || $0.isNumber || " .-_".contains($0) ? $0 : "_" }
        let trimmed = String(plain).trimmingCharacters(in: CharacterSet(charactersIn: ". "))
        return (trimmed.isEmpty ? "App" : String(trimmed.prefix(60))) + "." + kind
    }
}
