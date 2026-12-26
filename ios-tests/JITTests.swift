import Foundation
import Testing
@testable import SideInstaller

@Suite("JIT: GDB remote protocol")
struct GDBRemoteTests {

    @Test("Packets are framed with the sum of their bytes")
    func framing() {
        // The two every GDB server sends and takes.
        #expect(GDBRemote.frame("OK") == "$OK#9a")
        #expect(GDBRemote.frame("c") == "$c#63")
        #expect(GDBRemote.pageWrite(at: 0x1_1804_c000) == GDBRemote.frame("M11804c000,1:69"))
    }

    @Test("Registers are 8 bytes in memory order")
    func littleEndian() {
        #expect(GDBRemote.littleEndianHex(0x1_0000_4000) == "0040000001000000")
        #expect(GDBRemote.littleEndianHex(0xE000_0069) == "690000e000000000")
        #expect(GDBRemote.littleEndianValue("0040000001000000") == 0x1_0000_4000)
        #expect(GDBRemote.littleEndianValue("a00d20d4") == 0xD420_0DA0)
        #expect(GDBRemote.littleEndianValue("FFFFFFFFFFFFFFFF") == .max)
        for value: UInt64 in [0, 1, 0xf00d, 0x1_6fdf_f2c0, .max] {
            #expect(GDBRemote.littleEndianValue(GDBRemote.littleEndianHex(value)) == value)
        }
        // Not whole bytes, too long, or not hex.
        #expect(GDBRemote.littleEndianValue("") == nil)
        #expect(GDBRemote.littleEndianValue("abc") == nil)
        #expect(GDBRemote.littleEndianValue("00112233445566778899") == nil)
        #expect(GDBRemote.littleEndianValue("E08x") == nil)
    }

    @Test("Breakpoints are told by their encoding")
    func breakpoints() {
        // brk #imm16 is 0xD4200000 with the immediate in bits 5–20.
        #expect(GDBRemote.brkImmediate(0xD43E_01A0) == 0xf00d)
        #expect(GDBRemote.brkImmediate(0xD420_0D20) == 0x69)
        #expect(GDBRemote.brkImmediate(0xD420_0E20) == 0x71)
        #expect(GDBRemote.brkImmediate(0xD420_0020) == 1)
        // nop, svc #0x80, and hlt #0, which differs from brk in bit 22 only.
        #expect(GDBRemote.brkImmediate(0xD503_201F) == nil)
        #expect(GDBRemote.brkImmediate(0xD400_1001) == nil)
        #expect(GDBRemote.brkImmediate(0xD440_0000) == nil)
    }

    @Test("Regions are prepared a 16 KB page at a time")
    func pages() {
        #expect(GDBRemote.pageCount(0) == 0)
        #expect(GDBRemote.pageCount(1) == 1)
        #expect(GDBRemote.pageCount(16_384) == 1)
        #expect(GDBRemote.pageCount(16_385) == 2)
        #expect(GDBRemote.pageCount(64 << 20) == 4096)
    }

    @Test("A stop at a breakpoint brings its thread and registers")
    func stopReply() throws {
        let reply = "T05thread:1a2b;name:MeloNX;threads:1a2b,1a2c;thread-pcs:4c3d000001000000;"
            + "00:0000000000000000;01:0000000004000000;10:0100000000000000;"
            + "20:4c3d000001000000;metype:6;mecount:2;medata:1;medata:f00d;reason:exception;"
        let stop = try #require(GDBStopReply(reply))
        #expect(stop.reason == .signal(5))
        #expect(stop.thread == "1a2b")
        #expect(stop.registers[0] == 0)
        #expect(stop.registers[1] == 0x4_0000_0000)
        #expect(stop.registers[16] == 1)
        #expect(stop.registers[GDBRemote.pc] == 0x1_0000_3d4c)
        // Words aren't registers, however they look.
        #expect(stop.registers.count == 4)
    }

    @Test("Quitting and being killed end the session; anything else isn't a stop")
    func otherReplies() {
        #expect(GDBStopReply("W00")?.reason == .exited(0))
        #expect(GDBStopReply("W01;process:1f4")?.reason == .exited(1))
        #expect(GDBStopReply("X09")?.reason == .killed(9))
        #expect(GDBStopReply("S11")?.reason == .signal(17))
        #expect(GDBStopReply("S11")?.thread == nil)
        #expect(GDBStopReply("OK") == nil)
        #expect(GDBStopReply("E08") == nil)
        #expect(GDBStopReply("") == nil)
        #expect(GDBStopReply("T") == nil)
    }
}

@Suite("JIT: devices and apps")
struct JITResolutionTests {

    @Test("Only TXM's chips need regions prepared, from iOS 26")
    func devices() {
        // Up to iOS 18, being debugged is enough everywhere.
        #expect(!JITDevice.preparesRegions(model: "iPhone17,1", osMajorVersion: 18))
        // iOS 26: A15 and M2 on.
        #expect(!JITDevice.preparesRegions(model: "iPhone13,2", osMajorVersion: 26))
        #expect(JITDevice.preparesRegions(model: "iPhone14,5", osMajorVersion: 26))
        #expect(JITDevice.preparesRegions(model: "iPhone17,3", osMajorVersion: 26))
        #expect(!JITDevice.preparesRegions(model: "iPad13,4", osMajorVersion: 26))
        #expect(JITDevice.preparesRegions(model: "iPad14,3", osMajorVersion: 26))
        // iOS 27: all but the A12Z iPad Pros.
        #expect(JITDevice.preparesRegions(model: "iPhone12,1", osMajorVersion: 27))
        #expect(!JITDevice.preparesRegions(model: "iPad8,9", osMajorVersion: 27))
        #expect(!JITDevice.preparesRegions(model: "iPad8,12", osMajorVersion: 27))
        #expect(JITDevice.preparesRegions(model: "iPad13,18", osMajorVersion: 27))
        // A model that won't parse goes by the iOS version.
        #expect(JITDevice.preparesRegions(model: "arm64", osMajorVersion: 27))
        #expect(!JITDevice.preparesRegions(model: "arm64", osMajorVersion: 26))
    }

    @Test("Auto gives known apps their own way, and the rest the universal calls")
    func automatic() {
        func resolve(_ name: String, txm: Bool = true) -> JITProtocol {
            JITApps.resolve(.automatic, appName: name, preparesRegions: txm)
        }
        #expect(resolve("MeloNX", txm: false) == .detach)
        #expect(resolve("UTM", txm: false) == .detach)
        #expect(resolve("MeloNX") == .universal)
        #expect(resolve("melocafe") == .universal)
        #expect(resolve("MeloCafé") == .universal)
        #expect(resolve("UTM") == .legacy(regions: 1))
        #expect(resolve("ARMSX2 iOS") == .legacy(regions: 1))
        #expect(resolve("maciOS") == .legacy(regions: 3))
        #expect(resolve("Geode") == .geode)
        #expect(resolve("Some new emulator") == .universal)
    }

    @Test("A mode picked for an app wins")
    func picked() {
        #expect(JITApps.resolve(.detach, appName: "MeloNX", preparesRegions: true) == .detach)
        #expect(JITApps.resolve(.universal, appName: "UTM", preparesRegions: false) == .universal)
        #expect(JITApps.resolve(.legacy, appName: "maciOS", preparesRegions: true) == .legacy(regions: 3))
        #expect(JITApps.resolve(.legacy, appName: "Other", preparesRegions: true) == .legacy(regions: 1))
        #expect(JITApps.resolve(.geode, appName: "Other", preparesRegions: false) == .geode)
        #expect(!JITProtocol.detach.staysAttached)
        #expect(JITProtocol.legacy(regions: 1).staysAttached)
    }

    @Test("The search looks in names and bundle IDs, whatever the case and accents")
    func search() throws {
        let app = try #require(JITApp(plist: [
            "CFBundleIdentifier": "com.example.emu",
            "CFBundleDisplayName": "Émulateur",
            "Entitlements": ["get-task-allow": true],
        ]))
        for query in ["", "  ", "émul", "EMUL", " example.EMU "] {
            #expect(app.matches(query), "\(query)")
        }
        #expect(!app.matches("dolphin"))
    }

    @Test("Only apps signed with get-task-allow are listed")
    func debuggableApps() throws {
        let app = try #require(JITApp(plist: [
            "CFBundleIdentifier": "com.example.emu",
            "CFBundleDisplayName": "Emu",
            "CFBundleShortVersionString": "1.2",
            "Entitlements": ["get-task-allow": true, "application-identifier": "TEAM.com.example.emu"],
        ]))
        #expect(app.name == "Emu")
        #expect(app.version == "1.2")
        // Its bundle name, then its bundle ID, when it has no display name.
        #expect(JITApp(plist: ["CFBundleIdentifier": "a.b", "CFBundleName": "B",
                               "Entitlements": ["get-task-allow": true]])?.name == "B")
        #expect(JITApp(plist: ["CFBundleIdentifier": "a.b",
                               "Entitlements": ["get-task-allow": true]])?.name == "a.b")
        // App Store and system apps can't be debugged.
        #expect(JITApp(plist: ["CFBundleIdentifier": "a.b",
                               "Entitlements": ["get-task-allow": false]]) == nil)
        #expect(JITApp(plist: ["CFBundleIdentifier": "a.b", "Entitlements": [String: Any]()]) == nil)
        #expect(JITApp(plist: ["CFBundleIdentifier": "a.b"]) == nil)
    }
}

/// What Auto goes by for an app no list names: the breakpoints in its code.
@Suite("JIT: requests in an app's code")
struct JITCodeScanTests {

    private func le32(_ value: UInt32) -> Data {
        Data((0..<4).map { UInt8(truncatingIfNeeded: value >> (8 * UInt32($0))) })
    }

    private func le64(_ value: UInt64) -> Data {
        le32(UInt32(truncatingIfNeeded: value)) + le32(UInt32(truncatingIfNeeded: value >> 32))
    }

    private func be32(_ value: UInt32) -> Data { Data(le32(value).reversed()) }

    /// A thin arm64 executable: `__TEXT` from its first byte to `code`'s end,
    /// `code` starting at 0x4000, then `after` in no segment.
    private func executable(code: Data, after: Data = Data()) -> Data {
        let size = UInt64(0x4000 + code.count)
        var segment = le32(0x19) + le32(72)
        segment += Data("__TEXT".utf8) + Data(count: 10)
        segment += le64(0) + le64(size) + le64(0) + le64(size)
        segment += le32(5) + le32(5) + le32(0) + le32(0)
        var file = le32(0xFEED_FACF) + le32(0x0100_000C) + le32(0)
        file += le32(2) + le32(1) + le32(UInt32(segment.count)) + le32(0) + le32(0)
        file += segment
        file += Data(count: 0x4000 - file.count)
        return file + code + after
    }

    /// `count` instructions that ask for nothing (`nop`).
    private func nops(_ count: Int) -> Data {
        var data = Data(capacity: count * 4)
        for _ in 0..<count { data += [0x1F, 0x20, 0x03, 0xD5] }
        return data
    }

    private func scan(_ file: Data, piece: Int) -> Set<JITRequest> {
        var scan = JITCodeScan()
        var at = 0
        while at < file.count, scan.take(Data(file[at..<min(at + piece, file.count)])) { at += piece }
        return scan.found
    }

    @Test("The breakpoints are the ones StikDebug's scripts answer")
    func instructions() {
        #expect(le32(JITRequest.universal.instruction) == Data([0xA0, 0x01, 0x3E, 0xD4]))
        #expect(le32(JITRequest.legacy.instruction) == Data([0x20, 0x0D, 0x20, 0xD4]))
        for request in JITRequest.allCases {
            #expect(GDBRemote.brkImmediate(request.instruction) == request.rawValue)
        }
    }

    @Test("Found however the file is cut into pieces", arguments: [1, 7, 33, 4096, 0x4003, 1 << 20])
    func pieces(piece: Int) {
        let universal = le32(JITRequest.universal.instruction), legacy = le32(JITRequest.legacy.instruction)
        #expect(scan(executable(code: nops(9) + universal + nops(9)), piece: piece) == [.universal])
        #expect(scan(executable(code: nops(9) + legacy), piece: piece) == [.legacy])
        #expect(scan(executable(code: universal + nops(5) + legacy), piece: piece) == [.universal, .legacy])
        #expect(scan(executable(code: nops(20)), piece: piece).isEmpty)
    }

    @Test("Only whole instructions in the code count")
    func elsewhere() {
        let legacy = le32(JITRequest.legacy.instruction)
        // The same bytes across two instructions, and past the code's end.
        #expect(scan(executable(code: Data([0, 0]) + legacy + Data([0, 0])), piece: 4096).isEmpty)
        #expect(scan(executable(code: nops(4), after: legacy), piece: 4096).isEmpty)
        // A file that isn't an executable is given up on.
        #expect(scan(Data(repeating: 0x41, count: 9 << 20), piece: 1 << 20).isEmpty)
    }

    @Test("A universal executable's first slice is the one read")
    func fat() {
        let slice = executable(code: nops(3) + le32(JITRequest.legacy.instruction))
        var file = be32(0xCAFE_BABE) + be32(1)
        file += be32(0x0100_000C) + be32(0) + be32(0x4000) + be32(UInt32(slice.count)) + be32(14)
        file += Data(count: 0x4000 - file.count)
        #expect(scan(file + slice, piece: 5000) == [.legacy])
    }

    @Test("An app's executable is found in its IPA, stored or compressed")
    func ipa() throws {
        let folder = FileManager.default.temporaryDirectory
            .appendingPathComponent("JITCode-\(UUID().uuidString)", isDirectory: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        let app = folder.appendingPathComponent("Payload/Emu.app", isDirectory: true)
        try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
        let info = try PropertyListSerialization.data(
            fromPropertyList: ["CFBundleIdentifier": "com.example.emu", "CFBundleExecutable": "Emu"],
            format: .xml, options: 0)
        // Past the megabyte that's read at a time, with the request near its end.
        let executable = executable(code: nops(700_000) + le32(JITRequest.legacy.instruction) + nops(3))
        try info.write(to: app.appendingPathComponent("Info.plist"))
        try executable.write(to: app.appendingPathComponent("Emu"))

        let stored = folder.appendingPathComponent("stored.ipa")
        try storedZip([("Payload/Emu.app/Info.plist", info), ("Payload/Emu.app/Emu", executable)]).write(to: stored)
        #expect(IPALibrary.jitRequests(inIPA: stored) == [.legacy])

        // The archive iOS itself makes of the folder is compressed.
        let compressed = folder.appendingPathComponent("compressed.ipa")
        var coordination: NSError?
        NSFileCoordinator().coordinate(readingItemAt: folder.appendingPathComponent("Payload"),
                                       options: .forUploading, error: &coordination) { zip in
            try? FileManager.default.copyItem(at: zip, to: compressed)
        }
        #expect(coordination == nil)
        let size = try #require(try compressed.resourceValues(forKeys: [.fileSizeKey]).fileSize)
        #expect(size < executable.count / 4)
        #expect(IPALibrary.jitRequests(inIPA: compressed) == [.legacy])
        #expect(IPALibrary.jitRequests(inIPA: folder.appendingPathComponent("none.ipa")) == nil)
    }

    @Test("A fork's code is read from its own IPA, never from the original's")
    func forkIsReadFromItsOwn() throws {
        let folder = FileManager.default.temporaryDirectory
            .appendingPathComponent("JITFork-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        func plist(_ version: String) -> [String: Any] {
            ["CFBundleIdentifier": "com.example.emu", "CFBundleName": "Emu", "CFBundleExecutable": "Emu",
             "CFBundleShortVersionString": version, "CFBundleVersion": "1"]
        }
        func ipa(_ name: String, _ version: String,
                 _ request: JITRequest) throws -> (entry: IPALibrary.Entry, info: IPALibrary.AppInfo) {
            let url = folder.appendingPathComponent(name)
            let info = try PropertyListSerialization.data(fromPropertyList: plist(version), format: .xml, options: 0)
            try storedZip([("Payload/Emu.app/Info.plist", info),
                           ("Payload/Emu.app/Emu", executable(code: nops(4) + le32(request.instruction)))]).write(to: url)
            return (IPALibrary.Entry(source: .custom, channel: .stable, url: url, size: 0, modified: nil,
                                     isImported: true, version: nil),
                    try #require(IPALibrary.appInfo(at: url)))
        }
        let fork = try ipa("Fork.ipa", "1.2", .legacy)
        // Newer, so it's listed first; and one that says it's the same version.
        let original = try ipa("Emu.ipa", "1.3", .universal)
        let twin = try ipa("Twin.ipa", "1.2", .universal)
        var device = plist("1.2")
        device["CFBundleIdentifier"] = "com.example.emu.ABCDE12345"
        device["Entitlements"] = ["get-task-allow": true, "com.apple.developer.team-identifier": "ABCDE12345"]
        let app = try #require(JITApp(plist: device))
        func requests(_ library: [(entry: IPALibrary.Entry, info: IPALibrary.AppInfo)],
                      noted: Bool) -> Set<JITRequest>? {
            let build = InstalledBuild(ipa: IPALibrary.contentID(of: fork.entry.url), line: nil, facts: app.facts)
            return JITManager.ownIPAs(of: [app], in: library, builds: noted ? [app.bundleID: build] : [:])[app.id]
                .flatMap { IPALibrary.jitRequests(inIPA: $0.url) }
        }
        #expect(requests([original, fork], noted: false) == [.legacy])
        #expect(requests([original, twin, fork], noted: true) == [.legacy])
        // Its own is gone, or can't be told from another: nothing is read.
        #expect(requests([original], noted: false) == nil)
        #expect(requests([twin], noted: true) == nil)
        #expect(requests([twin, fork], noted: false) == nil)
    }

    @Test("Auto follows the code of an app no list names")
    func automatic() {
        func resolve(_ name: String, _ requests: Set<JITRequest>, bundleID: String = "", txm: Bool = true) -> JITProtocol {
            JITApps.resolve(.automatic, appName: name, bundleID: bundleID, preparesRegions: txm, requests: requests)
        }
        #expect(resolve("New emulator", [.legacy]) == .legacy(regions: 1))
        // One that has both was written for the universal calls too.
        #expect(resolve("New emulator", [.legacy, .universal]) == .universal)
        #expect(resolve("New emulator", []) == .universal)
        #expect(resolve("New emulator", [.legacy], txm: false) == .detach)
        // The lists come first, and so does LiveContainer.
        #expect(resolve("MeloNX", [.legacy]) == .universal)
        #expect(resolve("LiveContainer", [.legacy], bundleID: "com.kdt.livecontainer.TEAM") == .universal)
        #expect(resolve("UTM", [], bundleID: "com.kdt.livecontainer.TEAM") == .universal)
        // What was picked comes before them all.
        #expect(JITApps.resolve(.legacy, appName: "maciOS", bundleID: "com.kdt.livecontainer",
                                preparesRegions: true) == .legacy(regions: 3))
    }
}

@Suite("JIT: LiveContainer's apps")
struct LiveContainerAppTests {

    private let info: [String: Any] = ["CFBundleIdentifier": "com.example.emu", "CFBundleDisplayName": "Emu",
                                       "CFBundleShortVersionString": "2.1", "CFBundleVersion": "7"]

    @Test("An app reads as LiveContainer shows it")
    func reading() throws {
        let app = try #require(LiveContainerApp(folder: "Emu.app", info: info, settings: [:]))
        #expect(app.folder == "Emu.app")
        #expect(app.bundleID == "com.example.emu")
        #expect(app.name == "Emu")
        #expect(app.version == "2.1")
        // One that runs under LiveContainer's bundle ID keeps its own aside.
        let borrowed = LiveContainerApp(folder: "Emu.app", info: info, settings: [
            "doUseLCBundleId": true, "LCOrignalBundleIdentifier": "com.example.original"])
        #expect(borrowed?.bundleID == "com.example.original")
        #expect(LiveContainerApp(folder: "Emu.app", info: info, settings: [
            "doUseLCBundleId": false, "LCOrignalBundleIdentifier": "com.example.original"])?.bundleID == "com.example.emu")
        // Without a name, its executable's, then its folder's.
        #expect(LiveContainerApp(folder: "Emu.app", info: ["CFBundleIdentifier": "a.b", "CFBundleExecutable": "emu"],
                                 settings: [:])?.name == "emu")
        #expect(LiveContainerApp(folder: "Emu.app", info: ["CFBundleIdentifier": "a.b"], settings: [:])?.name == "Emu.app")
        #expect(LiveContainerApp(folder: "Emu.app", info: [:], settings: [:]) == nil)
    }

    @Test("Hidden and locked apps aren't listed")
    func hidden() {
        #expect(LiveContainerApp(folder: "Emu.app", info: info, settings: ["isHidden": true]) == nil)
        #expect(LiveContainerApp(folder: "Emu.app", info: info, settings: ["isLocked": true]) == nil)
        #expect(LiveContainerApp(folder: "Emu.app", info: info, settings: ["isHidden": false, "isLocked": false]) != nil)
    }

    @Test("LiveContainer comes before its copies")
    func host() {
        #expect(LiveContainerFiles.host(among: ["com.example.emu"]) == nil)
        #expect(LiveContainerFiles.host(among: ["com.kdt.livecontainer2.TEAM", "com.kdt.livecontainer.TEAM"])
                == "com.kdt.livecontainer.TEAM")
        #expect(LiveContainerFiles.host(among: ["com.kdt.LiveContainer2.TEAM"]) == "com.kdt.LiveContainer2.TEAM")
    }

    @Test("An app opened before keeps its data container")
    func containerKept() {
        #expect(LiveContainerFiles.firstRun(of: "a.b", settings: ["LCDataUUID": "X"]) == nil)
    }

    @Test("One with containers but no default gets its first, and nothing new")
    func containerPicked() throws {
        let first = try #require(LiveContainerFiles.firstRun(of: "a.b", settings: [
            "LCDataUUID": "", "isJITNeeded": true,
            "LCContainers": [["name": "no folder"], ["folderName": "ONE", "name": "One"], ["folderName": "TWO"]]]))
        #expect(first.container == nil)
        #expect(first.settings["LCDataUUID"] as? String == "ONE")
        #expect((first.settings["LCContainers"] as? [[String: Any]])?.count == 3)
        #expect(first.settings["isJITNeeded"] as? Bool == true)
    }

    @Test("One never opened gets the container LiveContainer would make")
    func containerMade() throws {
        let first = try #require(LiveContainerFiles.firstRun(of: "a.b", settings: ["isJITNeeded": true],
                                                             newContainer: "NEW", keychainGroup: 5))
        let container = try #require(first.container)
        #expect(container.folder == "NEW")
        #expect(container.info["appIdentifier"] as? String == "a.b")
        #expect(container.info["name"] as? String == "NEW")
        #expect(container.info["keychainGroupId"] as? Int == 5)
        #expect(container.info["isolateAppGroup"] as? Bool == false)
        #expect(container.info["spoofIdentifierForVendor"] as? Bool == false)
        #expect(first.settings["LCDataUUID"] as? String == "NEW")
        #expect(first.settings["LCContainers"] as? [[String: String]] == [["folderName": "NEW", "name": "NEW"]])
        #expect(first.settings["isJITNeeded"] as? Bool == true)
        // Both are written as binary plists.
        #expect(PropertyListSerialization.propertyList(first.settings, isValidFor: .binary))
        #expect(PropertyListSerialization.propertyList(container.info, isValidFor: .binary))
    }

    @Test("It's opened through LiveContainer, and kept apart from an installed copy")
    func guest() throws {
        let app = JITApp(guest: try #require(LiveContainerApp(folder: "Emu.app", info: info, settings: [:])),
                         host: "com.kdt.livecontainer.TEAM")
        #expect(app.bundleID == "com.kdt.livecontainer.TEAM")
        #expect(app.shownBundleID == "com.example.emu")
        #expect(app.id == "lc:com.example.emu")
        #expect(app.matches("example.emu"))
        #expect(!app.matches("livecontainer"))
        #expect(JITApp(bundleID: "com.example.emu", name: "Emu", version: nil).id == "com.example.emu")
        let entity = JITAppEntity(app)
        #expect(entity.id == app.id && entity.bundleID == "com.example.emu" && entity.isInLiveContainer)
        let placeholder = JITAppEntity(placeholder: app.id)
        #expect(placeholder.id == app.id && placeholder.bundleID == "com.example.emu" && placeholder.isInLiveContainer)
        #expect(!JITAppEntity(placeholder: "com.example.emu").isInLiveContainer)
    }

    @Test("A window is a process of LiveContainer's own extension")
    func windows() {
        let folder = "/private/var/containers/Bundle/Application/1A/LiveContainer.app/"
        #expect(JITSession.appFolder(ofExecutable: folder + "LiveContainer") == folder)
        #expect(JITSession.appFolder(ofExecutable: "/usr/libexec/launchd") == nil)
        func process(_ name: String, _ path: String) -> DebugServerSession.RunningProcess {
            DebugServerSession.RunningProcess(pid: 1, name: name, path: path)
        }
        #expect(JITSession.isWindow(process("LiveProcess", folder + "PlugIns/LiveProcess.appex/LiveProcess"), of: folder))
        #expect(JITSession.isWindow(process("Renamed", folder + "PlugIns/Renamed.appex/Renamed"), of: folder))
        #expect(JITSession.isWindow(process("LiveProcess", ""), of: nil))
        #expect(!JITSession.isWindow(process("LiveContainer", folder + "LiveContainer"), of: folder))
        #expect(!JITSession.isWindow(process("Widget", "/private/var/containers/Bundle/Application/2B/Other.app/PlugIns/Widget.appex/Widget"),
                                     of: folder))
    }
}
