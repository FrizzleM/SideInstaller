import SwiftUI
import UIKit
import Network
import Darwin
import UniformTypeIdentifiers
import CryptoKit

// Only public diagnostics APIs. No root privileges or access to other apps.
private enum UtilityInfo {
    static func bytes(_ n: UInt64) -> String {
        ByteCountFormatter.string(fromByteCount: Int64(clamping: n), countStyle: .memory)
    }
    static func duration(_ value: TimeInterval) -> String {
        let n = Int(max(0, value))
        return "\(n / 86400)d \(n / 3600 % 24)h \(n / 60 % 60)m"
    }
    static func addresses() -> [String] {
        var first: UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&first) == 0 else { return [] }
        defer { freeifaddrs(first) }
        var result: [String] = []
        var cursor = first
        while let item = cursor {
            let value = item.pointee
            cursor = value.ifa_next
            guard let addr = value.ifa_addr,
                  addr.pointee.sa_family == UInt8(AF_INET),
                  value.ifa_flags & UInt32(IFF_LOOPBACK) == 0,
                  value.ifa_flags & UInt32(IFF_UP) != 0 else { continue }
            var host = [CChar](repeating: 0, count: Int(NI_MAXHOST))
            if getnameinfo(addr, socklen_t(addr.pointee.sa_len), &host, socklen_t(host.count),
                           nil, 0, NI_NUMERICHOST) == 0 {
                result.append("\(String(cString: value.ifa_name)): \(String(cString: host))")
            }
        }
        return result.sorted()
    }
    static func wifiAddress() -> String? {
        addresses().first { $0.hasPrefix("en0: ") }.map { String($0.dropFirst(5)) }
    }
    static func dns(_ host: String) async -> String {
        guard !host.isEmpty, host.count <= 253,
              host.utf8.allSatisfy({ ($0 >= 48 && $0 <= 57) || ($0 >= 65 && $0 <= 90) || ($0 >= 97 && $0 <= 122) || [45,46,58].contains($0) })
        else { return "Enter a hostname or IP address." }
        return await Task.detached {
            var first: UnsafeMutablePointer<addrinfo>?
            let code = getaddrinfo(host, nil, nil, &first)
            guard code == 0 else { return String(cString: gai_strerror(code)) }
            defer { freeaddrinfo(first) }
            var output = Set<String>()
            var cursor = first
            while let item = cursor {
                let info = item.pointee
                cursor = info.ai_next
                guard let addr = info.ai_addr else { continue }
                var name = [CChar](repeating: 0, count: Int(NI_MAXHOST))
                if getnameinfo(addr, info.ai_addrlen, &name, socklen_t(name.count), nil, 0, NI_NUMERICHOST) == 0 {
                    output.insert(String(cString: name))
                }
            }
            return output.sorted().joined(separator: "\n")
        }.value
    }
    static func http(_ input: String) async -> String {
        guard let url = URL(string: input), url.scheme?.lowercased() == "https", url.host != nil,
              url.user == nil, url.password == nil else { return "Enter an HTTPS URL." }
        let config = URLSessionConfiguration.ephemeral
        config.timeoutIntervalForRequest = 10
        config.timeoutIntervalForResource = 15
        config.httpShouldSetCookies = false
        config.urlCredentialStorage = nil
        let session = URLSession(configuration: config)
        defer { session.finishTasksAndInvalidate() }
        var request = URLRequest(url: url)
        request.httpMethod = "HEAD"
        let start = Date()
        do {
            let (_, response) = try await session.data(for: request)
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            return "HTTP \(status) — \(Int(Date().timeIntervalSince(start) * 1000)) ms (request time, not ICMP ping)"
        } catch { return error.localizedDescription }
    }
    static func cpuTicks() -> [UInt32]? {
        var info = host_cpu_load_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<host_cpu_load_info_data_t>.size / MemoryLayout<integer_t>.size)
        let host = mach_host_self()
        defer { mach_port_deallocate(mach_task_self_, host) }
        let capacity = Int(count)
        let code = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: capacity) {
                host_statistics(host, HOST_CPU_LOAD_INFO, $0, &count)
            }
        }
        guard code == KERN_SUCCESS else { return nil }
        return [info.cpu_ticks.0, info.cpu_ticks.1, info.cpu_ticks.2, info.cpu_ticks.3]
    }
    static func cpuPercent(_ before: [UInt32], _ after: [UInt32]) -> Double? {
        let changes = zip(before, after).map { pair in UInt64(pair.1 &- pair.0) }
        guard changes.count == 4 else { return nil }
        let total = changes.reduce(0, +)
        guard total > 0 else { return nil }
        return Double(total - changes[2]) * 100 / Double(total)
    }
    static func appMemory() -> UInt64? {
        var info = mach_task_basic_info_data_t()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info_data_t>.size / MemoryLayout<integer_t>.size)
        let capacity = Int(count)
        let code = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: capacity) {
                task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count)
            }
        }
        return code == KERN_SUCCESS ? UInt64(info.resident_size) : nil
    }
}

struct UtilityDeviceView: View {
    @State private var previous: [UInt32]?
    @State private var cpu: Double?
    @State private var memory: UInt64?
    @State private var uptime = ProcessInfo.processInfo.systemUptime
    @State private var storage = "Unavailable"
    var body: some View {
        List {
            Section("Live monitoring") {
                LabeledContent("CPU usage", value: cpu.map { String(format: "%.1f%%", $0) } ?? "Unavailable")
                if let cpu { ProgressView(value: min(100, max(0, cpu)), total: 100) }
                LabeledContent("SideInstaller RAM", value: memory.map(UtilityInfo.bytes) ?? "Unavailable")
                LabeledContent("Physical RAM", value: UtilityInfo.bytes(ProcessInfo.processInfo.physicalMemory))
                LabeledContent("Free storage", value: storage)
                LabeledContent("Uptime", value: UtilityInfo.duration(uptime))
            }
            Section("Hardware") {
                LabeledContent("Device", value: UIDevice.current.model)
                LabeledContent("iOS", value: UIDevice.current.systemVersion)
                LabeledContent("Logical CPU cores", value: String(ProcessInfo.processInfo.processorCount))
                LabeledContent("Active CPU cores", value: String(ProcessInfo.processInfo.activeProcessorCount))
            }
            Text("CPU is sampled from host ticks when available. RAM usage refers to this app, not system-wide used RAM.").font(.footnote).foregroundStyle(.secondary)
        }
        .multiUtilityAppearance()
        .navigationTitle("Device monitor")
        .task {
            while !Task.isCancelled {
                if let ticks = UtilityInfo.cpuTicks() {
                    if let previous { cpu = UtilityInfo.cpuPercent(previous, ticks) }
                    previous = ticks
                } else { cpu = nil; previous = nil }
                memory = UtilityInfo.appMemory()
                uptime = ProcessInfo.processInfo.systemUptime
                if let values = try? URL(fileURLWithPath: NSHomeDirectory()).resourceValues(forKeys: [.volumeAvailableCapacityKey, .volumeTotalCapacityKey]),
                   let free = values.volumeAvailableCapacity, let total = values.volumeTotalCapacity {
                    storage = "\(UtilityInfo.bytes(UInt64(max(0, free)))) / \(UtilityInfo.bytes(UInt64(max(0, total))))"
                }
                do { try await Task.sleep(for: .seconds(1)) } catch { break }
            }
        }
    }
}

@MainActor
private enum UtilityBattery {
    static var state: String {
        switch UIDevice.current.batteryState {
        case .unknown: return "Unavailable"
        case .unplugged: return "Unplugged"
        case .charging: return "Charging"
        case .full: return "Full"
        @unknown default: return "Unavailable"
        }
    }
    static var level: String {
        let level = UIDevice.current.batteryLevel
        return level >= 0 ? "\(Int((level * 100).rounded()))%" : "Unavailable"
    }
    static var thermal: String {
        switch ProcessInfo.processInfo.thermalState {
        case .nominal: return "Normal"
        case .fair: return "Warm"
        case .serious: return "Elevated"
        case .critical: return "Critical"
        @unknown default: return "Unavailable"
        }
    }
}

struct UtilityBatteryView: View {
    @State private var enabledBefore = false
    var body: some View {
        TimelineView(.periodic(from: .now, by: 2)) { _ in
            List {
                Section("Battery") {
                    LabeledContent("Charge", value: UtilityBattery.level)
                    LabeledContent("Power state", value: UtilityBattery.state)
                    LabeledContent("Low Power Mode", value: ProcessInfo.processInfo.isLowPowerModeEnabled ? "On" : "Off")
                    LabeledContent("Thermal state", value: UtilityBattery.thermal)
                }
                Section("Power diagnostics") {
                    LabeledContent("Power source", value: UIDevice.current.batteryState == .unplugged ? "Battery" : UIDevice.current.batteryState == .unknown ? "Unknown" : "External power")
                    LabeledContent("System uptime", value: UtilityInfo.duration(ProcessInfo.processInfo.systemUptime))
                    LabeledContent("Active CPU cores", value: String(ProcessInfo.processInfo.activeProcessorCount))
                    Text("Check Settings > Battery > Battery Health for maximum capacity and, on supported models, cycle count. Exact battery temperature is not available through the public iOS battery API.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
        }
        .multiUtilityAppearance()
        .navigationTitle("Battery diagnostics")
        .onAppear { enabledBefore = UIDevice.current.isBatteryMonitoringEnabled; UIDevice.current.isBatteryMonitoringEnabled = true }
        .onDisappear { UIDevice.current.isBatteryMonitoringEnabled = enabledBefore }
    }
}

struct UtilityNetworkView: View {
    @State private var query = "apple.com"
    @State private var output = ""
    @State private var busy = false
    @State private var activeHTTP = false
    @State private var connection = "Checking…"
    @State private var monitor: NWPathMonitor?
    var body: some View {
        List {
            Section("Connection") {
                Text(connection)
                ForEach(UtilityInfo.addresses(), id: \.self) { Text($0).monospaced() }
            }
            Section("Diagnostics") {
                TextField("Hostname or HTTPS URL", text: $query)
                    .textInputAutocapitalization(.never).autocorrectionDisabled()
                SpatialProgressAction(title: "DNS lookup", working: busy && !activeHTTP, disabled: busy && activeHTTP) { run(false) }
                SpatialProgressAction(title: "HTTPS response time", working: busy && activeHTTP, disabled: busy && !activeHTTP) { run(true) }
                if !output.isEmpty { Text(output).monospaced().textSelection(.enabled) }
            }
        }
        .multiUtilityAppearance()
        .navigationTitle("Network tools")
        .onAppear {
            let m = NWPathMonitor()
            monitor = m
            m.pathUpdateHandler = { path in
                let status = path.status == .satisfied ? "Connected" : "Not connected"
                let type = path.usesInterfaceType(.wifi) ? "Wi-Fi" : path.usesInterfaceType(.cellular) ? "Cellular" : "Other"
                Task { @MainActor in connection = "\(status) • \(type)\(path.isExpensive ? " • Metered" : "")" }
            }
            m.start(queue: DispatchQueue(label: "multi.network.monitor"))
        }
        .onDisappear { monitor?.cancel(); monitor = nil }
    }
    private func run(_ http: Bool) {
        guard !busy else { return }
        activeHTTP = http
        busy = true
        let input = query.trimmingCharacters(in: .whitespacesAndNewlines)
        Task {
            output = http ? await UtilityInfo.http(input) : await UtilityInfo.dns(input)
            busy = false
        }
    }
}

// Small, explicitly enabled LAN-only utility. Never serves app Documents,
// pairing files, credentials or arbitrary filesystem paths. A random URL
// authorizes one selected file and one temporary incoming file per session.
@MainActor
final class UtilityLANServer: ObservableObject {
    static let web = UtilityLANServer()
    static let transfer = UtilityLANServer()
    static func handleScenePhase(_ phase: ScenePhase) {
        for server in [web, transfer] {
            if phase == .background || phase == .inactive { server.beginBackgroundAllowance() }
            else if phase == .active { server.endBackgroundAllowance() }
        }
    }
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid
    @Published private(set) var address: String?
    @Published private(set) var status = "Stopped"
    @Published private(set) var received: URL?
    private var listener: NWListener?
    private var clients: [UUID: NWConnection] = [:]
    private var token = ""
    private var outgoing: URL?
    private var outgoingSize: Int64 = 0
    private struct Incoming {
        let file: URL
        let handle: FileHandle
        var remaining: Int64
    }
    private var uploads: [UUID: Incoming] = [:]
    private var downloads: [UUID: FileHandle] = [:]
    private var activity: [UUID: Date] = [:]
    private var idleMonitor: Task<Void, Never>?
    private var outgoingName = "shared-file"
    private var preview = ""
    private var transferEnabled = false
    private let queue = DispatchQueue(label: "multi.lan.http")

    func start(html: String, file: URL?, transfers: Bool) {
        stop()
        guard let ip = UtilityInfo.wifiAddress() else { status = "Connect to a trusted Wi-Fi network first."; return }
        guard html.utf8.count <= 128 * 1024 else { status = "HTML exceeds 128 KB."; return }
        if let file {
            do {
                let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
                try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
                let copy = folder.appendingPathComponent(Self.safeName(file.lastPathComponent))
                do {
                    try FileManager.default.copyItem(at: file, to: copy)
                    outgoingSize = Int64(try copy.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0)
                    outgoing = copy
                    outgoingName = Self.safeName(file.lastPathComponent)
                } catch {
                    try? FileManager.default.removeItem(at: folder)
                    throw error
                }
            } catch { status = error.localizedDescription; return }
        }
        preview = html
        transferEnabled = transfers
        token = UUID().uuidString.replacingOccurrences(of: "-", with: "") + UUID().uuidString.replacingOccurrences(of: "-", with: "")
        do {
            let parameters = NWParameters.tcp
            parameters.requiredInterfaceType = .wifi
            let localEndpoint = NWEndpoint.hostPort(host: NWEndpoint.Host(ip), port: .any)
            parameters.requiredLocalEndpoint = localEndpoint
            let next = try NWListener(using: parameters)
            listener = next
            status = "Starting…"
            next.stateUpdateHandler = { [weak self, weak next] state in
                Task { @MainActor in
                    guard let self, let next, self.listener === next else { return }
                    switch state {
                    case .ready:
                        if let port = next.port {
                            self.address = "http://\(ip):\(port.rawValue)/\(self.token)/"
                            self.status = "Running on Wi-Fi"
                        }
                    case .failed(let error):
                        self.stop(); self.status = error.localizedDescription
                    default: break
                    }
                }
            }
            next.newConnectionHandler = { [weak self, weak next] connection in
                Task { @MainActor in
                    guard let self, let next, self.listener === next else { connection.cancel(); return }
                    self.accept(connection)
                }
            }
            next.start(queue: queue)
            idleMonitor = Task { @MainActor [weak self] in
                while !Task.isCancelled {
                    do { try await Task.sleep(for: .seconds(15)) } catch { return }
                    guard let self else { return }
                    for (id, date) in self.activity where Date().timeIntervalSince(date) > 60 { self.close(id) }
                }
            }
        } catch { stop(); status = error.localizedDescription }
    }
    private func beginBackgroundAllowance() {
        guard listener != nil, backgroundTask == .invalid else { return }
        backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "Local transfer session") { [weak self] in
            Task { @MainActor in
                guard let self else { return }
                self.stop()
                self.status = "iOS ended background execution. Start a new session."
            }
        }
    }
    private func endBackgroundAllowance() {
        let task = backgroundTask
        backgroundTask = .invalid
        if task != .invalid { UIApplication.shared.endBackgroundTask(task) }
    }
    func stop() {
        endBackgroundAllowance()
        listener?.cancel()
        listener = nil
        idleMonitor?.cancel()
        idleMonitor = nil
        for id in Array(clients.keys) { close(id) }
        address = nil
        token = ""
        if let outgoing { try? FileManager.default.removeItem(at: outgoing.deletingLastPathComponent()) }
        outgoing = nil
        outgoingSize = 0
        preview = ""
        transferEnabled = false
        status = "Stopped"
    }
    private func accept(_ connection: NWConnection) {
        guard clients.count < 4 else { connection.cancel(); return }
        let id = UUID()
        clients[id] = connection
        connection.start(queue: queue)
        activity[id] = Date()
        read(id, Data())
    }
    private func close(_ id: UUID) {
        clients.removeValue(forKey: id)?.cancel()
        activity.removeValue(forKey: id)
        if let upload = uploads.removeValue(forKey: id) {
            try? upload.handle.close()
            try? FileManager.default.removeItem(at: upload.file.deletingLastPathComponent())
        }
        if let handle = downloads.removeValue(forKey: id) { try? handle.close() }
    }
    private func read(_ id: UUID, _ buffer: Data) {
        guard let connection = clients[id] else { return }
        connection.receive(minimumIncompleteLength: 1, maximumLength: 65536) { [weak self] data, _, complete, error in
            Task { @MainActor in
                guard let self, self.clients[id] != nil else { return }
                if error != nil { self.close(id); return }
                self.activity[id] = Date()
                if self.uploads[id] != nil {
                    self.receiveUpload(id, data ?? Data(), complete: complete)
                    return
                }
                var all = buffer
                if let data { all.append(data) }
                if self.parse(id, all) { return }
                if complete { self.close(id) } else { self.read(id, all) }
            }
        }
    }
    // Returns true once a complete response was issued.
    private func parse(_ id: UUID, _ data: Data) -> Bool {
        let marker = Data([13,10,13,10])
        guard let end = data.range(of: marker) else {
            if data.count > 16384 { reply(id, "400 Bad Request"); return true }
            return false
        }
        guard end.lowerBound <= 16384,
              let header = String(data: data[..<end.lowerBound], encoding: .utf8) else { reply(id, "400 Bad Request"); return true }
        let lines = header.components(separatedBy: "\r\n")
        let request = lines[0].split(separator: " ")
        guard request.count == 3 else { reply(id, "400 Bad Request"); return true }
        let method = String(request[0]), path = String(request[1])
        let root = "/\(token)/"
        guard path == root || path == root + "preview" || path == root + "download" || path == root + "upload" else {
            reply(id, "404 Not Found"); return true
        }
        var headers: [String: String] = [:]
        for line in lines.dropFirst() {
            guard let colon = line.firstIndex(of: ":") else { reply(id, "400 Bad Request"); return true }
            let name = line[..<colon].lowercased()
            guard headers[name] == nil else { reply(id, "400 Bad Request"); return true }
            headers[name] = line[line.index(after: colon)...].trimmingCharacters(in: .whitespaces)
        }
        if headers["transfer-encoding"] != nil { reply(id, "400 Bad Request"); return true }
        if method == "GET" && path == root {
            let fileLink = outgoing == nil ? "" : "<p><a href=\"download\">Download selected file</a></p>"
            let form = transferEnabled ? "<p><input type=\"file\" id=\"f\"><button id=\"send\">Upload to iPhone</button></p><p id=\"msg\"></p><script>document.getElementById('send').onclick=async()=>{const f=document.getElementById('f').files[0];if(!f)return;try{const r=await fetch('upload',{method:'POST',headers:{'X-File-Name':encodeURIComponent(f.name)},body:f});document.getElementById('msg').textContent=await r.text();}catch(e){document.getElementById('msg').textContent='Transfer failed';}};</script>" : ""
            let body = "<!doctype html><html><meta name=\"viewport\" content=\"width=device-width\"><title>SideInstaller Multi</title><style>body{font:18px system-ui;max-width:42rem;margin:3rem auto;padding:1rem}button,input{margin:.5rem}</style><h1>SideInstaller Multi</h1><p>Local session. Keep this address private.</p><p><a href=\"preview\">Open local webpage</a></p>\(fileLink)\(form)</html>"
            reply(id, "200 OK", type: "text/html; charset=utf-8", body: Data(body.utf8))
        } else if method == "GET" && path == root + "preview" {
            reply(id, "200 OK", type: "text/html; charset=utf-8", body: Data(preview.utf8),
                  extra: "Content-Security-Policy: sandbox; default-src 'none'; style-src 'unsafe-inline'; img-src data:\r\n")
        } else if method == "GET" && path == root + "download", let outgoing {
            startDownload(id, file: outgoing)
        } else if method == "POST" && path == root + "upload" && transferEnabled {
            guard let length = headers["content-length"].flatMap(Int64.init), length >= 0,
                  let encodedName = headers["x-file-name"] else {
                reply(id, "400 Bad Request"); return true
            }
            guard received == nil, uploads.isEmpty else { reply(id, "409 Conflict", body: Data("Export or clear the previous received file first.".utf8)); return true }
            let fm = FileManager.default
            let folder = fm.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
            do {
                if let free = try fm.temporaryDirectory.resourceValues(forKeys: [.volumeAvailableCapacityKey]).volumeAvailableCapacity,
                   length > Int64(free) { reply(id, "507 Insufficient Storage"); return true }
                try fm.createDirectory(at: folder, withIntermediateDirectories: true)
                let destination = folder.appendingPathComponent(Self.safeName(encodedName.removingPercentEncoding ?? "received-file"))
                guard fm.createFile(atPath: destination.path, contents: nil, attributes: [.protectionKey: FileProtectionType.complete]) else { throw CocoaError(.fileWriteUnknown) }
                uploads[id] = Incoming(file: destination, handle: try FileHandle(forWritingTo: destination), remaining: length)
                receiveUpload(id, data.subdata(in: end.upperBound..<data.count), complete: false)
            } catch {
                try? fm.removeItem(at: folder)
                reply(id, "500 Internal Server Error")
            }
        } else { reply(id, "405 Method Not Allowed") }
        return true
    }
    // Stream uploads to disk and downloads in bounded 64 KiB chunks.
    // No fixed per-file cap; the device's available storage is the limit.
    private func receiveUpload(_ id: UUID, _ data: Data, complete: Bool) {
        guard var upload = uploads[id] else { return }
        guard Int64(data.count) <= upload.remaining else { close(id); return }
        do {
            try upload.handle.write(contentsOf: data)
            upload.remaining -= Int64(data.count)
            if upload.remaining == 0 {
                try upload.handle.close()
                uploads.removeValue(forKey: id)
                received = upload.file
                reply(id, "200 OK", body: Data("Received. Export the file from SideInstaller.".utf8))
            } else if complete { close(id) }
            else { uploads[id] = upload; read(id, Data()) }
        } catch { close(id) }
    }
    private func startDownload(_ id: UUID, file: URL) {
        guard let connection = clients[id] else { return }
        do { downloads[id] = try FileHandle(forReadingFrom: file) }
        catch { reply(id, "500 Internal Server Error"); return }
        let header = Data("HTTP/1.1 200 OK\r\nContent-Type: application/octet-stream\r\nContent-Length: \(outgoingSize)\r\nContent-Disposition: attachment; filename=\"\(outgoingName)\"\r\nConnection: close\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\n\r\n".utf8)
        connection.send(content: header, completion: .contentProcessed { [weak self] error in
            Task { @MainActor in
                if error != nil { self?.close(id) } else { self?.sendNextChunk(id) }
            }
        })
    }
    private func sendNextChunk(_ id: UUID) {
        guard let connection = clients[id], let handle = downloads[id] else { return }
        do {
            guard let data = try handle.read(upToCount: 65536), !data.isEmpty else { close(id); return }
            activity[id] = Date()
            connection.send(content: data, completion: .contentProcessed { [weak self] error in
                Task { @MainActor in
                    if error != nil { self?.close(id) } else { self?.sendNextChunk(id) }
                }
            })
        } catch { close(id) }
    }
    func clearReceived() {
        if let received { try? FileManager.default.removeItem(at: received.deletingLastPathComponent()) }
        received = nil
    }
    private static func safeName(_ input: String) -> String {
        let safe = String(input.prefix(100).map { char -> Character in
            char.isASCII && (char.isLetter || char.isNumber || ["-","_","."," "].contains(char)) ? char : "_"
        })
        return safe.isEmpty || safe == "." || safe == ".." ? "shared-file" : safe
    }
    private func reply(_ id: UUID, _ status: String, type: String = "text/plain; charset=utf-8",
                       body: Data = Data(), extra: String = "") {
        guard let connection = clients[id] else { return }
        var response = Data("HTTP/1.1 \(status)\r\nContent-Type: \(type)\r\nContent-Length: \(body.count)\r\nConnection: close\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nReferrer-Policy: no-referrer\r\n\(extra)\r\n".utf8)
        response.append(body)
        connection.send(content: response, completion: .contentProcessed { [weak self] _ in
            Task { @MainActor in self?.close(id) }
        })
    }
}

@MainActor
struct UtilityServerView: View {
    let transfers: Bool
    @ObservedObject private var server: UtilityLANServer
    init(transfers: Bool) {
        self.transfers = transfers
        _server = ObservedObject(wrappedValue: transfers ? UtilityLANServer.transfer : UtilityLANServer.web)
    }
    @State private var html = "<h1>Hello from my iPhone</h1>\n<p>Hosted by SideInstaller Multi.</p>"
    @State private var file: URL?
    @State private var picker = false
    @State private var error = ""
    @StateObject private var relay = PublicFileRelay()
    @State private var relayAddress = ""
    @State private var relaySecret = ""
    @Environment(\.scenePhase) private var phase
    var body: some View {
        List {
            Section("Local network") {
                Text("Use a trusted Wi-Fi network. HTTP is not encrypted; do not send private or sensitive files. The private session link grants access. You can switch apps briefly; iOS may suspend or end the server in the background. Keep SideInstaller open for long transfers.")
                    .font(.footnote).foregroundStyle(.secondary)
                Text(server.status)
                if let address = server.address {
                    Text(address).textSelection(.enabled).font(.footnote.monospaced())
                    SpatialCopyButton(title: "Copy link", value: address)
                    // Native Menu chooses its opening direction from this
                    // trigger and available space, including on iPad.
                    Menu {
                        ShareLink(item: address) { Label("Share session link", systemImage: "square.and.arrow.up") }
                        if let url = URL(string: address) {
                            Link(destination: url) { Label("Open in browser", systemImage: "safari") }
                        }
                    } label: {
                        Label("Session options", systemImage: "ellipsis.circle")
                            .frame(minHeight: SpatialMotion.touchTarget)
                    }
                    Button("Stop server", role: .destructive) { server.stop() }
                } else {
                    Button("Start server") { server.start(html: html, file: file, transfers: transfers) }
                }
            }
            if !transfers {
                Section("HTML page (static)") {
                    TextEditor(text: $html).font(.body.monospaced()).frame(minHeight: 180)
                        .disabled(server.address != nil)
                    Text("HTML and inline CSS are supported. Scripts and external resources are blocked.").font(.footnote)
                }
            } else {
                Section("Send a file") {
                    Button("Choose file") { picker = true }.disabled(server.address != nil || relay.running)
                    if let file { Text(file.lastPathComponent) }
                    if !error.isEmpty { Text(error).foregroundStyle(.red) }
                    Text("No fixed file-size limit. Transfers use available storage. Select only files you want to share.").font(.footnote)
                }
                Section("Public link (optional)") {
                    Text("Use only your trusted HTTPS relay. Anyone with the private link can download the selected file. No uploads are accepted. The link ends when the relay disconnects; keep this screen open. The relay operator can see the transfer.")
                        .font(.footnote).foregroundStyle(.secondary)
                    TextField("https://your-relay.example", text: $relayAddress)
                        .textContentType(.URL).textInputAutocapitalization(.never).autocorrectionDisabled()
                        .disabled(relay.running)
                    SecureField("Relay access key", text: $relaySecret).disabled(relay.running)
                    Text(relay.status).font(.footnote)
                    if let link = relay.link {
                        Text(link.absoluteString).textSelection(.enabled).font(.footnote.monospaced())
                        ShareLink(item: link) { Label("Share public link", systemImage: "square.and.arrow.up") }
                    }
                    if relay.running {
                        Button("Stop public sharing", role: .destructive) { relay.stop() }
                    } else {
                        Button("Create public link") {
                            if let file { relay.start(base: relayAddress, secret: relaySecret, file: file) }
                        }.disabled(file == nil || relayAddress.isEmpty || relaySecret.isEmpty)
                    }
                }
                Section("Received file") {
                    if let received = server.received {
                        Text(received.lastPathComponent)
                        ShareLink(item: received) { Label("Export received file", systemImage: "square.and.arrow.up") }
                        SpatialHoldConfirmation(title: "Clear received file",
                                                message: "Delete the received copy from this app?") { server.clearReceived() }
                            .id(received)
                    } else { Text("No file received") }
                }
            }
        }
        .multiUtilityAppearance()
        .navigationTitle(transfers ? "File transfer" : "Local web server")
        .fileImporter(isPresented: $picker, allowedContentTypes: [.data]) { result in
            do {
                let source = try result.get()
                let scoped = source.startAccessingSecurityScopedResource()
                defer { if scoped { source.stopAccessingSecurityScopedResource() } }
                let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
                try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
                let destination = folder.appendingPathComponent(source.lastPathComponent)
                try FileManager.default.copyItem(at: source, to: destination)
                if let file { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
                file = destination
                error = ""
            } catch let failure { error = failure.localizedDescription }
        }
        .onChange(of: phase) { _, next in
            if next == .background { relay.stop() }
        }
        .onDisappear {
            relay.stop()
            // The server owns a separate staged file until the user stops it.
            if let file { try? FileManager.default.removeItem(at: file.deletingLastPathComponent()) }
            file = nil
        }
    }
}

// A terminal-style command interpreter, intentionally not a system shell.
// Commands operate on public diagnostics or explicitly imported text only.
struct UtilityConsoleView: View {
    @State private var lines = ["SideInstaller Multi console", "Type help to list commands."]
    @State private var command = ""
    @State private var busy = false
    @State private var picker = false
    @State private var selectedText: String?
    @State private var selectedName: String?
    var body: some View {
        VStack(spacing: 8) {
            ScrollViewReader { proxy in
                ScrollView {
                    Text(lines.joined(separator: "\n")).font(.system(.footnote, design: .monospaced))
                        .foregroundStyle(.green).textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading).padding()
                    Color.clear.frame(height: 1).id("bottom")
                }
                .background(Color.black)
                .onChange(of: lines.count) { _, _ in proxy.scrollTo("bottom", anchor: .bottom) }
            }
            HStack {
                Text("$").font(.body.monospaced())
                TextField("Command", text: $command).font(.body.monospaced())
                    .textInputAutocapitalization(.never).autocorrectionDisabled()
                    .onSubmit(execute)
                Button("Run", action: execute).disabled(busy)
            }.padding(.horizontal)
            Button("Import text file") { picker = true }.padding(.bottom)
        }
        .navigationTitle("iOS Terminal")
        .toolbar { ToolbarItem(placement: .topBarTrailing) { AppReloadButton() } }
        .fileImporter(isPresented: $picker, allowedContentTypes: [.plainText]) { result in
            do {
                let url = try result.get()
                let access = url.startAccessingSecurityScopedResource()
                defer { if access { url.stopAccessingSecurityScopedResource() } }
                guard let size = try url.resourceValues(forKeys: [.fileSizeKey]).fileSize, size <= 65536 else {
                    append("Text files are limited to 64 KB."); return
                }
                selectedText = try String(contentsOf: url, encoding: .utf8)
                selectedName = url.lastPathComponent
                append("Imported \(url.lastPathComponent). Use cat or sha256.")
            } catch { append(error.localizedDescription) }
        }
    }
    private func append(_ value: String) {
        lines.append(value)
        if lines.count > 100 { lines.removeFirst(lines.count - 100) }
    }
    private func execute() {
        guard !busy else { return }
        let input = command.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !input.isEmpty else { return }
        command = ""
        append("$ \(input)")
        let parts = input.split(separator: " ", maxSplits: 1)
        let name = String(parts[0]).lowercased()
        let arg = parts.count > 1 ? String(parts[1]) : ""
        switch name {
        case "help": append("help, clear, echo TEXT, date, uptime, sysinfo, battery, ip, dns HOST, http HTTPS_URL, ls, cat, sha256")
        case "clear": lines = []
        case "echo": append(arg)
        case "date": append(Date().formatted())
        case "uptime": append(UtilityInfo.duration(ProcessInfo.processInfo.systemUptime))
        case "sysinfo": append("\(UIDevice.current.model) • iOS \(UIDevice.current.systemVersion) • \(UtilityInfo.bytes(ProcessInfo.processInfo.physicalMemory)) RAM")
        case "battery":
            let before = UIDevice.current.isBatteryMonitoringEnabled
            UIDevice.current.isBatteryMonitoringEnabled = true
            append("\(UtilityBattery.level) • \(UtilityBattery.state) • \(UtilityBattery.thermal)")
            UIDevice.current.isBatteryMonitoringEnabled = before
        case "ip": append(UtilityInfo.addresses().joined(separator: "\n"))
        case "ls": append(selectedName ?? "No imported text file.")
        case "cat": append(selectedText ?? "Import a text file first.")
        case "sha256":
            if let selectedText {
                append(SHA256.hash(data: Data(selectedText.utf8)).map { String(format: "%02x", $0) }.joined())
            } else { append("Import a text file first.") }
        case "dns", "http":
            busy = true
            Task { append(name == "dns" ? await UtilityInfo.dns(arg) : await UtilityInfo.http(arg)); busy = false }
        default: append("Unknown command. This is an iOS sandbox console, not a root shell. Type help.")
        }
    }
}

private extension View {
    func multiUtilityAppearance() -> some View {
        let isClassic = MultiAppearanceStore.shared.selection == .classic
        return scrollContentBackground(isClassic ? .automatic : .hidden)
            .background { if !isClassic { AppBackground() } }
            .toolbar { ToolbarItem(placement: .topBarTrailing) { AppReloadButton() } }
    }
}
