import Foundation
import Testing
@testable import SideInstaller

/// Reading and rewriting load commands, on headers built here byte by byte:
/// well-formed ones, and ones whose offsets and sizes point outside the file,
/// as an IPA or a tweak from anywhere can carry.
@Suite("Mach-O editor")
struct MachOEditorTests {

    private static let loadDylib: UInt32 = 0xC
    private static let loadWeakDylib: UInt32 = 0x8000_0018
    private static let cpuARM64: UInt32 = 0x0100_000C

    private func le32(_ value: UInt32) -> Data {
        Data((0..<4).map { UInt8(truncatingIfNeeded: value >> (8 * UInt32($0))) })
    }

    private func be32(_ value: UInt32) -> Data {
        Data(le32(value).reversed())
    }

    private func le64(_ value: UInt64) -> Data {
        le32(UInt32(truncatingIfNeeded: value)) + le32(UInt32(truncatingIfNeeded: value >> 32))
    }

    private func be64(_ value: UInt64) -> Data {
        Data(le64(value).reversed())
    }

    /// The parts one after the other.
    private func joined(_ parts: [Data]) -> Data {
        var all = Data()
        for part in parts { all.append(part) }
        return all
    }

    /// A dylib load command as the linker writes it: the name at 24, after
    /// the timestamp and the two versions, padded to 8 bytes.
    private func dylibCommand(_ name: String, cmd: UInt32 = MachOEditorTests.loadDylib,
                              timestamp: UInt32 = 2, current: UInt32 = 0x1_0000) -> Data {
        let text = Data(name.utf8) + Data([0])
        let size = (24 + text.count + 7) & ~7
        return joined([
            le32(cmd), le32(UInt32(size)), le32(24), le32(timestamp), le32(current), le32(0x1_0000),
            text, Data(count: size - 24 - text.count),
        ])
    }

    /// A segment with no sections whose data starts at `fileOffset`.
    private func segmentCommand(fileOffset: UInt64, fileSize: UInt64) -> Data {
        joined([
            le32(0x19), le32(72), Data("__TEXT".utf8), Data(count: 10),
            le64(0), le64(0x4000), le64(fileOffset), le64(fileSize),
            le32(5), le32(5), le32(0), le32(0),
        ])
    }

    /// A thin arm64 header in front of `commands`.
    private func header(_ commands: [Data], count: Int? = nil, size: Int? = nil) -> Data {
        let body = joined(commands)
        return joined([
            le32(0xFEED_FACF), le32(MachOEditorTests.cpuARM64), le32(0), le32(2),
            le32(UInt32(count ?? commands.count)), le32(UInt32(size ?? body.count)), le32(0), le32(0),
            body,
        ])
    }

    /// An executable loading `dylibs`, with `padding` empty bytes after its
    /// load commands and then 16 bytes of segment data.
    private func executable(loading dylibs: [String], padding: Int) -> Data {
        let loads = dylibs.map { dylibCommand($0) }
        let commandsSize = 72 + joined(loads).count
        let segment = segmentCommand(fileOffset: UInt64(32 + commandsSize + padding), fileSize: 16)
        return joined([header([segment] + loads), Data(count: padding), Data(repeating: 0xAB, count: 16)])
    }

    /// A fat header with one arm64 entry, 32-bit or 64-bit.
    private func fat32(offset: UInt32, size: UInt32) -> Data {
        joined([
            be32(0xCAFE_BABE), be32(1), be32(MachOEditorTests.cpuARM64), be32(0), be32(offset), be32(size), be32(0),
        ])
    }

    private func fat64(offset: UInt64, size: UInt64) -> Data {
        joined([
            be32(0xCAFE_BABF), be32(1), be32(MachOEditorTests.cpuARM64), be32(0), be64(offset), be64(size),
            be32(0), be32(0),
        ])
    }

    /// Writes `data` to a file of its own and removes it after `body`.
    private func withFile<T>(_ data: Data, _ body: (URL) throws -> T) throws -> T {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MachOEditor-\(UUID().uuidString)")
        try data.write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        return try body(url)
    }

    /// What the file holds now, nil when it can't be read.
    private func contents(of url: URL) -> Data? {
        try? Data(contentsOf: url)
    }

    // MARK: Reading

    @Test("The libraries of a well-formed header come out in load order")
    func listsDylibs() {
        let data = header([
            dylibCommand("/usr/lib/libSystem.B.dylib"),
            dylibCommand("@rpath/Weak.framework/Weak", cmd: MachOEditorTests.loadWeakDylib),
            dylibCommand("@executable_path/Frameworks/Tweak.dylib"),
        ])
        #expect(MachOEditor.dylibs(inHeader: data) == [
            "/usr/lib/libSystem.B.dylib", "@rpath/Weak.framework/Weak", "@executable_path/Frameworks/Tweak.dylib",
        ])
    }

    @Test("A header cut short lists nothing")
    func cutShort() {
        let whole = header([dylibCommand("/usr/lib/libSystem.B.dylib"), dylibCommand("/usr/lib/libc++.1.dylib")])
        #expect(MachOEditor.dylibs(inHeader: Data(whole.prefix(8))).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: Data(whole.prefix(31))).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: Data(whole.prefix(32))).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: Data(whole.dropLast(1))).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: Data()).isEmpty)
    }

    @Test("A command whose size runs past the end lists nothing")
    func commandPastTheEnd() {
        var command = dylibCommand("/usr/lib/libSystem.B.dylib")
        command.replaceSubrange(4..<8, with: le32(UInt32(command.count + 64)))
        #expect(MachOEditor.dylibs(inHeader: header([command])).isEmpty)

        var huge = dylibCommand("/usr/lib/libSystem.B.dylib")
        huge.replaceSubrange(4..<8, with: le32(0xFFFF_FFF8))
        #expect(MachOEditor.dylibs(inHeader: header([huge])).isEmpty)

        // More commands, or more bytes of them, than the header carries.
        let one = dylibCommand("/usr/lib/libSystem.B.dylib")
        #expect(MachOEditor.dylibs(inHeader: header([one], count: 2)).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: header([one], size: 0xFFFF_FFFF)).isEmpty)
    }

    @Test("A name offset outside its command leaves that library out")
    func nameOutsideCommand() {
        var command = dylibCommand("/usr/lib/libSystem.B.dylib")
        command.replaceSubrange(8..<12, with: le32(0xFFFF_FFFF))
        let data = header([command, dylibCommand("/usr/lib/libc++.1.dylib")])
        #expect(MachOEditor.dylibs(inHeader: data) == ["/usr/lib/libc++.1.dylib"])
    }

    @Test("A fat header's slice outside the bytes at hand lists nothing")
    func fatSliceOutside() {
        #expect(MachOEditor.dylibs(inHeader: fat32(offset: 0xFFFF_FFFF, size: 64)).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: fat64(offset: 0x8000_0000_0000_0000, size: 64)).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: fat64(offset: 0xFFFF_FFFF_FFFF_FFFF, size: 64)).isEmpty)
        #expect(MachOEditor.dylibs(inHeader: fat64(offset: 0x7FFF_FFFF_FFFF_FFFF, size: 64)).isEmpty)
    }

    // MARK: Fat files

    @Test("A 64-bit fat offset with the top bit set is no slice, in reading and in thinning")
    func fat64TopBit() throws {
        let data = fat64(offset: 0x8000_0000_0000_0000, size: 64) + Data(count: 64)
        try withFile(data) { url in
            #expect(MachOEditor.dylibs(of: url).isEmpty)
            #expect(MachOEditor.rpaths(of: url).isEmpty)
            #expect(!MachOEditor.isMachO(url))
            let thinning = try MachOEditor.thinToARM64(url)
            #expect(thinning == .noARM64)
            let changed = try MachOEditor.changeDylibPaths(in: url) { _ in "/elsewhere" }
            #expect(changed.isEmpty)
            #expect(contents(of: url) == data)
        }
    }

    @Test("A fat slice past the end of the file has nothing to read or edit")
    func fatSlicePastTheEnd() throws {
        for offset: UInt64 in [0x1000, 0x1_0000_0000, 0x7FFF_FFFF_FFFF_FFFF] {
            let data = fat64(offset: offset, size: 64) + Data(count: 64)
            try withFile(data) { url in
                #expect(MachOEditor.dylibs(of: url).isEmpty)
                let removed = try MachOEditor.removeDylibs(["/usr/lib/libSystem.B.dylib"], from: url)
                #expect(removed.isEmpty)
                #expect(contents(of: url) == data)
            }
        }
    }

    @Test("A header that says it has more commands than the file holds is left alone")
    func commandsPastTheFile() throws {
        let data = header([dylibCommand("/usr/lib/libSystem.B.dylib")], size: 0xFFFF_FFFF)
        try withFile(data) { url in
            #expect(MachOEditor.dylibs(of: url).isEmpty)
            let added = try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            #expect(!added)
            #expect(contents(of: url) == data)
        }
    }

    @Test("A fat entry whose offset plus size overflows has no arm64 slice to cut out")
    func fatOverflow() throws {
        let entries = [
            fat64(offset: 0x7FFF_FFFF_FFFF_FFF0, size: 0x100),
            fat64(offset: 48, size: 0x7FFF_FFFF_FFFF_FFFF),
            fat64(offset: 48, size: 0xFFFF_FFFF_FFFF_FFFF),
            fat64(offset: 0x1_0000_0000, size: 16),
            fat32(offset: 0xFFFF_FFFF, size: 0xFFFF_FFFF),
            fat32(offset: 28, size: 65),
        ]
        for entry in entries {
            let data = entry + Data(count: 64)
            try withFile(data) { url in
                let thinning = try MachOEditor.thinToARM64(url)
                #expect(thinning == .noARM64)
                #expect(contents(of: url) == data)
            }
        }
    }

    @Test("A fat file is cut down to its arm64 slice; a thin one is left alone")
    func thins() throws {
        let slice = executable(loading: ["/usr/lib/libSystem.B.dylib"], padding: 0)
        for fat in [fat32(offset: 28, size: UInt32(slice.count)) + slice,
                    fat64(offset: 40, size: UInt64(slice.count)) + slice] {
            try withFile(fat) { url in
                #expect(MachOEditor.dylibs(of: url) == ["/usr/lib/libSystem.B.dylib"])
                let thinning = try MachOEditor.thinToARM64(url)
                #expect(thinning == .thinned)
                #expect(contents(of: url) == slice)
            }
        }
        try withFile(slice) { url in
            let thinning = try MachOEditor.thinToARM64(url)
            #expect(thinning == .unchanged)
            #expect(contents(of: url) == slice)
        }
        // The magic alone, with no CPU type to read.
        try withFile(Data(slice.prefix(8))) { url in
            let thinning = try MachOEditor.thinToARM64(url)
            #expect(thinning == .noARM64)
        }
    }

    // MARK: Editing

    @Test("A dylib command too short for a timestamp and versions keeps its path")
    func shortDylibCommand() throws {
        // 20 bytes: the name straight after its offset, where the timestamp belongs.
        let short = joined([le32(MachOEditorTests.loadDylib), le32(20), le32(12), Data("/a/b.so".utf8), Data([0])])
        let data = header([short, dylibCommand("/usr/lib/libSystem.B.dylib")]) + Data(count: 64)
        try withFile(data) { url in
            #expect(MachOEditor.dylibs(of: url) == ["/a/b.so", "/usr/lib/libSystem.B.dylib"])
            let changed = try MachOEditor.changeDylibPaths(in: url) { $0 == "/a/b.so" ? "@rpath/b.so" : nil }
            #expect(changed.isEmpty)
            #expect(contents(of: url) == data)
        }
    }

    @Test("A changed path keeps the library's place, timestamp and versions")
    func changesPath() throws {
        let loads = [
            dylibCommand("/Library/Frameworks/CydiaSubstrate.framework/CydiaSubstrate",
                         timestamp: 7, current: 0x2_0304),
            dylibCommand("/usr/lib/libSystem.B.dylib"),
        ]
        let dataStart = 32 + 72 + loads[0].count + loads[1].count + 64
        let data = joined([
            header([segmentCommand(fileOffset: UInt64(dataStart), fileSize: 16)] + loads),
            Data(count: 64), Data(repeating: 0xAB, count: 16),
        ])
        try withFile(data) { url in
            let changed = try MachOEditor.changeDylibPaths(in: url) {
                $0.hasSuffix("CydiaSubstrate") ? "@rpath/CydiaSubstrate.framework/CydiaSubstrate" : nil
            }
            #expect(changed == ["/Library/Frameworks/CydiaSubstrate.framework/CydiaSubstrate"])
            #expect(MachOEditor.dylibs(of: url) == [
                "@rpath/CydiaSubstrate.framework/CydiaSubstrate", "/usr/lib/libSystem.B.dylib",
            ])
            let after = try Data(contentsOf: url)
            #expect(after.count == data.count)
            #expect(Data(after[116..<124]) == joined([le32(7), le32(0x2_0304)]))
            #expect(Data(after.suffix(16)) == Data(repeating: 0xAB, count: 16))
        }
    }

    @Test("A library added to the padding loads last, and removing it gives the file back")
    func addsAndRemoves() throws {
        let data = executable(loading: ["/usr/lib/libSystem.B.dylib", "/usr/lib/libc++.1.dylib"], padding: 128)
        try withFile(data) { url in
            let added = try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            #expect(added)
            #expect(MachOEditor.dylibs(of: url) == [
                "/usr/lib/libSystem.B.dylib", "/usr/lib/libc++.1.dylib", "@rpath/Tweak.dylib",
            ])
            let grown = try Data(contentsOf: url)
            #expect(grown.count == data.count)
            #expect(Data(grown.suffix(16)) == Data(repeating: 0xAB, count: 16))

            let again = try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            #expect(!again)
            #expect(contents(of: url) == grown)

            let rpath = try MachOEditor.addRPath("@executable_path/Frameworks", to: url)
            #expect(rpath)
            #expect(MachOEditor.rpaths(of: url) == ["@executable_path/Frameworks"])
            #expect(contents(of: url)?.count == data.count)
        }
        try withFile(data) { url in
            let added = try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            #expect(added)
            let removed = try MachOEditor.removeDylibs(["@rpath/Tweak.dylib", "@rpath/NotThere.dylib"], from: url)
            #expect(removed == ["@rpath/Tweak.dylib"])
            #expect(contents(of: url) == data)
        }
    }

    @Test("A library others follow keeps its place as a weak load of nothing")
    func removesFromTheMiddle() throws {
        let data = executable(loading: ["@rpath/Tweak.dylib", "/usr/lib/libSystem.B.dylib"], padding: 0)
        try withFile(data) { url in
            let removed = try MachOEditor.removeDylibs(["@rpath/Tweak.dylib"], from: url)
            #expect(removed == ["@rpath/Tweak.dylib"])
            #expect(MachOEditor.dylibs(of: url) == ["/-", "/usr/lib/libSystem.B.dylib"])
            let after = try Data(contentsOf: url)
            #expect(after.count == data.count)
            #expect(Data(after[104..<108]) == le32(MachOEditorTests.loadWeakDylib))
        }
    }

    /// dyld refuses a file that names a library twice ("duplicate linked
    /// dylib '/-'"), so no two may end up with the same path.
    @Test("Libraries that would end up with the same path each get their own")
    func noPathTwice() throws {
        let data = executable(loading: ["@rpath/A.dylib", "@rpath/One.dylib", "@rpath/B.dylib", "@rpath/Two.dylib",
                                        "/-", "/usr/lib/libSystem.B.dylib"], padding: 0)
        try withFile(data) { url in
            let removed = try MachOEditor.removeDylibs(["@rpath/One.dylib", "@rpath/Two.dylib"], from: url)
            #expect(removed == ["@rpath/One.dylib", "@rpath/Two.dylib"])
            #expect(MachOEditor.dylibs(of: url) == ["@rpath/A.dylib", "/./-", "@rpath/B.dylib", "/././-", "/-",
                                                    "/usr/lib/libSystem.B.dylib"])
            #expect(contents(of: url)?.count == data.count)
        }

        // A tweak that links Substrate and libhooker: ElleKit is both.
        let tweak = executable(loading: ["/usr/lib/libsubstrate.dylib", "/usr/lib/libhooker.dylib",
                                         "@rpath/Stays.dylib", "/old/Stays.dylib"], padding: 128)
        var asked: [String] = []
        try withFile(tweak) { url in
            _ = try MachOEditor.changeDylibPaths(in: url) { path in
                asked.append(path)
                return path.hasPrefix("/usr/lib/") ? "@rpath/Kit.dylib" : path == "/old/Stays.dylib" ? "@rpath/Stays.dylib" : nil
            }
            #expect(MachOEditor.dylibs(of: url) == ["@rpath/Kit.dylib", "@rpath/./Kit.dylib", "@rpath/Stays.dylib",
                                                    "@rpath/./Stays.dylib"])
        }
        #expect(asked.count == 4)
    }

    @Test("With no padding, or padding that isn't empty, there's no room for another library")
    func noRoom() throws {
        let tight = executable(loading: ["/usr/lib/libSystem.B.dylib"], padding: 0)
        try withFile(tight) { url in
            #expect(throws: MachOEditor.Failure.self) {
                try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            }
            #expect(contents(of: url) == tight)
        }

        var used = executable(loading: ["/usr/lib/libSystem.B.dylib"], padding: 128)
        let commandsEnd = 32 + 72 + 56
        used.replaceSubrange((commandsEnd + 8)..<(commandsEnd + 9), with: Data([1]))
        try withFile(used) { url in
            #expect(throws: MachOEditor.Failure.self) {
                try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            }
            #expect(contents(of: url) == used)
        }
    }

    @Test("A segment placed where no file reaches leaves no room, and no crash")
    func segmentOutOfReach() throws {
        let load = dylibCommand("/usr/lib/libSystem.B.dylib")
        let data = header([segmentCommand(fileOffset: 0xFFFF_FFFF_FFFF_FFF0, fileSize: 16), load]) + Data(count: 128)
        try withFile(data) { url in
            #expect(throws: MachOEditor.Failure.self) {
                try MachOEditor.addDylib("@rpath/Tweak.dylib", to: url)
            }
            #expect(contents(of: url) == data)
        }
    }
}
