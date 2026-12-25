import Testing
import UIKit
@testable import SideInstaller

/// What a one-click install does when iOS takes its background task back.
@Suite("Install activity")
@MainActor
struct InstallActivityTests {

    @Test("An install carries on while the app is open, also under a system alert",
          arguments: [UIApplication.State.active, .inactive], [true, false])
    func openApp(state: UIApplication.State, needsUser: Bool) {
        #expect(InstallActivity.afterExpiry(in: state, needsUser: needsUser) == .carriesOn)
    }

    @Test("An install waiting for the user, for a 2FA code say, isn't cancelled in the background")
    func waitingInBackground() {
        #expect(InstallActivity.afterExpiry(in: .background, needsUser: true) == .waitsForUser)
    }

    @Test("An install that needs nothing from the user is cancelled in the background")
    func workingInBackground() {
        #expect(InstallActivity.afterExpiry(in: .background, needsUser: false) == .cancels)
    }
}
