import Foundation
import Testing
@testable import SideInstaller

/// People name pairing files after themselves, and a problem report can end up
/// in a public issue: the name is for the screen alone.
@Suite("A failed pairing import in a problem report", .serialized)
@MainActor
struct PairingImportReportTests {

    private let name = "Giulia-Bianchi.plist"

    @Test("A file that isn't a pairing file is named on screen, not in the report")
    func notAPairingFile() async throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        let file = folder.appendingPathComponent(name)
        try Data("not a pairing file".utf8).write(to: file)

        let engine = Engine.shared
        defer { engine.lastError = nil }
        await engine.importPairingFile(from: file)

        #expect(engine.lastError?.contains(name) == true)
        let error = try #require(ProblemReport.current(engine).error)
        #expect(!error.contains("Giulia"))
        #expect(error.contains("‹file name›"))
    }

    @Test("Neither is a file that can't be read")
    func unreadable() async throws {
        let missing = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString).appendingPathComponent(name)

        let engine = Engine.shared
        defer { engine.lastError = nil }
        await engine.importPairingFile(from: missing)

        #expect(engine.lastError?.contains(name) == true)
        let error = try #require(ProblemReport.current(engine).error)
        #expect(!error.contains("Giulia"))
    }

    @Test("The next error isn't replaced by an old one")
    func laterError() async {
        let missing = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString).appendingPathComponent(name)

        let engine = Engine.shared
        defer { engine.lastError = nil }
        await engine.importPairingFile(from: missing)
        engine.lastError = "Another error"

        #expect(ProblemReport.current(engine).error == "Another error")
    }

    @Test("A Shortcuts import shows the name and logs it without")
    func shortcut() throws {
        do {
            try Engine.shared.importPairingFile(data: Data("no".utf8), name: name)
            Issue.record("The import should have failed")
        } catch let error as ShortcutError {
            #expect(error.message.contains(name))
            #expect(!error.logged.contains("Giulia"))
        }
    }
}
