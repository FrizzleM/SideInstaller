import Foundation

/// Reads and edits the load commands of an executable or library: enough to
/// list the libraries it loads, take some out, load new ones (tweaks), point
/// some at another path, and raise the SDK it reports. Thin and fat
/// (universal) files, 64-bit slices only, as every iOS app ships now.
///
/// Load commands sit between the header and the first section's data, and
/// only point at file offsets elsewhere, never at each other, so they can be
/// rewritten in place and grow into the padding the linker leaves after them.
enum MachOEditor {
    enum Failure: LocalizedError {
        /// The commands no longer fit before the file's first section.
        case noRoom(String)
        var errorDescription: String? {
            switch self {
            case .noRoom(let name):
                L("%@ has no room left for another library to load.", name)
            }
        }
    }

    private static let magic64: UInt32 = 0xFEED_FACF
    private static let fatMagic: UInt32 = 0xCAFE_BABE
    private static let fatMagic64: UInt32 = 0xCAFE_BABF
    private static let headerSize = 32

    private static let cpuTypeARM64: UInt32 = 0x0100_000C
    private static let cpuSubtypeARM64E: UInt32 = 2

    private static let lcSegment64: UInt32 = 0x19
    private static let lcUUID: UInt32 = 0x1B
    private static let lcLoadDylib: UInt32 = 0xC
    private static let lcLoadWeakDylib: UInt32 = 0x8000_0018
    private static let lcReexportDylib: UInt32 = 0x8000_001F
    private static let lcLazyLoadDylib: UInt32 = 0x20
    private static let lcLoadUpwardDylib: UInt32 = 0x8000_0023
    private static let lcRPath: UInt32 = 0x8000_001C
    private static let lcBuildVersion: UInt32 = 0x32
    private static let lcVersionMinIPhoneOS: UInt32 = 0x25

    private static let dylibCommands: Set<UInt32> = [
        lcLoadDylib, lcLoadWeakDylib, lcReexportDylib, lcLazyLoadDylib, lcLoadUpwardDylib,
    ]

    // MARK: Renewing

    /// Gives every slice of the file at `url` a new UUID, which tells one
    /// build of an executable from another.
    static func renewUUID(of url: URL) throws {
        try editSlices(of: url) { commands in
            var bytes = commands.bytes
            for command in commands.list where command.cmd == lcUUID && command.size >= 24 {
                let at = bytes.startIndex + command.offset + 8
                bytes.replaceSubrange(at..<(at + 16), with: withUnsafeBytes(of: UUID().uuid) { Data($0) })
            }
            return (bytes, commands.list.count)
        }
    }

    // MARK: Reading

    /// The libraries the first slice in `header` (the file's first bytes)
    /// loads, in load order. Empty when its load commands aren't all there.
    static func dylibs(inHeader header: Data) -> [String] {
        guard let slice = sliceOffsets(header).first,
              let commands = loadCommands(header, at: slice) else { return [] }
        return commands.list.compactMap { dylibName(commands: commands.bytes, at: $0.offset, cmd: $0.cmd) }
    }

    /// Where the first slice's code is in the file (its `__TEXT` segment), from
    /// the file's first bytes. Nil while its load commands aren't all there.
    static func code(inHeader header: Data) -> Range<Int>? {
        guard let slice = sliceOffsets(header).first,
              let commands = loadCommands(header, at: slice) else { return nil }
        for command in commands.list where command.cmd == lcSegment64 && command.size >= 72 {
            let at = commands.bytes.startIndex + command.offset
            guard commands.bytes[(at + 8)..<(at + 24)].prefix(while: { $0 != 0 }).elementsEqual("__TEXT".utf8),
                  let offset = Int(exactly: le64(commands.bytes, command.offset + 40)),
                  let size = Int(exactly: le64(commands.bytes, command.offset + 48)) else { continue }
            let (start, startOverflows) = slice.addingReportingOverflow(offset)
            let (end, endOverflows) = start.addingReportingOverflow(size)
            guard !startOverflows, !endOverflows else { return nil }
            return start..<end
        }
        return nil
    }

    /// The libraries the file at `url` loads, from its first slice.
    static func dylibs(of url: URL) -> [String] {
        guard let head = firstSlice(of: url) else { return [] }
        return dylibs(inHeader: head)
    }

    /// The run paths (`LC_RPATH`) of the file at `url`, from its first slice.
    static func rpaths(of url: URL) -> [String] {
        guard let head = firstSlice(of: url), let commands = loadCommands(head, at: 0) else { return [] }
        return commands.list.filter { $0.cmd == lcRPath }.compactMap {
            string(in: commands.bytes, command: $0, nameOffsetAt: 8)
        }
    }

    /// True when `url` is a 64-bit Mach-O, thin or fat.
    static func isMachO(_ url: URL) -> Bool {
        guard let handle = try? FileHandle(forReadingFrom: url) else { return false }
        defer { try? handle.close() }
        guard let start = try? handle.read(upToCount: 4096) else { return false }
        return !sliceOffsets(start).isEmpty
    }

    // MARK: Removing

    /// Stops every slice of the file at `url` loading the libraries in
    /// `names`; the file keeps its size. Returns the names it found.
    ///
    /// Symbols are bound to libraries by their place in the load order, so
    /// taking out one that others follow, as Feather (zsign) does, would bind
    /// theirs to the wrong library. Those at the end of the order, where tweaks
    /// are injected, are taken out; one further up becomes a weak load of a
    /// path that doesn't exist, which dyld skips, and keeps its place.
    static func removeDylibs(_ names: Set<String>, from url: URL) throws -> [String] {
        var found = Set<String>()
        try editSlices(of: url) { commands in
            let loads = commands.list.filter { dylibCommands.contains($0.cmd) }
            let named = loads.map { dylibName(commands: commands.bytes, at: $0.offset, cmd: $0.cmd) }
            // The longest run at the end of the load order that all goes.
            var trailing = 0
            while trailing < loads.count, let name = named[loads.count - 1 - trailing], names.contains(name) {
                trailing += 1
            }
            let dropped = Set(loads.suffix(trailing).map(\.offset))
            var out = Data(), kept = 0, changed = !dropped.isEmpty
            var taken = Set(named.compactMap { $0 }).subtracting(names)
            for command in commands.list {
                if dropped.contains(command.offset) { continue }
                var bytes = Data(commands.bytes[command.offset..<(command.offset + command.size)])
                if let name = dylibName(commands: commands.bytes, at: command.offset, cmd: command.cmd),
                   names.contains(name) {
                    bytes = dylibCommand(unlike(taken, missingPath), cmd: lcLoadWeakDylib)
                    taken.insert(unlike(taken, missingPath))
                    found.insert(name)
                    changed = true
                }
                out.append(bytes)
                kept += 1
            }
            for (load, name) in zip(loads, named) where dropped.contains(load.offset) {
                if let name { found.insert(name) }
            }
            return changed ? (out, kept) : nil
        }
        return names.filter(found.contains).sorted()
    }

    /// What a library kept in its place is pointed at: nothing is there.
    private static let missingPath = "/-"

    /// `path`, or another way to write it when it's `taken`: "/./-",
    /// "@rpath/./X.dylib". dyld refuses a file that names a library twice
    /// ("duplicate linked dylib"), once it's built with a recent SDK.
    private static func unlike(_ taken: Set<String>, _ path: String) -> String {
        var path = path
        while taken.contains(path), let slash = path.firstIndex(of: "/") {
            path.replaceSubrange(slash...slash, with: "/./")
        }
        return path
    }

    // MARK: Adding

    /// Makes every slice of the file at `url` load `path` as well, last in
    /// its load order, so no library already there changes place. Returns
    /// false when it already loaded it.
    @discardableResult
    static func addDylib(_ path: String, to url: URL) throws -> Bool {
        try append(command: { dylibCommand(path, cmd: lcLoadDylib) }, to: url) { commands in
            commands.list.contains { dylibName(commands: commands.bytes, at: $0.offset, cmd: $0.cmd) == path }
        }
    }

    /// Adds `path` to the run paths (`LC_RPATH`) of every slice of the file at
    /// `url`. Returns false when it had it.
    @discardableResult
    static func addRPath(_ path: String, to url: URL) throws -> Bool {
        try append(command: { rpathCommand(path) }, to: url) { commands in
            commands.list.contains { $0.cmd == lcRPath && string(in: commands.bytes, command: $0, nameOffsetAt: 8) == path }
        }
    }

    /// Points each library the file at `url` loads at a new path where `map`
    /// gives one, keeping its place in the load order. Returns the old paths
    /// it changed.
    static func changeDylibPaths(in url: URL, _ map: (String) -> String?) throws -> [String] {
        var changed = Set<String>()
        try editSlices(of: url) { commands in
            var out = Data(), touched = false
            // What each becomes, by its place, and the paths that stay: two
            // may become one, as Substrate and libhooker both become ElleKit.
            var becomes: [Int: String] = [:], taken = Set<String>()
            for command in commands.list {
                guard let name = dylibName(commands: commands.bytes, at: command.offset, cmd: command.cmd) else { continue }
                // One too short to hold a timestamp and versions is left as it is.
                if command.size >= 24, let new = map(name), new != name {
                    becomes[command.offset] = new
                } else {
                    taken.insert(name)
                }
            }
            for command in commands.list {
                let old = Data(commands.bytes[command.offset..<(command.offset + command.size)])
                if let name = dylibName(commands: commands.bytes, at: command.offset, cmd: command.cmd),
                   let new = becomes[command.offset].map({ unlike(taken, $0) }) {
                    taken.insert(new)
                    var bytes = dylibCommand(new, cmd: command.cmd)
                    // Keep its timestamp and versions.
                    bytes.replaceSubrange(12..<24, with: old[(old.startIndex + 12)..<(old.startIndex + 24)])
                    out.append(bytes)
                    changed.insert(name)
                    touched = true
                } else {
                    out.append(old)
                }
            }
            return touched ? (out, commands.list.count) : nil
        }
        return changed.sorted()
    }

    // MARK: SDK

    /// Raises the SDK version each slice reports to `major`.0 where it's lower.
    /// Returns true when anything changed.
    static func raiseSDK(of url: URL, toMajor major: UInt32) throws -> Bool {
        var changed = false
        let wanted = major << 16
        try editSlices(of: url) { commands in
            var bytes = commands.bytes
            var touched = false
            for command in commands.list {
                let at: Int
                switch command.cmd {
                case lcBuildVersion:       at = command.offset + 16   // platform, minos, then sdk
                case lcVersionMinIPhoneOS: at = command.offset + 12   // version, then sdk
                default: continue
                }
                guard at + 4 <= bytes.count, le32(bytes, at) < wanted else { continue }
                putLE32(&bytes, at, wanted)
                touched = true
            }
            guard touched else { return nil }
            changed = true
            return (bytes, commands.list.count)
        }
        return changed
    }

    // MARK: Architectures

    enum Thinning: Equatable {
        /// Already one arm64 slice.
        case unchanged
        /// Now just its arm64 slice.
        case thinned
        /// It has no arm64 slice: arm64e only, 32-bit, or not a Mach-O.
        case noARM64
    }

    /// Cuts a fat file down to its arm64 slice. An app's process is arm64, so
    /// that's the slice it loads; the others only add size, and an arm64e
    /// slice built with the old ABI makes iOS 26 refuse the whole file
    /// ("does not match fat header"), which Feather works around the same way.
    static func thinToARM64(_ url: URL) throws -> Thinning {
        let data = try Data(contentsOf: url, options: .mappedIfSafe)
        guard data.count >= 12 else { return .noARM64 }
        let first = be32(data, 0)
        if le32(data, 0) == magic64 {
            return isARM64(cpu: le32(data, 4), sub: le32(data, 8)) ? .unchanged : .noARM64
        }
        guard first == fatMagic || first == fatMagic64 else { return .noARM64 }
        let stride = first == fatMagic ? 20 : 32
        for i in 0..<min(Int(be32(data, 4)), 16) {
            let at = 8 + i * stride
            guard at + stride <= data.count, isARM64(cpu: be32(data, at), sub: be32(data, at + 4)) else { continue }
            let offset = first == fatMagic ? Int(be32(data, at + 8)) : Int(exactly: be64(data, at + 8))
            let size = first == fatMagic ? Int(be32(data, at + 12)) : Int(exactly: be64(data, at + 16))
            // The slice has to lie inside the file, whatever its header says.
            guard let offset, let size, offset <= data.count, size <= data.count - offset else { return .noARM64 }
            let slice = Data(data[(data.startIndex + offset)..<(data.startIndex + offset + size)])
            try slice.write(to: url, options: .atomic)
            return .thinned
        }
        return .noARM64
    }

    private static func isARM64(cpu: UInt32, sub: UInt32) -> Bool {
        cpu == cpuTypeARM64 && (sub & 0x00FF_FFFF) != cpuSubtypeARM64E
    }

    // MARK: Internals

    private struct Command { let cmd: UInt32; let offset: Int; let size: Int }
    private struct Commands { let bytes: Data; let list: [Command] }

    /// Where each slice starts: 0 for a thin file, the fat header's offsets
    /// otherwise. A 64-bit offset no file can have is left out, so every one
    /// returned is zero or more.
    private static func sliceOffsets(_ data: Data) -> [Int] {
        guard data.count >= 8 else { return [] }
        let first = be32(data, 0)
        if first == fatMagic || first == fatMagic64 {
            let count = Int(be32(data, 4))
            let stride = first == fatMagic ? 20 : 32
            return (0..<min(count, 16)).compactMap { i in
                let at = 8 + i * stride
                guard at + stride <= data.count else { return nil }
                return first == fatMagic ? Int(be32(data, at + 8)) : Int(exactly: be64(data, at + 8))
            }
        }
        return le32(data, 0) == magic64 ? [0] : []
    }

    /// The first slice's header and load commands, read from the file.
    private static func firstSlice(of url: URL) -> Data? {
        guard let handle = try? FileHandle(forReadingFrom: url) else { return nil }
        defer { try? handle.close() }
        guard let start = try? handle.read(upToCount: 4096), let slice = sliceOffsets(start).first,
              (try? handle.seek(toOffset: UInt64(slice))) != nil,
              let header = try? handle.read(upToCount: headerSize), header.count == headerSize,
              le32(header, 0) == magic64,
              let body = try? handle.read(upToCount: Int(le32(header, 20))) else { return nil }
        return header + body
    }

    /// A 64-bit slice's load commands, from `data` holding at least its header
    /// and commands from `offset`. Nil when it's not a 64-bit Mach-O or is cut short.
    private static func loadCommands(_ data: Data, at offset: Int) -> Commands? {
        guard offset >= 0, offset <= data.count - headerSize, le32(data, offset) == magic64 else { return nil }
        let count = Int(le32(data, offset + 16)), size = Int(le32(data, offset + 20))
        let start = offset + headerSize
        guard size <= data.count - start else { return nil }
        let bytes = Data(data[(data.startIndex + start)..<(data.startIndex + start + size)])
        var list: [Command] = [], at = 0
        for _ in 0..<count {
            guard at + 8 <= bytes.count else { return nil }
            let cmd = le32(bytes, at), cmdSize = Int(le32(bytes, at + 4))
            guard cmdSize >= 8, at + cmdSize <= bytes.count else { return nil }
            list.append(Command(cmd: cmd, offset: at, size: cmdSize))
            at += cmdSize
        }
        return Commands(bytes: bytes, list: list)
    }

    /// Where the slice's first section data starts, from its start: the load
    /// commands can grow up to there. Nil when no segment says.
    private static func firstDataOffset(_ commands: Commands) -> Int? {
        var first: Int?
        func consider(_ offset: Int) { if offset > 0 { first = min(first ?? offset, offset) } }
        for command in commands.list where command.cmd == lcSegment64 {
            let at = command.offset
            guard at + 72 <= commands.bytes.count else { continue }
            // A segment placed where no file reaches says nothing about the room.
            guard let fileOffset = Int(exactly: le64(commands.bytes, at + 40)),
                  let fileSize = Int(exactly: le64(commands.bytes, at + 48)) else { return nil }
            let sections = Int(le32(commands.bytes, at + 64))
            if sections == 0 {
                if fileSize > 0 { consider(fileOffset) }
                continue
            }
            for i in 0..<sections {
                let section = at + 72 + i * 80
                guard section + 80 <= at + command.size else { break }
                let type = le32(commands.bytes, section + 64) & 0xFF
                // Zero-fill sections take no room in the file.
                guard ![0x1, 0xC, 0x12].contains(type) else { continue }
                consider(Int(le32(commands.bytes, section + 48)))
            }
        }
        return first
    }

    private static func dylibName(commands: Data, at offset: Int, cmd: UInt32) -> String? {
        guard dylibCommands.contains(cmd), offset + 12 <= commands.count else { return nil }
        return string(in: commands, command: Command(cmd: cmd, offset: offset, size: Int(le32(commands, offset + 4))),
                      nameOffsetAt: 8)
    }

    /// The C string a command points at with the offset stored at `nameOffsetAt`.
    private static func string(in commands: Data, command: Command, nameOffsetAt field: Int) -> String? {
        let offset = command.offset, size = command.size
        guard offset + field + 4 <= commands.count, offset + size <= commands.count else { return nil }
        let nameAt = Int(le32(commands, offset + field))
        guard nameAt >= field + 4, nameAt < size else { return nil }
        let raw = commands[(commands.startIndex + offset + nameAt)..<(commands.startIndex + offset + size)]
        return String(data: Data(raw.prefix { $0 != 0 }), encoding: .utf8)
    }

    /// A dylib load command for `path`: header, timestamp, versions 1.0, then
    /// the name, padded to 8 bytes.
    private static func dylibCommand(_ path: String, cmd: UInt32) -> Data {
        let name = Data(path.utf8) + Data([0])
        let size = (24 + name.count + 7) & ~7
        var bytes = Data(count: size)
        putLE32(&bytes, 0, cmd)
        putLE32(&bytes, 4, UInt32(size))
        putLE32(&bytes, 8, 24)
        putLE32(&bytes, 12, 2)
        putLE32(&bytes, 16, 0x1_0000)
        putLE32(&bytes, 20, 0x1_0000)
        bytes.replaceSubrange(24..<(24 + name.count), with: name)
        return bytes
    }

    private static func rpathCommand(_ path: String) -> Data {
        let name = Data(path.utf8) + Data([0])
        let size = (12 + name.count + 7) & ~7
        var bytes = Data(count: size)
        putLE32(&bytes, 0, lcRPath)
        putLE32(&bytes, 4, UInt32(size))
        putLE32(&bytes, 8, 12)
        bytes.replaceSubrange(12..<(12 + name.count), with: name)
        return bytes
    }

    /// Appends the command `make` builds to every slice that `has` says lacks
    /// it. Returns true when any slice changed.
    private static func append(command make: () -> Data, to url: URL, unless has: (Commands) -> Bool) throws -> Bool {
        var changed = false
        try editSlices(of: url) { commands in
            guard !has(commands) else { return nil }
            changed = true
            return (commands.bytes + make(), commands.list.count + 1)
        }
        return changed
    }

    /// Calls `edit` with each slice's load commands; when it returns new ones
    /// and their count, writes them back in place. Shorter ones leave the rest
    /// of the old zero-filled; longer ones grow into the padding before the
    /// first section, and throw `noRoom` when that's too small.
    private static func editSlices(of url: URL, _ edit: (Commands) -> (Data, Int)?) throws {
        let handle = try FileHandle(forUpdating: url)
        defer { try? handle.close() }
        try handle.seek(toOffset: 0)
        guard let start = try handle.read(upToCount: 4096) else { return }
        for slice in sliceOffsets(start) {
            try handle.seek(toOffset: UInt64(slice))
            guard let header = try handle.read(upToCount: headerSize), header.count == headerSize,
                  le32(header, 0) == magic64 else { continue }
            let size = Int(le32(header, 20))
            guard let body = try handle.read(upToCount: size), body.count == size,
                  let commands = loadCommands(header + body, at: 0),
                  let (newBytes, newCount) = edit(commands) else { continue }
            if newBytes.count > size {
                guard let limit = firstDataOffset(commands), headerSize + newBytes.count <= limit else {
                    throw Failure.noRoom(url.lastPathComponent)
                }
                // The padding it grows into has to be empty.
                try handle.seek(toOffset: UInt64(slice + headerSize + size))
                let padding = try handle.read(upToCount: newBytes.count - size) ?? Data()
                guard padding.count == newBytes.count - size, padding.allSatisfy({ $0 == 0 }) else {
                    throw Failure.noRoom(url.lastPathComponent)
                }
            }
            var newHeader = header
            putLE32(&newHeader, 16, UInt32(newCount))
            putLE32(&newHeader, 20, UInt32(newBytes.count))
            try handle.seek(toOffset: UInt64(slice))
            try handle.write(contentsOf: newHeader + newBytes + Data(count: max(0, size - newBytes.count)))
        }
    }

    private static func le32(_ d: Data, _ at: Int) -> UInt32 {
        let i = d.startIndex + at
        return UInt32(d[i]) | UInt32(d[i + 1]) << 8 | UInt32(d[i + 2]) << 16 | UInt32(d[i + 3]) << 24
    }

    private static func le64(_ d: Data, _ at: Int) -> UInt64 {
        UInt64(le32(d, at)) | UInt64(le32(d, at + 4)) << 32
    }

    private static func be32(_ d: Data, _ at: Int) -> UInt32 {
        let i = d.startIndex + at
        return UInt32(d[i]) << 24 | UInt32(d[i + 1]) << 16 | UInt32(d[i + 2]) << 8 | UInt32(d[i + 3])
    }

    private static func be64(_ d: Data, _ at: Int) -> UInt64 {
        UInt64(be32(d, at)) << 32 | UInt64(be32(d, at + 4))
    }

    private static func putLE32(_ d: inout Data, _ at: Int, _ value: UInt32) {
        let i = d.startIndex + at
        for k in 0..<4 { d[i + k] = UInt8(truncatingIfNeeded: value >> (8 * UInt32(k))) }
    }
}
