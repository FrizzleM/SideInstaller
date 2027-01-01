import Foundation
import JavaScriptCore

// MARK: - JIT scripts of the user's own
//
// StikDebug answers an app's JIT requests with a script in JavaScript, and an
// app it doesn't know can bring one of its own. SideInstaller answers the calls
// it knows in Swift (`JITProtocol`). Any other script runs here, in
// JavaScriptCore, with the functions StikDebug gives it (RunJSView.swift,
// JSDebugSupport.swift):
//
//     get_pid()                        the app's process ID
//     send_command(packet)             a packet to debugserver; its answer
//     prepare_memory_region(at, size)  readies a region for JIT; "OK"
//     log(text)                        a line in the activity log
//     hasTXM()                         whether regions have to be prepared here
//     resume_app()                     "OK": the app is in front already
//     take_screenshot(name)            says there are none
//
// A script attaches to the app by itself (`vAttach;<pid>`), and lets go of it by
// itself (`D`). As siboot runs them (device/jsjit.py).

/// One of those scripts.
struct JITScript: Hashable, Identifiable {
    /// Its file's name, "My Emu.js".
    let name: String
    let text: String
    /// True for the one an app has in LiveContainer's own settings.
    var isLiveContainers = false

    var id: String { name }

    /// What the JIT page calls it.
    var title: String { isLiveContainers ? L("LiveContainer's script") : name }

    /// Why it can't run, in JavaScript's own words; nil when it can. Asked
    /// before the app opens, which would wait for a script that never starts.
    var problem: String? {
        guard let context = JSContext(), let ref = context.jsGlobalContextRef,
              let source = JSStringCreateWithUTF8CString(text) else { return "no JavaScriptCore" }
        defer { JSStringRelease(source) }
        var error: JSValueRef?
        guard !JSCheckScriptSyntax(ref, source, nil, 1, &error) else { return nil }
        return error.flatMap { JSValue(jsValueRef: $0, in: context)?.toString() } ?? "SyntaxError"
    }
}

/// The scripts the user imported, a file each.
enum JITScripts {

    /// The most bytes a script may have.
    static let largest = 512 << 10

    static func all(in folder: URL = PrivateStore.jitScripts) -> [JITScript] {
        ((try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)) ?? [])
            .filter { $0.pathExtension.lowercased() == "js" }
            .compactMap { file in
                (try? String(contentsOf: file, encoding: .utf8)).map { JITScript(name: file.lastPathComponent, text: $0) }
            }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    /// Keeps a script, in place of the one with its name.
    @discardableResult
    static func add(_ data: Data, named file: String, in folder: URL = PrivateStore.jitScripts) throws -> JITScript {
        var text = String(data: data, encoding: .utf8) ?? ""
        if text.first == "\u{FEFF}" { text.removeFirst() }
        let script = JITScript(name: name(for: file), text: text)
        guard data.count <= largest, !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw EngineError.message(L("%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.", script.name))
        }
        if let problem = script.problem {
            throw EngineError.message(L("%@ isn't a script that can run: %@", script.name, String(problem.prefix(300))))
        }
        try Data(text.utf8).write(to: folder.appendingPathComponent(script.name), options: .atomic)
        return script
    }

    static func remove(_ script: JITScript, in folder: URL = PrivateStore.jitScripts) {
        try? FileManager.default.removeItem(at: folder.appendingPathComponent(script.name))
    }

    /// The name a file's script is kept under.
    static func name(for file: String) -> String {
        var base = (file as NSString).lastPathComponent
        if base.lowercased().hasSuffix(".js") { base.removeLast(3) }
        let plain = String(base.filter { $0.isLetter || $0.isNumber || " .-_".contains($0) }.prefix(60))
            .trimmingCharacters(in: CharacterSet(charactersIn: " .-"))
        return (plain.isEmpty ? "Script" : plain) + ".js"
    }
}

/// A script serving one app that was opened suspended. Runs on the thread
/// that calls `run`, and returns once the script is through.
final class JITScriptRun {

    /// What the script reaches the app with.
    struct Debugger {
        let pid: UInt64
        var preparesRegions = true
        /// Sends a packet and returns debugserver's answer. One that has the
        /// app go on (`resumes`) returns once it stops again.
        var send: (String) throws -> String?
        var prepare: (_ address: UInt64, _ size: UInt64) throws -> Void
        /// Called once the script has attached to the app.
        var attached: () -> Void = {}
        var log: (String) -> Void = { _ in }
    }

    /// How it went.
    struct End: Equatable {
        var didAttach = false
        /// The script let go of the app.
        var didLetGo = false
        var appEnded = false
        /// Why debugserver stopped answering.
        var lost: String?
        /// What the script stopped with, in JavaScript's own words.
        var error: String?
    }

    /// How many lines a script gets in the log.
    private static let mostLines = 300
    /// How long a script may go on once its app has ended.
    private static let secondsAfterApp: TimeInterval = 10

    private let script: JITScript
    private let debugger: Debugger
    private let context: JSContext?
    private var end = End()
    private var lines = 0
    private var appEndedAt: Date?

    init(_ script: JITScript, with debugger: Debugger) {
        self.script = script
        self.debugger = debugger
        context = JSContext()
    }

    /// True for a packet that has the app go on, so its answer comes when the
    /// app stops next.
    static func resumes(_ packet: String) -> Bool {
        ["c", "C", "s", "S", "vCont"].contains { packet.hasPrefix($0) } && !packet.hasPrefix("vCont?")
    }

    /// A number as a script writes one: a Number, a BigInt or "0x…".
    static func number(_ text: String) -> UInt64? {
        let text = text.trimmingCharacters(in: .whitespaces).lowercased()
        if text.hasPrefix("0x") { return UInt64(text.dropFirst(2), radix: 16) }
        if let whole = UInt64(text) { return whole }
        guard let value = Double(text), value >= 0, value < 0x1p64 else { return nil }
        return UInt64(value)
    }

    func run() -> End {
        guard let context else { return End(error: "no JavaScriptCore") }
        context.exceptionHandler = { [weak self] _, exception in
            self?.end.error = exception?.toString() ?? "unknown error"
        }
        define(in: context)
        stopWhenOver(context)
        context.evaluateScript(script.text, withSourceURL: URL(fileURLWithPath: "/" + script.name))
        // One that was stopped, or whose app or debugger went, didn't fail.
        if end.appEnded || end.lost != nil { end.error = nil }
        return end
    }

    // MARK: The functions

    private func define(in context: JSContext) {
        let getPID: @convention(block) () -> Double = { [debugger] in Double(debugger.pid) }
        let send: @convention(block) (JSValue?) -> JSValue? = { [unowned self] in send($0) }
        let prepare: @convention(block) (JSValue?, JSValue?) -> JSValue? = { [unowned self] in prepare($0, $1) }
        let log: @convention(block) (JSValue?) -> Void = { [unowned self] in log($0) }
        let hasTXM: @convention(block) () -> Bool = { [debugger] in debugger.preparesRegions }
        let resume: @convention(block) () -> String = { "OK" }
        let screenshot: @convention(block) () -> String = { "take_screenshot isn't in SideInstaller" }
        let functions: [(String, Any)] = [("get_pid", getPID), ("send_command", send), ("prepare_memory_region", prepare),
                                          ("log", log), ("hasTXM", hasTXM), ("resume_app", resume),
                                          ("take_screenshot", screenshot)]
        for (name, function) in functions { context.setObject(function, forKeyedSubscript: name as NSString) }
    }

    /// Throws `message` in the script.
    private func fail(_ message: String) -> JSValue? {
        guard let context else { return nil }
        context.exception = JSValue(newErrorFromMessage: message, in: context)
        return nil
    }

    private func send(_ value: JSValue?) -> JSValue? {
        guard let value, !value.isUndefined, !value.isNull, let packet = value.toString() else {
            return fail("Command should not be nil.")
        }
        if let lost = end.lost { return fail(lost) }
        let resumes = Self.resumes(packet)
        if resumes, end.appEnded {
            // One that has it go on again and again would never stop.
            appEndedAt = .distantPast
            return fail("the app has ended")
        }
        do {
            let answer = try debugger.send(packet) ?? ""
            let stop = GDBStopReply(answer)
            if packet.hasPrefix("vAttach"), case .signal? = stop?.reason {
                end.didAttach = true
                debugger.attached()
            }
            if packet == "D", answer == "OK" { end.didLetGo = true }
            switch stop?.reason {
            case .exited? where resumes, .killed? where resumes:
                end.appEnded = true
                appEndedAt = Date()
            default:
                break
            }
            return JSValue(object: answer, in: context)
        } catch {
            let reason = "debugserver is gone: \(JITSession.text(error))"
            end.lost = reason
            return fail(reason)
        }
    }

    private func prepare(_ address: JSValue?, _ size: JSValue?) -> JSValue? {
        guard let address = address?.toString().flatMap(Self.number), let size = size?.toString().flatMap(Self.number) else {
            return fail("prepare_memory_region needs an address and a size")
        }
        do {
            try debugger.prepare(address, size)
            return JSValue(object: "OK", in: context)
        } catch {
            let reason = "debugserver is gone: \(JITSession.text(error))"
            end.lost = reason
            return fail(reason)
        }
    }

    private func log(_ value: JSValue?) {
        lines += 1
        if lines <= Self.mostLines {
            debugger.log(String((value?.toString() ?? "").prefix(400)))
        } else if lines == Self.mostLines + 1 {
            debugger.log("says more, which isn't kept")
        }
    }

    // MARK: Stopping it

    /// True once there's nothing left for the script to do.
    fileprivate var isOver: Bool {
        end.lost != nil || appEndedAt.map { Date().timeIntervalSince($0) > Self.secondsAfterApp } ?? false
    }

    private typealias ShouldStop = @convention(c) (JSContextRef?, UnsafeMutableRawPointer?) -> Bool
    private typealias SetTimeLimit = @convention(c) (JSContextGroupRef?, Double, ShouldStop?, UnsafeMutableRawPointer?) -> Void

    /// JavaScriptCore's own way to stop a script that never ends
    /// (JSContextRefPrivate.h). Without it, such a script goes on until
    /// SideInstaller closes.
    private static let setTimeLimit: SetTimeLimit? = dlsym(UnsafeMutableRawPointer(bitPattern: -2),
                                                           "JSContextGroupSetExecutionTimeLimit")
        .map { unsafeBitCast($0, to: SetTimeLimit.self) }

    /// Asks each second the script computes whether it's over.
    private func stopWhenOver(_ context: JSContext) {
        guard let setTimeLimit = Self.setTimeLimit, let group = JSContextGetGroup(context.jsGlobalContextRef) else { return }
        setTimeLimit(group, 1, { _, run in
            run.map { Unmanaged<JITScriptRun>.fromOpaque($0).takeUnretainedValue().isOver } ?? true
        }, Unmanaged.passUnretained(self).toOpaque())
    }
}
