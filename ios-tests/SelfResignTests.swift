import Foundation
import Testing
@testable import SideInstaller

/// A re-signed copy's handover: which files without the closing plist are
/// left for a handover still being written, and which are taken away.
@Suite("Re-sign handover")
struct SelfResignTests {

    private static let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func leftBehind(writtenAgo seconds: TimeInterval) -> Bool {
        SelfResign.isLeftBehind(modified: Self.now.addingTimeInterval(-seconds), now: Self.now)
    }

    @Test("Files just written are left for the handover to finish")
    func beingWritten() {
        #expect(!leftBehind(writtenAgo: 0))
        #expect(!leftBehind(writtenAgo: 5))
        #expect(!leftBehind(writtenAgo: SelfResign.handoffGrace - 1))
    }

    @Test("Files older than the grace period are left behind")
    func stopped() {
        #expect(leftBehind(writtenAgo: SelfResign.handoffGrace))
        #expect(leftBehind(writtenAgo: 24 * 60 * 60))
    }

    @Test("A clock set back or a missing date doesn't keep them for good")
    func noUsableDate() {
        #expect(leftBehind(writtenAgo: -SelfResign.handoffGrace))
        #expect(!leftBehind(writtenAgo: -5))
        #expect(SelfResign.isLeftBehind(modified: nil, now: Self.now))
    }

    @Test("The grace period covers a handover and little more")
    func grace() {
        #expect(SelfResign.handoffGrace >= 60)
        #expect(SelfResign.handoffGrace <= 10 * 60)
    }
}
