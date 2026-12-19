import Foundation
import SwiftUI

/// An opt-in, download-only relay. The chosen file stays on this iPhone.
/// A trusted, user-operated HTTPS server forwards bounded chunks to a recipient.
@MainActor
final class PublicFileRelay: ObservableObject {
    @Published private(set) var link: URL?
    @Published private(set) var status = "Stopped"
    @Published private(set) var running = false
    private var socket: URLSessionWebSocketTask?
    private var session: URLSession?
    private var task: Task<Void, Never>?

    private struct Meta: Encodable { let name: String; let size: Int64 }
    private struct Message: Decodable { let type: String; let link: URL? }

    func start(base: String, secret: String, file: URL) {
        stop()
        guard var location = URLComponents(string: base.trimmingCharacters(in: .whitespacesAndNewlines)),
              location.scheme == "https", let host = location.host, !host.isEmpty,
              location.user == nil, location.password == nil, location.query == nil,
              location.fragment == nil, (location.path.isEmpty || location.path == "/"),
              secret.count >= 24, !secret.contains("\r"), !secret.contains("\n") else {
            status = "Enter a trusted HTTPS relay address and its access key."
            return
        }
        guard let count = try? file.resourceValues(forKeys: [.fileSizeKey]).fileSize else {
            status = "File unavailable."
            return
        }
        let port = location.port
        location.scheme = "wss"
        location.path = "/host"
        guard let url = location.url else { return }
        let config = URLSessionConfiguration.ephemeral
        config.httpShouldSetCookies = false
        config.urlCredentialStorage = nil
        config.timeoutIntervalForRequest = 30
        config.timeoutIntervalForResource = 3600
        let session = URLSession(configuration: config)
        var request = URLRequest(url: url)
        request.setValue("Bearer " + secret, forHTTPHeaderField: "Authorization")
        let socket = session.webSocketTask(with: request)
        socket.maximumMessageSize = 4096
        self.session = session
        self.socket = socket
        running = true
        status = "Connecting…"
        socket.resume()
        task = Task { @MainActor [weak self] in
            guard let self else { return }
            do {
                let metadata = try JSONEncoder().encode(Meta(name: String(file.lastPathComponent.prefix(100)), size: Int64(count)))
                try await socket.send(.string(String(decoding: metadata, as: UTF8.self)))
                let ready = try await self.message(socket)
                guard ready.type == "ready", let link = ready.link, link.scheme == "https",
                      link.host == host, link.port == port, link.user == nil, link.password == nil,
                      link.path.hasPrefix("/share/") else { throw URLError(.badServerResponse) }
                guard self.socket === socket else { return }
                self.link = link
                self.status = "Ready • one download at a time"
                while !Task.isCancelled {
                    let message = try await self.message(socket)
                    guard message.type == "download" else { throw URLError(.badServerResponse) }
                    self.status = "Sending…"
                    let handle = try FileHandle(forReadingFrom: file)
                    defer { try? handle.close() }
                    var remaining = Int64(count)
                    while remaining > 0 {
                        try Task.checkCancellation()
                        guard let chunk = try handle.read(upToCount: Int(min(65536, remaining))), !chunk.isEmpty else {
                            throw URLError(.cannotOpenFile)
                        }
                        try await socket.send(.data(chunk))
                        // End-to-end backpressure: wait for the guest write.
                        guard try await self.message(socket).type == "ack" else { throw URLError(.badServerResponse) }
                        remaining -= Int64(chunk.count)
                    }
                    try await socket.send(.string("{\"type\":\"done\"}"))
                    self.status = "Ready • download complete"
                }
            } catch {
                guard self.socket === socket else { return }
                self.stop()
                if !Task.isCancelled { self.status = "Relay disconnected. Start a new session." }
            }
        }
    }

    private func message(_ socket: URLSessionWebSocketTask) async throws -> Message {
        guard case .string(let text) = try await socket.receive() else { throw URLError(.badServerResponse) }
        return try JSONDecoder().decode(Message.self, from: Data(text.utf8))
    }

    func stop() {
        task?.cancel(); task = nil
        socket?.cancel(with: .goingAway, reason: nil); socket = nil
        session?.invalidateAndCancel(); session = nil
        running = false; link = nil; status = "Stopped"
    }
}
