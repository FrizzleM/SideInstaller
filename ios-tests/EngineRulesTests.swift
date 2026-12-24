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
}
