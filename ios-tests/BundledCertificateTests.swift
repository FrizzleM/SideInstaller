import Foundation
import Testing
@testable import SideInstaller

/// The certificate sideinstaller.net's order page puts inside SideInstaller.
@Suite("Bundled certificate")
struct BundledCertificateTests {

    /// A stand-in app bundle holding `files` where the store puts them.
    private func app(with files: [String: String]) throws -> URL {
        let app = FileManager.default.temporaryDirectory
            .appendingPathComponent("Bundled-\(UUID().uuidString).app", isDirectory: true)
        let dir = app.appendingPathComponent(BundledCertificate.folder, isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        for (name, text) in files { try Data(text.utf8).write(to: dir.appendingPathComponent(name)) }
        return app
    }

    private let all = ["cert.p12": "p12", "cert.mobileprovision": "profile", "cert.txt": "sideinstaller\n"]

    @Test("Reads the three files, trying the password without its line break first")
    func reads() throws {
        let app = try app(with: all)
        defer { try? FileManager.default.removeItem(at: app) }
        let files = try #require(BundledCertificate.read(in: app))
        #expect(files.p12 == Data("p12".utf8))
        #expect(files.profile == Data("profile".utf8))
        #expect(files.passwords == ["sideinstaller", "sideinstaller\n"])
    }

    @Test("Nothing without all three files")
    func incomplete() throws {
        let app = try app(with: ["cert.p12": "p12", "cert.txt": "sideinstaller"])
        defer { try? FileManager.default.removeItem(at: app) }
        #expect(BundledCertificate.read(in: app) == nil)
        let plain = FileManager.default.temporaryDirectory.appendingPathComponent("Plain-\(UUID().uuidString).app")
        #expect(BundledCertificate.read(in: plain) == nil)
    }

    @Test("Taken in once: the same certificate isn't offered again, another one is")
    func once() throws {
        let suite = "BundledCertificateTests-\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let app = try app(with: all)
        defer { try? FileManager.default.removeItem(at: app) }

        let files = try #require(BundledCertificate.untaken(in: app, defaults: defaults))
        BundledCertificate.markTaken(files, defaults: defaults)
        #expect(BundledCertificate.untaken(in: app, defaults: defaults) == nil)

        try Data("another p12".utf8).write(
            to: app.appendingPathComponent(BundledCertificate.folder).appendingPathComponent("cert.p12"))
        #expect(BundledCertificate.untaken(in: app, defaults: defaults) != nil)
    }

    @Test("Files that aren't a certificate are refused")
    func refused() {
        let files = BundledCertificate.Files(p12: Data("not a p12".utf8), profile: Data("x".utf8),
                                             passwords: ["sideinstaller"])
        #expect(throws: (any Error).self) { try BundledCertificate.inspect(files) }
    }
}
