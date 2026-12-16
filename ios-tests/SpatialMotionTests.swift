import Foundation
import Testing
@testable import SideInstaller

@Suite("Spatial motion")
struct SpatialMotionTests {
    @Test("Repeated interactions become faster without eliminating feedback")
    func adaptiveDuration() {
        #expect(SpatialMotion.duration(0) > SpatialMotion.duration(4))
        #expect(SpatialMotion.duration(4) > SpatialMotion.duration(8))
        #expect(SpatialMotion.duration(8) >= 0.09)
        #expect(SpatialMotion.duration(100) == SpatialMotion.duration(8))
        #expect(SpatialMotion.duration(-1) == SpatialMotion.duration(0))
    }

    @Test("Interaction counts are isolated and capped")
    func counts() throws {
        let name = "SpatialMotionTests." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        #expect(SpatialMotion.count("search", defaults: defaults) == 0)
        for _ in 0..<20 { SpatialMotion.record("search", defaults: defaults) }
        #expect(SpatialMotion.count("search", defaults: defaults) == 8)
        #expect(SpatialMotion.count("filter", defaults: defaults) == 0)
    }
}
