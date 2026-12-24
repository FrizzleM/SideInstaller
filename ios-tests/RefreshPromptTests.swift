import Foundation
import Testing
@testable import SideInstaller

/// What a refresh asks before it starts and says when it's done, by what
/// signs: the Apple ID, whose apps last seven days, or an imported
/// certificate, whose apps don't. The copy is translated, so each answer is
/// compared with the string it should be and never with English.
@Suite("Refresh prompts")
struct RefreshPromptTests {

    @Test("With a certificate the question names the certificate and no seven days")
    func certificateQuestion() {
        let one = SideloadedAppsManager.refreshQuestion(count: 1, name: "Feather", withCertificate: true)
        #expect(one == L("%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.",
                         "Feather"))
        #expect(one.contains("Feather"))

        let several = SideloadedAppsManager.refreshQuestion(count: 3, name: "Feather", withCertificate: true)
        #expect(several == L("%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.",
                             3))
        #expect(several.contains("3"))
        #expect(!several.contains("Feather"))
    }

    @Test("With the Apple ID the question keeps the Apple ID and the seven days")
    func appleIDQuestion() {
        let one = SideloadedAppsManager.refreshQuestion(count: 1, name: "Feather", withCertificate: false)
        #expect(one == L("%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.",
                         "Feather"))

        let several = SideloadedAppsManager.refreshQuestion(count: 3, name: "Feather", withCertificate: false)
        #expect(several == L("%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.",
                             3))
    }

    @Test("The two ways of signing never get the same question")
    func questionsDiffer() {
        for count in [1, 2, 12] {
            #expect(SideloadedAppsManager.refreshQuestion(count: count, name: "Feather", withCertificate: true)
                    != SideloadedAppsManager.refreshQuestion(count: count, name: "Feather", withCertificate: false))
        }
    }

    @Test("Only an Apple ID refresh says the seven days start again")
    func refreshedNotice() {
        #expect(SideloadedAppsManager.refreshedNotice(withCertificate: true) == L("Refreshed."))
        #expect(SideloadedAppsManager.refreshedNotice(withCertificate: false)
                == L("Refreshed. Its seven days start again now."))
        #expect(SideloadedAppsManager.refreshedNotice(withCertificate: true)
                != SideloadedAppsManager.refreshedNotice(withCertificate: false))
    }
}
