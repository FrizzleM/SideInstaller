import Foundation

// MARK: - Apps on an Apple TV
//
// Tools › Apple TV puts apps on an Apple TV on this iPhone's network and keeps
// them open, after BariStore's devices (MIT), by way of siboot's appletv.py.
//
// 1. Pair. On its Settings › Remotes and Devices › Remote App and Devices page an
//    Apple TV offers `_remotepairing-manual-pairing._tcp` and shows a code, which
//    is typed here (rust-core's tv.rs).
// 2. Connect. From then on it's reached at `_remotepairing._tcp`: where it was
//    last, else wherever on this network a device takes its pairing. Loopback
//    has no part in it.
// 3. Sign and install as on this iPhone, for the Apple TV's UDID and with tvOS's
//    profiles. Always with an Apple ID.
//
// A free Apple ID's App IDs are the same ten for every device, so what's put
// there is noted for the lists of App IDs (`OtherDeviceApps`).
//
// Another device on the Wi-Fi may take an address that was the Apple TV's, so it
// has to sign what it says with the key it paired with (`provesItself`), once it
// did so right after pairing, at the address where the code was right: no Apple
// TV was seen doing it yet, and one that doesn't still has to work.
//
// Never run with an Apple TV yet. BariStore's users did, with the same steps.

/// What an Apple TV says of itself as it pairs; "" where it says nothing.
struct PairedAppleTV: Decodable, Equatable {
    let name: String
    let udid: String
    let model: String
}

/// Why an Apple TV wasn't paired with, or reached.
enum AppleTVFailure: Error, Equatable {
    /// Another code than the one it shows. It shows a new one for the next try.
    case wrongCode
    /// It takes no pairing for so many seconds.
    case tryLater(Int)
    /// Nobody typed the code.
    case stopped
    /// It doesn't know SideInstaller, any more or at all.
    case notPaired
    /// It isn't the one it was paired as.
    case anotherDevice
    /// Anything else, for the log.
    case failed(String)
}

/// An Apple TV that's paired, and the apps SideInstaller put there.
struct AppleTV: Codable, Equatable, Identifiable {

    struct App: Codable, Equatable, Identifiable {
        /// As it's installed, team ID and all.
        let bundleID: String
        var name: String
        var version: String?
        let team: String
        /// When the profile it runs on runs out.
        var expires: Date?
        /// What it was signed from, and how.
        let build: InstalledBuild

        var id: String { bundleID }
    }

    let id: UUID
    let paired: Date
    var name: String
    /// What its apps are signed for.
    var udid: String
    var model: String
    /// Its tvOS; "" until it has said.
    var osVersion = ""
    /// Where it was last reached.
    var host: String
    var port: UInt16?
    var provesItself = false
    var apps: [App] = []

    /// Its apps, the ones that run out first ahead.
    var soonestFirst: [App] {
        apps.sorted {
            ($0.expires ?? .distantFuture, $0.name.lowercased()) < ($1.expires ?? .distantFuture, $1.name.lowercased())
        }
    }

    /// The app on it that one with the bundle ID `original` in its IPA, installed
    /// as `bundleID`, takes the place of: the one with its usual App ID, or where
    /// it took another app's.
    func place(of original: String, as bundleID: String, team: String) -> App? {
        let mine = apps.filter { $0.team == team }
        return mine.first { $0.bundleID == AppSigning.usualID(bundleID, team: team) } ?? mine.first { app in
            guard let signing = app.build.signing else { return false }
            return signing.original == original && signing.bundleID == bundleID && signing.isUnderAnother(app.bundleID)
        }
    }

    /// Notes that `app` is on it now.
    mutating func put(_ app: App) {
        apps.removeAll { $0.bundleID == app.bundleID }
        apps.append(app)
    }

    /// Takes over what it says of its apps: `installed` are the bundle IDs of all
    /// that are there, and `found` those with a profile. Returns the ones that
    /// are gone, which it forgets; none while it lists no app at all.
    mutating func update(from found: [SideloadedAppStatus], installed: Set<String>) -> [App] {
        guard !installed.isEmpty else { return [] }
        let gone = apps.filter { !installed.contains($0.bundleID) }
        apps.removeAll { !installed.contains($0.bundleID) }
        for index in apps.indices {
            guard let now = found.first(where: { $0.id == apps[index].bundleID }) else { continue }
            apps[index].name = now.app.name
            if let version = now.app.version { apps[index].version = version }
            if let expires = now.current?.expirationDate { apps[index].expires = expires }
        }
        return gone
    }
}

/// Where the paired Apple TVs are kept: a folder each, with what's known of it
/// and the pairing.
struct AppleTVStore {
    let folder: URL

    static let standard = AppleTVStore(folder: PrivateStore.appleTVs)

    private func folder(of id: AppleTV.ID) -> URL {
        folder.appendingPathComponent(id.uuidString, isDirectory: true)
    }

    private func file(of id: AppleTV.ID) -> URL { folder(of: id).appendingPathComponent("tv.json") }

    func pairing(of id: AppleTV.ID) -> URL { folder(of: id).appendingPathComponent("pairing.plist") }

    /// Every one that's paired, in the order they were.
    func all() -> [AppleTV] {
        ((try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? [])
            .compactMap(UUID.init(uuidString:))
            .filter { FileManager.default.fileExists(atPath: pairing(of: $0).path) }
            .compactMap { try? JSONDecoder().decode(AppleTV.self, from: Data(contentsOf: file(of: $0))) }
            .sorted { $0.paired < $1.paired }
    }

    func makeFolder(of id: AppleTV.ID) throws {
        try FileManager.default.createDirectory(at: folder(of: id), withIntermediateDirectories: true)
    }

    func save(_ tv: AppleTV) throws {
        try makeFolder(of: tv.id)
        try JSONEncoder().encode(tv).write(to: file(of: tv.id), options: .atomic)
    }

    func remove(_ id: AppleTV.ID) { try? FileManager.default.removeItem(at: folder(of: id)) }
}

// MARK: - The network

/// A device on this network that offers a service.
struct NetworkDevice: Hashable, Identifiable {
    /// As the service calls it.
    let name: String
    /// An address, not a name.
    let host: String
    let port: UInt16

    var id: String { "\(host) \(port)" }

    /// The address to reach a device by: IPv4 where it has one. A link-local
    /// IPv6 address says nothing without the name of its link.
    static func address(among addresses: [String]) -> String? {
        addresses.first { !$0.contains(":") } ?? addresses.first { !$0.lowercased().hasPrefix("fe80") }
    }
}

/// Looks for the devices on this network that offer a Bonjour service. Used on
/// the main thread, whose run loop calls it back.
private final class ServiceSearch: NSObject, NetServiceBrowserDelegate, NetServiceDelegate {
    private let browser = NetServiceBrowser()
    /// Held while they resolve, or they'd go away.
    private var services: [NetService] = []
    private var found: [NetworkDevice] = []
    private var refusal: Int?

    /// The devices that answered within `seconds`, and why the search was
    /// refused, if it was: without the Local Network permission, say.
    @MainActor
    static func devices(offering type: String, for seconds: Double) async -> (found: [NetworkDevice], refusal: Int?) {
        let search = ServiceSearch()
        search.browser.delegate = search
        // Common modes, so a scroll doesn't hold the callbacks back.
        search.browser.remove(from: .main, forMode: .default)
        search.browser.schedule(in: .main, forMode: .common)
        search.browser.searchForServices(ofType: type, inDomain: "local.")
        try? await Task.sleep(for: .seconds(seconds))
        search.stop()
        return (search.found, search.refusal)
    }

    /// Their delegates are unretained, so they're cleared before this goes.
    private func stop() {
        browser.delegate = nil
        browser.stop()
        for service in services {
            service.delegate = nil
            service.stop()
        }
        services.removeAll()
    }

    func netServiceBrowser(_ browser: NetServiceBrowser, didFind service: NetService, moreComing: Bool) {
        services.append(service)
        service.delegate = self
        service.remove(from: .main, forMode: .default)
        service.schedule(in: .main, forMode: .common)
        service.resolve(withTimeout: 3)
    }

    func netServiceBrowser(_ browser: NetServiceBrowser, didNotSearch errorDict: [String: NSNumber]) {
        refusal = errorDict[NetService.errorCode]?.intValue ?? 0
    }

    func netServiceDidResolveAddress(_ sender: NetService) {
        let addresses = (sender.addresses ?? []).compactMap { data in
            data.withUnsafeBytes { raw -> String? in
                guard let base = raw.baseAddress, raw.count >= MemoryLayout<sockaddr>.size else { return nil }
                return NetworkStatus.numericHost(base.assumingMemoryBound(to: sockaddr.self), length: socklen_t(raw.count))
            }
        }
        // Called again for each address that turns up later.
        guard let port = UInt16(exactly: sender.port), port > 0,
              let host = NetworkDevice.address(among: addresses) else { return }
        let device = NetworkDevice(name: sender.name, host: host, port: port)
        found.removeAll { $0.name == device.name || $0.id == device.id }
        found.append(device)
    }
}

/// A question asked from the thread that waits for the answer, and answered on
/// the main thread, once.
final class TypedAnswer: @unchecked Sendable {
    private let lock = NSLock()
    private let given = DispatchSemaphore(value: 0)
    private var isGiven = false
    private var text: String?

    func wait() -> String? {
        given.wait()
        return lock.withLock { text }
    }

    func give(_ answer: String?) {
        lock.lock()
        defer { lock.unlock() }
        guard !isGiven else { return }
        (isGiven, text) = (true, answer)
        given.signal()
    }
}

// MARK: - Manager

/// Drives Tools › Apple TV: pairs with Apple TVs, and installs, refreshes and
/// deletes apps there, one thing at a time. One for the app, so My apps and the
/// Shortcuts action see the same Apple TVs as the page.
@MainActor
final class AppleTVManager: ObservableObject {

    static let shared = AppleTVManager()

    enum Job: Equatable {
        case pairing, refreshing
        case installing(AppleTV.ID)
        case deleting
    }

    /// The code an Apple TV shows, waited for.
    struct CodePrompt: Equatable {
        /// What the Apple TV calls itself.
        let name: String
        /// The one before it was wrong.
        let isAnother: Bool
    }

    /// The IPA that Install puts on an Apple TV: the one picked last.
    struct Pick: Equatable {
        let url: URL
        let name: String
        let version: String?
        /// Customize changes it, or what it's signed as.
        let isCustomized: Bool
    }

    @Published private(set) var tvs: [AppleTV]
    /// What it's doing.
    @Published private(set) var job: Job? {
        didSet { engine.appleTVIsWorking = job != nil }
    }
    /// What that is at, as the page says.
    @Published private(set) var status: String?
    @Published private(set) var isStopping = false
    /// The Apple TVs that are ready to pair, while one is to be picked.
    @Published private(set) var choice: [NetworkDevice] = []
    @Published private(set) var codePrompt: CodePrompt?
    /// The refresh in progress, or the last one, of each Apple TV's apps.
    @Published private(set) var refreshes: [AppleTV.ID: [RefreshJob]] = [:]
    @Published private(set) var refreshSummary: String?
    @Published private(set) var pick: Pick?
    @Published private(set) var isImporting = false
    @Published private(set) var lastError: String?
    @Published private(set) var lastSuccess: String?

    private let store: AppleTVStore
    private var engine: Engine { Engine.shared }
    /// The link to the Apple TV in hand, used only on `queue`.
    nonisolated(unsafe) private let link = DeviceConnection()
    private let queue = DispatchQueue(label: "sideinstaller.appletv")
    private var task: Task<Void, Never>?
    private var chosen: CheckedContinuation<NetworkDevice?, Never>?
    private var typed: TypedAnswer?
    private var askedLocalNetwork = false
    private let keepAlive = KeepAlive()

    private static let pairingService = "_remotepairing-manual-pairing._tcp."
    private static let service = "_remotepairing._tcp."
    /// Seconds the devices around have to answer.
    private static let searchTime = 4.0
    /// Codes that may be typed wrong before it's over.
    private static let codes = 3
    /// An Apple TV may not take a pairing it has just made at once: tried again
    /// after so many seconds.
    private static let settles = [2.0, 4.0]

    init(store: AppleTVStore = .standard) {
        self.store = store
        tvs = store.all()
    }

    var isWorking: Bool { job != nil }

    /// How the last thing it did went, as a popup `RootView` stacks over the app.
    var popups: [ToolPopup] {
        if let lastError { return [.error(lastError)] }
        return lastSuccess.map { [.success($0)] } ?? []
    }

    func closePopup(_ popup: ToolPopup) { (lastError, lastSuccess) = (nil, nil) }

    /// The apps there that run out within a day, or have.
    var expiringSoon: Int {
        tvs.flatMap(\.apps).filter { [.expired, .critical].contains(ExpiryUrgency.of(until: $0.expires)) }.count
    }

    // MARK: One thing at a time

    /// Runs `work`, unless something else goes on that signs too. What it
    /// returns is told in a popup, as is what it throws when `showsFailure`.
    @discardableResult
    private func start(_ job: Job, showsFailure: Bool = true,
                       _ work: @escaping @MainActor () async throws -> String?) -> Bool {
        guard !isWorking else { return false }
        (lastError, lastSuccess) = (nil, nil)
        if let busy = engine.signingIsBusy {
            if showsFailure { lastError = ErrorHelp.explained(busy) }
            return false
        }
        self.job = job
        isStopping = false
        task = Task {
            do {
                if let said = try await work() { lastSuccess = said }
            } catch is CancellationError {
                engine.log("Apple TV: stopped.")
            } catch {
                let message = Self.text(for: error)
                if showsFailure { lastError = message }
                engine.log("⛔️ Apple TV: \(message)")
            }
            queue.async { self.link.disconnect() }
            (choice, codePrompt, status, task) = ([], nil, nil, nil)
            engine.installProgress = 0
            isStopping = false
            self.job = nil
        }
        return true
    }

    /// Stops what it's doing as soon as that can be left.
    func cancel() {
        guard isWorking, !isStopping else { return }
        isStopping = true
        task?.cancel()
        choose(nil)
        enter(nil)
    }

    private static func text(for error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    /// An error that says what to do about it.
    private static func explained(_ message: String) -> EngineError { .message(ErrorHelp.explained(message)) }

    /// Runs a blocking call on the link's queue.
    private func onLink<T>(_ work: @escaping (DeviceConnection) throws -> T) async throws -> T {
        try await withCheckedThrowingContinuation { cont in
            queue.async { cont.resume(with: Result { try work(self.link) }) }
        }
    }

    private func tv(_ id: AppleTV.ID) throws -> AppleTV {
        guard let tv = tvs.first(where: { $0.id == id }) else {
            throw EngineError.message(L("That Apple TV isn't paired any more."))
        }
        return tv
    }

    /// Changes what's known of an Apple TV, and keeps it.
    private func update(_ id: AppleTV.ID, _ change: (inout AppleTV) -> Void) {
        guard let index = tvs.firstIndex(where: { $0.id == id }) else { return }
        change(&tvs[index])
        do { try store.save(tvs[index]) } catch { engine.log("⚠️ Apple TV: couldn't keep what changed (\(error)).") }
    }

    // MARK: Finding it

    /// Has iOS ask for the Local Network permission before anything needs it:
    /// without it, devices around don't answer, and nothing says why.
    private func askForLocalNetwork() async {
        guard !askedLocalNetwork else { return }
        askedLocalNetwork = true
        if await !LocalNetworkAuthorization().request(timeout: 8) {
            engine.log("⚠️ Local Network didn't confirm. If no Apple TV answers, turn it on in Settings › SideInstaller › Local Network.")
        }
    }

    private func search(for type: String) async -> [NetworkDevice] {
        let (found, refusal) = await ServiceSearch.devices(offering: type, for: Self.searchTime)
        if let refusal { engine.log("⚠️ Apple TV: iOS refused the search for \(type) (error \(refusal)).") }
        return found
    }

    /// `message`, or that there's no Wi-Fi to find it on.
    private func unlessOffline(_ message: String) -> EngineError {
        engine.refreshNetworkStatus()
        return Self.explained(engine.wifiConnected ? message
            : L("Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone."))
    }

    /// Opens the link to an Apple TV: where it was last, else wherever on this
    /// network a device takes its pairing. Returns whether it proved itself.
    @discardableResult
    private func connect(to id: AppleTV.ID) async throws -> Bool {
        let tv = try tv(id), pairing = store.pairing(of: id)
        await askForLocalNetwork()
        status = L("Connecting to %@", tv.name)
        var tried = Set<String>(), isRefused = false
        func reach(_ host: String, _ port: UInt16) async throws -> Bool? {
            try Task.checkCancellation()
            guard tried.insert("\(host) \(port)").inserted else { return nil }
            do {
                let proven = try await onLink {
                    try $0.connectToAppleTV(host: host, port: port, pairing: pairing, mustProve: tv.provesItself)
                }
                update(id) { ($0.host, $0.port) = (host, port) }
                return proven
            } catch AppleTVFailure.notPaired {
                // The other devices around never knew SideInstaller.
                if host == tv.host { isRefused = true }
            } catch AppleTVFailure.anotherDevice {
                engine.log("Apple TV: another device answers on port \(port).")
            } catch AppleTVFailure.failed(let why) {
                engine.log("Apple TV: not on port \(port): \(why)")
            }
            return nil
        }
        if let port = tv.port, let proven = try await reach(tv.host, port) { return proven }
        for device in await search(for: Self.service) {
            if let proven = try await reach(device.host, device.port) { return proven }
        }
        if let proven = try await reach(tv.host, DeviceConnection.rsdPort) { return proven }
        guard !isRefused else { throw Self.explained(L("%@ no longer accepts SideInstaller's pairing. Pair it again.", tv.name)) }
        throw unlessOffline(L("%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.", tv.name))
    }

    /// Reads its name, tvOS and UDID as they are now.
    private func look(at id: AppleTV.ID) async {
        guard let values = try? await onLink({ try $0.deviceInfo() }) else {
            engine.log("⚠️ Apple TV: it doesn't say what it is.")
            return
        }
        let said = Dictionary(values, uniquingKeysWith: { a, _ in a }).filter { !$0.value.isEmpty }
        update(id) { tv in
            tv.name = said["DeviceName"].map(Self.tidy) ?? tv.name
            tv.model = said["ProductType"] ?? tv.model
            tv.osVersion = said["ProductVersion"] ?? tv.osVersion
            tv.udid = said["UniqueDeviceID"] ?? tv.udid
        }
    }

    /// A device's name on one line, however long it made it.
    private static func tidy(_ name: String) -> String {
        String(name.split(whereSeparator: \.isWhitespace).joined(separator: " ").prefix(60))
    }

    // MARK: Pairing

    /// Pairs with an Apple TV on its Remote App and Devices page, whose code is
    /// typed here.
    func pair() {
        start(.pairing) { [self] in
            await askForLocalNetwork()
            status = L("Looking for an Apple TV")
            let found = await search(for: Self.pairingService)
            try Task.checkCancellation()
            engine.log("Apple TV: \(found.count) ready to pair.")
            guard let first = found.first else {
                throw unlessOffline(L("SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings."))
            }
            return try await pair(with: found.count == 1 ? first : pickOne(of: found))
        }
    }

    /// Waits until one of `found` is picked (`choose`).
    private func pickOne(of found: [NetworkDevice]) async throws -> NetworkDevice {
        choice = found.sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
        status = nil
        let device = await withCheckedContinuation { chosen = $0 }
        choice = []
        guard let device else { throw CancellationError() }
        return device
    }

    /// Answers which Apple TV to pair with; nil stops.
    func choose(_ device: NetworkDevice?) {
        guard let waiting = chosen else { return }
        chosen = nil
        waiting.resume(returning: device)
    }

    private func pair(with device: NetworkDevice) async throws -> String {
        let new = UUID()
        var isKept = false
        defer { if !isKept { store.remove(new) } }
        try store.makeFolder(of: new)
        let said = try await typeCode(of: device, pairing: store.pairing(of: new))
        let name = Self.tidy(said.name.isEmpty ? device.name : said.name)
        var id = new
        if let known = tvs.first(where: { !said.udid.isEmpty && $0.udid == said.udid }) {
            // The same one again keeps its apps.
            id = known.id
            _ = try FileManager.default.replaceItemAt(store.pairing(of: id), withItemAt: store.pairing(of: new))
            update(id) { ($0.name, $0.host, $0.port, $0.provesItself) = (name, device.host, nil, false) }
        } else {
            let tv = AppleTV(id: new, paired: Date(), name: name, udid: said.udid, model: said.model, host: device.host)
            try store.save(tv)
            isKept = true
            tvs.append(tv)
        }
        engine.log("Apple TV: paired.")
        let waits: [Double?] = Self.settles + [nil]
        for wait in waits {
            do {
                return try await meet(id, provesItself: connect(to: id), pairedAt: device.host)
            } catch is CancellationError {
                throw CancellationError()
            } catch {
                engine.log("Apple TV: paired, but not connected yet: \(Self.text(for: error))")
                guard let wait else { break }
                try await Task.sleep(for: .seconds(wait))
            }
        }
        return L("Paired with %@, but it doesn't answer yet. Try to install an app in a moment.", name)
    }

    /// Pairs with `device`, asking for the code it shows as long as it's wrong.
    private func typeCode(of device: NetworkDevice, pairing: URL) async throws -> PairedAppleTV {
        for attempt in 0..<Self.codes {
            try Task.checkCancellation()
            status = L("Pairing")
            do {
                return try await onLink { _ in
                    try DeviceConnection.pairWithAppleTV(host: device.host, port: device.port, pairing: pairing) { name in
                        let answer = TypedAnswer()
                        DispatchQueue.main.async {
                            self.ask(answer, name: name.isEmpty ? device.name : name, isAnother: attempt > 0)
                        }
                        return answer.wait()
                    }
                }
            } catch AppleTVFailure.wrongCode {
                engine.log("Apple TV: that wasn't the code (\(attempt + 1) of \(Self.codes)).")
            } catch AppleTVFailure.stopped {
                throw CancellationError()
            } catch AppleTVFailure.tryLater(let seconds) {
                throw Self.explained(L("The Apple TV wants a pause after so many tries. Pair again in %d seconds.", seconds))
            } catch AppleTVFailure.failed(let why) {
                engine.log("Apple TV: pairing: \(why)")
                try Task.checkCancellation()
                throw Self.explained(L("The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again."))
            }
        }
        throw Self.explained(L("That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again."))
    }

    private func ask(_ answer: TypedAnswer, name: String, isAnother: Bool) {
        guard isWorking, !isStopping else { return answer.give(nil) }
        typed = answer
        codePrompt = CodePrompt(name: Self.tidy(name), isAnother: isAnother)
        status = nil
        SoundEffects.play(.attention)
    }

    /// Hands over the code that was typed; nil stops the pairing.
    func enter(_ code: String?) {
        guard let waiting = typed else { return }
        typed = nil
        codePrompt = nil
        status = L("Pairing")
        waiting.give(code)
    }

    /// The first link to one that has just paired at `host`: what it is, and
    /// whether it has to prove itself from now on.
    private func meet(_ id: AppleTV.ID, provesItself: Bool, pairedAt host: String) async throws -> String {
        await look(at: id)
        engine.log("Apple TV: its identity is \(provesItself ? "proven" : "not proven").")
        if try tv(id).host == host { update(id) { $0.provesItself = provesItself } }
        // Paired before while it didn't say its UDID: its apps are this one's.
        let udid = try tv(id).udid
        for twin in tvs where twin.id != id && !udid.isEmpty && twin.udid == udid {
            update(id) { tv in twin.apps.forEach { tv.put($0) } }
            tvs.removeAll { $0.id == twin.id }
            store.remove(twin.id)
        }
        let developerMode = try? await onLink { try $0.developerModeEnabled() }
        if developerMode == .some(false) {
            // Its Settings list it only once something has asked for it.
            _ = try? await onLink { try $0.requestDeveloperMode(.reveal) }
        }
        let tv = try tv(id)
        engine.log("Apple TV: tvOS \(tv.osVersion.isEmpty ? "?" : tv.osVersion), Developer Mode \(developerMode.flatMap { $0 }.map { $0 ? "on" : "off" } ?? "unknown").")
        guard developerMode == .some(false) else { return L("Paired with %@.", tv.name) }
        return L("Paired with %@.", tv.name) + " "
            + L("Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.")
    }

    /// Forgets an Apple TV and its apps, which stay on it.
    func forget(_ id: AppleTV.ID) {
        guard !isWorking, let tv = tvs.first(where: { $0.id == id }) else { return }
        store.remove(id)
        tvs.removeAll { $0.id == id }
        refreshes[id] = nil
        // They can't be refreshed any more, so their App IDs are free.
        OtherDeviceApps.forget(on: tv.udid)
        engine.log("Apple TV: forgotten.")
    }

    // MARK: Its apps

    /// What's on the Apple TV the link is open to: the apps with a profile, and
    /// all of them, nil when it doesn't say. What's known of its apps is put
    /// right by it.
    private func readApps(on id: AppleTV.ID) async -> (sideloaded: [SideloadedAppStatus], all: [DeviceApp])? {
        do {
            let plists = try await onLink { try $0.installedAppPlists() }
            let profiles = (try? await onLink { try $0.provisioningProfiles() }) ?? []
            let sideloaded = ProfileMatcher.match(apps: plists.compactMap(SideloadedApp.init(plist:)),
                                                  profiles: profiles.compactMap(ProvisioningProfile.init(data:))).entries
            let all = plists.compactMap(DeviceApp.init(plist:))
            var gone: [AppleTV.App] = []
            update(id) { gone = $0.update(from: sideloaded, installed: Set(all.map(\.bundleID))) }
            if let tv = try? tv(id) {
                for app in gone { OtherDeviceApps.forget(app.bundleID, on: tv.udid) }
                tv.apps.forEach { note($0, on: tv) }
            }
            if !gone.isEmpty { engine.log("Apple TV: \(gone.count) app(s) are gone from it, so forgotten.") }
            return (sideloaded, all)
        } catch {
            engine.log("⚠️ Apple TV: couldn't read its apps (\(Self.text(for: error))).")
            return nil
        }
    }

    /// Notes that `app` uses App IDs, for the lists of them.
    private func note(_ app: AppleTV.App, on tv: AppleTV) {
        OtherDeviceApps.record(.init(bundleID: app.bundleID, name: "\(app.name) (\(tv.name))", team: app.team,
                                     device: tv.udid, until: app.expires ?? Date().addingTimeInterval(7 * 86_400)))
    }

    /// The apps that use App IDs: those on this Apple TV, this iPhone's, and the
    /// ones on other devices. Nil when they aren't all known.
    private func appsWithAppIDs(on there: [DeviceApp]?) async -> [DeviceApp]? {
        guard let there, let here = await SideloadedAppsManager.shared.deviceApps() else { return nil }
        return there + here + OtherDeviceApps.deviceApps()
    }

    /// Signs the IPA at `ipa`, whose app is installed as `app` says, and puts it
    /// on the Apple TV the link is open to. When its extensions are refused, they
    /// get an App ID each if the user wants that. `apps` are `appsWithAppIDs`.
    private func put(_ ipa: URL, _ app: IPALibrary.AppInfo, as signAs: SignAs, on id: AppleTV.ID, team: String,
                     apps: [DeviceApp]?) async throws {
        var signAs = signAs
        while true {
            try Task.checkCancellation()
            let tv = try tv(id)
            status = L("Signing %@", app.name)
            let signed = try await engine.signForAppleTV(ipa, udid: tv.udid, device: tv.name, as: signAs)
            defer { Engine.discardUnpackedApp(at: signed.path) }
            // It may have dropped while signing.
            try await connect(to: id)
            status = L("Installing %@", app.name)
            engine.installProgress = 0
            do {
                try await onLink { try $0.installSignedApp(bundlePath: signed.path) }
            } catch where Engine.isAppLimitError(String(describing: error)) {
                engine.log("The Apple TV refused the app: \(error)")
                throw Self.explained(L("This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again."))
            } catch where Engine.isRefusedCertificate(String(describing: error)) {
                engine.log("The Apple TV refused the certificate: \(error)")
                throw EngineError.certRefused
            } catch where Engine.isBannedProfile(String(describing: error)) {
                engine.log("The Apple TV refused the provisioning profile: \(error)")
                throw Engine.bannedProfile()
            } catch where signed.sharing > 0 && Engine.mayBeSharedProfiles(String(describing: error)) {
                engine.installProgress = 0
                try await engine.askForExtensionIDs(of: app, sharing: signed.sharing, after: Self.text(for: error))
                signAs.extensionIDs = true
                signAs = try await engine.confirmAppIDCost(of: app, from: ipa, as: signAs, apps: apps, onlyIfShort: true)
                continue
            }
            engine.installProgress = 1
            let build = await Engine.installedBuild(signedAt: signed.path, from: ipa, signing: AppSigning(
                original: app.original, bundleID: app.bundleID, ownIDs: signed.ownIDs, appGroups: signed.appGroups))
            let there = AppleTV.App(bundleID: signed.bundleID, name: app.name, version: app.version, team: team,
                                    expires: signed.expires, build: build)
            update(id) { $0.put(there) }
            note(there, on: tv)
            await removeOldProfiles(of: team)
            engine.log("Apple TV: \(app.name) is installed as \(signed.bundleID).")
            return
        }
    }

    private func removeOldProfiles(of team: String) async {
        do {
            try await onLink { [engine] in try engine.removeSupersededProfiles(teamID: team, on: $0) }
        } catch {
            engine.log("⚠️ Apple TV: couldn't remove old provisioning profiles: \(Self.text(for: error))")
        }
    }

    // MARK: Installing

    /// Reads again which IPA was picked last, and whether Customize changes it.
    func readPick() {
        Task {
            pick = await Task.detached(priority: .userInitiated) { () -> Pick? in
                guard let ipa = IPALibrary.customImports(in: IPALibrary.appleTVDir).first?.url,
                      let info = IPALibrary.appInfo(at: ipa), info.isForAppleTV else { return nil }
                let choices = IPACustomizationStore.appleTV
                return Pick(url: ipa, name: choices.effectiveInfo(of: info, ipa: ipa).name, version: info.version,
                            isCustomized: choices.choices(for: info, ipa: ipa) != nil)
            }.value
        }
    }

    /// Takes in the IPA picked in Files, in place of an earlier one of that app.
    func importIPA(from url: URL) {
        guard !isImporting, !isWorking else { return }
        isImporting = true
        (lastError, lastSuccess) = (nil, nil)
        Task {
            defer {
                isImporting = false
                Engine.discardInboxCopy(url)
            }
            do {
                try await Task.detached(priority: .userInitiated) {
                    let scoped = url.startAccessingSecurityScopedResource()
                    defer { if scoped { url.stopAccessingSecurityScopedResource() } }
                    _ = try IPALibrary.replaceAppleTVImport(with: url)
                }.value
                engine.log("Apple TV: imported \(url.lastPathComponent).")
                readPick()
            } catch IPALibrary.ImportError.notForAppleTV(let name) {
                lastError = ErrorHelp.explained(L("%@ isn't an Apple TV app.", name))
            } catch IPALibrary.ImportError.notAnIPA {
                lastError = ErrorHelp.explained(L("%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.",
                                                  url.lastPathComponent))
            } catch {
                lastError = L("Couldn't import %@: %@", url.lastPathComponent, error.localizedDescription)
            }
            if let lastError { engine.log("⛔️ Apple TV import: \(lastError)") }
        }
    }

    /// Signs the IPA that was picked and installs it on an Apple TV, in the place
    /// of the one SideInstaller put there before.
    func install(on id: AppleTV.ID) {
        guard let ipa = pick?.url else { return }
        start(.installing(id)) { [self] in
            let choices = IPACustomizationStore.appleTV
            let read = await Task.detached(priority: .userInitiated) { () -> (IPALibrary.AppInfo, Bool)? in
                IPALibrary.appInfo(at: ipa).map {
                    (choices.effectiveInfo(of: $0, ipa: ipa), choices.choices(for: $0, ipa: ipa)?.extensionIDs == true)
                }
            }.value
            guard let (app, extensionIDs) = read else {
                readPick()
                throw EngineError.message(L("SideInstaller can't read that IPA any more. Import it again."))
            }
            engine.log("=== Apple TV: installing \(app.name) ===")
            try await connect(to: id)
            await look(at: id)
            let tv = try tv(id)
            if let needed = app.minimumOS, let runs = SideStoreDownloader.osVersion(tv.osVersion),
               !SideStoreDownloader.runs(on: runs, from: needed, to: nil) {
                throw Self.explained(L("%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.",
                                       app.name, needed, tv.osVersion))
            }
            let there = await readApps(on: id)?.all
            status = L("Signing in to Apple")
            let team = try await engine.signInForAppleTV()
            var signAs = SignAs()
            if let old = try self.tv(id).place(of: app.original, as: app.bundleID, team: team),
               let signing = old.build.signing, signing.isUnderAnother(old.bundleID) {
                signAs = signing.again(old.bundleID)
            }
            signAs.tv = true
            if extensionIDs { signAs.extensionIDs = true }
            let apps = await appsWithAppIDs(on: there)
            signAs = try await engine.confirmAppIDCost(of: app, from: ipa, as: signAs, apps: apps)
            try await put(ipa, app, as: signAs, on: id, team: team, apps: apps)
            refreshes[id] = nil
            return L("%@ is on %@.", app.name, tv.name)
        }
    }

    // MARK: Refreshing

    /// Refreshes the apps on every Apple TV, or on `id`, or its app `bundleID`:
    /// with a new profile alone where that will do. `again` signs and installs
    /// them again whatever a profile would do.
    func refresh(_ id: AppleTV.ID? = nil, only bundleID: String? = nil, again: Bool = false) {
        run(refreshing: id.map { [$0] } ?? tvs.map(\.id), only: bundleID, again: again, showsFailure: true)
    }

    @discardableResult
    private func run(refreshing ids: [AppleTV.ID], only bundleID: String?, again: Bool, showsFailure: Bool) -> Bool {
        let wanted = tvs.filter { ids.contains($0.id) }.map { tv in
            (id: tv.id, apps: tv.soonestFirst.filter { bundleID == nil || $0.bundleID == bundleID })
        }.filter { !$0.apps.isEmpty }
        guard !wanted.isEmpty else { return false }
        return start(.refreshing, showsFailure: showsFailure) { [self] in
            refreshSummary = nil
            refreshes = Dictionary(uniqueKeysWithValues: wanted.map { tv in
                (tv.id, tv.apps.map { RefreshJob(bundleID: $0.bundleID, name: $0.name, ipa: nil, teamID: $0.team) })
            })
            engine.log("=== Apple TV: refreshing \(wanted.reduce(0) { $0 + $1.apps.count }) app(s) ===")
            for (id, _) in wanted {
                do {
                    try await refresh(on: id, again: again)
                } catch is CancellationError {
                    break
                } catch {
                    // The next Apple TV may answer.
                    let message = Self.text(for: error)
                    engine.log("⛔️ Apple TV: \(message)")
                    closeJobs(of: id, as: .failed(message))
                    if wanted.count == 1, showsFailure, refreshed(on: id) == 0 { lastError = message }
                }
            }
            let jobs = refreshes.values.flatMap { $0 }, done = jobs.filter { $0.state == .done }.count
            for (id, _) in wanted { closeJobs(of: id, as: nil) }
            refreshSummary = jobs.count > 1 ? L("Refreshed %d of %d apps.", done, jobs.count)
                : done == 0 ? L("Nothing was refreshed.") : SideloadedAppsManager.refreshedNotice(withCertificate: false)
            engine.log("Apple TV: \(done)/\(jobs.count) refreshed.")
            return nil
        }
    }

    private func refreshed(on id: AppleTV.ID) -> Int { (refreshes[id] ?? []).filter { $0.state == .done }.count }

    /// What becomes of the apps a refresh didn't get to; nil takes them off the
    /// list, as when it was stopped.
    private func closeJobs(of id: AppleTV.ID, as state: RefreshJob.State?) {
        guard let jobs = refreshes[id] else { return }
        refreshes[id] = jobs.compactMap { job in
            guard job.state == .pending || job.state == .working else { return job }
            guard let state else { return nil }
            var job = job
            job.state = state
            return job
        }
    }

    private func set(_ index: Int, of id: AppleTV.ID, to state: RefreshJob.State) {
        refreshes[id]?[index].state = state
    }

    /// Refreshes one Apple TV's `refreshes`.
    private func refresh(on id: AppleTV.ID, again: Bool) async throws {
        try await connect(to: id)
        await look(at: id)
        let there = await readApps(on: id)
        let udid = try tv(id).udid
        let apps = Dictionary(try tv(id).apps.map { ($0.bundleID, $0) }, uniquingKeysWith: { a, _ in a })
        // An app that's gone from it needs no refresh.
        refreshes[id]?.removeAll { apps[$0.bundleID] == nil }
        let jobs = refreshes[id] ?? []
        guard !jobs.isEmpty else { return }
        let device = Engine.ProfileTarget(udid: udid, isAppleTV: true, store: { _ in .appleTV }) { [self] work in
            try await connect(to: id)
            return try await onLink(work)
        }
        // Each saved Apple ID refreshes the apps its team signed.
        for (account, indices) in SideloadedAppsManager.signers(of: jobs, active: AccountStore.shared.active,
                                                                account: AccountStore.shared.account(forTeam:)) {
            try Task.checkCancellation()
            status = L("Signing in to Apple")
            let team: String
            do {
                team = try await engine.signInForAppleTV(account: account)
            } catch let error where !(error is CancellationError) {
                for index in indices { set(index, of: id, to: .failed(Self.text(for: error))) }
                engine.log("⛔️ Apple TV: \(Self.text(for: error))")
                continue
            }
            for index in indices {
                try Task.checkCancellation()
                guard let app = apps[jobs[index].bundleID] else { continue }
                guard app.team == team else {
                    set(index, of: id, to: .failed(L("Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.", app.team)))
                    continue
                }
                set(index, of: id, to: .working)
                status = L("Refreshing %@", app.name)
                do {
                    try await renew(app, now: there?.sideloaded.first { $0.id == app.bundleID }, on: id, device: device,
                                    apps: there?.all, again: again)
                    set(index, of: id, to: .done)
                } catch is CancellationError {
                    throw CancellationError()
                } catch {
                    set(index, of: id, to: .failed(Self.text(for: error)))
                    engine.log("⛔️ Refresh \(app.name) on the Apple TV: \(Self.text(for: error))")
                }
            }
            await removeOldProfiles(of: team)
        }
    }

    /// Refreshes `app`: with a new profile, or signed again from its IPA. `now` is
    /// what the Apple TV says of it, and `apps` all it has.
    private func renew(_ app: AppleTV.App, now: SideloadedAppStatus?, on id: AppleTV.ID, device: Engine.ProfileTarget,
                       apps: [DeviceApp]?, again: Bool) async throws {
        let facts = now?.app.facts ?? app.build.facts
        let own = await Task.detached(priority: .userInitiated) { () -> (URL, IPALibrary.AppInfo)? in
            let library = IPALibrary.installableOnAppleTV()
            let mine = OwnIPA.candidates(for: app.bundleID, teamID: app.team, signing: app.build.signing, in: library)
            guard let ipa = OwnIPA.pick(for: facts, installedAs: app.build, from: mine)?.url else { return nil }
            return library.first { $0.entry.url == ipa }.map { (ipa, $0.info) }
        }.value
        if !again, let now, engine.profileOnlyRefresh || own == nil {
            // With no IPA named, only what a profile can't do counts: what
            // Customize has changed since goes on with Sign again.
            switch try await engine.refreshProfileOnly(now, signing: app.build.signing, named: app.name, ipaPath: nil,
                                                       on: device) {
            case .refreshed(let until):
                var app = app
                app.expires = until ?? app.expires
                update(id) { $0.put(app) }
                note(app, on: try tv(id))
                return
            case .fullRefresh(let reason, _, let error):
                engine.log("\(app.name) can't be refreshed with a profile only (\(reason)).")
                // What failed may work the next time.
                if own == nil, let error { throw error }
            }
        }
        guard let (ipa, info) = own else {
            throw Self.explained(L("%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.", app.name))
        }
        var signAs = app.build.signing?.again(app.bundleID) ?? SignAs()
        signAs.tv = true
        try await put(ipa, info, as: signAs, on: id, team: app.team, apps: await appsWithAppIDs(on: apps))
    }

    /// Refreshes the apps on every Apple TV for the Shortcuts action, and returns
    /// once that's done.
    func refreshForShortcut() async throws -> SideloadedAppsManager.RefreshOutcome {
        while isWorking { try await Task.sleep(for: .milliseconds(250)) }
        guard tvs.contains(where: { !$0.apps.isEmpty }) else {
            throw EngineError.message(L("SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh."))
        }
        if let busy = engine.signingIsBusy { throw EngineError.message(busy) }
        // Signing and installing outlast the time iOS gives an action in the
        // background.
        keepAlive.startAudio()
        defer { keepAlive.stopAudio() }
        run(refreshing: tvs.map(\.id), only: nil, again: false, showsFailure: false)
        await withTaskCancellationHandler {
            await task?.value
        } onCancel: {
            Task { @MainActor in self.cancel() }
        }
        return SideloadedAppsManager.RefreshOutcome(jobs: refreshes.values.flatMap { $0 })
    }

    // MARK: Deleting

    /// Deletes an app from an Apple TV, its data with it.
    func delete(_ app: AppleTV.App, on id: AppleTV.ID) {
        start(.deleting) { [self] in
            try await connect(to: id)
            status = L("Deleting %@", app.name)
            try await onLink { try $0.uninstallApp(bundleID: app.bundleID) }
            let udid = try tv(id).udid
            update(id) { $0.apps.removeAll { $0.bundleID == app.bundleID } }
            refreshes[id]?.removeAll { $0.bundleID == app.bundleID }
            OtherDeviceApps.forget(app.bundleID, on: udid)
            engine.log("Apple TV: deleted \(app.name).")
            return nil
        }
    }
}
