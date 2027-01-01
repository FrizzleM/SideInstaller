import Foundation
import Testing
import UIKit
@testable import SideInstaller

/// Scripts of the user's own, run against a stand-in debugserver.
@Suite("JIT: the user's own scripts")
struct JITScriptsTests {

    /// Answers packets in turn, and keeps what it was sent.
    private final class Server {
        var sent: [String] = []
        var prepared: [[UInt64]] = []
        var lines: [String] = []
        var attached = 0
        var answers: [String: [String]]
        init(_ answers: [String: [String]]) { self.answers = answers }

        func run(_ text: String, txm: Bool = true) -> JITScriptRun.End {
            JITScriptRun(JITScript(name: "Test.js", text: text), with: .init(
                pid: 0x1F4, preparesRegions: txm,
                send: { [self] packet in
                    sent.append(packet)
                    guard var left = answers[packet], !left.isEmpty else { throw CocoaError(.fileReadUnknown) }
                    let answer = left.removeFirst()
                    answers[packet] = left
                    return answer
                },
                prepare: { [self] address, size in prepared.append([address, size]) },
                attached: { [self] in attached += 1 },
                log: { [self] in lines.append($0) })).run()
        }
    }

    @Test("A script attaches, prepares the region it's asked for and lets go")
    func whole() {
        let server = Server(["vAttach;1f4": ["T05thread:1;"], "c": ["T05thread:1;00:0040000001000000;01:0080000000000000;"], "D": ["OK"]])
        let end = server.run("""
            const pid = get_pid();
            log(`attached: ${send_command("vAttach;" + pid.toString(16))}`);
            const stop = send_command("c");
            const x0 = BigInt("0x" + /00:([0-9a-f]{16});/.exec(stop)[1].match(/../g).reverse().join(""));
            log(prepare_memory_region(x0, 32768));
            if (hasTXM()) send_command("D");
            """)
        #expect(end == JITScriptRun.End(didAttach: true, didLetGo: true))
        #expect(server.sent == ["vAttach;1f4", "c", "D"])
        #expect(server.prepared == [[0x1_0000_4000, 32_768]])
        #expect(server.lines == ["attached: T05thread:1;", "OK"])
        #expect(server.attached == 1)
    }

    @Test("One that fails says why, and one that never ends is stopped after its app")
    func endings() {
        #expect(Server([:]).run("send_command()").error == "Error: Command should not be nil.")
        #expect(Server([:]).run("prepare_memory_region('x', 1)").error == "Error: prepare_memory_region needs an address and a size")
        let thrown = Server(["vAttach;1f4": ["T05thread:1;"]]).run("send_command('vAttach;1f4'); nothing.here")
        #expect(thrown.didAttach && !thrown.didLetGo)
        #expect(thrown.error?.contains("nothing") == true)

        // The app quit; the script goes on asking.
        let after = Server(["c": ["W00"]]).run("while (true) { try { send_command('c') } catch (e) {} }")
        #expect(after == JITScriptRun.End(appEnded: true))

        // debugserver went.
        let lost = Server([:]).run("while (true) { try { send_command('c') } catch (e) {} }")
        #expect(lost.lost?.hasPrefix("debugserver is gone") == true)
        #expect(lost.error == nil)
    }

    @Test("Numbers as scripts write them")
    func numbers() {
        #expect(JITScriptRun.number("4295000064") == 4_295_000_064)
        #expect(JITScriptRun.number("0x1F4") == 500)
        #expect(JITScriptRun.number("18446744073709551615") == .max)
        #expect(JITScriptRun.number("1e3") == 1000)
        for text in ["", "-1", "NaN", "x", "1e30"] { #expect(JITScriptRun.number(text) == nil) }
        #expect(JITScriptRun.resumes("c") && JITScriptRun.resumes("vCont;S0b:1a") && !JITScriptRun.resumes("vCont?"))
        #expect(!JITScriptRun.resumes("p20;thread:1;") && !JITScriptRun.resumes("D"))
    }

    @Test("Scripts are kept by name, and only ones that can run")
    func kept() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("JITScriptsTests-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        try JITScripts.add(Data("log(1)".utf8), named: "My Emu.js", in: folder)
        try JITScripts.add(Data("\u{FEFF}log(2)".utf8), named: "My Emu.JS", in: folder)
        try JITScripts.add(Data("log(3)".utf8), named: "another: one", in: folder)
        #expect(JITScripts.all(in: folder).map(\.name) == ["another one.js", "My Emu.js"])
        #expect(JITScripts.all(in: folder).last?.text == "log(2)")
        for (data, file) in [(Data("let let = ;".utf8), "Bad.js"), (Data(" \n".utf8), "Empty.js"),
                             (Data([0xFF, 0xFE, 0x00]), "Binary.js"),
                             (Data(repeating: 0x20, count: JITScripts.largest + 1), "Big.js")] {
            #expect(throws: (any Error).self) { try JITScripts.add(data, named: file, in: folder) }
        }
        #expect(JITScripts.all(in: folder).count == 2)
        JITScripts.remove(JITScripts.all(in: folder)[0], in: folder)
        #expect(JITScripts.all(in: folder).map(\.name) == ["My Emu.js"])
        #expect(JITScripts.name(for: "../../.js") == "Script.js")
    }

    @Test("A script picked for an app runs; once it's gone, the app is on Auto")
    func picked() throws {
        let script = JITScript(name: "My Emu.js", text: "log(1)")
        let mode = try #require(JITMode(rawValue: "js:My Emu.js"))
        #expect(mode == .script("My Emu.js"))
        #expect(mode.rawValue == "js:My Emu.js")
        for mode in JITMode.builtIn { #expect(JITMode(rawValue: mode.rawValue) == mode) }
        #expect(JITMode(rawValue: "other") == nil)
        #expect(JITApps.resolve(mode, appName: "UTM", preparesRegions: true, scripts: [script]) == .script(script))
        #expect(JITApps.resolve(mode, appName: "UTM", preparesRegions: true) == .legacy(regions: 1))
        // The one LiveContainer has for an app in it, on Auto alone, and only
        // where a debugger has more to do than attach.
        let own = JITScript(name: "own", text: "log(2)", isLiveContainers: true)
        let host = "com.kdt.livecontainer.TEAM"
        #expect(JITApps.resolve(.automatic, appName: "X", bundleID: host, preparesRegions: true, ownScript: own) == .script(own))
        #expect(JITApps.resolve(.universal, appName: "X", bundleID: host, preparesRegions: true, ownScript: own) == .universal)
        #expect(JITApps.resolve(.automatic, appName: "X", bundleID: host, preparesRegions: false, ownScript: own) == .detach)
    }

    @Test("LiveContainer's own script and icon files are read from its settings and the app's Info.plist")
    func liveContainer() {
        let info: [String: Any] = ["CFBundleIdentifier": "com.example.emu", "CFBundleIcons":
                                    ["CFBundlePrimaryIcon": ["CFBundleIconFiles": ["AppIcon20x20", "AppIcon60x60"]]]]
        let app = LiveContainerApp(folder: "Emu.app", info: info, settings: ["jitLaunchScriptJs": Data("log(1)".utf8).base64EncodedString()])
        #expect(app?.script == "log(1)")
        #expect(LiveContainerApp(folder: "Emu.app", info: info, settings: ["jitLaunchScriptJs": "?"])?.script == nil)
        #expect(LiveContainerApp.iconFiles(info: info, there: ["AppIcon20x20@2x.png", "AppIcon60x60@2x.png", "Info.plist"])
                == ["AppIcon60x60@2x.png", "AppIcon20x20@2x.png"])
        #expect(LiveContainerApp.iconFiles(info: [:], there: ["a.png"]).isEmpty)
    }
}

@Suite("JIT: Home Screen icons")
@MainActor
struct HomeScreenIconTests {

    @Test("The profile holds one Web Clip that opens the app with JIT, and replaces the one before")
    func profile() throws {
        func read(_ id: String) throws -> (profile: [String: Any], clip: [String: Any]) {
            let data = try HomeScreenIcon.profile(for: id, name: "My Emu", picture: Data([1, 2]))
            let profile = try #require(try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any])
            let clips = try #require(profile["PayloadContent"] as? [[String: Any]])
            #expect(clips.count == 1)
            return (profile, clips[0])
        }
        let (profile, clip) = try read("lc:com.example.emu")
        #expect(profile["PayloadType"] as? String == "Configuration")
        #expect(profile["PayloadIdentifier"] as? String == "com.frizzlem.sideinstaller.home.lc.com.example.emu")
        #expect(clip["PayloadType"] as? String == "com.apple.webClip.managed")
        #expect(clip["Label"] as? String == "My Emu")
        #expect(clip["Icon"] as? Data == Data([1, 2]))
        let link = try #require((clip["URL"] as? String).flatMap(URL.init(string:)))
        guard case .link(.openWithJIT(let id)) = DeepLink.parse(link, answersSideStore: false) else {
            Issue.record("\(link) doesn't open an app with JIT")
            return
        }
        #expect(id == "lc:com.example.emu")
        #expect(try read("lc:com.example.emu").profile["PayloadUUID"] as? String == profile["PayloadUUID"] as? String)
        #expect(try read("com.example.emu").profile["PayloadUUID"] as? String != profile["PayloadUUID"] as? String)
        #expect(UUID(uuidString: profile["PayloadUUID"] as? String ?? "") != nil)
        guard case .invalid = DeepLink.parse(URL(string: "sideinstaller://jit")!, answersSideStore: false) else {
            Issue.record("a link that names no app was taken")
            return
        }
    }

    @Test("The icon is a 180 px picture with a bolt in its corner")
    func picture() throws {
        let plain = UIGraphicsImageRenderer(size: CGSize(width: 60, height: 60)).image { context in
            UIColor.blue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 60, height: 60))
        }
        let image = try #require(UIImage(data: HomeScreenIcon.picture(plain, bolt: .red))?.cgImage)
        #expect(image.width == 180 && image.height == 180)
        var pixels = [UInt8](repeating: 0, count: 180 * 180 * 4)
        let context = try #require(CGContext(data: &pixels, width: 180, height: 180, bitsPerComponent: 8, bytesPerRow: 720,
                                             space: CGColorSpaceCreateDeviceRGB(),
                                             bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        context.draw(image, in: CGRect(x: 0, y: 0, width: 180, height: 180))
        func color(_ x: Int, _ y: Int) -> [UInt8] { Array(pixels[(y * 180 + x) * 4..<(y * 180 + x) * 4 + 3]) }
        #expect(color(20, 160)[2] > 200 && color(20, 160)[0] < 60)
        // The badge: white around the bolt, the bolt in the middle.
        #expect(color(140, 11).allSatisfy { $0 > 200 })
        #expect(color(140, 40)[0] > 200 && color(140, 40)[2] < 60)
    }
}
