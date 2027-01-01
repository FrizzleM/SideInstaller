import Foundation
import Network

// MARK: - Handing a file to another app on this iPhone
//
// Some apps only take a file by an address they download it from: LiveContainer
// an IPA, Safari a configuration profile. So SideInstaller serves that one file
// from this iPhone's own address for as long as it takes, as siboot and
// BariStore do. Only apps on this iPhone can reach it, and only at a path
// nobody can guess.

/// One file served at an address of its own until it's closed.
final class LocalShare: @unchecked Sendable {

    /// How far the other app has got with it.
    struct Progress: Equatable, Sendable {
        /// How often it was asked for.
        var asked = 0
        /// The bytes sent since it was last asked for.
        var sent: Int64 = 0
        /// How often it went out whole.
        var times = 0
    }

    let url: URL
    let size: Int64
    private let file: URL
    private let path: String
    private let headers: [String: String]
    private let listener: NWListener
    private let queue: DispatchQueue
    private let lock = NSLock()
    private var state = Progress()
    private var connections: [ObjectIdentifier: NWConnection] = [:]

    var progress: Progress { lock.withLock { state } }

    /// Serves `file` as `name`, with `headers` besides the usual ones. Throws
    /// when the file can't be read or iOS gives no port.
    static func open(_ file: URL, named name: String, kind: String = "application/octet-stream",
                     headers: [String: String] = [:]) async throws -> LocalShare {
        let size = try FileManager.default.attributesOfItem(atPath: file.path)[.size] as? Int64 ?? 0
        let parameters = NWParameters.tcp
        // The loopback address alone: nothing outside this iPhone reaches it.
        parameters.requiredLocalEndpoint = .hostPort(host: .ipv4(.loopback), port: .any)
        let listener = try NWListener(using: parameters)
        let queue = DispatchQueue(label: "sideinstaller.localshare")
        let taken = Waiting<LocalShare>()
        listener.newConnectionHandler = { connection in
            taken.whenThere { $0.serve(connection) }
        }
        let port: NWEndpoint.Port = try await withCheckedThrowingContinuation { continuation in
            let answer = Once(continuation)
            listener.stateUpdateHandler = { state in
                switch state {
                case .ready:             answer.resume(listener.port.map(Result.success) ?? .failure(CocoaError(.fileReadUnknown)))
                case .failed(let error): answer.resume(.failure(error))
                case .cancelled:         answer.resume(.failure(CancellationError()))
                default:                 break
                }
            }
            listener.start(queue: queue)
        }
        let secret = (0..<16).map { _ in String(format: "%02x", UInt8.random(in: .min ... .max)) }.joined()
        let path = "/share/\(secret)/" + (name.addingPercentEncoding(withAllowedCharacters: .alphanumerics.union(.init(charactersIn: "-._"))) ?? "file")
        guard let url = URL(string: "http://127.0.0.1:\(port.rawValue)\(path)") else {
            listener.cancel()
            throw CocoaError(.fileReadUnknown)
        }
        let share = LocalShare(url: url, size: size, file: file, path: path,
                               headers: ["Content-Type": kind].merging(headers) { $1 }, listener: listener, queue: queue)
        taken.set(share)
        return share
    }

    private init(url: URL, size: Int64, file: URL, path: String, headers: [String: String],
                 listener: NWListener, queue: DispatchQueue) {
        (self.url, self.size, self.file, self.path, self.headers) = (url, size, file, path, headers)
        (self.listener, self.queue) = (listener, queue)
    }

    func close() {
        listener.cancel()
        let open = lock.withLock {
            defer { connections = [:] }
            return Array(connections.values)
        }
        open.forEach { $0.cancel() }
    }

    // MARK: Answering

    private func serve(_ connection: NWConnection) {
        lock.withLock { connections[ObjectIdentifier(connection)] = connection }
        connection.stateUpdateHandler = { [weak self, weak connection] state in
            guard let connection else { return }
            switch state {
            case .failed, .cancelled: self?.forget(connection)
            default:                  break
            }
        }
        connection.start(queue: queue)
        readRequest(connection, Data())
    }

    private func forget(_ connection: NWConnection) {
        lock.withLock { connections[ObjectIdentifier(connection)] = nil }
    }

    /// Reads until the blank line that ends a request.
    private func readRequest(_ connection: NWConnection, _ read: Data) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 16 << 10) { [weak self] data, _, isDone, error in
            guard let self else { return connection.cancel() }
            let read = read + (data ?? Data())
            if let end = read.range(of: Data("\r\n\r\n".utf8)) {
                answer(connection, String(decoding: read[..<end.lowerBound], as: UTF8.self))
            } else if isDone || error != nil || read.count > 64 << 10 {
                connection.cancel()
            } else {
                readRequest(connection, read)
            }
        }
    }

    private func answer(_ connection: NWConnection, _ request: String) {
        let first = request.prefix { !$0.isNewline }.split(separator: " ")
        guard first.count >= 2, first[0] == "GET" || first[0] == "HEAD", first[1] == path,
              let handle = try? FileHandle(forReadingFrom: file) else {
            return send(connection, "HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\nConnection: close\r\n\r\n") { connection.cancel() }
        }
        let head = "HTTP/1.1 200 OK\r\nContent-Length: \(size)\r\n"
            + headers.map { "\($0): \($1)\r\n" }.joined()
            + "Cache-Control: no-store\r\nConnection: close\r\n\r\n"
        guard first[0] == "GET" else { return send(connection, head) { connection.cancel() } }
        lock.withLock {
            state.asked += 1
            state.sent = 0
        }
        send(connection, head) { [weak self] in self?.sendPiece(connection, handle, sent: 0) }
    }

    private func send(_ connection: NWConnection, _ text: String, then: @escaping @Sendable () -> Void) {
        connection.send(content: Data(text.utf8), completion: .contentProcessed { error in
            if error == nil { then() } else { connection.cancel() }
        })
    }

    /// Half a megabyte at a time, each once the last has gone.
    private func sendPiece(_ connection: NWConnection, _ handle: FileHandle, sent: Int64) {
        guard let piece = try? handle.read(upToCount: 512 << 10), !piece.isEmpty else {
            try? handle.close()
            let whole = sent == size
            connection.send(content: nil, contentContext: .finalMessage, isComplete: true, completion: .contentProcessed { [weak self] error in
                if whole, error == nil { self?.lock.withLock { self?.state.times += 1 } }
                connection.cancel()
            })
            return
        }
        connection.send(content: piece, completion: .contentProcessed { [weak self] error in
            guard let self, error == nil else {
                try? handle.close()
                return connection.cancel()
            }
            let sent = sent + Int64(piece.count)
            self.lock.withLock { self.state.sent = sent }
            sendPiece(connection, handle, sent: sent)
        })
    }

    /// Hands a continuation its one answer.
    private final class Once<T: Sendable>: @unchecked Sendable {
        private let lock = NSLock()
        private var continuation: CheckedContinuation<T, Error>?
        init(_ continuation: CheckedContinuation<T, Error>) { self.continuation = continuation }
        func resume(_ result: Result<T, Error>) {
            let waiting = lock.withLock {
                defer { continuation = nil }
                return continuation
            }
            waiting?.resume(with: result)
        }
    }

    /// Something that's there a moment later, with what waits for it.
    private final class Waiting<T: AnyObject>: @unchecked Sendable {
        private let lock = NSLock()
        private weak var value: T?
        private var actions: [(T) -> Void] = []
        func set(_ value: T) {
            let waiting = lock.withLock {
                self.value = value
                defer { actions = [] }
                return actions
            }
            waiting.forEach { $0(value) }
        }
        func whenThere(_ action: @escaping (T) -> Void) {
            let there: T? = lock.withLock {
                if value == nil { actions.append(action) }
                return value
            }
            if let there { action(there) }
        }
    }
}
