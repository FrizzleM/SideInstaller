import Foundation
import Testing
@testable import SideInstaller

/// Reading AltStore-format sources, and what the Sources page makes of them.
@MainActor
@Suite("Sources")
struct SourcesTests {

    private func source(_ json: String) throws -> AppSource {
        try JSONDecoder().decode(AppSource.self, from: Data(json.utf8))
    }

    private let sourceURL = URL(string: "https://example.com/source.json")!

    @Test("An app is read from its versions, or from its top-level version")
    func versions() throws {
        let decoded = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.listed", "name": "Listed",
           "versions": [
             {"version": "2.0", "date": "2026-11-01", "downloadURL": "https://example.com/2.ipa", "size": 10},
             {"version": "1.0", "date": "2026-10-01T10:00:00Z", "downloadURL": "https://example.com/1.ipa"}]},
          {"bundleIdentifier": "com.example.flat", "name": "Flat", "version": "3.1",
           "versionDate": "2026-09-01", "downloadURL": "https://example.com/flat.ipa"}
        ]}
        """)
        #expect(decoded.apps.map(\.bundleIdentifier) == ["com.example.listed", "com.example.flat"])
        let listed = decoded.apps[0], flat = decoded.apps[1]
        #expect(listed.latest?.version == "2.0")
        #expect(listed.latest?.size == 10)
        #expect(listed.versions.allSatisfy { $0.date != nil })
        #expect(flat.versions.count == 1)
        #expect(flat.latest?.version == "3.1")
        #expect(flat.latest?.downloadURL.absoluteString == "https://example.com/flat.ipa")
    }

    @Test("Apps with nothing to download, or only for Patreon backers, are left out")
    func leftOut() throws {
        let decoded = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.ok", "name": "OK",
           "versions": [{"version": "1.0", "downloadURL": "https://example.com/ok.ipa"}]},
          {"bundleIdentifier": "com.example.none", "name": "Nothing", "versions": []},
          {"bundleIdentifier": "com.example.ftp", "name": "Not the web",
           "versions": [{"version": "1.0", "downloadURL": "ftp://example.com/ftp.ipa"}]},
          {"bundleIdentifier": "com.example.Beta", "name": "Backers", "beta": true,
           "patreon": {"pledge": 3, "currency": "USD"},
           "versions": [{"version": "1.1b", "downloadURL": "https://www.patreon.com/file?h=1&m=2"}]},
          {"bundleIdentifier": "com.example.free", "name": "Free", "patreon": null,
           "versions": [{"version": "1.0", "downloadURL": "https://example.com/free.ipa"}]},
          {"name": "No bundle id",
           "versions": [{"version": "1.0", "downloadURL": "https://example.com/none.ipa"}]}
        ]}
        """)
        #expect(decoded.apps.map(\.bundleIdentifier) == ["com.example.ok", "com.example.free"])
    }

    @Test("A source link: its https address, or AltStore's and SideStore's add links")
    func sourceLinks() {
        let json = sourceURL.absoluteString
        #expect(SourcesManager.sourceLink(json) == sourceURL)
        #expect(SourcesManager.sourceLink("  example.com/source.json\n") == sourceURL)
        #expect(SourcesManager.sourceLink("altstore://source?url=\(json)") == sourceURL)
        #expect(SourcesManager.sourceLink("sidestore://source?URL=\(json)") == sourceURL)
        #expect(SourcesManager.sourceLink("sidestore://pairing?urlname=x") == nil)
        #expect(SourcesManager.sourceLink("not a link") == nil)
    }

    @Test("Installed as SideInstaller signs it, an app is the source's, with updates and downgrades")
    func installedVersions() throws {
        let app = try #require(try source("""
        {"name": "SideStore", "apps": [{"bundleIdentifier": "com.SideStore.SideStore", "name": "SideStore",
          "versions": [{"version": "0.6.2", "downloadURL": "https://example.com/0.6.2.ipa"},
                       {"version": "0.5.10", "downloadURL": "https://example.com/0.5.10.ipa"}]}]}
        """).apps.first)
        func installed(_ bundleID: String, _ version: String) throws -> SideloadedAppStatus {
            let plist: [String: Any] = ["ProfileValidated": true, "CFBundleIdentifier": bundleID,
                                        "CFBundleShortVersionString": version]
            return SideloadedAppStatus(app: try #require(SideloadedApp(plist: plist)), profiles: [])
        }
        #expect(SourcesManager.installedVersion(of: app, in: [
            try installed("com.SideStore.SideStore.X53M69UJ7U", "0.6.4")]) == "0.6.4")
        #expect(SourcesManager.installedVersion(of: app, in: [
            try installed("com.SideStore.SideStore.Widget", "0.6.4")]) == nil)

        func listing(_ version: String?) -> SourceListing {
            SourceListing(app: app, sourceURL: sourceURL, sourceName: "SideStore", installedVersion: version)
        }
        let newest = try #require(app.latest), older = app.versions[1]
        #expect(listing("0.5.10").hasUpdate)
        #expect(!listing("0.6.2").hasUpdate)
        #expect(!listing(nil).hasUpdate)
        // The source behind the iPhone: its newest goes back a version.
        #expect(!listing("0.6.4").hasUpdate)
        #expect(listing("0.6.4").isDowngrade(to: newest))
        #expect(!listing("0.6.2").isDowngrade(to: newest))
        #expect(listing("0.6.2").isDowngrade(to: older))
        #expect(!listing(nil).isDowngrade(to: older))
    }

    @Test("The version offered is the newest this iPhone's iOS takes")
    func iOSRanges() throws {
        let apps = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.app", "name": "App", "versions": [
             {"version": "4.0", "downloadURL": "https://example.com/4.ipa", "minOSVersion": "99.0"},
             {"version": "3.0", "downloadURL": "https://example.com/3.ipa", "minOSVersion": "15.0", "maxOSVersion": "98.6"},
             {"version": "2.0", "downloadURL": "https://example.com/2.ipa", "maxOSVersion": "14.8"},
             {"version": "1.0", "downloadURL": "https://example.com/1.ipa"}]},
          {"bundleIdentifier": "com.example.new", "name": "New", "version": "2.0", "minOSVersion": "99.0",
           "downloadURL": "https://example.com/new.ipa"}
        ]}
        """).apps
        let app = apps[0], tooNew = apps[1]
        #expect(app.versions.map(\.runsHere) == [false, true, false, true])
        #expect(app.versions.map(\.osRange) == ["iOS 99.0+", "iOS 15.0–98.6", "iOS ≤ 14.8", nil])
        #expect(app.latest?.version == "3.0")
        #expect(app.otherVersions.map(\.version) == ["4.0", "2.0", "1.0"])
        // With none it takes, the newest shows, but is no update.
        #expect(tooNew.latest?.version == "2.0")
        #expect(tooNew.latest?.runsHere == false)
        #expect(tooNew.otherVersions.isEmpty)

        func hasUpdate(_ app: SourceApp, from version: String) -> Bool {
            SourceListing(app: app, sourceURL: sourceURL, sourceName: "Test", installedVersion: version).hasUpdate
        }
        #expect(hasUpdate(app, from: "1.0"))
        #expect(!hasUpdate(app, from: "3.0"))
        #expect(!hasUpdate(tooNew, from: "1.0"))
    }

    @Test("Release channels: stable stands in for missing versions, the others are beta tracks")
    func betaTracks() throws {
        let apps = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.lc", "name": "LC",
           "versions": [{"version": "3.7", "downloadURL": "https://example.com/3.7.ipa"},
                        {"version": "3.6", "downloadURL": "https://example.com/3.6.ipa"}],
           "releaseChannels": [
             {"track": "Nightly", "releases": [
               {"version": "4.1", "downloadURL": "https://example.com/n2.ipa", "minOSVersion": "99.0"},
               {"version": "4.0", "date": "2026-12-14T02:54:46Z", "downloadURL": "https://example.com/n1.ipa", "size": 5}]},
             {"track": "nightly", "releases": [{"version": "9.9", "downloadURL": "https://example.com/again.ipa"}]},
             {"track": "stable", "releases": [{"version": "3.7", "downloadURL": "https://example.com/3.7.ipa"}]},
             {"track": "broken", "releases": [{"version": "1.0"}]},
             {"track": "empty", "releases": []}, "not a track"]},
          {"bundleIdentifier": "com.example.channels", "name": "Channels only",
           "releaseChannels": [{"track": "stable", "releases": [{"version": "1.0", "downloadURL": "https://example.com/1.ipa"}]}]},
          {"bundleIdentifier": "com.example.nightly", "name": "Nightly only",
           "releaseChannels": [{"track": "nightly", "releases": [{"version": "2.0", "downloadURL": "https://example.com/2.ipa"}]}]}
        ]}
        """).apps
        #expect(apps.count == 3)
        let app = apps[0]
        #expect(app.latest?.version == "3.7")
        #expect(app.betaTracks.map(\.name) == ["nightly"])
        // As with the versions, the newest build this iPhone's iOS takes.
        #expect(app.betaTracks.first?.latest.version == "4.0")
        #expect(app.history.map(\.version.version) == ["3.6", "4.1"])
        #expect(app.history.map(\.track) == [nil, "nightly"])
        #expect(apps[1].latest?.version == "1.0")
        #expect(apps[1].betaTracks.isEmpty)
        // An app with nothing but nightly builds is listed, with no version to
        // offer at the top and no update to announce.
        #expect(apps[2].latest == nil)
        #expect(apps[2].betaTracks.first?.latest.version == "2.0")
        #expect(!SourceListing(app: apps[2], sourceURL: sourceURL, sourceName: "Test", installedVersion: "1.0").hasUpdate)
    }

    @Test("Screenshots in each of the ways sources give them")
    func screenshots() throws {
        let one = #""https://example.com/1.png""#
        func shots(_ fields: String) throws -> [String] {
            let app = try source("""
            {"name": "Test", "apps": [{"bundleIdentifier": "a.b", "name": "A", \(fields)
              "versions": [{"version": "1.0", "downloadURL": "https://example.com/1.ipa"}]}]}
            """).apps.first
            return try #require(app).screenshots.map(\.lastPathComponent)
        }
        #expect(try shots("").isEmpty)
        #expect(try shots(#""screenshots": [\#(one), "ftp://example.com/no.png"],"#) == ["1.png"])
        #expect(try shots(#""screenshots": [{"imageURL": \#(one), "width": 1, "height": 2}, \#(one)],"#) == ["1.png", "1.png"])
        #expect(try shots(#""screenshots": {"iphone": [\#(one)], "ipad": [{"imageURL": "https://example.com/2.png"}]},"#)
                == ["1.png", "2.png"])
        #expect(try shots(#""screenshotURLs": [\#(one)],"#) == ["1.png"])
        #expect(try shots(#""screenshotURLs": [\#(Array(repeating: one, count: 9).joined(separator: ","))],"#).count == 6)
    }

    @Test("A source that can't be reached keeps the apps it had")
    func keptCopy() throws {
        let url = URL(string: "https://example.com/\(UUID().uuidString).json")!
        #expect(SourcesManager.kept(of: url) == nil)
        let json = #"{"name": "Kept", "apps": [{"bundleIdentifier": "a.b", "name": "A", "version": "1.0", "downloadURL": "https://example.com/1.ipa"}]}"#
        SourcesManager.keep(Data(json.utf8), of: url)
        #expect(SourcesManager.kept(of: url)?.apps.map(\.name) == ["A"])
        #expect(SourcesManager.kept(of: URL(string: "https://example.com/other.json")!) == nil)
    }

    @Test("Asked again after a dropped connection or a server error, not after a refusal")
    func retries() {
        #expect(SourcesManager.isPassing(SourcesManager.FetchError.status(503)))
        #expect(SourcesManager.isPassing(URLError(.networkConnectionLost)))
        #expect(!SourcesManager.isPassing(SourcesManager.FetchError.status(404)))
        #expect(!SourcesManager.isPassing(SourcesManager.FetchError.notASource))
        #expect(!SourcesManager.isPassing(URLError(.timedOut)))
    }

    @Test("Builds of one app listed side by side keep apart")
    func listingIDs() throws {
        let apps = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.app", "name": "App",
           "versions": [{"version": "1.0", "downloadURL": "https://example.com/plain.ipa"}]},
          {"bundleIdentifier": "com.example.app", "name": "App (tweaked)",
           "versions": [{"version": "1.0", "downloadURL": "https://example.com/tweaked.ipa"}]}
        ]}
        """).apps
        let ids = apps.map { SourceListing(app: $0, sourceURL: sourceURL, sourceName: "Test",
                                           installedVersion: nil).id }
        #expect(Set(ids).count == 2)
    }

    @Test("The GitHub account a source comes from")
    func gitHubOwners() {
        func owner(_ link: String) -> String? { SourcesManager.gitHubOwner(of: URL(string: link)!) }
        #expect(owner("https://example.github.io/repo/source.json") == "example")
        #expect(owner("https://raw.githubusercontent.com/FrizzleM/SideInstaller/main/frizzlem.json") == "FrizzleM")
        #expect(owner("https://apps.sidestore.io") == "SideStore")
        #expect(owner("https://example.com/source.json") == nil)
    }

    @Test("Release notes: headings, bullets and paragraphs, with links to web pages only")
    func releaseNotes() {
        #expect(ReleaseNotesText.blocks("## New\r\n- One\n* Two\n\n  Plain  ") ==
                [.heading("New"), .bullet("One"), .bullet("Two"), .paragraph("Plain")])
        #expect(ReleaseNotesText.opensLink(URL(string: "https://example.com/notes")!))
        #expect(ReleaseNotesText.opensLink(URL(string: "HTTP://example.com")!))
        #expect(!ReleaseNotesText.opensLink(URL(string: "sidestore://pairing?urlname=x")!))
        #expect(!ReleaseNotesText.opensLink(URL(string: "sideinstaller://install?url=https://example.com/a.ipa")!))
    }
}
