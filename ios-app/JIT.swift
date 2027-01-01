import Foundation
import SwiftUI
import UIKit
import Darwin

// MARK: - How JIT stays on

/// How SideInstaller keeps JIT on for an app it opened under the debugger.
///
/// Being debugged marks a process, and up to iOS 18 that's all JIT needs: iOS
/// then lets it map memory that's writable and executable until it quits. From
/// iOS 26 the chips whose Trusted Execution Monitor guards code pages
/// (`JITDevice`) still refuse such memory, so an app asks the debugger to
/// prepare each region it wants to write code to, with a breakpoint, and the
/// debugger has to stay attached to answer. Apps ask in one of the ways
/// StikDebug's scripts answer, so the same ways are answered here, in Swift.
enum JITProtocol: Hashable {
    /// Attach, then let go at once.
    case detach
    /// Stay attached and answer the app's `brk #0xf00d` calls, `x16` saying
    /// which: 0 lets go of the app, 1 prepares a region (`x0` its address, or
    /// 0 to have one allocated, `x1` its size) and returns its address in
    /// `x0`. The calls StikDebug's universal script answers.
    case universal
    /// Stay attached until the app has had `regions` regions prepared with
    /// `brk #0x69` (`x0` the address, `x1` the size), then let go. The calls
    /// StikDebug's legacy script answers: UTM, DolphiniOS, Flycast and ARMSX2
    /// make one, maciOS three.
    case legacy(regions: Int)
    /// Geode's calls: `brk #0x69` prepares a region (64 KB when `x1` is 0),
    /// `#0x70` copies `x2` bytes of code from `x1` to `x0`, `#0x71` lets go.
    case geode
    /// Whatever a script answers with (`JITScriptRun`).
    case script(JITScript)

    /// True when the debugger stays attached while the app runs.
    var staysAttached: Bool { self != .detach }

    /// What the JIT page calls it.
    var title: String {
        switch self {
        case .detach: L("Attach and detach")
        case .universal: L("Universal")
        case .legacy: L("Legacy")
        case .geode: "Geode"
        case .script(let script): script.title
        }
    }

    /// What the log calls it.
    var logName: String {
        switch self {
        case .detach: "attach and detach"
        case .universal: "universal calls"
        case .legacy(let regions): "legacy calls, \(regions) region\(regions == 1 ? "" : "s")"
        case .geode: "Geode's calls"
        case .script(let script): "the script \(script.name)"
        }
    }
}

/// What the JIT page offers for an app, kept per bundle ID.
enum JITMode: Hashable, Identifiable, RawRepresentable {
    /// The app's own way when it's a known app, on an iPhone that needs one.
    case automatic
    case detach
    case universal
    case legacy
    case geode
    /// One of the user's own scripts, by its name.
    case script(String)

    /// The ones that are always there.
    static let builtIn: [JITMode] = [.automatic, .detach, .universal, .legacy, .geode]
    private static let scriptPrefix = "js:"

    init?(rawValue: String) {
        if rawValue.hasPrefix(Self.scriptPrefix) {
            self = .script(String(rawValue.dropFirst(Self.scriptPrefix.count)))
        } else if let mode = Self.builtIn.first(where: { $0.rawValue == rawValue }) {
            self = mode
        } else {
            return nil
        }
    }

    /// What it's kept as.
    var rawValue: String {
        switch self {
        case .automatic: "automatic"
        case .detach: "detach"
        case .universal: "universal"
        case .legacy: "legacy"
        case .geode: "geode"
        case .script(let name): Self.scriptPrefix + name
        }
    }

    var id: String { rawValue }
}

// MARK: - This device

/// Whether this iPhone needs JIT memory prepared by the debugger.
enum JITDevice {
    /// True from iOS 26 on the chips whose Trusted Execution Monitor guards
    /// code pages (A15 and M2 on), and from iOS 27 on all but the 2020 iPad
    /// Pros', as StikDebug tells them apart.
    static var preparesRegions: Bool {
        let major = ProcessInfo.processInfo.operatingSystemVersion.majorVersion
        guard let model = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"]
                ?? ProblemReport.sysctlString("hw.machine") else {
            return major >= 27
        }
        return preparesRegions(model: model, osMajorVersion: major)
    }

    /// `preparesRegions` for a hardware model, e.g. "iPhone17,1", on an iOS
    /// major version.
    static func preparesRegions(model: String, osMajorVersion: Int) -> Bool {
        guard osMajorVersion >= 26 else { return false }
        let family = model.prefix { $0.isLetter }
        let numbers = model.dropFirst(family.count).split(separator: ",").compactMap { Int($0) }
        guard numbers.count == 2 else { return osMajorVersion >= 27 }
        let (major, minor) = (numbers[0], numbers[1])
        if osMajorVersion >= 27 {
            // The A12Z of the 2020 iPad Pros (iPad8,9–8,12) is the one without.
            return !(family == "iPad" && major == 8 && (9...12).contains(minor))
        }
        switch family {
        // iPhone14,x and iPad14,x are the first with A15 and M2.
        case "iPhone", "iPad": return major >= 14
        default: return false
        }
    }
}

// MARK: - Known apps

/// Apps known to ask for JIT one particular way, by name: the apps StikDebug
/// supports, and which of its scripts each is given.
enum JITApps {
    private static let known: [String: JITProtocol] = {
        var table: [String: JITProtocol] = [:]
        for name in ["Amethyst", "Andarium", "MeloNX", "XeniOS", "MeloCafé", "Manic EMU", "DukeX",
                     "TachyonU", "touchHLE", "HyperHLE", "Applesauce", "RPCS3", "AetherPS4",
                     "Husk", "Utsuro", "Henge"] {
            table[key(name)] = .universal
        }
        for name in ["UTM", "DolphiniOS", "Flycast", "ARMSX2 iOS"] {
            table[key(name)] = .legacy(regions: 1)
        }
        table[key("maciOS")] = .legacy(regions: 3)
        table[key("Geode")] = .geode
        return table
    }()

    /// A name as the table is keyed: case and accents don't matter, so
    /// "MeloCafe" finds "MeloCafé".
    static func key(_ name: String) -> String {
        name.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: nil)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func knownProtocol(forName name: String) -> JITProtocol? {
        known[key(name)]
    }

    /// What `mode` comes to for an app called `appName`, on a device that does
    /// or doesn't need regions prepared. `bundleID` is that of the app the
    /// debugger attaches to, and `requests` what was found in its code
    /// (`JITCodeScan`), empty when it wasn't read. `scripts` are the user's
    /// own, and `ownScript` the one LiveContainer has for an app in it.
    static func resolve(_ mode: JITMode, appName: String, bundleID: String = "", preparesRegions: Bool,
                        requests: Set<JITRequest> = [], scripts: [JITScript] = [],
                        ownScript: JITScript? = nil) -> JITProtocol {
        switch mode {
        case .script(let name):
            // One that's gone leaves the app on Auto.
            return scripts.first { $0.name == name }.map(JITProtocol.script)
                ?? resolve(.automatic, appName: appName, bundleID: bundleID, preparesRegions: preparesRegions,
                           requests: requests, ownScript: ownScript)
        case .automatic:
            // Without TXM, being debugged is all an app needs.
            guard preparesRegions else { return .detach }
            if let ownScript { return .script(ownScript) }
            // LiveContainer makes the universal calls, whatever runs in it.
            if LiveContainerFiles.isLiveContainer(bundleID) { return .universal }
            if let known = knownProtocol(forName: appName) { return known }
            // An app that isn't on the list most likely makes the universal
            // calls, which apps written for iOS 26 make, unless its code has
            // the legacy call alone.
            return requests == [.legacy] ? .legacy(regions: 1) : .universal
        case .detach:
            return .detach
        case .universal:
            return .universal
        case .legacy:
            if case .legacy(let regions)? = knownProtocol(forName: appName) {
                return .legacy(regions: regions)
            }
            return .legacy(regions: 1)
        case .geode:
            return .geode
        }
    }
}

// MARK: - GDB remote protocol

/// The parts of GDB's remote serial protocol that JIT takes, as debugserver
/// speaks it on arm64.
enum GDBRemote {
    /// Register numbers debugserver uses: x0–x28 are 0–28, then fp, lr, sp, pc.
    static let pc = 32
    /// The page size of iOS on arm64, which regions are prepared a page at a
    /// time in.
    static let pageSize: UInt64 = 16_384

    /// The sum of a packet's bytes, as two hex digits.
    static func checksum(_ data: String) -> String {
        hexByte(data.utf8.reduce(UInt8(0)) { $0 &+ $1 })
    }

    /// A packet ready to send as it is: `$data#checksum`.
    static func frame(_ data: String) -> String {
        "$\(data)#\(checksum(data))"
    }

    static func hexByte(_ value: UInt8) -> String {
        let digits = String(value, radix: 16)
        return digits.count == 1 ? "0" + digits : digits
    }

    /// A register's value as debugserver reads and writes them: 8 bytes in
    /// memory order (little-endian), in hex.
    static func littleEndianHex(_ value: UInt64) -> String {
        (0..<8).map { hexByte(UInt8(truncatingIfNeeded: value >> (8 * UInt64($0)))) }.joined()
    }

    /// Reads bytes in memory order back into a number: a register (8 bytes)
    /// or an instruction (4). Nil when it isn't whole bytes of hex.
    static func littleEndianValue<S: StringProtocol>(_ hex: S) -> UInt64? {
        let digits = Array(hex.utf8)
        guard !digits.isEmpty, digits.count % 2 == 0, digits.count <= 16 else { return nil }
        var value: UInt64 = 0
        for index in stride(from: 0, to: digits.count, by: 2) {
            guard let high = nibble(digits[index]), let low = nibble(digits[index + 1]) else { return nil }
            value |= UInt64(high << 4 | low) << (UInt64(index / 2) * 8)
        }
        return value
    }

    private static func nibble(_ character: UInt8) -> UInt8? {
        switch character {
        case UInt8(ascii: "0")...UInt8(ascii: "9"): return character - UInt8(ascii: "0")
        case UInt8(ascii: "a")...UInt8(ascii: "f"): return character - UInt8(ascii: "a") + 10
        case UInt8(ascii: "A")...UInt8(ascii: "F"): return character - UInt8(ascii: "A") + 10
        default: return nil
        }
    }

    /// The immediate of a `brk #imm` instruction, nil for any other.
    static func brkImmediate(_ instruction: UInt32) -> UInt16? {
        guard instruction & 0xFFE0_001F == 0xD420_0000 else { return nil }
        return UInt16(truncatingIfNeeded: instruction >> 5)
    }

    /// How many pages `size` bytes reach into.
    static func pageCount(_ size: UInt64) -> Int {
        size == 0 ? 0 : Int((size - 1) / pageSize + 1)
    }

    /// The write that prepares the page at `address`: one byte, 0x69, at its
    /// start (what StikDebug's `prepare_memory_region` writes), framed.
    static func pageWrite(at address: UInt64) -> String {
        frame("M\(String(address, radix: 16)),1:69")
    }
}

/// debugserver's answer to an attach or a continue: why the app stopped, with
/// the stopped thread's registers, or that it's gone.
struct GDBStopReply: Equatable {
    enum Reason: Equatable {
        /// Stopped on this signal: a breakpoint's is SIGTRAP (5).
        case signal(UInt8)
        /// Quit, with this exit status.
        case exited(UInt8)
        /// Ended by this signal.
        case killed(UInt8)
    }

    let reason: Reason
    /// The stopped thread, as debugserver names it (hex).
    let thread: String?
    /// The registers the stop came with, by number (`GDBRemote.pc`).
    let registers: [Int: UInt64]

    /// Nil for anything that isn't a stop reply (`T05thread:…;00:…;`, `S05`,
    /// `W00`, `X09`).
    init?(_ reply: String) {
        guard let kind = reply.first else { return nil }
        let code = reply.dropFirst().prefix(2)
        guard code.count == 2, let number = UInt8(code, radix: 16) else { return nil }
        var thread: String?
        var registers: [Int: UInt64] = [:]
        switch kind {
        case "W":
            reason = .exited(number)
        case "X":
            reason = .killed(number)
        case "S":
            reason = .signal(number)
        case "T":
            reason = .signal(number)
            for field in reply.dropFirst(3).split(separator: ";") {
                guard let colon = field.firstIndex(of: ":") else { continue }
                let key = field[..<colon]
                let value = field[field.index(after: colon)...]
                if key == "thread" {
                    thread = String(value)
                    continue
                }
                // Registers go by their number in hex; every other key is a word.
                guard key.count <= 2, let register = Int(key, radix: 16),
                      let registerValue = GDBRemote.littleEndianValue(value) else { continue }
                registers[register] = registerValue
            }
        default:
            return nil
        }
        self.thread = thread
        self.registers = registers
    }
}

// MARK: - Session

/// One app opened under the debugger to turn JIT on for it, from launch to
/// letting go.
///
/// Runs on a thread of its own over a tunnel of its own, a second
/// `DeviceConnection`, as StikDebug opens a fresh tunnel for each session: the
/// other pages open a fresh tunnel on the shared connection for each thing
/// they do, which would end a session held on it, and one that stays attached
/// lasts as long as the app runs.
final class JITSession: @unchecked Sendable {

    enum Phase: Equatable {
        case connecting
        case launching
        case attaching
        /// JIT is on, and the debugger stays attached answering the app.
        case attached
        case ended(Outcome)

        var isEnded: Bool {
            if case .ended = self { return true }
            return false
        }
    }

    enum Outcome: Equatable {
        /// JIT is on and the debugger let go: at once, or once the app had
        /// what it asked for.
        case detached(afterServing: Bool)
        /// The app quit, or was quit, before the debugger let go.
        case appEnded
        case failed(String)
    }

    enum Event {
        case phase(Phase)
        /// A region of this many bytes was prepared for the app.
        case prepared(UInt64)
    }

    let bundleID: String
    /// The app inside LiveContainer to open, when `bundleID` is LiveContainer's.
    let guest: LiveContainerApp?
    let name: String
    let jitProtocol: JITProtocol
    private let deviceIP: String
    private let pairingFilePath: String
    private let onEvent: @MainActor (Event) -> Void

    /// Guards what `quit` and the threads of LiveContainer's windows share
    /// with the session's own.
    private let lock = NSLock()
    private var debug: DebugServerSession?
    private var pid: UInt64?
    private var quitRequested = false
    /// The apps LiveContainer opened in windows, by PID, while they're served.
    private var windows: [UInt64: DebugServerSession] = [:]
    /// Connections are opened one at a time: they share the tunnel's handles.
    private let openLock = NSLock()

    /// Signals handed on to the app, for the log.
    private var signalsPassed = 0
    /// The app's process as DVT lists it, to find it again when it relaunches
    /// itself (`followRelaunch`).
    private var process: DebugServerSession.RunningProcess?
    /// How many relaunches this session has followed.
    private var relaunchesFollowed = 0
    /// A second debugserver connection on the same tunnel, opened (and its
    /// process list read once) before the app is served, so a relaunch is
    /// followed at once: opening one when the app ends took 2.3 s on an
    /// iPhone 14 Pro (iamgasgass/iLoaderX 38bedc1).
    private var spare: DebugServerSession?
    /// More than this many in one session, and it's let go.
    private static let largestRelaunches = 8
    /// How long a relaunched copy is looked for: LiveContainer's starts in
    /// well under a second.
    private static let relaunchWait: TimeInterval = 4
    /// How many writes go out before their answers are read, when a region
    /// is prepared (as StikDebug batches them).
    private static let writesPerRound = 128
    /// Larger than any region an app means to ask for: a size past it is a
    /// garbled register, not a region.
    private static let largestRegion: UInt64 = 32 << 30
    /// The most a Geode copy may move, as Geode's script allows.
    private static let largestCopy: UInt64 = 0x40_0000

    /// `onEvent` runs on the main thread, in order.
    init(bundleID: String, guest: LiveContainerApp? = nil, name: String, jitProtocol: JITProtocol,
         deviceIP: String, pairingFilePath: String, onEvent: @escaping @MainActor (Event) -> Void) {
        self.bundleID = bundleID
        self.guest = guest
        self.name = name
        self.jitProtocol = jitProtocol
        self.deviceIP = deviceIP
        self.pairingFilePath = pairingFilePath
        self.onEvent = onEvent
    }

    func start() {
        let thread = Thread { [self] in run() }
        thread.name = "sideinstaller.jit"
        // The app waits at each request until it's answered.
        thread.qualityOfService = .userInitiated
        thread.start()
    }

    /// Brings the app, which runs already, back to the front.
    func bringToFront() {
        lock.lock()
        let debug = debug
        lock.unlock()
        let (name, bundleID) = (name, bundleID)
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                try debug?.bringToFront(bundleID: bundleID)
            } catch {
                Engine.shared.log("JIT: couldn't bring \(name) to the front (\(error)).")
            }
        }
    }

    /// Quits the app, which ends the session: the debugger can't let go of an
    /// app that's still asking for memory without it crashing at its next
    /// request. Before the app has opened, the session stops before opening it.
    func quit() {
        lock.lock()
        quitRequested = true
        let debug = debug
        let pid = pid
        let windows = windows
        lock.unlock()
        guard let debug, let pid else { return }
        let name = name
        // Not on the main thread: DVT answers over the tunnel.
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                try debug.kill(pid: pid)
            } catch {
                Engine.shared.log("JIT: couldn't quit \(name) (\(error)).")
            }
            // LiveContainer's windows end with it. One that didn't would keep
            // the session going.
            for (pid, session) in windows { try? session.kill(pid: pid) }
        }
    }

    private var isQuitting: Bool {
        lock.lock()
        defer { lock.unlock() }
        return quitRequested
    }

    private func report(_ event: Event) {
        let onEvent = onEvent
        DispatchQueue.main.async {
            MainActor.assumeIsolated { onEvent(event) }
        }
    }

    private func log(_ message: String) {
        Engine.shared.log(message)
    }

    private func run() {
        let outcome: Outcome
        do {
            outcome = try openAndServe()
        } catch {
            outcome = .failed(describe(error))
            log("⛔️ JIT: \(Self.text(error))")
        }
        lock.lock()
        debug = nil
        let signals = signalsPassed
        lock.unlock()
        if signals > 0 {
            log("JIT: handed \(name) \(signals) signal(s) of its own while attached.")
        }
        report(.phase(.ended(outcome)))
    }

    private func openAndServe() throws -> Outcome {
        report(.phase(.connecting))
        let connection = DeviceConnection()
        defer { connection.disconnect() }
        try connection.connect(deviceIP: deviceIP, pairingFilePath: pairingFilePath)
        // LiveContainer reads this before anything else, and opens the app in
        // it at once, as it does for its own JIT launch (LCBootstrap.m).
        var arguments: [String] = []
        if let guest {
            guard let ready = try connection.readyLiveContainerApp(guest, in: bundleID) else {
                throw Failure.guestGone
            }
            arguments = ["-selected", ready.folder]
        }
        var debug: DebugServerSession
        do {
            debug = try openDebugger(on: connection)
        } catch {
            throw Failure.debugger(error)
        }
        // The session in use when this returns: a followed relaunch swaps it.
        defer { debug.close() }
        lock.lock()
        self.debug = debug
        let cancelled = quitRequested
        lock.unlock()
        if cancelled { return .appEnded }

        report(.phase(.launching))
        let pid: UInt64
        do {
            pid = try debug.launchSuspended(bundleID: bundleID, arguments: arguments)
        } catch {
            throw Failure.launch(error)
        }
        lock.lock()
        self.pid = pid
        let quitNow = quitRequested
        lock.unlock()
        log("JIT: opened \(name) suspended (PID \(pid)).")
        if quitNow {
            try? debug.kill(pid: pid)
            return .appEnded
        }

        report(.phase(.attaching))
        startWithoutAcknowledgements(debug)
        if case .script(let script) = jitProtocol {
            connection.startDebugHeartbeat(deviceIP: deviceIP)
            return try run(script, pid: pid, debug)
        }
        try attach(pid: pid, debug)
        log("JIT: attached to \(name) (\(jitProtocol.logName)).")
        guard jitProtocol.staysAttached else {
            detach(debug, name: name)
            return .detached(afterServing: false)
        }
        connection.startDebugHeartbeat(deviceIP: deviceIP)
        process = try? debug.runningProcesses().first { $0.pid == pid }
        report(.phase(.attached))
        if process != nil { prepareSpare(connection) }
        defer { spare?.close(); spare = nil }
        let watch = LiveContainerFiles.isLiveContainer(bundleID) ? watchWindows(on: connection) : nil
        // The tunnel stays up until the last window is done with it.
        defer { watch?.end() }
        while true {
            let end: ServeEnd
            do {
                end = try serve(debug, as: jitProtocol, name: name, followingRelaunches: true)
            } catch let failure as Failure {
                throw failure
            } catch {
                // Quitting the app can close the connection under the wait.
                if isQuitting { return .appEnded }
                throw Failure.lost(error)
            }
            switch end {
            case .outcome(let outcome):
                return outcome
            case .relaunched:
                guard let next = try followRelaunch(from: debug, connection) else { return .appEnded }
                debug = next
            }
        }
    }

    /// Has a script serve the app. It attaches by itself, and lets go by
    /// itself; one that didn't is made up for, so the app never stays frozen.
    private func run(_ script: JITScript, pid: UInt64, _ debug: DebugServerSession) throws -> Outcome {
        let end = JITScriptRun(script, with: .init(
            pid: pid, preparesRegions: JITDevice.preparesRegions,
            send: { [self] packet in
                JITScriptRun.resumes(packet) ? try resume(debug, packet) : try debug.send(packet)
            },
            prepare: { [self] address, size in try prepareRegion(at: address, size: size, debug, name: name) },
            attached: { [self] in
                log("JIT: \(script.name) attached to \(name).")
                report(.phase(.attached))
            },
            log: { [self] line in log("JIT: \(script.name): \(line)") })).run()
        if let error = end.error { log("⛔️ JIT: \(script.name) stopped: \(error)") }
        if end.appEnded || isQuitting { return .appEnded }
        if let lost = end.lost { throw Failure.lost(EngineError.message(lost)) }
        if !end.didLetGo {
            if !end.didAttach { try attach(pid: pid, debug) }
            detach(debug, name: name)
        }
        if let error = end.error { return .failed(L("%@ stopped: %@", script.title, String(error.prefix(300)))) }
        return .detached(afterServing: true)
    }

    /// Attaches debugserver to the app DVT opened suspended. What it prints
    /// first comes as O packets ahead of the stop. StikDebug goes on whatever
    /// the answer is; here an error (`E…`) or no answer is tried again once, a
    /// moment later, since the app may not be ready to be attached to yet, and
    /// any other answer that isn't a stop is logged and gone on from, as
    /// there (iamgasgass/iLoaderX 2cec6eb).
    private func attach(pid: UInt64, _ debug: DebugServerSession) throws {
        let command = "vAttach;\(String(pid, radix: 16))"
        for attempt in 1...2 {
            var answer = try debug.send(command) ?? ""
            while answer.hasPrefix("O"), answer != "OK" {
                answer = try debug.readResponse() ?? ""
            }
            if let stop = GDBStopReply(answer) {
                switch stop.reason {
                case .signal:
                    return
                case .exited, .killed:
                    throw Failure.attach(answer)
                }
            }
            if answer.hasPrefix("E") || answer.isEmpty {
                log("JIT: debugserver answered the attach with “\(answer.isEmpty ? "nothing" : answer)” (attempt \(attempt)).")
                if attempt == 1 {
                    Thread.sleep(forTimeInterval: 0.5)
                    continue
                }
                throw Failure.attach(answer)
            }
            log("JIT: debugserver answered the attach with “\(answer.prefix(40))”. Going on, as StikDebug does.")
            return
        }
    }

    /// debugserver acknowledges every packet until told not to. StikDebug opens
    /// it the same way and goes on whatever it answers.
    private func startWithoutAcknowledgements(_ debug: DebugServerSession) {
        do {
            try debug.sendAck()
            try debug.sendAck()
            let answer = try debug.send("QStartNoAckMode")
            if answer != "OK" {
                log("JIT: debugserver answered QStartNoAckMode with \(answer ?? "nothing").")
            }
        } catch {
            log("JIT: QStartNoAckMode failed (\(error)). Going on.")
        }
        debug.setAcknowledgements(false)
    }

    private func detach(_ debug: DebugServerSession, name: String) {
        do {
            let answer = try debug.send("D")
            log("JIT: let go of \(name) (\(answer ?? "no answer")).")
        } catch {
            log("JIT: letting go of \(name) failed (\(error)).")
        }
    }

    // MARK: Serving the app

    private enum Action {
        /// Carry on, with nothing for the app.
        case resume
        /// Carry on, handing the app the signal it stopped on.
        case pass(signal: UInt8, thread: String)
        /// Let go of the app.
        case detach
    }

    /// Runs an app until it lets the debugger go, quits, or is quit, answering
    /// each request it stops with.
    private func serve(_ debug: DebugServerSession, as jitProtocol: JITProtocol, name: String,
                       followingRelaunches: Bool) throws -> ServeEnd {
        var regionsLeft = Int.max
        if case .legacy(let regions) = jitProtocol { regionsLeft = regions }
        var unreadable = 0
        var answer = try resume(debug, "c")
        while true {
            guard let stop = GDBStopReply(answer) else {
                unreadable += 1
                guard unreadable < 5 else { throw Failure.unexpected(answer) }
                log("JIT: debugserver answered “\(answer.prefix(40))”. Continuing.")
                answer = try resume(debug, "c")
                continue
            }
            unreadable = 0
            switch stop.reason {
            case .exited(let status):
                // 45 is what PT_DENY_ATTACH ends a debugged process with:
                // LiveContainer relaunches itself that way to open an app
                // (LCSharedUtils launchToGuestApp), and the copy iOS opens
                // runs the app without a debugger. StikDebug isn't caught by
                // it because LiveContainer asks StikDebug to do the launch;
                // here the new copy is found and attached to.
                if status == 45, followingRelaunches, !isQuitting, process != nil {
                    return .relaunched
                }
                log("JIT: \(name) quit (exit status \(status)).")
                return .outcome(.appEnded)
            case .killed(let signal):
                log("JIT: \(name) ended on signal \(signal).")
                return .outcome(.appEnded)
            case .signal(let signal):
                switch try act(on: stop, signal: signal, debug, as: jitProtocol, name: name, regionsLeft: &regionsLeft) {
                case .resume:
                    answer = try resume(debug, "c")
                case .pass(let signal, let thread):
                    lock.lock()
                    signalsPassed += 1
                    lock.unlock()
                    answer = try resume(debug, "vCont;S\(GDBRemote.hexByte(signal)):\(thread)")
                case .detach:
                    detach(debug, name: name)
                    return .outcome(.detached(afterServing: true))
                }
            }
        }
    }

    /// How serving the app ended: for good, or with the app relaunching
    /// itself, to be followed.
    private enum ServeEnd {
        case outcome(Outcome)
        case relaunched
    }

    /// Finds the copy of the app that started after this one ended, and
    /// attaches to it over a new debugserver connection on the same tunnel
    /// (the old one may close with the process it served): the session to
    /// serve from now on, or nil when no copy started in time. As iLoader X
    /// does it (iamgasgass/iLoaderX 7a340b6, 38bedc1), where its owner's log
    /// showed LiveContainer followed and the app in it given 1 GB of JIT
    /// memory.
    private func followRelaunch(from old: DebugServerSession,
                                _ connection: DeviceConnection) throws -> DebugServerSession? {
        guard let process, relaunchesFollowed < Self.largestRelaunches else { return nil }
        let oldPID = process.pid
        log("JIT: \(name) relaunched itself to open an app (exit status 45). Looking for the new copy …")
        let started = Date()
        let fresh: DebugServerSession
        if let spare {
            fresh = spare
            self.spare = nil
        } else {
            do {
                fresh = try openDebugger(on: connection)
            } catch {
                throw Failure.debugger(error)
            }
        }
        let deadline = Date().addingTimeInterval(Self.relaunchWait)
        var found: DebugServerSession.RunningProcess?
        while found == nil, Date() < deadline, !isQuitting {
            found = (try? fresh.runningProcesses())?.first { candidate in
                candidate.pid != oldPID
                    && (process.path.isEmpty ? candidate.name == process.name : candidate.path == process.path)
            }
            if found == nil { Thread.sleep(forTimeInterval: 0.03) }
        }
        guard let found else {
            fresh.close()
            if !isQuitting {
                log("JIT: no new copy of \(name) started within \(Int(Self.relaunchWait)) s.")
            }
            return nil
        }
        relaunchesFollowed += 1
        startWithoutAcknowledgements(fresh)
        do {
            try attach(pid: found.pid, fresh)
        } catch {
            fresh.close()
            throw error
        }
        lock.lock()
        debug = fresh
        pid = found.pid
        let quitNow = quitRequested
        lock.unlock()
        self.process = found
        old.close()
        log("JIT: attached to the new copy of \(name) (PID \(found.pid)) \(String(format: "%.2f", Date().timeIntervalSince(started))) s after the old one ended.")
        // Quit while the copy was looked for: `quit` found the old one.
        if quitNow { try? fresh.kill(pid: found.pid) }
        // Ready for its own relaunch.
        prepareSpare(connection)
        return fresh
    }

    /// Opens the spare connection and reads the process list once on it, so
    /// DVT's device info is open by the time a relaunch has to be followed.
    private func prepareSpare(_ connection: DeviceConnection) {
        guard spare == nil else { return }
        do {
            let session = try openDebugger(on: connection)
            _ = try? session.runningProcesses()
            spare = session
        } catch {
            log("JIT: couldn't open a spare debugger connection (\(error)); a relaunch is followed by opening one then.")
        }
    }

    private func openDebugger(on connection: DeviceConnection,
                              withDebugger: Bool = true) throws -> DebugServerSession {
        openLock.lock()
        defer { openLock.unlock() }
        return try connection.openDebugSession(withDebugger: withDebugger)
    }

    // MARK: LiveContainer's windows

    /// How often LiveContainer's new windows are looked for. An app in one may
    /// ask for JIT as soon as it starts, and one nobody answers crashes.
    private static let windowInterval: TimeInterval = 0.25

    /// Looks for the apps LiveContainer opens in windows of its own (Multitask
    /// Mode), until `end`.
    private final class WindowWatch {
        fileprivate let stopped = DispatchSemaphore(value: 0)
        /// The watch, and each window's thread.
        fileprivate let threads = DispatchGroup()

        /// Stops looking, and returns once the windows still served have ended.
        func end() {
            stopped.signal()
            threads.wait()
        }
    }

    /// The `.app` folder an executable is in, with the slash at its end.
    static func appFolder(ofExecutable path: String) -> String? {
        path.range(of: ".app/", options: .backwards).map { String(path[..<$0.upperBound]) }
    }

    /// True for the process of one of LiveContainer's windows: its LiveProcess
    /// extension, inside LiveContainer's own `folder`. By name where the path
    /// doesn't say.
    static func isWindow(_ process: DebugServerSession.RunningProcess, of folder: String?) -> Bool {
        if let folder, process.path.hasPrefix(folder),
           process.path.dropFirst(folder.count).contains(".appex") { return true }
        return process.name.hasPrefix("LiveProcess")
    }

    /// An app in one of LiveContainer's windows is a process of its own, which
    /// being attached to LiveContainer does nothing for. Each new one is
    /// attached to and answered on a thread of its own, over the session's
    /// tunnel, as iLoader X does it (iamgasgass/iLoaderX).
    private func watchWindows(on connection: DeviceConnection) -> WindowWatch {
        let watch = WindowWatch()
        // LiveContainer relaunches from the same place, so it's looked up once.
        let folder = process.flatMap { Self.appFolder(ofExecutable: $0.path) }
        let queue = DispatchQueue.global(qos: .userInitiated)
        queue.async(group: watch.threads) { [self] in
            let list: DebugServerSession
            do {
                list = try openDebugger(on: connection, withDebugger: false)
            } catch {
                log("JIT: couldn't look for LiveContainer's windows (\(error)). Apps opened in one get no JIT.")
                return
            }
            defer { list.close() }
            // One is kept ready, as for a relaunch: opening it takes longer
            // than an app takes to ask.
            var ready = try? openDebugger(on: connection)
            defer { ready?.close() }
            // What runs already isn't a window opened from now on.
            var seen: Set<UInt64>?
            repeat {
                let running: [DebugServerSession.RunningProcess]
                do {
                    running = try list.runningProcesses()
                } catch {
                    if !isQuitting { log("JIT: stopped looking for LiveContainer's windows (\(error)).") }
                    return
                }
                let known = seen ?? Set(running.map(\.pid))
                for process in running where !known.contains(process.pid) && Self.isWindow(process, of: folder) {
                    log("JIT: \(name) opened an app in a window (PID \(process.pid)). Attaching to it.")
                    let session = ready
                    ready = nil
                    // A thread each: it waits for its app for as long as that runs.
                    watch.threads.enter()
                    let thread = Thread { [self] in
                        serveWindow(process.pid, over: session, on: connection)
                        watch.threads.leave()
                    }
                    thread.name = "sideinstaller.jit.window"
                    thread.qualityOfService = .userInitiated
                    thread.start()
                }
                seen = known.union(running.map(\.pid))
                if ready == nil { ready = try? openDebugger(on: connection) }
            } while watch.stopped.wait(timeout: .now() + Self.windowInterval) == .timedOut
        }
        return watch
    }

    /// Attaches to an app in one of LiveContainer's windows and answers it
    /// until it lets go or ends. `ready` is a connection opened beforehand.
    private func serveWindow(_ pid: UInt64, over ready: DebugServerSession?, on connection: DeviceConnection) {
        let name = "\(name)'s window (PID \(pid))"
        do {
            let session = try ready ?? openDebugger(on: connection)
            defer { session.close() }
            startWithoutAcknowledgements(session)
            try attach(pid: pid, session)
            lock.lock()
            windows[pid] = session
            let quitNow = quitRequested
            lock.unlock()
            defer {
                lock.lock()
                windows[pid] = nil
                lock.unlock()
            }
            log("JIT: attached to \(name).")
            if quitNow { try? session.kill(pid: pid) }
            _ = try serve(session, as: .universal, name: name, followingRelaunches: false)
        } catch {
            // The app goes on with the JIT memory it was given.
            if !isQuitting { log("JIT: \(name): \(Self.text(error)).") }
        }
    }

    /// Continues the app and waits until it stops. What it prints comes as O
    /// packets ahead of the stop.
    private func resume(_ debug: DebugServerSession, _ command: String) throws -> String {
        var answer = try debug.send(command) ?? ""
        while answer.hasPrefix("O"), answer != "OK" {
            answer = try debug.readResponse() ?? ""
        }
        return answer
    }

    /// What a stop asks for: a breakpoint this session answers, or a signal of
    /// the app's own.
    private func act(on stop: GDBStopReply, signal: UInt8, _ debug: DebugServerSession,
                     as jitProtocol: JITProtocol, name: String, regionsLeft: inout Int) throws -> Action {
        guard let thread = stop.thread else { return .resume }
        let registers = Registers(stop: stop, thread: thread, debug: debug)
        guard let pc = try registers.value(GDBRemote.pc),
              let immediate = try brkImmediate(at: pc, debug) else {
            return pass(signal, thread)
        }
        switch jitProtocol {
        // A script answers by itself (`run`).
        case .detach, .script:
            return .detach
        case .universal:
            return try universalCall(immediate, signal: signal, pc: pc, registers, name: name)
        case .legacy:
            guard immediate == 0x69 else { return pass(signal, thread) }
            let address = try registers.value(0) ?? 0
            let size = try registers.value(1) ?? 0
            if address != 0 {
                try prepareRegion(at: address, size: size, debug, name: name)
            } else {
                log("JIT: \(name) asked for a region at address 0. Skipped.")
            }
            try registers.set(GDBRemote.pc, pc &+ 4)
            regionsLeft -= 1
            return regionsLeft > 0 ? .resume : .detach
        case .geode:
            return try geodeCall(immediate, signal: signal, pc: pc, registers)
        }
    }

    /// A signal that isn't a request goes on to the app, as it would without a
    /// debugger: a breakpoint of its own crashes it, as it would anyway. Not
    /// SIGINT or SIGSTOP, which are how a debugger stops an app itself.
    private func pass(_ signal: UInt8, _ thread: String) -> Action {
        if signal == 0 || signal == UInt8(SIGINT) || signal == UInt8(SIGSTOP) { return .resume }
        return .pass(signal: signal, thread: thread)
    }

    private func universalCall(_ immediate: UInt16, signal: UInt8, pc: UInt64,
                               _ registers: Registers, name: String) throws -> Action {
        let debug = registers.debug
        switch immediate {
        case 0xf00d:
            try registers.set(GDBRemote.pc, pc &+ 4)
            let call = try registers.value(16) ?? .max
            switch call {
            case 0:
                return .detach
            case 1:
                let requested = try registers.value(0) ?? 0
                let size = try registers.value(1) ?? 0
                guard requested != 0 || size != 0 else { return .resume }
                var address = requested
                if address == 0 {
                    guard let allocated = try allocateExecutable(size: size, debug, name: name) else { return .resume }
                    address = allocated
                }
                try prepareRegion(at: address, size: size, debug, name: name)
                try registers.set(0, address)
                return .resume
            case 2:
                log("JIT: \(name) sent the debugger a script to run (brk #0xf00d, x16 = 2). SideInstaller only runs scripts imported on the JIT page, so it's skipped.")
                return .resume
            default:
                log("JIT: \(name) made JIT call \(call), which SideInstaller doesn't know. Skipped.")
                return .resume
            }
        case 0x68:
            try registers.set(GDBRemote.pc, pc &+ 4)
            log("JIT: \(name) sent the debugger a script to run (brk #0x68). SideInstaller only runs scripts imported on the JIT page, so it's skipped.")
            return .resume
        case 0x69:
            let address = try registers.value(0) ?? 0
            let size = try registers.value(1) ?? 0
            try registers.set(GDBRemote.pc, pc &+ 4)
            if address != 0, size != 0 {
                // An app that makes the legacy call, such as one LiveContainer
                // runs: it gets its region, and the debugger stays for the
                // universal calls that may follow, LiveContainer's own say.
                try prepareRegion(at: address, size: size, debug, name: name)
                return .resume
            }
            // What StikDebug's universal script answers the legacy call with,
            // so an app that makes both moves on to the calls above.
            try registers.set(0, 0xE000_0069)
            log("JIT: \(name) made the legacy JIT call (brk #0x69) without naming a region, which Universal answers with an error. If it doesn't start, pick Legacy for it on the JIT page.")
            return .resume
        default:
            return pass(signal, registers.thread)
        }
    }

    private func geodeCall(_ immediate: UInt16, signal: UInt8, pc: UInt64,
                           _ registers: Registers) throws -> Action {
        let debug = registers.debug
        switch immediate {
        case 0x69:
            let address = try registers.value(0) ?? 0
            let size = try registers.value(1) ?? 0
            try prepareRegion(at: address, size: size > 0 ? size : 0x10000, debug, name: name)
            try registers.set(GDBRemote.pc, pc &+ 4)
            return .resume
        case 0x70:
            let destination = try registers.value(0) ?? 0
            let source = try registers.value(1) ?? 0
            let size = try registers.value(2) ?? 0
            if size > Self.largestCopy {
                log("JIT: \(name) asked to copy \(size) bytes, more than Geode's script allows. Skipped.")
            } else {
                try copyCode(from: source, to: destination, size: size, debug)
            }
            try registers.set(GDBRemote.pc, pc &+ 4)
            return .resume
        case 0x71:
            try registers.set(GDBRemote.pc, pc &+ 4)
            return .detach
        default:
            return pass(signal, registers.thread)
        }
    }

    /// The instruction at `pc`, as a breakpoint's immediate: nil when it isn't
    /// a breakpoint.
    private func brkImmediate(at pc: UInt64, _ debug: DebugServerSession) throws -> UInt16? {
        let answer = try debug.send("m\(String(pc, radix: 16)),4") ?? ""
        guard answer.utf8.count == 8, let instruction = GDBRemote.littleEndianValue(answer) else {
            return nil
        }
        return GDBRemote.brkImmediate(UInt32(truncatingIfNeeded: instruction))
    }

    /// Readies a region for the app to write code to and run it: the debugger
    /// writes a byte at the start of each of its pages, as StikDebug's
    /// `prepare_memory_region` does. The writes go out a round at a time, then
    /// their answers are read.
    private func prepareRegion(at address: UInt64, size: UInt64, _ debug: DebugServerSession,
                               name: String) throws {
        guard size > 0 else { return }
        guard size <= Self.largestRegion, address <= UInt64.max - size else {
            log("JIT: \(name) asked for \(size) bytes at 0x\(String(address, radix: 16)), more than any region. Skipped.")
            return
        }
        let pages = GDBRemote.pageCount(size)
        var refused = 0
        var first = 0
        while first < pages {
            let count = min(Self.writesPerRound, pages - first)
            let packets = (first..<first + count).map { page in
                GDBRemote.pageWrite(at: address + UInt64(page) * GDBRemote.pageSize)
            }
            try debug.sendRaw(Array(packets.joined().utf8))
            for _ in 0..<count {
                if try debug.readResponse() != "OK" { refused += 1 }
            }
            first += count
        }
        report(.prepared(size))
        let refusal = refused > 0 ? ", \(refused) of them refused" : ""
        log("JIT: prepared \(Self.format(size)) at 0x\(String(address, radix: 16)) for \(name) (\(pages) pages\(refusal)).")
    }

    /// Has debugserver allocate `size` bytes the app can run, for a universal
    /// call that leaves the address to the debugger.
    private func allocateExecutable(size: UInt64, _ debug: DebugServerSession, name: String) throws -> UInt64? {
        let answer = try debug.send("_M\(String(size, radix: 16)),rx") ?? ""
        guard !answer.hasPrefix("E"), let address = UInt64(answer, radix: 16), address != 0 else {
            log("JIT: debugserver couldn't allocate \(Self.format(size)) for \(name) (\(answer.isEmpty ? "no answer" : answer)).")
            return nil
        }
        return address
    }

    /// Geode's patching call: code copied from `source` to `destination` by
    /// the debugger, which may write where the app can't, 16 KB at a time.
    private func copyCode(from source: UInt64, to destination: UInt64, size: UInt64,
                          _ debug: DebugServerSession) throws {
        let chunk: UInt64 = 0x4000
        var offset: UInt64 = 0
        while offset < size {
            let length = min(chunk, size - offset)
            let bytes = try debug.send("m\(String(source &+ offset, radix: 16)),\(String(length, radix: 16))") ?? ""
            guard bytes.utf8.count == Int(length) * 2, bytes.allSatisfy(\.isHexDigit) else {
                log("JIT: couldn't read \(name)'s code at 0x\(String(source &+ offset, radix: 16)) (\(bytes.prefix(8))). Copy stopped.")
                return
            }
            let written = try debug.send("M\(String(destination &+ offset, radix: 16)),\(String(length, radix: 16)):\(bytes)")
            guard written == "OK" else {
                log("JIT: couldn't write \(name)'s code at 0x\(String(destination &+ offset, radix: 16)) (\(written ?? "no answer")). Copy stopped.")
                return
            }
            offset += length
        }
        log("JIT: copied \(Self.format(size)) of \(name)'s code to 0x\(String(destination, radix: 16)).")
    }

    /// A stopped thread's registers: those the stop came with, the rest read
    /// from debugserver.
    private struct Registers {
        let stop: GDBStopReply
        let thread: String
        let debug: DebugServerSession

        func value(_ number: Int) throws -> UInt64? {
            if let value = stop.registers[number] { return value }
            let answer = try debug.send("p\(String(number, radix: 16));thread:\(thread);") ?? ""
            return GDBRemote.littleEndianValue(answer)
        }

        func set(_ number: Int, _ value: UInt64) throws {
            let answer = try debug.send(
                "P\(String(number, radix: 16))=\(GDBRemote.littleEndianHex(value));thread:\(thread);")
            if answer != "OK" {
                Engine.shared.log("JIT: debugserver didn't set register \(number) (\(answer ?? "no answer")).")
            }
        }
    }

    // MARK: Failures

    /// Where a session failed, for what the page says.
    private enum Failure: Error {
        /// LiveContainer doesn't have the app any more, or doesn't show it.
        case guestGone
        /// The debugger or DVT didn't open: no disk image, or Developer Mode off.
        case debugger(Error)
        case launch(Error)
        /// debugserver's answer to the attach.
        case attach(String)
        /// The connection failed while the debugger was attached.
        case lost(Error)
        /// debugserver kept answering with something that isn't a stop.
        case unexpected(String)
    }

    private func describe(_ error: Error) -> String {
        guard let failure = error as? Failure else { return Self.text(error) }
        switch failure {
        case .guestGone:
            return L("LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.", name)
        case .debugger(let cause):
            return L("Couldn't reach the debugger on this iPhone: %@", Self.text(cause))
        case .launch(let cause):
            return L("Couldn't open %@ under the debugger: %@", name, Self.text(cause))
        case .attach(let answer):
            return L("The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.",
                     name, answer.isEmpty ? "—" : answer)
        case .lost(let cause):
            return L("The debugger lost %@ (%@). Open it with JIT again.", name, Self.text(cause))
        case .unexpected(let answer):
            return L("The debugger lost %@ (%@). Open it with JIT again.", name, String(answer.prefix(40)))
        }
    }

    static func text(_ error: Error) -> String {
        if let failure = error as? Failure {
            switch failure {
            case .guestGone: return "LiveContainer doesn't list the app"
            case .debugger(let cause), .launch(let cause), .lost(let cause): return text(cause)
            case .attach(let answer), .unexpected(let answer): return "debugserver answered “\(answer.prefix(40))”"
            }
        }
        return (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }

    static func format(_ bytes: UInt64) -> String {
        ByteCountFormatter.string(fromByteCount: Int64(clamping: bytes), countStyle: .memory)
    }
}

// MARK: - Installed apps that can have JIT

/// An installed app a debugger can attach to, so one that can have JIT: one
/// signed for development, with `get-task-allow`, as SideStore and
/// SideInstaller sign apps.
///
/// Or an app inside LiveContainer (`guest`), which runs in LiveContainer's own
/// process: then what's opened under the debugger is LiveContainer.
struct JITApp: Identifiable, Equatable {
    /// The app a debugger attaches to: LiveContainer's, for an app inside it.
    let bundleID: String
    let name: String
    let version: String?
    /// The team that signed it, and which build it is, to find the IPA it came
    /// from.
    let teamID: String?
    let facts: BuildFacts
    /// Set for an app inside LiveContainer.
    let guest: LiveContainerApp?

    /// What its JIT mode is kept under, and a shortcut knows it by.
    var id: String { guest.map { Self.guestPrefix + $0.bundleID } ?? bundleID }
    static let guestPrefix = "lc:"

    /// The bundle ID the page shows.
    var shownBundleID: String { guest?.bundleID ?? bundleID }

    /// True when `query` is in the app's name or bundle ID, or is blank.
    func matches(_ query: String) -> Bool {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return text.isEmpty || name.localizedStandardContains(text)
            || shownBundleID.localizedStandardContains(text)
    }

    /// Nil unless the app's signature lets a debugger attach.
    init?(plist: [String: Any]) {
        guard let bundleID = plist["CFBundleIdentifier"] as? String, !bundleID.isEmpty,
              let entitlements = plist["Entitlements"] as? [String: Any],
              entitlements["get-task-allow"] as? Bool == true else { return nil }
        self.init(bundleID: bundleID,
                  name: Self.name(of: plist) ?? bundleID,
                  version: plist["CFBundleShortVersionString"] as? String,
                  teamID: entitlements["com.apple.developer.team-identifier"] as? String,
                  facts: BuildFacts(plist: plist))
    }

    init(bundleID: String, name: String, version: String?, teamID: String? = nil,
         facts: BuildFacts = BuildFacts()) {
        self.bundleID = bundleID
        self.name = name
        self.version = version
        self.teamID = teamID
        self.facts = facts
        guest = nil
    }

    /// An app inside the LiveContainer whose bundle ID on the device is `host`.
    init(guest: LiveContainerApp, host: String) {
        bundleID = host
        name = guest.name
        version = guest.version
        teamID = nil
        facts = BuildFacts()
        self.guest = guest
    }

    private static func name(of plist: [String: Any]) -> String? {
        for key in ["CFBundleDisplayName", "CFBundleName"] {
            if let name = plist[key] as? String, !name.isEmpty { return name }
        }
        return nil
    }
}

// MARK: - Manager

/// Drives the JIT page: lists the apps that can have JIT, and runs one
/// session at a time. Only UI state lives here; the session does the device
/// work over its own tunnel, after the shared `Engine` has checked the link
/// and mounted the developer disk image.
///
/// One for the app, so the Shortcuts action (JITShortcuts.swift) opens apps as
/// the page does, one session at a time between them.
@MainActor
final class JITManager: ObservableObject {

    static let shared = JITManager()

    /// The session on the page, from when it starts until it ends.
    struct Status: Equatable {
        let app: JITApp
        let jitProtocol: JITProtocol
        var phase: JITSession.Phase = .connecting
        /// JIT memory prepared for the app so far.
        var preparedBytes: UInt64 = 0
    }

    @Published private(set) var apps: [JITApp] = []
    /// The apps inside LiveContainer. Nil when LiveContainer isn't among
    /// `apps`, so there's none to open them with.
    @Published private(set) var guests: [JITApp]?
    /// Why LiveContainer's apps couldn't be read.
    @Published private(set) var guestsError: String?
    @Published private(set) var hasLoaded = false
    @Published private(set) var isLoading = false
    /// True while the missing pairing file is generated, before the apps load
    /// or a session starts.
    @Published private(set) var isPairing = false
    /// The `id` of the app being got ready for (disk image, device link)
    /// before its session starts.
    @Published private(set) var startingID: String?
    /// How far the developer disk image's download has got, while one runs:
    /// once, before the first session below iOS 26.4.
    @Published private(set) var downloadProgress: Double?
    private var downloadTask: Task<Void, Error>?
    /// The running session. Nil once it ends; its outcome is a popup.
    @Published private(set) var status: Status?
    @Published var lastError: String?
    @Published var lastSuccess: String?
    /// The scripts the user imported.
    @Published private(set) var scripts = JITScripts.all()
    /// The `id` of the app whose Home Screen icon is being made.
    @Published private(set) var makingIconFor: String?
    /// The icon's profile, while Safari has it open.
    @Published var homeScreenProfile: HomeScreenProfile?
    /// The app a link opens with JIT, by name, until JIT is on: said over
    /// whatever page is open.
    @Published private(set) var openingFromLink: String?
    private var linkTask: Task<Void, Never>?
    /// What was picked for each app, by its `id` (`JITMode`'s raw values).
    @Published private var modes: [String: String] =
        UserDefaults.standard.dictionary(forKey: JITManager.modesKey) as? [String: String] ?? [:]

    private var session: JITSession?
    /// Which session's events count: one that ended may still have some on
    /// their way.
    private var sessionID: UUID?
    /// Waiting for the session's tunnel (`waitUntilConnected`).
    private var connectWaiters: [CheckedContinuation<Void, Never>] = []
    /// The session a shortcut started, until JIT is on or it ended before that.
    private var shortcutRun: ShortcutRun?
    /// How the apps' own code asks for JIT, by `id`: what Auto goes by for an
    /// app no list names.
    private var requests: [String: Set<JITRequest>] = [:]
    /// The same by IPA (`IPALibrary.contentID`), so each is read once.
    private var readIPAs: [String: Set<JITRequest>] = [:]
    /// Silent audio and the rest of `KeepAlive.startDebugSession`, so
    /// SideInstaller isn't suspended while the app it opened is in front: a
    /// debugger that stops answering leaves the app frozen at its next
    /// request.
    private let keepAlive = KeepAlive()
    private var didAutoLoad = false
    private static let modesKey = "jitModes"

    private var engine: Engine { Engine.shared }

    /// True while a session is getting ready or running: one at a time.
    var isBusy: Bool { startingID != nil || status != nil }

    // MARK: Popups

    /// How the last session went, as popups `RootView` stacks over the app.
    var popups: [ToolPopup] {
        [lastError.map(ToolPopup.error), lastSuccess.map(ToolPopup.success)].compactMap { $0 }
    }

    func closePopup(_ popup: ToolPopup) {
        switch popup {
        case .error:   lastError = nil
        case .success: lastSuccess = nil
        }
    }

    // MARK: Apps

    /// Loads once when the page opens with this iPhone in reach and a pairing
    /// file, without showing errors. Opening the page doesn't start LocalDevVPN
    /// or pair this iPhone; Load apps does.
    func autoLoad() {
        guard !didAutoLoad, !hasLoaded, !isLoading, engine.hasPairingFile else { return }
        engine.refreshNetworkStatus()
        guard engine.readsDeviceQuietly else { return }
        didAutoLoad = true
        load(quiet: true)
    }

    /// Asks the device which apps it has, generating the pairing file first
    /// when there's none. `quiet` logs failures instead of showing them, and
    /// never pairs, since pairing puts up popups.
    func load(quiet: Bool = false) {
        guard !isLoading else { return }
        isLoading = true
        if !quiet {
            lastError = nil
            engine.log("=== JIT: reading the device's apps ===")
        }
        Task {
            do {
                try await read(quiet: quiet)
            } catch is CancellationError {
                // The pairing popups were closed: nothing to report.
                engine.log("JIT: pairing stopped.")
            } catch {
                let message = Self.text(error)
                if quiet {
                    engine.log("JIT: apps not loaded yet (\(message))")
                } else {
                    lastError = message
                    engine.log("⛔️ JIT: \(message)")
                }
            }
            isLoading = false
        }
    }

    /// Reads the apps, those inside LiveContainer, and what Auto needs to know
    /// about them. The caller holds `isLoading`.
    private func read(quiet: Bool) async throws {
        let all = { () async throws -> (apps: [JITApp], guests: [JITApp]?, guestsError: String?) in
            if !quiet { try await self.ensurePairingFile() }
            let apps = Self.list(try await self.engine.installedAppPlists())
            guard let host = LiveContainerFiles.host(among: apps.map(\.bundleID)) else { return (apps, nil, nil) }
            do {
                let guests = try await self.engine.liveContainerApps(in: host)
                return (apps, guests.map { JITApp(guest: $0, host: host) }, nil)
            } catch {
                self.engine.log("JIT: LiveContainer's apps weren't read (\(error)).")
                return (apps, [], Self.text(error))
            }
        }
        // Only what the user asked for offers Mobile Data Mode.
        let found = quiet ? try await all() : try await MobileDataMode.shared.run(.jit, all)
        requests = await codeRequests(of: found.apps)
        apps = found.apps
        guests = found.guests
        guestsError = found.guestsError
        hasLoaded = true
        engine.log("JIT: \(apps.count) app(s) a debugger can attach to\(guests.map { ", \($0.count) in LiveContainer" } ?? "").")
    }

    /// The apps among `plists` a debugger can attach to, by name. SideInstaller
    /// is left out, and so is the LiveContainer it runs in: debugging either
    /// would stop SideInstaller.
    private static func list(_ plists: [[String: Any]]) -> [JITApp] {
        let own = [Bundle.main.bundleIdentifier, Engine.liveContainerBundleID].compactMap { $0 }
        return plists
            .compactMap(JITApp.init(plist:))
            .filter { !own.contains($0.bundleID) }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    /// The IPA of `library` each of `apps` came from, by the app's `id`, for
    /// those that have one known to be theirs: a fork's code can ask for JIT in
    /// another way than the original's, whose bundle ID it has. `builds` is
    /// what SideInstaller noted installing.
    nonisolated static func ownIPAs(
        of apps: [JITApp], in library: [(entry: IPALibrary.Entry, info: IPALibrary.AppInfo)],
        builds: [String: InstalledBuild]
    ) -> [String: OwnIPA.Candidate] {
        var own: [String: OwnIPA.Candidate] = [:]
        for app in apps {
            own[app.id] = OwnIPA.pick(for: app.facts, installedAs: builds[app.bundleID],
                                      from: OwnIPA.candidates(for: app.bundleID, teamID: app.teamID,
                                                                signing: builds[app.bundleID]?.signing(of: app.facts),
                                                                in: library))
        }
        return own
    }

    /// How the apps no list names ask for JIT, from the code in the IPAs
    /// SideInstaller has of them. Only where Auto depends on it.
    private func codeRequests(of apps: [JITApp]) async -> [String: Set<JITRequest>] {
        let unknown = apps.filter {
            JITApps.knownProtocol(forName: $0.name) == nil && !LiveContainerFiles.isLiveContainer($0.bundleID)
        }
        guard JITDevice.preparesRegions, !unknown.isEmpty else { return [:] }
        let read = readIPAs
        let (found, all) = await Task.detached(priority: .userInitiated) {
            var found: [String: Set<JITRequest>] = [:]
            var all = read
            for (id, ipa) in Self.ownIPAs(of: unknown, in: IPALibrary.installable(),
                                          builds: InstalledBuildLedger.all()) {
                guard let content = ipa.content,
                      let requests = all[content] ?? IPALibrary.jitRequests(inIPA: ipa.url) else { continue }
                all[content] = requests
                found[id] = requests
            }
            return (found, all)
        }.value
        readIPAs = all
        for app in unknown {
            guard let requests = found[app.id] else { continue }
            let ways = requests.map { $0 == .universal ? "universal" : "legacy" }.sorted()
            engine.log("JIT: \(app.name)'s code has \(ways.isEmpty ? "no JIT request SideInstaller knows" : ways.joined(separator: " and ") + " JIT requests").")
        }
        return found
    }

    func mode(for app: JITApp) -> JITMode {
        modes[app.id].flatMap(JITMode.init(rawValue:)) ?? .automatic
    }

    func setMode(_ mode: JITMode, for app: JITApp) {
        modes[app.id] = mode == .automatic ? nil : mode.rawValue
        UserDefaults.standard.set(modes, forKey: Self.modesKey)
    }

    /// How JIT stays on for `app` here, with the mode picked for it.
    func jitProtocol(for app: JITApp) -> JITProtocol {
        jitProtocol(for: app, mode: mode(for: app))
    }

    private func jitProtocol(for app: JITApp, mode: JITMode) -> JITProtocol {
        JITApps.resolve(mode, appName: app.name, bundleID: app.bundleID,
                        preparesRegions: JITDevice.preparesRegions, requests: requests[app.id] ?? [],
                        scripts: scripts, ownScript: app.guest?.script.map {
                            JITScript(name: "LiveContainer's script for \(app.name)", text: $0, isLiveContainers: true)
                        })
    }

    // MARK: Scripts

    /// Keeps the scripts among `files`, saying which one can't be.
    func addScripts(_ files: [URL]) {
        lastError = nil
        for file in files {
            defer { Engine.discardInboxCopy(file) }
            do {
                // A script is small: anything far bigger isn't read at all.
                let size = try file.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
                let script = try JITScripts.add(size > JITScripts.largest ? Data() : Data(contentsOf: file),
                                                named: file.lastPathComponent)
                engine.log("JIT: imported the script \(script.name) (\(size) bytes).")
            } catch {
                lastError = Self.text(error)
                engine.log("⛔️ JIT: \(Self.text(error))")
            }
        }
        scripts = JITScripts.all()
    }

    /// Removes a script. The apps that had it go back to Auto.
    func removeScript(_ script: JITScript) {
        JITScripts.remove(script)
        scripts = JITScripts.all()
        modes = modes.filter { $0.value != JITMode.script(script.name).rawValue }
        UserDefaults.standard.set(modes, forKey: Self.modesKey)
        engine.log("JIT: removed the script \(script.name).")
    }

    // MARK: Home Screen icons

    /// Makes the profile with `app`'s icon and opens Safari on it.
    func makeHomeScreenIcon(for app: JITApp) {
        guard makingIconFor == nil, homeScreenProfile == nil else { return }
        makingIconFor = app.id
        lastError = nil
        Task {
            defer { makingIconFor = nil }
            let icon = await engine.appIcon(of: app).flatMap(UIImage.init(data:)) ?? UIImage(named: "JITLogo")
            let file = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).mobileconfig")
            do {
                let picture = icon.map { HomeScreenIcon.picture($0, bolt: UIColor(Theme.accent)) }
                try HomeScreenIcon.profile(for: app.id, name: app.name, picture: picture).write(to: file, options: .atomic)
                let share = try await LocalShare.open(file, named: LiveContainerInstall.fileName(app.name, as: "mobileconfig"),
                                                      kind: HomeScreenIcon.kind)
                homeScreenProfile = HomeScreenProfile(appName: app.name, file: file, share: share)
                engine.log("JIT: made a Home Screen icon for \(app.name).")
            } catch {
                try? FileManager.default.removeItem(at: file)
                lastError = Self.text(error)
                engine.log("⛔️ JIT: Home Screen icon: \(Self.text(error))")
            }
        }
    }

    /// Safari was closed: says what's left to do once it has the profile.
    func closeHomeScreenProfile() {
        guard let profile = homeScreenProfile else { return }
        homeScreenProfile = nil
        let taken = profile.share.progress.times > 0
        profile.close()
        engine.log("JIT: Safari \(taken ? "has" : "didn't take") the profile.")
        if taken {
            lastSuccess = L("In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.",
                            profile.appName)
        } else {
            lastError = L("Safari didn't take the profile. Try again, and tap Allow when Safari asks.")
        }
    }

    // MARK: Sessions

    /// Opens `app` under the debugger with JIT on: checks the link, mounts
    /// the developer disk image if it isn't, then starts the session.
    func enable(_ app: JITApp) {
        guard !isBusy else { return }
        guard !engine.isRunning else {
            lastError = ErrorHelp.explained(L("An install is already running. Wait for it to finish, then try again."))
            return
        }
        startingID = app.id
        Task {
            do {
                try await open(app, jitProtocol(for: app))
            } catch is CancellationError {
                engine.log("JIT: stopped before the session started.")
            } catch {
                let message = Self.text(error)
                lastError = message
                engine.log("⛔️ JIT: \(message)")
            }
        }
    }

    /// Gets ready and starts the session. Returns once it has its tunnel, and
    /// throws when it can't start. The caller has set `startingID`.
    private func open(_ app: JITApp, _ jitProtocol: JITProtocol) async throws {
        defer { startingID = nil }
        lastError = nil
        lastSuccess = nil
        engine.log("=== JIT: \(app.name) (\(app.shownBundleID)\(app.guest == nil ? "" : " in LiveContainer"), \(jitProtocol.logName)) ===")
        engine.log("JIT: this iPhone \(JITDevice.preparesRegions ? "needs JIT memory prepared by the debugger (TXM)" : "needs only the debugger's attach") (\(ProblemReport.sysctlString("hw.machine") ?? "?"), iOS \(ProcessInfo.processInfo.operatingSystemVersionString)).")
        try await MobileDataMode.shared.run(.jit) {
            try await getReady()
            // The session opens a tunnel of its own, which on mobile data
            // alone needs Airplane Mode.
            try await MobileDataMode.shared.prepareNewTunnel()
            // Stopped meanwhile (`stopOpeningFromLink`).
            try Task.checkCancellation()
            let deviceIP = engine.deviceHost
            let pairingFilePath = engine.pairingFilePath ?? PairingController.pairingFilePath()
            start(app, jitProtocol, deviceIP: deviceIP, pairingFilePath: pairingFilePath)
            startingID = nil
            // Airplane Mode stays on until the session's tunnel is up.
            await waitUntilConnected()
        }
    }

    // MARK: Shortcuts

    /// What a shortcut waits for: its session reaching the point where JIT is
    /// on, or ending before that, which can happen before it gets to wait.
    @MainActor
    private final class ShortcutRun {
        private var phase: JITSession.Phase?
        private var waiter: CheckedContinuation<JITSession.Phase, Never>?

        func tell(_ phase: JITSession.Phase) {
            self.phase = phase
            waiter?.resume(returning: phase)
            waiter = nil
        }

        func wait() async -> JITSession.Phase {
            if let phase { return phase }
            return await withCheckedContinuation { waiter = $0 }
        }
    }

    /// The apps a shortcut can pick, read afresh.
    func loadForShortcut() async throws {
        while isLoading { try await Task.sleep(for: .milliseconds(250)) }
        isLoading = true
        defer { isLoading = false }
        try await read(quiet: false)
    }

    /// The app with this `id`, read from the device when it isn't listed yet,
    /// once no other is being opened.
    private func appToOpen(_ id: String) async throws -> JITApp {
        try refuseWhileBusy()
        if app(withID: id) == nil { try await loadForShortcut() }
        guard let app = app(withID: id) else {
            throw EngineError.message(id.hasPrefix(JITApp.guestPrefix)
                ? L("LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.",
                    Self.shownBundleID(id))
                : L("%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.", id))
        }
        // Another may have started while the apps loaded.
        try refuseWhileBusy()
        return app
    }

    private static func shownBundleID(_ id: String) -> String {
        id.hasPrefix(JITApp.guestPrefix) ? String(id.dropFirst(JITApp.guestPrefix.count)) : id
    }

    /// Opens the app a Home Screen icon or another link names (its `id`) with
    /// JIT on, as Enable JIT does. Tapped again while it runs, the icon goes
    /// back to it.
    func openFromLink(_ id: String) {
        if let status, status.app.id == id, status.phase == .attached {
            session?.bringToFront()
            return
        }
        guard openingFromLink == nil else { return }
        lastError = nil
        lastSuccess = nil
        openingFromLink = app(withID: id)?.name ?? Self.shownBundleID(id)
        linkTask = Task {
            do {
                guard !engine.isRunning else {
                    throw EngineError.message(ErrorHelp.explained(L("An install is already running. Wait for it to finish, then try again.")))
                }
                let app = try await appToOpen(id)
                try Task.checkCancellation()
                openingFromLink = app.name
                startingID = app.id
                try await open(app, jitProtocol(for: app))
            } catch is CancellationError {
                openingFromLink = nil
                engine.log("JIT: stopped before the session started.")
            } catch {
                openingFromLink = nil
                lastError = Self.text(error)
                engine.log("⛔️ JIT: \(Self.text(error))")
            }
        }
    }

    /// Stops what `openFromLink` is opening, if it isn't open yet.
    func stopOpeningFromLink() {
        openingFromLink = nil
        linkTask?.cancel()
        downloadTask?.cancel()
        session?.quit()
    }

    /// Opens the app a shortcut picked (its `id`) with JIT on, and returns what
    /// to say about it once JIT is on. A session that goes on after that does
    /// so as one started on the page.
    func openForShortcut(_ id: String, mode: JITMode?) async throws -> String {
        let app = try await appToOpen(id)
        startingID = app.id
        let run = ShortcutRun()
        shortcutRun = run
        do {
            try await open(app, jitProtocol(for: app, mode: mode ?? self.mode(for: app)))
        } catch {
            shortcutRun = nil
            throw error
        }
        switch await run.wait() {
        case .ended(.failed(let message)):
            throw EngineError.message(message)
        case .ended(.appEnded):
            throw EngineError.message(L("%@ quit before JIT was on.", app.name))
        case .ended(.detached):
            return L("JIT is on for %@ until it quits.", app.name)
        default:
            return L("JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.",
                     app.name)
        }
    }

    private func refuseWhileBusy() throws {
        if let status { throw EngineError.message(L("JIT is on for %@ already. Quit it, then try again.", status.app.name)) }
        guard startingID == nil else { throw EngineError.message(L("JIT is being turned on for another app. Try again when it's done.")) }
    }

    private func app(withID id: String) -> JITApp? {
        (apps + (guests ?? [])).first { $0.id == id }
    }

    /// Returns once the session has its tunnel, or has ended.
    private func waitUntilConnected() async {
        guard let status, status.phase == .connecting else { return }
        await withCheckedContinuation { connectWaiters.append($0) }
    }

    /// Quits the app the session is attached to, which ends the session.
    func quit() {
        session?.quit()
    }

    /// Developer Mode, the pairing file, the device link, and the developer
    /// disk image, which debugserver comes with.
    private func getReady() async throws {
        try requireDeveloperMode()
        try await ensurePairingFile()
        if !DeveloperDiskImage.isDownloaded {
            try await MobileDataMode.shared.requireInternet(.diskImageDownload)
            try await downloadDiskImage()
        }
        // Mount progress goes to the activity log only.
        var lastLogged = -1
        try await engine.prepareDeveloperDiskImage { fraction in
            let step = Int(fraction * 4) * 25
            guard step > lastLogged else { return }
            lastLogged = step
            Engine.shared.log("DDI mount: \(step)%")
        }
    }

    private func downloadDiskImage() async throws {
        let download = DeveloperDiskImage.download { self.downloadProgress = $0 }
        downloadTask = download
        defer {
            downloadTask = nil
            downloadProgress = nil
        }
        try await withTaskCancellationHandler {
            try await download.value
        } onCancel: {
            download.cancel()
        }
    }

    /// Stops the disk image's download, and with it the app being opened.
    func cancelDownload() {
        downloadTask?.cancel()
    }

    private func requireDeveloperMode() throws {
        if Engine.developerModeIsOn == false {
            throw EngineError.message(ErrorHelp.explained(L("JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.")))
        }
    }

    /// Generates the pairing file when there's none, as the Pairing page's
    /// Generate button does and with the same popups, so JIT doesn't send
    /// anyone to that page first. Only iOS 27 on pairs with itself; below it,
    /// connecting reports the missing file as on every other page. Throws
    /// `CancellationError` when the popups are closed.
    private func ensurePairingFile() async throws {
        guard !engine.hasPairingFile, Engine.deviceCanSelfPair else { return }
        // Asked for before the pairing rather than after it: JIT can't go on
        // without them.
        try requireDeveloperMode()
        try await engine.ensureReachable()
        engine.log("JIT: no pairing file yet, so pairing this iPhone with itself …")
        isPairing = true
        defer { isPairing = false }
        try await PairingManager.shared.generateForPage()
        engine.log("JIT: pairing file ready.")
    }

    private func start(_ app: JITApp, _ jitProtocol: JITProtocol, deviceIP: String,
                       pairingFilePath: String) {
        status = Status(app: app, jitProtocol: jitProtocol)
        // Before the launch, which puts the app in front: what StikDebug
        // holds a debug session with (its DebugKeepAliveLease).
        keepAlive.startDebugSession()
        let id = UUID()
        let session = JITSession(bundleID: app.bundleID, guest: app.guest, name: app.name,
                                 jitProtocol: jitProtocol, deviceIP: deviceIP,
                                 pairingFilePath: pairingFilePath) { [weak self] event in
            guard let self, self.sessionID == id else { return }
            self.handle(event)
        }
        self.session = session
        sessionID = id
        session.start()
    }

    private func handle(_ event: JITSession.Event) {
        switch event {
        case .phase(let phase):
            if phase != .connecting {
                // Past the tunnel, one way or the other: Mobile Data Mode's
                // popups needn't wait for it any more.
                MobileDataMode.shared.dialEnded(opened: !phase.isEnded)
                connectWaiters.forEach { $0.resume() }
                connectWaiters.removeAll()
            }
            if phase == .attached || phase.isEnded { openingFromLink = nil }
            // Told once JIT is on, or when the session ended before it was.
            let run = phase == .attached || phase.isEnded ? shortcutRun : nil
            if case .ended(let outcome) = phase {
                end(outcome, quietly: run != nil)
            } else {
                status?.phase = phase
            }
            if let run {
                shortcutRun = nil
                run.tell(phase)
            }
        case .prepared(let bytes):
            status?.preparedBytes += bytes
        }
    }

    /// `quietly` when a shortcut says how it went.
    private func end(_ outcome: JITSession.Outcome, quietly: Bool) {
        let name = status?.app.name ?? ""
        keepAlive.stopDebugSession()
        session = nil
        sessionID = nil
        status = nil
        switch outcome {
        case .detached(let afterServing):
            if !quietly {
                lastSuccess = afterServing
                    ? L("%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.", name)
                    : L("JIT is on for %@ until it quits.", name)
            }
            engine.log("JIT: on for \(name).")
        case .appEnded:
            engine.log("JIT: session for \(name) ended.")
        case .failed(let message):
            if !quietly { lastError = message }
        }
    }

    private static func text(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? String(describing: error)
    }
}
