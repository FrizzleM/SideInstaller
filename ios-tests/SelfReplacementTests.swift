import Foundation
import Testing
@testable import SideInstaller

/// SideInstaller installing a new copy over itself, and a certificate iOS no
/// longer takes.
@Suite("Self replacement")
struct SelfReplacementTests {

    private let defaults = UserDefaults(suiteName: "SelfReplacementTests-\(UUID().uuidString)")!

    @Test("The new copy, in a folder of its own, says once that it took the old one's place")
    func newCopy() {
        SelfReplacement.begin(at: "/Application/OLD/SideInstaller.app", defaults: defaults)
        #expect(SelfReplacement.tookPlace(path: "/Application/NEW/SideInstaller.app", defaults: defaults))
        #expect(!SelfReplacement.tookPlace(path: "/Application/NEW/SideInstaller.app", defaults: defaults))
    }

    @Test("The old copy, opened after an install that didn't get there, says nothing")
    func oldCopy() {
        SelfReplacement.begin(at: "/Application/OLD/SideInstaller.app", defaults: defaults)
        #expect(!SelfReplacement.tookPlace(path: "/Application/OLD/SideInstaller.app", defaults: defaults))
        // Nor does a copy some other tool puts there later.
        #expect(!SelfReplacement.tookPlace(path: "/Application/NEW/SideInstaller.app", defaults: defaults))
    }

    @Test("An install that failed leaves nothing to say")
    func failed() {
        SelfReplacement.begin(at: "/Application/OLD/SideInstaller.app", defaults: defaults)
        SelfReplacement.end(defaults: defaults)
        #expect(!SelfReplacement.tookPlace(path: "/Application/NEW/SideInstaller.app", defaults: defaults))
    }

    /// What installd answered a tester of 2.8.0 on iOS 27.3.
    private let refused = #"idevice FFI error code=203 sub=0: ApplicationVerificationFailed("Failed to verify code signature of /private/var/installd/Library/Caches/com.apple.mobile.installd.staging/temp.x/extracted/StikDebug.app : 0xe8008018 (The identity used to sign the executable is no longer valid.)")"#

    @Test("A certificate iOS no longer takes is told from other refusals")
    func refusedCertificate() {
        #expect(Engine.isRefusedCertificate(refused))
        #expect(!Engine.isRefusedCertificate("ApplicationVerificationFailed: 0xe8008015 (A valid provisioning profile for this executable was not found.)"))
        #expect(!Engine.isAppLimitError(refused))
        // App IDs for its extensions wouldn't help.
        #expect(!Engine.mayBeSharedProfiles(refused))
    }
}
