import Foundation
import Testing
import UIKit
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
        #expect(SourcesManager.installedApp(of: app, in: [
            try installed("com.SideStore.SideStore.X53M69UJ7U", "0.6.4")])?.version == "0.6.4")
        #expect(SourcesManager.installedApp(of: app, in: [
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

    /// An app whose only version is 1.0.1, with `fields` beside it.
    private func offered(_ fields: String) throws -> SourceApp {
        try #require(try source("""
        {"name": "Test", "apps": [{"bundleIdentifier": "com.example.app", "name": "App",
          "versions": [{"version": "1.0.1", \(fields) "downloadURL": "https://example.com/app.ipa"}]}]}
        """).apps.first)
    }

    /// That version as it's noted when it's installed.
    private func noted(_ fields: String, from other: URL? = nil) throws -> SourceRelease {
        let version = try #require(try offered(fields).latest)
        return SourceRelease(version, source: other ?? sourceURL)
    }

    private func onDevice(_ app: SourceApp, version: String = "1.0.1", build: String? = "2",
                          release: SourceRelease? = nil) -> SourceListing {
        SourceListing(app: app, sourceURL: sourceURL, sourceName: "Test", installedVersion: version,
                      installedBuild: build, installedRelease: release)
    }

    @Test("The build and marketing versions are read, listed or at the top level")
    func buildAndMarketingVersions() throws {
        let apps = try source("""
        {"name": "Test", "apps": [
          {"bundleIdentifier": "com.example.listed", "name": "Listed", "versions": [
             {"version": "1.0.1", "buildVersion": "2", "marketingVersion": "1.0.2",
              "downloadURL": "https://example.com/1.ipa"},
             {"version": "1.0", "downloadURL": "https://example.com/0.ipa"}]},
          {"bundleIdentifier": "com.example.flat", "name": "Flat", "version": "1.0.1", "buildVersion": "3",
           "marketingVersion": "1.0.3", "downloadURL": "https://example.com/flat.ipa"}
        ]}
        """).apps
        let listed = apps[0], flat = apps[1]
        #expect(listed.versions.map(\.buildVersion) == ["2", nil])
        #expect(listed.versions.map(\.marketingVersion) == ["1.0.2", nil])
        #expect(flat.latest?.buildVersion == "3")
        #expect(flat.latest?.marketingVersion == "1.0.3")
    }

    @Test("A newer marketing version of the same version and build is an update (#266)")
    func marketingUpdates() throws {
        let oldFields = #""buildVersion": "2", "marketingVersion": "1.0.1","#
        let newFields = #""buildVersion": "2", "marketingVersion": "1.0.2","#
        let unnamedFields = #""buildVersion": "2","#
        let old = try offered(oldFields), new = try offered(newFields), unnamed = try offered(unnamedFields)
        let named = try offered(#""buildVersion": "2", "marketingVersion": "Spring 2","#)
        let oldNoted = try noted(oldFields), newNoted = try noted(newFields)
        let unnamedNoted = try noted(unnamedFields)
        let elsewhere = try noted(oldFields, from: URL(string: "https://example.org/source.json"))

        let update = onDevice(new, release: oldNoted).update
        #expect(update?.from == "1.0.1")
        #expect(update?.to == "1.0.2")
        // Once it's installed, or when the source goes back to the older one.
        #expect(!onDevice(new, release: newNoted).hasUpdate)
        #expect(!onDevice(old, release: newNoted).hasUpdate)
        // Nothing to compare with: no record, one without a marketing version,
        // or another source's.
        #expect(!onDevice(new).hasUpdate)
        #expect(!onDevice(new, release: unnamedNoted).hasUpdate)
        #expect(!onDevice(new, release: elsewhere).hasUpdate)
        // The source has none any more, or a name.
        #expect(!onDevice(unnamed, release: oldNoted).hasUpdate)
        #expect(!onDevice(named, release: oldNoted).hasUpdate)
        // Another tool has installed a newer version or build since.
        #expect(!onDevice(new, version: "1.0.3", release: oldNoted).hasUpdate)
        #expect(!onDevice(new, build: "3", release: oldNoted).hasUpdate)
    }

    @Test("A newer build of the same version is an update")
    func buildUpdates() throws {
        let fields = #""buildVersion": "10","#
        let app = try offered(fields), release = try noted(fields)
        let update = onDevice(app, build: "9").update
        #expect(update?.from == "1.0.1 (9)")
        #expect(update?.to == "1.0.1 (10)")
        #expect(!onDevice(app, build: "10").hasUpdate)
        #expect(!onDevice(app, build: "11").hasUpdate)
        #expect(!onDevice(app, build: "1A23").hasUpdate)
        #expect(!onDevice(app, build: nil).hasUpdate)
        // Installed from that release, whose IPA has another build number.
        #expect(!onDevice(app, build: "9", release: release).hasUpdate)
    }

    @Test("An install is noted as the source release its IPA was downloaded as")
    func releaseLedger() throws {
        let suite = "SourcesTests"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }
        let ipa = FileManager.default.temporaryDirectory
            .appendingPathComponent("SourcesTests-\(UUID().uuidString).ipa")
        defer { try? FileManager.default.removeItem(at: ipa) }
        try Data("one".utf8).write(to: ipa)
        let release = try noted(#""buildVersion": "2", "marketingVersion": "1.0.1","#)
        let id = "com.example.app.ABCDE12345"

        SourceReleaseLedger.recordInstall(id, from: ipa, defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults).isEmpty)
        SourceReleaseLedger.recordDownload(ipa, of: release, defaults: defaults)
        SourceReleaseLedger.recordInstall(id, from: ipa, defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults) == [id: release])

        // It goes with the app.
        SourceReleaseLedger.keep([id], defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults) == [id: release])
        SourceReleaseLedger.keep(["com.example.other"], defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults).isEmpty)

        // Another file under the same name isn't that release, and installing
        // it clears the record.
        SourceReleaseLedger.recordInstall(id, from: ipa, defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults) == [id: release])
        try Data("another".utf8).write(to: ipa)
        SourceReleaseLedger.recordInstall(id, from: ipa, defaults: defaults)
        #expect(SourceReleaseLedger.installed(defaults).isEmpty)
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

    @Test("One source's apps on their own, or every source's when it has none")
    func pickedSource() throws {
        func offering(_ name: String, _ apps: Int) throws -> AppSource {
            let entries = (0..<apps).map {
                #"{"bundleIdentifier": "com.example.app\#($0)", "name": "App \#($0)", "version": "1.0", "downloadURL": "https://example.com/\#(name)/\#($0).ipa"}"#
            }
            return try source(#"{"name": "\#(name)", "apps": [\#(entries.joined(separator: ","))]}"#)
        }
        let first = URL(string: "https://example.com/first.json")!
        let second = URL(string: "https://example.com/second.json")!
        let empty = URL(string: "https://example.com/empty.json")!
        let manager = SourcesManager(loaded: [(first, try offering("First", 2)),
                                              (second, try offering("Second", 1)),
                                              (empty, try offering("Empty", 0))])
        #expect(manager.sourcesWithApps == [first, second])
        #expect(manager.shownSource == nil)
        // Both offer App 0, told apart by the source.
        #expect(manager.listings(installed: []).filter { $0.app.name == "App 0" }
            .map(\.sourceName).sorted() == ["First", "Second"])
        manager.pickedSource = second
        #expect(manager.shownSource == second)
        manager.pickedSource = empty
        #expect(manager.shownSource == nil)
        manager.pickedSource = URL(string: "https://example.com/gone.json")
        #expect(manager.shownSource == nil)
    }

    @Test("The list is kept in the user's order, with FrizzleM's first until it's moved")
    func orderAndOff() throws {
        let name = "SourcesTests.order"
        let defaults = try #require(UserDefaults(suiteName: name))
        defaults.removePersistentDomain(forName: name)
        defer { defaults.removePersistentDomain(forName: name) }
        let own = SourcesManager.builtIn[0]
        let first = URL(string: "https://example.com/first.json")!, second = URL(string: "https://example.com/second.json")!
        // As every version before this one kept it: without FrizzleM's.
        defaults.set([first, second].map(\.absoluteString), forKey: "sources.urls")
        let manager = SourcesManager(defaults: defaults)
        #expect(manager.urls == [own, first, second])
        manager.move(own, by: 1)
        manager.move(second, by: 5)
        manager.setRead(first, false)
        manager.setRead(own, false)
        manager.setShowsNews(second, false)
        let again = SourcesManager(defaults: defaults)
        #expect(again.urls == [first, own, second])
        #expect(again.readURLs == [own, second])
        #expect(again.quiet == [second])
        #expect(again.exported == [first, own, second].map { $0.absoluteString + "\n" }.joined())
        again.remove(first)
        #expect(SourcesManager(defaults: defaults).off.isEmpty)
    }

    @Test("A source turned off shows no apps and no news, a quiet one no news")
    func offAndQuiet() throws {
        let name = "SourcesTests.off"
        let defaults = try #require(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        func offering(_ name: String, _ day: Int) throws -> AppSource {
            try source(#"{"name": "\#(name)", "apps": [{"bundleIdentifier": "com.example.app", "name": "App", "version": "1.0", "downloadURL": "https://example.com/1.ipa"}], "news": [{"title": "\#(name)'s", "date": "2026-11-0\#(day)", "appID": "com.example.app"}, {"title": " "}, {"caption": "No title"}]}"#)
        }
        let first = URL(string: "https://example.com/first.json")!, second = URL(string: "https://example.com/second.json")!
        let manager = SourcesManager(loaded: [(first, try offering("First", 1)), (second, try offering("Second", 2))],
                                     defaults: defaults)
        #expect(manager.news.map(\.story.title) == ["Second's", "First's"])
        #expect(manager.listings(installed: []).count == 2)
        manager.setShowsNews(second, false)
        #expect(manager.news.map(\.sourceName) == ["First"])
        manager.pickedSource = first
        manager.setRead(first, false)
        #expect(manager.news.isEmpty)
        #expect(manager.listings(installed: []).map(\.sourceName) == ["Second"])
        #expect(manager.pickedSource == nil)
        // Its name still stands in the list.
        #expect(manager.name(of: first) == "First")
    }

    @Test("The sources in a text: links one under the other, a website's links, or a JSON list")
    func importedLinks() {
        func links(_ text: String) -> [String] { SourcesManager.links(in: text).map(\.absoluteString) }
        #expect(links("""
            My sources: https://example.com/a.json, and
            altstore://source?url=https://example.com/b.json
            https://example.com/a.json
            sideinstaller://source?url=https%3A%2F%2Fexample.com%2Fc.json
            """) == ["https://example.com/a.json", "https://example.com/b.json", "https://example.com/c.json"])
        #expect(links(#"["https://example.com/a.json", {"url": "https://example.com/b.json"}]"#)
                == ["https://example.com/a.json", "https://example.com/b.json"])
        #expect(links(#"{"sources": [{"sourceURL": "https://example.com/a.json", "name": "A"}]}"#)
                == ["https://example.com/a.json"])
        #expect(links("no links here, example.com neither").isEmpty)
    }

    @Test("A link that adds a source brings back the very address it was made for")
    func addingLink() throws {
        let source = URL(string: "https://example.com/source.json?token=a&sig=b%20c")!
        let link = try #require(DeepLink.sourceLink(for: source))
        guard case .link(.source(let read)) = DeepLink.parse(link, answersSideStore: false) else {
            Issue.record("\(link) isn't read as a source")
            return
        }
        #expect(read == source)
        #expect(SourcesManager.sourceLink(link.absoluteString) == source)
        guard case .invalid = DeepLink.parse(URL(string: "sideinstaller://source")!, answersSideStore: false) else {
            Issue.record("a link with no source in it was taken")
            return
        }
    }

    @Test("The updates are counted again once what's installed changes")
    func updateCount() throws {
        let offered = try source(#"{"name": "Test", "apps": [{"bundleIdentifier": "com.example.app", "name": "App", "version": "2.0", "downloadURL": "https://example.com/2.ipa"}]}"#)
        let manager = SourcesManager(loaded: [(sourceURL, offered)])
        func installed(_ version: String) throws -> [SideloadedAppStatus] {
            let plist: [String: Any] = ["ProfileValidated": true, "CFBundleIdentifier": "com.example.app",
                                        "CFBundleShortVersionString": version]
            return [SideloadedAppStatus(app: try #require(SideloadedApp(plist: plist)), profiles: [])]
        }
        #expect(manager.updateCount(installed: []) == 0)
        #expect(manager.updateCount(installed: try installed("1.0")) == 1)
        #expect(manager.updateCount(installed: try installed("1.0")) == 1)
        #expect(manager.updateCount(installed: try installed("2.0")) == 0)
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

    @Test("An icon is decoded at the size it is drawn, whatever its own")
    func iconThumbnail() throws {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let large = UIGraphicsImageRenderer(size: CGSize(width: 1024, height: 512), format: format).image { context in
            UIColor.red.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 1024, height: 512))
        }
        let png = try #require(large.pngData())
        let small = try #require(IconThumbnails.thumbnail(of: png, pixels: 96)?.cgImage)
        #expect(small.width == 96)
        #expect(small.height == 48)
        #expect(IconThumbnails.thumbnail(of: Data("not a picture".utf8), pixels: 96) == nil)
        #expect(IconThumbnails.thumbnail(of: png, pixels: 0) == nil)
    }
}
