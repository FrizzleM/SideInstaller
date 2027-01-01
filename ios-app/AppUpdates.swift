import Foundation

// MARK: - IPAs from the sources for apps that are installed
//
// Update all installs the update each app has in one go, and a refresh that
// has to sign an app again whose IPA is gone downloads that IPA again, while a
// source still has it. Both end in what a refresh does: the IPA is signed the
// way the app was and installed over it. After BariStore, whose idea it is.

/// A release to download, and the source that lists it.
struct SourceDownload: Equatable {
    let version: SourceVersion
    let source: URL

    var release: SourceRelease { SourceRelease(version, source: source) }
}

/// An app on this iPhone with the update a source has for it.
struct AppUpdate: Equatable, Identifiable {
    /// The bundle ID it's installed as.
    let bundleID: String
    let name: String
    /// The versions as the page shows them.
    let from: String
    let to: String
    let sourceName: String
    let download: SourceDownload

    var id: String { bundleID }
}

/// Which release of the sources' an installed app gets. Static functions with
/// no device state, so they can be tested on their own.
enum SourceDownloads {
    /// The updates among `listings`, one for each app on this iPhone, by name.
    /// Where several sources offer the app, the one it was installed from
    /// decides: another's build with the same bundle ID can be a fork. Else the
    /// newest version wins.
    static func updates(in listings: [SourceListing]) -> [AppUpdate] {
        var byApp: [String: [SourceListing]] = [:]
        for listing in listings {
            if let id = listing.installedID { byApp[id, default: []].append(listing) }
        }
        return byApp.compactMap { bundleID, listings -> AppUpdate? in
            let own = listings.filter { $0.installedRelease?.source == $0.sourceURL }
            let newest = (own.isEmpty ? listings : own).filter(\.hasUpdate).max { a, b in
                UpdateChecker.isNewer(b.app.latest?.version ?? "", than: a.app.latest?.version ?? "")
            }
            guard let newest, let update = newest.update, let latest = newest.app.latest else { return nil }
            return AppUpdate(bundleID: bundleID, name: newest.installedName ?? newest.app.name,
                             from: update.from, to: update.to,
                             sourceName: newest.sourceName,
                             download: SourceDownload(version: latest, source: newest.sourceURL))
        }
        .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    /// Where the IPA of an app that's installed can come from again, best
    /// first: the very release it was installed from, then the same version of
    /// it in any source. `bundleID` is the app's in its IPA.
    static func again(_ bundleID: String, facts: BuildFacts, release: SourceRelease?,
                      in sources: [(url: URL, source: AppSource)]) -> [SourceDownload] {
        var found: [SourceDownload] = []
        for (url, source) in sources {
            for app in source.apps where app.bundleIdentifier == bundleID {
                for version in app.versions + app.betaTracks.flatMap(\.versions) {
                    let download = SourceDownload(version: version, source: url)
                    let same = version.version == facts.version
                        && (version.buildVersion == nil || version.buildVersion == facts.build)
                    guard download.release == release || same, !found.contains(download) else { continue }
                    found.append(download)
                }
            }
        }
        return found.filter { $0.release == release } + found.filter { $0.release != release }
    }

    /// Whether the IPA at `ipa`, downloaded from where `again` said, is the one
    /// the app came from: the release it was installed from while what it says
    /// of itself fits, or one `OwnIPA` knows it by.
    static func isOwn(_ ipa: URL, _ installs: IPALibrary.AppInfo, of device: BuildFacts,
                      build: InstalledBuild?, isItsRelease: Bool) -> Bool {
        if isItsRelease, installs.facts.agrees(with: device) { return true }
        let candidate = OwnIPA.Candidate(url: ipa, content: IPALibrary.contentID(of: ipa), line: nil,
                                         facts: installs.facts)
        return OwnIPA.pick(for: device, installedAs: build, from: [candidate]) != nil
    }

    /// Whether an IPA whose app is `info`, and is installed as `installs` says,
    /// is one of the app that's installed as `bundleID`.
    static func isSameApp(_ info: IPALibrary.AppInfo, installs: IPALibrary.AppInfo, as bundleID: String,
                          signing: AppSigning?) -> Bool {
        guard !info.isForAppleTV else { return false }
        if let signing { return info.bundleID == signing.original }
        return ProfileMatcher.installed(bundleID, isBuiltFrom: installs.bundleID, teamID: nil)
    }
}
