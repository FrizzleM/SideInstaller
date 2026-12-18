import Foundation
import Testing
@testable import SideInstaller

@Suite("Native automatic renewal")
@MainActor
struct RenewalTests {
    @Test("The native scheduler does not check again immediately")
    func throttle() {
        let now = Date()
        #expect(AutoRenewalManager.shouldCheck(last: nil, now: now))
        #expect(!AutoRenewalManager.shouldCheck(last: now.addingTimeInterval(-60), now: now))
        #expect(AutoRenewalManager.shouldCheck(last: now.addingTimeInterval(-1800), now: now))
    }

    @Test("A checkpoint never reports an unverified installation as successful")
    func reportCheckpoint() throws {
        let file = URL(fileURLWithPath: "/tmp/app.ipa")
        let jobs = [
            RefreshJob(bundleID: "first", name: "First", ipa: file, teamID: "TEAM", state: .done),
            RefreshJob(bundleID: "second", name: "Second", ipa: file, teamID: "TEAM", state: .working),
            RefreshJob(bundleID: "third", name: "Third", ipa: file, teamID: "TEAM", state: .pending),
        ]
        let report = RenewalReport(summary: "Working",
            details: RenewalReport.details(for: jobs, omitted: ["Fourth: Missing IPA"]), inProgress: true)
        let recovered = report.afterInterruption()
        #expect(!recovered.inProgress)
        #expect(recovered.details == [
            "First: Renewed", "Second: Renewing (not yet verified)",
            "Third: Waiting", "Fourth: Missing IPA"
        ])
        let encoded = try JSONEncoder().encode(recovered)
        #expect(try JSONDecoder().decode(RenewalReport.self, from: encoded) == recovered)
    }
}
