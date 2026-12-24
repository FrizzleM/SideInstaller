import Foundation
import Testing
@testable import SideInstaller

@Suite("Imported file copies")
struct InboxCopyTests {
    @Test("Temporary and inbox copies are removed without deleting the original")
    func arrivedCopies() throws {
        let fm = FileManager.default
        let name = "InboxCopyTests-\(UUID().uuidString).ipa"
        let inbox = URL.documentsDirectory.appendingPathComponent("Inbox")
        try fm.createDirectory(at: inbox, withIntermediateDirectories: true)
        let copies = [fm.temporaryDirectory, inbox].map { $0.appendingPathComponent(name) }
        let original = URL.documentsDirectory.appendingPathComponent(name)
        defer { for file in copies + [original] { try? fm.removeItem(at: file) } }
        for file in copies + [original] {
            try Data("test".utf8).write(to: file)
            Engine.discardInboxCopy(file)
        }
        #expect(copies.allSatisfy { !fm.fileExists(atPath: $0.path) })
        #expect(fm.fileExists(atPath: original.path))
    }
}
