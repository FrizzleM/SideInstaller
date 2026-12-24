import Testing
@testable import SideInstaller

/// A problem report is read in English whatever language the app shows, so the
/// step a Side by Side run stopped at has an English name of its own.
@Suite("Side by Side steps in a problem report")
struct SideBySideReportTests {

    @Test("The download step names the app, or says the IPA was imported")
    func downloadStep() {
        #expect(SideBySideStep.download.englishTitle(for: .sideStore) == "Download SideStore")
        #expect(SideBySideStep.download.englishTitle(for: .sideInstaller) == "Download SideInstaller")
        #expect(SideBySideStep.download.englishTitle(for: .custom) == "Use your imported IPA")
    }

    @Test("Every step has a name")
    func everyStep() {
        let titles = SideBySideStep.allCases.map { $0.englishTitle(for: .liveContainer) }

        #expect(titles == ["Pair with their iPhone", "Sign in to Apple ID", "Download LiveContainer + SideStore",
                           "Sign the app", "Install on their iPhone", "Finish setup"])
    }
}
