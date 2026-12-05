import Foundation
import Testing
@testable import SideInstaller

/// A PKCS#7 signature of nothing, made with LibreSSL 3.3.6 (`openssl smime
/// -sign -binary -noattr -nodetach -outform DER`) by rust-core's test
/// certificate (testdata/p12/cert.der, serial 5A3C9F01D2E4B6A8): the
/// `ContentInfo { signedData, [0] SignedData { …, [0] certificates } }` a code
/// signature's CMS blob is.
private let signature = Data(base64Encoded: """
MIIFawYJKoZIhvcNAQcCoIIFXDCCBVgCAQExDzANBglghkgBZQMEAgEFADAPBgkqhkiG9w0BBwGg
AgQAoIIDdzCCA3MwggJbAghaPJ8B0uS2qDANBgkqhkiG9w0BAQsFADB8MRowGAYKCZImiZPyLGQB
AQwKVEVTVDAwMDAwMDEtMCsGA1UEAwwkQXBwbGUgRGV2ZWxvcG1lbnQ6IFRlc3QgKFRFU1QwMDAw
MDApMRMwEQYDVQQLDApURUFNMTIzNDU2MQ0wCwYDVQQKDARUZXN0MQswCQYDVQQGEwJVUzAeFw0y
NjEwMTcxNzU5MTJaFw0zNjEwMTQxNzU5MTJaMHwxGjAYBgoJkiaJk/IsZAEBDApURVNUMDAwMDAw
MS0wKwYDVQQDDCRBcHBsZSBEZXZlbG9wbWVudDogVGVzdCAoVEVTVDAwMDAwMCkxEzARBgNVBAsM
ClRFQU0xMjM0NTYxDTALBgNVBAoMBFRlc3QxCzAJBgNVBAYTAlVTMIIBIjANBgkqhkiG9w0BAQEF
AAOCAQ8AMIIBCgKCAQEAw9zWO90lDD8VPydqimHwUREy1doOKVJo+30L9EujDfd1V44+xPbp4d7Z
0Eamy2T4oRRjduZcCjKGwLezuwMyafl6WdDeHd3IGoM0wM/skJTnB2XVTe+J8XR5Yvs/ifYpNtD5
Jekd6EKMJTvCxog64S7J7zhuLRzMxlxGjEfQCMUyL2AD23xprrGIsq3Aev7mFq9yXRuOTyZxLozy
C8d2ZqXuD256ZTkJyH56bieo1KaifWo1jLESPN3Th3ozwAmDHZ/oJHtFmOxjVedeqpIwVtX9f3Uw
BFZpu43/RCVmDldI1FDovg57IiQDt0Jus6OeMJE2nVPTAc9Bt8MaQVIAUQIDAQABMA0GCSqGSIb3
DQEBCwUAA4IBAQCKz27az62lTFd7STpPLCoFUn5kQrTaxRIZJgGzNJ1WPJxPaRFvDvvlDhB/h0kS
uIwv8Q9YFruP8bg6+AKC5ZECSnN1062R5ySvfaoLHcyLFZn8p8f17oa+0TSKWZNisgmw/iMLUJMa
evLuQYFoYQocuqh2+N5yptmwoy8PMLctXbirctxIrsNN/oCAf3KkJMghgwAlQJcJMGLckk8BSm0a
JKvPNwr4TIdEeSyQOk4hVlYAmG2lH8AGTz0zJLBtuHL+4Z6vrm4YpP2+J2PSUZez/FI/DDfOqlJ5
55SsnqmqbWQeTaBVFxs6kxzc7/XSgjC2YG90v7d/zM54FXdl3BevMYIBtDCCAbACAQEwgYgwfDEa
MBgGCgmSJomT8ixkAQEMClRFU1QwMDAwMDAxLTArBgNVBAMMJEFwcGxlIERldmVsb3BtZW50OiBU
ZXN0IChURVNUMDAwMDAwKTETMBEGA1UECwwKVEVBTTEyMzQ1NjENMAsGA1UECgwEVGVzdDELMAkG
A1UEBhMCVVMCCFo8nwHS5LaoMA0GCWCGSAFlAwQCAQUAMA0GCSqGSIb3DQEBAQUABIIBAAx6Ocxl
k9oPcsURbFezB3vlcTdqC7tjCYGsf8Wc9Xb9ETKY521ebNPQmcT4gSGlY9wm6UrknxDfYImYO6xP
5xnr0puCJ7ehvTBOHWmT/lJAai0WZFY4otHXqJddnLaGX0jlrickkd+pVOjBF1r5BFBcEibVAn69
iuAUd9/l580amswcEUXaFXg7DmMtC1c+QqnhPnySqzK6jHhDwEfnQjZocPbpUCIfagvbAIrASlC0
y27Poqv1Bd2wmMDc5zy3Jnb/0BQ5ofMXFd7Wgsr1ZAXebJKFWb/Wdd6zrZ1iVThdVcpR4ANY1r/T
v1EPRFkUr83TcRHb1w94DqGMo76eBEc=
""", options: .ignoreUnknownCharacters)!

private let serial = "5A3C9F01D2E4B6A8"

/// Big-endian, as code signature blobs and fat headers are written.
private func be32(_ value: UInt32) -> Data { withUnsafeBytes(of: value.bigEndian) { Data($0) } }
private func le32(_ value: UInt32) -> Data { withUnsafeBytes(of: value.littleEndian) { Data($0) } }

/// A thin arm64 Mach-O with nothing but an `LC_CODE_SIGNATURE` whose super blob
/// holds a code directory slot and `cms` in the signature slot.
private func machO(cms: Data) -> Data {
    let wrapper = be32(0xFADE_0B01) + be32(UInt32(8 + cms.count)) + cms
    let directory = be32(0xFADE_0C02) + be32(8)   // an empty CodeDirectory
    let indexSize = 12 + 2 * 8
    let superBlob = be32(0xFADE_0CC0) + be32(UInt32(indexSize + directory.count + wrapper.count)) + be32(2)
        + be32(0) + be32(UInt32(indexSize))
        + be32(0x10000) + be32(UInt32(indexSize + directory.count))
        + directory + wrapper
    let headerSize = 32, commandSize = 16
    let dataOffset = UInt32(headerSize + commandSize)
    let header = le32(0xFEED_FACF) + le32(0x0100_000C) + le32(0) + le32(2)   // MH_EXECUTE
        + le32(1) + le32(UInt32(commandSize)) + le32(0) + le32(0)
    let command = le32(0x1D) + le32(UInt32(commandSize)) + le32(dataOffset) + le32(UInt32(superBlob.count))
    return header + command + superBlob
}

@Suite("SideInstaller's own signing certificate")
struct CodeSignatureTests {

    @Test("The certificates come out of a thin Mach-O's code signature")
    func thin() throws {
        let certificates = CodeSignature.certificates(inExecutable: machO(cms: signature))
        #expect(certificates.count == 1)
        #expect(certificates.compactMap(CodeSignature.serialNumber(ofCertificate:)) == [serial])
    }

    @Test("A fat file's first signed slice is read")
    func fat() throws {
        let slice = machO(cms: signature)
        let offset = 4096
        var fat = be32(0xCAFE_BABE) + be32(1)
            + be32(0x0100_000C) + be32(0) + be32(UInt32(offset)) + be32(UInt32(slice.count)) + be32(12)
        fat += Data(count: offset - fat.count)
        fat += slice
        let certificates = CodeSignature.certificates(inExecutable: fat)
        #expect(certificates.compactMap(CodeSignature.serialNumber(ofCertificate:)) == [serial])
    }

    @Test("A file without a readable signature gives no certificates")
    func unreadable() {
        #expect(CodeSignature.certificates(inExecutable: Data()).isEmpty)
        #expect(CodeSignature.certificates(inExecutable: Data("not a Mach-O".utf8)).isEmpty)
        // Ad hoc: a signature slot with no CMS in it.
        #expect(CodeSignature.certificates(inExecutable: machO(cms: Data())).isEmpty)
        // Cut short.
        let whole = machO(cms: signature)
        #expect(CodeSignature.certificates(inExecutable: whole.prefix(whole.count - 100)).isEmpty)
    }

    @Test("Serials compare as the portal writes them")
    func serials() {
        #expect(CodeSignature.portalSerial("005a3c9f01d2e4b6a8") == serial)
        #expect(CodeSignature.portalSerial("0") == "0")
        let cert = { (serial: String) in
            DevCert(name: "Apple Development: Test", serialNumber: serial, machineName: "siboot",
                    machineId: "", certificateId: "ID", platform: "ios", status: "Issued",
                    expiration: "", signing: nil)
        }
        #expect(cert("5A3C9F01D2E4B6A8").signedSideInstaller(serials: [serial]))
        #expect(cert("05a3c9f01d2e4b6a8").signedSideInstaller(serials: [serial]))
        #expect(!cert("6B4D").signedSideInstaller(serials: [serial]))
        #expect(!cert("").signedSideInstaller(serials: ["0"]))
    }
}
