import Foundation
import Testing
@testable import SideInstaller

/// "Pause to switch VPNs": which runs pause, decided without an iPhone.
@Suite("Pause to switch VPNs")
@MainActor
struct VPNSwitchTests {

    @Test("Off, nothing pauses")
    func offNeverPauses() {
        for importedCertificate in [false, true] {
            for mobileDataOnly in [false, true] {
                #expect(!Engine.runPausesForVPNSwitch(setting: false, importedCertificate: importedCertificate,
                                                      mobileDataOnly: mobileDataOnly))
            }
        }
    }

    @Test("On, a run that signs in to Apple pauses")
    func onPausesAppleIDRuns() {
        #expect(Engine.runPausesForVPNSwitch(setting: true, importedCertificate: false, mobileDataOnly: false))
    }

    @Test("An imported certificate asks Apple nothing, so it doesn't pause")
    func importedCertificateDoesNotPause() {
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: true, mobileDataOnly: false))
    }

    @Test("Mobile data alone is left to Mobile Data Mode")
    func mobileDataOnlyDoesNotPause() {
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: false, mobileDataOnly: true))
        #expect(!Engine.runPausesForVPNSwitch(setting: true, importedCertificate: true, mobileDataOnly: true))
    }
}
