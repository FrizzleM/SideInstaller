import Foundation
import Testing
@testable import SideInstaller

/// Which installed apps a run hands this iPhone's pairing file to.
@Suite("Pairing file after an install")
struct InstallPairingTests {

    @Test("A custom IPA that isn't a known pairing app gets no pairing file")
    func unknownCustomIPA() {
        #expect(!InstallSource.custom.receivesPairingFile(signedBundleID: "com.example.notes.X53M69UJ7U"))
        #expect(!InstallSource.custom.receivesPairingFile(signedBundleID: "com.rileytestut.AltStore.Beta.X53M69UJ7U"))
        #expect(!InstallSource.custom.receivesPairingFile(signedBundleID: ""))
    }

    @Test("A custom IPA whose signed app can't be read gets no pairing file")
    func unreadableCustomIPA() {
        #expect(!InstallSource.custom.receivesPairingFile(signedBundleID: nil))
    }

    @Test("SideStore and Madeira brought as a custom IPA still get it")
    func knownCustomIPA() {
        #expect(InstallSource.custom.receivesPairingFile(signedBundleID: "com.SideStore.SideStore"))
        #expect(InstallSource.custom.receivesPairingFile(signedBundleID: "com.SideStore.SideStore.X53M69UJ7U"))
        #expect(InstallSource.custom.receivesPairingFile(signedBundleID: "com.willfaust.madeora.X53M69UJ7U"))
    }

    @Test("The builds SideInstaller offers get it whatever the signed bundle id")
    func ownBuilds() {
        for source in InstallSource.allCases where source != .custom {
            #expect(source.receivesPairingFile(signedBundleID: nil))
            #expect(source.receivesPairingFile(signedBundleID: "com.example.notes.X53M69UJ7U"))
        }
    }
}
