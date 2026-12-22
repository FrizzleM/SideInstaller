import Foundation
import Testing
@testable import SideInstaller

/// The certificate siboot hands over: where its password is looked for, and
/// what counts as a wrong one.
@Suite("Handed-over certificate", .serialized)
@MainActor
struct CertificateHandoffTests {

    @Test("The password file comes first, then the preferences, without duplicates")
    func passwordsInOrder() throws {
        CertManager.removeHandedOverCertificate()
        defer { CertManager.removeHandedOverCertificate() }
        let file = CertManager.handoffCertificatePasswordURL
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try Data(" from-file \n".utf8).write(to: file)
        UserDefaults.standard.set("from-prefs", forKey: CertManager.handoffCertificatePasswordKey)

        let found = CertManager.handoffCertificatePasswords()
        #expect(found.first == "from-file")
        #expect(found.contains("from-prefs"))
        #expect(Set(found).count == found.count)
    }

    @Test("Removing it takes the password file and the preference too")
    func removal() throws {
        let file = CertManager.handoffCertificatePasswordURL
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try Data("x".utf8).write(to: file)
        try Data("p12".utf8).write(to: CertManager.handoffCertificateURL)
        UserDefaults.standard.set("x", forKey: CertManager.handoffCertificatePasswordKey)

        CertManager.removeHandedOverCertificate()
        #expect(!FileManager.default.fileExists(atPath: file.path))
        #expect(!FileManager.default.fileExists(atPath: CertManager.handoffCertificateURL.path))
        #expect(UserDefaults.standard.string(forKey: CertManager.handoffCertificatePasswordKey) == nil)
    }

    @Test("A .p12 that doesn't open reads as a wrong password, in any language")
    func wrongPassword() {
        // What the Rust core says (p12.rs), inside the localized "Couldn't use
        // that certificate: %@".
        let rust = "couldn't open the PKCS#12 archive (a wrong password reads the same): MAC tag mismatch"
        #expect(CertManager.isWrongPassword(EngineError.message("Impossible d'utiliser ce certificat : \(rust)")))
        #expect(!CertManager.isWrongPassword(EngineError.message("Not signed in.")))
    }

    @Test("Only a DER sequence of a certificate's size can be a .p12")
    func plausibleArchive() {
        #expect(LinkedCertificate.isPlausibleArchive(Data([0x30, 0x82, 0x09, 0xC4])))
        #expect(!LinkedCertificate.isPlausibleArchive(Data()))
        #expect(!LinkedCertificate.isPlausibleArchive(Data("-----BEGIN CERTIFICATE-----".utf8)))
        #expect(LinkedCertificate.isPlausibleArchive(Data([0x30]) + Data(count: (64 << 10) - 1)))
        #expect(!LinkedCertificate.isPlausibleArchive(Data([0x30]) + Data(count: 64 << 10)))
    }
}
