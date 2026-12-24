import Foundation
import Testing
@testable import SideInstaller

/// Engine's rules that are plain functions of their input, with no iPhone and
/// no run behind them.
@Suite("Engine rules")
@MainActor
struct EngineRulesTests {

    @Test("An empty Device IP dials the default")
    func emptyDeviceIP() {
        #expect(Engine.dialHost("") == "10.7.0.1")
        #expect(Engine.dialHost("  ") == "10.7.0.1")
        #expect(Engine.dialHost("\n") == Engine.defaultDeviceIP)
    }

    @Test("A typed Device IP is dialled without its suffix")
    func typedDeviceIP() {
        #expect(Engine.dialHost("10.7.0.1/32") == "10.7.0.1")
        #expect(Engine.dialHost("100.64.0.2") == "100.64.0.2")
        #expect(Engine.dialHost(" 100.64.0.2 ") == "100.64.0.2")
    }

    @Test("The install tunnel runs from iOS 17.4")
    func tunnelFloor() {
        func runs(_ major: Int, _ minor: Int, _ patch: Int = 0) -> Bool {
            Engine.runsTunnel(on: OperatingSystemVersion(majorVersion: major, minorVersion: minor,
                                                         patchVersion: patch))
        }
        #expect(!runs(16, 7))
        #expect(!runs(17, 3))
        #expect(!runs(17, 3, 1))
        #expect(runs(17, 4))
        #expect(runs(17, 4, 1))
        #expect(runs(17, 6))
        #expect(runs(18, 0))
        #expect(runs(26, 3))
        #expect(runs(27, 0))
        #expect(Engine.minimumTunnelOSText == "17.4")
    }
}
