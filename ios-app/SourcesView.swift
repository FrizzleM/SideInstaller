import CryptoKit
import ImageIO
import SwiftUI

// MARK: - Source format

/// An app source in the AltStore format, the JSON SideStore and AltStore read:
/// a name, and the apps it offers with their versions and release notes.
/// Decoded leniently: an app the source describes badly is left out rather
/// than failing the whole source.
struct AppSource: Decodable, Equatable {
    let name: String
    let identifier: String?
    let iconURL: URL?
    let website: URL?
    let apps: [SourceApp]
    /// Its news, the newest first, ten at most.
    let news: [SourceStory]

    private enum CodingKeys: String, CodingKey {
        case name, identifier, iconURL, website, apps, news
    }

    private static let mostNews = 10

    /// Who makes the apps: the developer every app names, or the first one's.
    var developerName: String? {
        apps.lazy.compactMap(\.developerName).first { !$0.isEmpty }
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = (try? c.decode(String.self, forKey: .name)) ?? ""
        identifier = try? c.decode(String.self, forKey: .identifier)
        iconURL = SourceApp.url(try? c.decode(String.self, forKey: .iconURL))
        website = SourceApp.url(try? c.decode(String.self, forKey: .website))
        let entries = (try? c.decode([Lenient<SourceApp>].self, forKey: .apps)) ?? []
        apps = entries.compactMap(\.value)
        let stories = ((try? c.decode([Lenient<SourceStory>].self, forKey: .news)) ?? []).compactMap(\.value)
        news = Array(stories.sorted { ($0.date ?? .distantPast) > ($1.date ?? .distantPast) }.prefix(Self.mostNews))
    }

    /// Wraps an element so one that fails to decode becomes nil.
    private struct Lenient<T: Decodable>: Decodable {
        let value: T?
        init(from decoder: Decoder) throws { value = try? T(from: decoder) }
    }
}

/// One of a source's news, as AltStore and SideStore show them in their News
/// tab.
struct SourceStory: Decodable, Equatable {
    let title: String
    let caption: String?
    let date: Date?
    let imageURL: URL?
    /// Where there's more to read.
    let link: URL?
    /// The bundle ID of the app it's about.
    let appID: String?

    private enum CodingKeys: String, CodingKey {
        case title, caption, date, imageURL, url, appID
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        title = try c.decode(String.self, forKey: .title).trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else {
            throw DecodingError.dataCorruptedError(forKey: .title, in: c, debugDescription: "no title")
        }
        caption = (try? c.decode(String.self, forKey: .caption))?.trimmingCharacters(in: .whitespacesAndNewlines)
        date = SourceVersion.date(try? c.decode(String.self, forKey: .date))
        imageURL = SourceApp.url(try? c.decode(String.self, forKey: .imageURL))
        link = SourceApp.url(try? c.decode(String.self, forKey: .url))
        appID = try? c.decode(String.self, forKey: .appID)
    }
}

/// One app a source offers.
struct SourceApp: Decodable, Equatable {
    let bundleIdentifier: String
    let name: String
    let developerName: String?
    let subtitle: String?
    let localizedDescription: String?
    let iconURL: URL?
    /// Newest first. Built from the `stable` one of its `releaseChannels`, or
    /// from the app's top-level `version` and `downloadURL`, for a source that
    /// has no `versions` list.
    let versions: [SourceVersion]
    /// Its other release channels, such as nightly builds.
    let betaTracks: [SourceTrack]
    /// Pictures of the app, a few at most.
    let screenshots: [URL]

    /// The newest version this iPhone's iOS takes; the newest of all when it
    /// takes none of them.
    var latest: SourceVersion? { versions.first(where: \.runsHere) ?? versions.first }

    /// The versions but `latest`, newest first.
    var otherVersions: [SourceVersion] { versions.filter { $0.id != latest?.id } }

    /// Every release the page doesn't offer at its top, with the beta track
    /// it's from: the versions first, then each track's.
    var history: [(version: SourceVersion, track: String?)] {
        otherVersions.map { ($0, nil) }
            + betaTracks.flatMap { track in track.otherVersions.map { ($0, track.name) } }
    }

    private enum CodingKeys: String, CodingKey {
        case bundleIdentifier, name, developerName, subtitle, localizedDescription,
             iconURL, versions, version, buildVersion, marketingVersion, versionDate,
             versionDescription, downloadURL, size, minOSVersion, maxOSVersion, patreon,
             releaseChannels, screenshots, screenshotURLs
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        // AltStore shows an app with Patreon terms only to the developer's
        // patrons, and its downloads are patreon.com links that need their
        // Patreon sign-in: AltStore's own source lists its betas that way.
        if c.contains(.patreon), (try? c.decodeNil(forKey: .patreon)) == false {
            throw DecodingError.dataCorruptedError(forKey: .patreon, in: c,
                                                   debugDescription: "only for Patreon backers")
        }
        bundleIdentifier = try c.decode(String.self, forKey: .bundleIdentifier)
        name = try c.decode(String.self, forKey: .name)
        developerName = try? c.decode(String.self, forKey: .developerName)
        subtitle = try? c.decode(String.self, forKey: .subtitle)
        localizedDescription = try? c.decode(String.self, forKey: .localizedDescription)
        iconURL = Self.url(try? c.decode(String.self, forKey: .iconURL))

        var tracks: [SourceTrack] = []
        for track in ((try? c.decode([LenientTrack].self, forKey: .releaseChannels)) ?? []).compactMap(\.value)
        where !tracks.contains(where: { $0.name == track.name }) {
            tracks.append(track)
        }
        betaTracks = tracks.filter { !$0.isStable }
        screenshots = Self.screenshots(in: c)

        var versions = ((try? c.decode([Lenient].self, forKey: .versions)) ?? []).compactMap(\.value)
        if versions.isEmpty {
            versions = tracks.first(where: \.isStable)?.versions ?? []
        }
        if versions.isEmpty,
           let version = try? c.decode(String.self, forKey: .version),
           let link = Self.url(try? c.decode(String.self, forKey: .downloadURL)) {
            versions = [SourceVersion(
                version: version,
                buildVersion: try? c.decode(String.self, forKey: .buildVersion),
                marketingVersion: try? c.decode(String.self, forKey: .marketingVersion),
                date: SourceVersion.date(try? c.decode(String.self, forKey: .versionDate)),
                notes: try? c.decode(String.self, forKey: .versionDescription),
                downloadURL: link,
                size: try? c.decode(Int64.self, forKey: .size),
                minimumOS: try? c.decode(String.self, forKey: .minOSVersion),
                maximumOS: try? c.decode(String.self, forKey: .maxOSVersion))]
        }
        guard !versions.isEmpty || !betaTracks.isEmpty else {
            throw DecodingError.dataCorruptedError(forKey: .versions, in: c,
                                                   debugDescription: "no version to install")
        }
        self.versions = versions
    }

    /// An http(s) link, or nil for anything else.
    static func url(_ text: String?) -> URL? {
        guard let text, let url = URL(string: text.trimmingCharacters(in: .whitespacesAndNewlines)),
              let scheme = url.scheme?.lowercased(), scheme == "https" || scheme == "http"
        else { return nil }
        return url
    }

    /// The screenshots as sources give them: links, or objects with an
    /// `imageURL`, for every device or under `iphone` and `ipad`; or the older
    /// `screenshotURLs`.
    private static func screenshots(in c: KeyedDecodingContainer<CodingKeys>) -> [URL] {
        var links = (try? c.decode([Screenshot].self, forKey: .screenshots)) ?? []
        if links.isEmpty, let devices = try? c.decode([String: [Screenshot]].self, forKey: .screenshots) {
            links = (devices["iphone"] ?? []) + (devices["ipad"] ?? [])
        }
        if links.isEmpty { links = (try? c.decode([Screenshot].self, forKey: .screenshotURLs)) ?? [] }
        return Array(links.compactMap(\.url).prefix(6))
    }

    private struct Screenshot: Decodable {
        let url: URL?
        private enum CodingKeys: String, CodingKey { case imageURL }
        init(from decoder: Decoder) throws {
            let text = (try? decoder.singleValueContainer().decode(String.self))
                ?? (try? decoder.container(keyedBy: CodingKeys.self).decode(String.self, forKey: .imageURL))
            url = SourceApp.url(text)
        }
    }

    private struct Lenient: Decodable {
        let value: SourceVersion?
        init(from decoder: Decoder) throws { value = try? SourceVersion(from: decoder) }
    }

    private struct LenientTrack: Decodable {
        let value: SourceTrack?
        init(from decoder: Decoder) throws { value = try? SourceTrack(from: decoder) }
    }
}

/// One of an app's release channels, in SideStore's format: nightly builds,
/// say, next to the versions everyone gets.
struct SourceTrack: Decodable, Equatable, Identifiable {
    /// As the source calls it, in lowercase, e.g. "nightly".
    let name: String
    /// Newest first, never empty.
    let versions: [SourceVersion]

    var id: String { name }
    var isStable: Bool { name == "stable" }

    /// The newest build this iPhone's iOS takes; the newest of all when it
    /// takes none of them.
    var latest: SourceVersion { versions.first(where: \.runsHere) ?? versions[0] }
    var otherVersions: [SourceVersion] { versions.filter { $0.id != latest.id } }

    private enum CodingKeys: String, CodingKey { case track, releases }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = try c.decode(String.self, forKey: .track)
            .trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        versions = try c.decode([Lenient].self, forKey: .releases).compactMap(\.value)
        guard !name.isEmpty, !versions.isEmpty else {
            throw DecodingError.dataCorruptedError(forKey: .releases, in: c,
                                                   debugDescription: "no release to install")
        }
    }

    private struct Lenient: Decodable {
        let value: SourceVersion?
        init(from decoder: Decoder) throws { value = try? SourceVersion(from: decoder) }
    }
}

/// One version of a source's app, with its release notes.
struct SourceVersion: Decodable, Equatable, Identifiable {
    /// The app's `CFBundleShortVersionString`.
    let version: String
    /// The app's `CFBundleVersion`, where the source gives it.
    let buildVersion: String?
    /// The version as the developer names it, which needn't match the app's
    /// own two.
    let marketingVersion: String?
    let date: Date?
    let notes: String?
    let downloadURL: URL
    let size: Int64?
    /// The oldest and the newest iOS it takes, e.g. "17.4", where the source
    /// says.
    let minimumOS: String?
    let maximumOS: String?

    var id: String { version + "|" + downloadURL.absoluteString }

    /// True when this iPhone's iOS is one it takes, as far as the source says.
    var runsHere: Bool {
        SideStoreDownloader.runs(on: ProcessInfo.processInfo.operatingSystemVersion,
                                 from: minimumOS, to: maximumOS)
    }

    /// The iOS versions it takes, e.g. "iOS 18.0+"; nil when it takes all.
    var osRange: String? {
        switch (minimumOS, maximumOS) {
        case (nil, nil):          return nil
        case (let min?, nil):     return "iOS \(min)+"
        case (nil, let max?):     return "iOS ≤ \(max)"
        case (let min?, let max?): return "iOS \(min)–\(max)"
        }
    }

    init(version: String, buildVersion: String?, marketingVersion: String?, date: Date?,
         notes: String?, downloadURL: URL, size: Int64?, minimumOS: String?, maximumOS: String?) {
        self.version = version
        self.buildVersion = buildVersion
        self.marketingVersion = marketingVersion
        self.date = date
        self.notes = notes
        self.downloadURL = downloadURL
        self.size = size
        self.minimumOS = minimumOS
        self.maximumOS = maximumOS
    }

    private enum CodingKeys: String, CodingKey {
        case version, buildVersion, marketingVersion, date, localizedDescription, downloadURL,
             size, minOSVersion, maxOSVersion
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        version = try c.decode(String.self, forKey: .version)
        buildVersion = try? c.decode(String.self, forKey: .buildVersion)
        marketingVersion = try? c.decode(String.self, forKey: .marketingVersion)
        guard let link = SourceApp.url(try c.decode(String.self, forKey: .downloadURL)) else {
            throw DecodingError.dataCorruptedError(forKey: .downloadURL, in: c,
                                                   debugDescription: "not an https link")
        }
        downloadURL = link
        date = Self.date(try? c.decode(String.self, forKey: .date))
        notes = try? c.decode(String.self, forKey: .localizedDescription)
        size = try? c.decode(Int64.self, forKey: .size)
        minimumOS = try? c.decode(String.self, forKey: .minOSVersion)
        maximumOS = try? c.decode(String.self, forKey: .maxOSVersion)
    }

    /// Sources write dates as ISO 8601, with or without the time.
    static func date(_ text: String?) -> Date? {
        guard let text else { return nil }
        let full = ISO8601DateFormatter()
        if let date = full.date(from: text) { return date }
        full.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = full.date(from: text) { return date }
        let day = DateFormatter()
        day.locale = Locale(identifier: "en_US_POSIX")
        day.timeZone = TimeZone(identifier: "UTC")
        day.dateFormat = "yyyy-MM-dd"
        return day.date(from: String(text.prefix(10)))
    }
}

/// A story with the source that tells it.
struct SourceNews: Identifiable, Equatable {
    let story: SourceStory
    let sourceURL: URL
    let sourceName: String

    var id: String { [sourceURL.absoluteString, story.title, story.date?.description ?? ""].joined(separator: "|") }

    /// "16 Nov 2026 · SideStore"
    @MainActor
    var byline: String {
        let day = story.date?.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted).locale(Localizer.locale))
        return Localizer.line([day, sourceName].compactMap { $0 })
    }
}

/// An app as the Sources page lists it: the app, the source it came from, and
/// what is installed of it.
struct SourceListing: Identifiable, Equatable {
    let app: SourceApp
    let sourceURL: URL
    let sourceName: String
    /// The version on this iPhone, when the device has been read.
    let installedVersion: String?
    /// The build number of that copy.
    var installedBuild: String? = nil
    /// The bundle ID it's installed as.
    var installedID: String? = nil
    /// The source release that copy was installed from, when SideInstaller
    /// installed it from the Sources page.
    var installedRelease: SourceRelease? = nil
    /// What it's called here, for an extra copy of LiveContainer.
    var installedName: String? = nil

    /// With the newest download too: a source may list several builds of one
    /// app under the same bundle id.
    var id: String {
        [sourceURL.absoluteString, app.bundleIdentifier, app.latest?.downloadURL.absoluteString ?? "", installedName ?? ""]
            .joined(separator: "|")
    }

    /// True when the source has a newer version than the installed one, and
    /// this iPhone's iOS takes it.
    var hasUpdate: Bool { update != nil }

    /// The update the source has, as the installed version and the new one are
    /// shown; nil when there is none. With the version unchanged, a newer build
    /// number is an update, and so is a newer marketing version than the one
    /// recorded at install. That one isn't in the app itself, so a copy with no
    /// record gets no update from it.
    var update: (from: String, to: String)? {
        guard let installedVersion, let latest = app.latest, latest.runsHere else { return nil }
        if UpdateChecker.isNewer(latest.version, than: installedVersion) {
            return (from: installedVersion, to: latest.version)
        }
        // The release already installed is no update, even where its IPA's build
        // number isn't the one the source gives: it would be offered forever.
        guard latest.version == installedVersion,
              installedRelease != SourceRelease(latest, source: sourceURL) else { return nil }
        if let build = latest.buildVersion, let installedBuild, build != installedBuild {
            guard Self.isNewerNumber(build, than: installedBuild) else { return nil }
            return (from: "\(installedVersion) (\(installedBuild))", to: "\(latest.version) (\(build))")
        }
        guard let installedRelease, installedRelease.source == sourceURL,
              installedRelease.version == latest.version,
              let old = installedRelease.marketingVersion, let new = latest.marketingVersion,
              Self.isNewerNumber(new, than: old) else { return nil }
        return (from: old, to: new)
    }

    /// `UpdateChecker.isNewer` for text a source may fill with anything: only
    /// dotted numbers are compared, as "1.3 (4)" or a name has no order.
    private static func isNewerNumber(_ lhs: String, than rhs: String) -> Bool {
        func isNumber(_ text: String) -> Bool {
            let core = text.split(separator: "-", maxSplits: 1).first ?? ""
            return core.split(separator: ".", omittingEmptySubsequences: false)
                .allSatisfy { Int($0) != nil }
        }
        return isNumber(lhs) && isNumber(rhs) && UpdateChecker.isNewer(lhs, than: rhs)
    }

    /// True when this iPhone has a newer version than `version`, so installing
    /// it goes back one. A source can lag behind the app's releases, and then
    /// even its newest version does: in November 2026 SideStore's own source
    /// still listed 0.6.2, though SideStore had released 0.6.4.
    func isDowngrade(to version: SourceVersion) -> Bool {
        guard let installedVersion else { return false }
        return UpdateChecker.isNewer(installedVersion, than: version.version)
    }
}

// MARK: - What was installed from a source

/// A source's release as it was when SideInstaller installed it. The installed
/// app doesn't carry its marketing version, so this is what a later release is
/// compared with.
struct SourceRelease: Codable, Equatable {
    let source: URL
    let version: String
    let buildVersion: String?
    let marketingVersion: String?

    init(_ version: SourceVersion, source: URL) {
        self.source = source
        self.version = version.version
        self.buildVersion = version.buildVersion
        self.marketingVersion = version.marketingVersion
    }
}

/// Which source release each IPA downloaded from the Sources page is, and
/// which one each installed app was installed from.
enum SourceReleaseLedger {
    private struct Download: Codable {
        /// Tells the file from another one put in its place later.
        let fingerprint: String
        let release: SourceRelease
    }

    /// `DownloadLedger.key` of the IPA → its release.
    private static let downloadsKey = "sources.downloadedReleases"
    /// Bundle ID on the device → the release installed.
    private static let installedKey = "sources.installedReleases"

    private static func read<T: Decodable>(_ key: String, _ defaults: UserDefaults) -> [String: T] {
        guard let data = defaults.data(forKey: key) else { return [:] }
        return (try? JSONDecoder().decode([String: T].self, from: data)) ?? [:]
    }

    private static func write<T: Encodable>(_ table: [String: T], _ key: String, _ defaults: UserDefaults) {
        guard let data = try? JSONEncoder().encode(table) else { return }
        defaults.set(data, forKey: key)
    }

    /// Notes that the IPA at `ipa` is `release`, and forgets the imports that
    /// are gone.
    static func recordDownload(_ ipa: URL, of release: SourceRelease, defaults: UserDefaults = .standard) {
        guard let fingerprint = DownloadLedger.fingerprint(ipa) else { return }
        let imports = Set(IPALibrary.customImports().map { DownloadLedger.key($0.url) })
        let recorded: [String: Download] = read(downloadsKey, defaults)
        var downloads = recorded.filter { imports.contains($0.key) }
        downloads[DownloadLedger.key(ipa)] = Download(fingerprint: fingerprint, release: release)
        write(downloads, downloadsKey, defaults)
    }

    /// The release the IPA at `ipa` was downloaded as, while it's still that
    /// file.
    private static func release(of ipa: URL, _ defaults: UserDefaults) -> SourceRelease? {
        let downloads: [String: Download] = read(downloadsKey, defaults)
        guard let download = downloads[DownloadLedger.key(ipa)],
              download.fingerprint == DownloadLedger.fingerprint(ipa) else { return nil }
        return download.release
    }

    /// Notes that `bundleID` was installed from the IPA at `ipa`. An IPA that
    /// didn't come from a source clears what an earlier install noted. `flush`
    /// is `InstalledAppsLedger.record`'s.
    static func recordInstall(_ bundleID: String, from ipa: URL?, flush: Bool = false,
                              defaults: UserDefaults = .standard) {
        var releases = installed(defaults)
        releases[bundleID] = ipa.flatMap { release(of: $0, defaults) }
        write(releases, installedKey, defaults)
        if flush { defaults.synchronize() }
    }

    /// The release each app was installed from, by its bundle ID on the device.
    static func installed(_ defaults: UserDefaults = .standard) -> [String: SourceRelease] {
        read(installedKey, defaults)
    }

    /// Forgets the release of an app SideInstaller has just deleted.
    static func forget(_ bundleID: String, defaults: UserDefaults = .standard) {
        keep(Set(installed(defaults).keys).subtracting([bundleID]), defaults: defaults)
    }

    /// Forgets the apps that aren't among `onDevice` any more.
    static func keep(_ onDevice: Set<String>, defaults: UserDefaults = .standard) {
        let releases = installed(defaults)
        let kept = releases.filter { onDevice.contains($0.key) }
        if kept.count != releases.count { write(kept, installedKey, defaults) }
    }
}

// MARK: - Manager

/// The sources the user added, what they offer, and which of their apps have
/// updates. Owned by `RootView`, so it survives tab switches. Installs go
/// through the same path as a `sideinstaller://install` link: the link popup
/// asks first, then the Install tab downloads, signs and installs.
@MainActor
final class SourcesManager: ObservableObject {

    /// A source's state after its last fetch.
    enum SourceState: Equatable {
        case loading
        case loaded(AppSource)
        case failed(String)
    }

    /// The sources, in the order the user has them.
    @Published private(set) var urls: [URL] = [] {
        didSet { forgetApps() }
    }
    /// The ones turned off: they stay in the list and aren't read.
    @Published private(set) var off: Set<URL> = [] {
        didSet { forgetApps() }
    }
    /// The ones whose news aren't shown.
    @Published private(set) var quiet: Set<URL> = [] {
        didSet { forgetApps() }
    }
    /// The ones that are read.
    var readURLs: [URL] { urls.filter { !off.contains($0) } }
    @Published private(set) var states: [URL: SourceState] = [:] {
        didSet { forgetApps() }
    }
    /// The one source whose apps the page lists, as picked there; nil lists
    /// every source's. Read it through `shownSource`.
    @Published var pickedSource: URL?
    /// Every app of every loaded source, by name. Kept until a source
    /// changes: a big source has thousands, and the page asks on every redraw.
    private var sortedApps: [OfferedApp]?
    /// The last `updateCount`, with what it was counted from. Kept until a
    /// source changes too: the tab bar asks each time `RootView` redraws.
    private var countedUpdates: (apps: [SideloadedAppStatus], releases: [String: SourceRelease], count: Int)?

    /// The news of the sources that show theirs, the newest first.
    private var sortedNews: [SourceNews]?

    private func forgetApps() {
        sortedApps = nil
        countedUpdates = nil
        sortedNews = nil
    }

    /// Why fetching a loaded source again failed. It keeps the apps it had,
    /// and its row says so.
    @Published private(set) var refreshErrors: [URL: String] = [:]
    /// True when a source couldn't be fetched the last time it was asked for.
    var hasErrors: Bool {
        readURLs.contains { url in
            if case .failed? = states[url] { true } else { refreshErrors[url] != nil }
        }
    }
    @Published private(set) var isAdding = false
    /// Why the last add failed, shown under the field.
    @Published var addError: String?

    /// How the last import went.
    @Published var importResult: String?

    private nonisolated static let storeKey = "sources.urls"
    private nonisolated static let offKey = "sources.off"
    private nonisolated static let quietKey = "sources.quiet"

    /// Sources every copy of SideInstaller starts with, listed first until
    /// they're moved. They can't be removed or turned off: FrizzleM's own, with SideInstaller in it, kept up to
    /// date with each release by the update-altsource workflow.
    nonisolated static let builtIn: [URL] = [
        URL(string: "https://raw.githubusercontent.com/FrizzleM/SideInstaller/main/frizzlem.json")!,
    ]

    /// Where the list is kept.
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        urls = Self.order(Self.kept(Self.storeKey, defaults))
        off = Set(Self.kept(Self.offKey, defaults)).subtracting(Self.builtIn)
        quiet = Set(Self.kept(Self.quietKey, defaults))
    }

    private nonisolated static func kept(_ key: String, _ defaults: UserDefaults) -> [URL] {
        (defaults.stringArray(forKey: key) ?? []).compactMap(URL.init(string:))
    }

    /// The sources that are read, as they're kept, for what runs without the
    /// page.
    nonisolated static var savedURLs: [URL] {
        let off = Set(kept(offKey, .standard)).subtracting(builtIn)
        return order(kept(storeKey, .standard)).filter { !off.contains($0) }
    }

    /// `saved` with the built-in sources, which come first until they've been
    /// moved.
    nonisolated static func order(_ saved: [URL]) -> [URL] {
        builtIn.filter { !saved.contains($0) } + saved
    }

    /// With `sources` already loaded, and no others, for the tests.
    init(loaded sources: [(url: URL, source: AppSource)], defaults: UserDefaults = .standard) {
        self.defaults = defaults
        urls = sources.map(\.url)
        states = Dictionary(uniqueKeysWithValues: sources.map { ($0.url, .loaded($0.source)) })
    }

    func isBuiltIn(_ url: URL) -> Bool { Self.builtIn.contains(url) }

    /// A well-known source offered under "Add a source", one tap to add.
    struct Suggestion: Identifiable {
        let name: String
        let developer: String
        let url: URL
        /// The GitHub account whose picture stands for the developer.
        let gitHub: String

        var id: URL { url }
        var picture: URL? { URL(string: "https://github.com/\(gitHub).png?size=128") }
    }

    /// The official sources of the apps SideInstaller installs. Any other
    /// source is added by its link.
    static let suggestions: [Suggestion] = [
        Suggestion(name: "SideStore", developer: "SideStore",
                   url: URL(string: "https://apps.sidestore.io")!, gitHub: "SideStore"),
        Suggestion(name: "AltStore", developer: "AltStore",
                   url: URL(string: "https://apps.altstore.io")!, gitHub: "altstoreio"),
        Suggestion(name: "LiveContainer + SideStore", developer: "LiveContainer",
                   url: URL(string: "https://github.com/LiveContainer/LiveContainer/releases/download/1.0/apps_ss_lc.json")!,
                   gitHub: "LiveContainer"),
    ]

    /// The suggestions not added yet.
    var openSuggestions: [Suggestion] {
        Self.suggestions.filter { !urls.contains($0.url) }
    }

    var isRefreshing: Bool { states.values.contains(.loading) }

    /// What the source at `url` offers, once it loaded.
    func loadedSource(_ url: URL) -> AppSource? {
        if case .loaded(let source)? = states[url] { return source }
        return nil
    }

    /// The name of the source at `url`, or where it's hosted until it loaded.
    func name(of url: URL) -> String {
        loadedSource(url).map { Self.name(of: $0, at: url) } ?? url.host ?? url.absoluteString
    }

    /// The sources with apps to list, in the user's order.
    var sourcesWithApps: [URL] {
        readURLs.filter { loadedSource($0)?.apps.isEmpty == false }
    }

    /// The news to show, the newest first.
    var news: [SourceNews] {
        if let sortedNews { return sortedNews }
        let sorted = readURLs.filter { !quiet.contains($0) }.flatMap { url -> [SourceNews] in
            guard let source = loadedSource(url) else { return [] }
            let name = Self.name(of: source, at: url)
            return source.news.map { SourceNews(story: $0, sourceURL: url, sourceName: name) }
        }
        .sorted { ($0.story.date ?? .distantPast) > ($1.story.date ?? .distantPast) }
        sortedNews = sorted
        return sorted
    }

    /// The source picked, while it has apps to list. Without them it's as if
    /// none were picked, so the page is never left empty by one that failed.
    var shownSource: URL? {
        pickedSource.flatMap { sourcesWithApps.contains($0) ? $0 : nil }
    }

    /// Every app of every source that loaded, by name. An app two sources
    /// both offer is listed under each.
    func listings(installed apps: [SideloadedAppStatus]) -> [SourceListing] {
        let releases = SourceReleaseLedger.installed()
        return offeredApps().map {
            Self.listing($0, installed: Self.installedApp(of: $0.app, in: apps), releases: releases)
        }
    }

    /// The same for the extra copies of LiveContainer among `apps`, which its
    /// updates are for too. The page lists LiveContainer once, so these are only
    /// for Update all.
    func copyListings(installed apps: [SideloadedAppStatus]) -> [SourceListing] {
        let copies = apps.compactMap { status in status.signing?.copy.map { (status.app, $0.name) } }
        guard !copies.isEmpty else { return [] }
        let releases = SourceReleaseLedger.installed()
        return offeredApps().filter { $0.app.bundleIdentifier == LiveContainerCopy.original }.flatMap { offered in
            copies.map { Self.listing(offered, installed: $0.0, named: $0.1, releases: releases) }
        }
    }

    private static func listing(_ offered: OfferedApp, installed: SideloadedApp?, named name: String? = nil,
                                releases: [String: SourceRelease]) -> SourceListing {
        SourceListing(app: offered.app, sourceURL: offered.sourceURL, sourceName: offered.sourceName,
                      installedVersion: installed?.version, installedBuild: installed?.build,
                      installedID: installed?.bundleID,
                      installedRelease: installed.flatMap { releases[$0.bundleID] }, installedName: name)
    }

    /// An app with the source that offers it.
    private struct OfferedApp {
        let app: SourceApp
        let sourceURL: URL
        let sourceName: String
    }

    private func offeredApps() -> [OfferedApp] {
        if let sortedApps { return sortedApps }
        let sorted = readURLs.flatMap { url -> [OfferedApp] in
            guard let source = loadedSource(url) else { return [] }
            let name = Self.name(of: source, at: url)
            return source.apps.map { OfferedApp(app: $0, sourceURL: url, sourceName: name) }
        }
        .sorted { $0.app.name.localizedCaseInsensitiveCompare($1.app.name) == .orderedAscending }
        sortedApps = sorted
        return sorted
    }

    /// The copy of `app` on this iPhone, from what the Sideloaded apps page
    /// read. SideInstaller signs an app as `<bundle id>.<team id>`, so that
    /// counts as the same app, and so does one it put under another's App ID.
    static func installedApp(of app: SourceApp, in apps: [SideloadedAppStatus]) -> SideloadedApp? {
        apps.first {
            ProfileMatcher.installed($0.ownID, isBuiltFrom: app.bundleIdentifier, teamID: nil)
        }?.app
    }

    /// How many apps on this iPhone a source has a newer version of.
    func updateCount(installed apps: [SideloadedAppStatus]) -> Int {
        guard !apps.isEmpty else { return 0 }
        let releases = SourceReleaseLedger.installed()
        if let countedUpdates, countedUpdates.apps == apps, countedUpdates.releases == releases {
            return countedUpdates.count
        }
        let count = (listings(installed: apps) + copyListings(installed: apps)).filter(\.hasUpdate).count
        countedUpdates = (apps, releases, count)
        return count
    }

    /// The GitHub account a source is published from, read from where it is
    /// hosted (`<owner>.github.io`, `raw.githubusercontent.com/<owner>/…`,
    /// `github.com/<owner>/…`) or from its website.
    static func gitHubOwner(of url: URL, website: URL? = nil) -> String? {
        if let known = suggestions.first(where: { $0.url == url }) { return known.gitHub }
        for link in [url, website].compactMap({ $0 }) {
            guard let host = link.host?.lowercased() else { continue }
            let parts = link.path.split(separator: "/").map(String.init)
            if host.hasSuffix(".github.io") {
                return String(host.dropLast(".github.io".count))
            }
            if ["raw.githubusercontent.com", "github.com", "www.github.com",
                "objects.githubusercontent.com"].contains(host), let owner = parts.first {
                return owner
            }
        }
        return nil
    }

    /// The picture for a source's row: its developer's GitHub picture when it
    /// comes from GitHub, else its first app's icon, else the source's own.
    static func picture(of source: AppSource?, at url: URL) -> (primary: URL?, fallback: URL?) {
        let appIcon = source?.apps.lazy.compactMap(\.iconURL).first ?? source?.iconURL
        if let owner = gitHubOwner(of: url, website: source?.website),
           let avatar = URL(string: "https://github.com/\(owner).png?size=128") {
            return (avatar, appIcon)
        }
        return (appIcon, nil)
    }

    /// Checks for updates without the page open: fetches the sources and, while
    /// this iPhone is in reach (`Engine.readsDeviceQuietly`), reads which apps
    /// are installed. Called once when SideInstaller opens, as `UpdateChecker`
    /// checks SideInstaller itself.
    func checkAtLaunch(apps: SideloadedAppsManager) async {
        guard !urls.isEmpty else { return }
        apps.autoLoad()
        await refresh()
    }

    static func name(of source: AppSource, at url: URL) -> String {
        source.name.isEmpty ? (url.host ?? url.absoluteString) : source.name
    }

    // MARK: Adding and removing

    /// Adds the source at `text`: an https link to its JSON, or an
    /// `altstore://source?url=` / `sidestore://source?url=` link. Fetched first,
    /// so only a working source is kept. Returns true once added.
    @discardableResult
    func add(_ text: String) async -> Bool {
        addError = nil
        guard let url = Self.sourceLink(text) else {
            addError = L("That isn't a source link. Paste the whole https:// address of the source.")
            return false
        }
        if off.contains(url) {
            setRead(url, true)
            return true
        }
        guard !urls.contains(url) else {
            addError = L("That source is already added.")
            return false
        }
        isAdding = true
        defer { isAdding = false }
        do {
            let (source, data) = try await Self.fetch(url)
            Self.keep(data, of: url)
            urls.append(url)
            states[url] = .loaded(source)
            save()
            Engine.shared.log("Sources: added \(url.absoluteString) (\(source.apps.count) apps).")
            return true
        } catch {
            addError = Self.describe(error)
            Engine.shared.log("⛔️ Sources: couldn't add \(url.absoluteString): \(addError ?? "")")
            return false
        }
    }

    func remove(_ url: URL) {
        guard !isBuiltIn(url) else { return }
        urls.removeAll { $0 == url }
        states[url] = nil
        refreshErrors[url] = nil
        off.remove(url)
        quiet.remove(url)
        if pickedSource == url { pickedSource = nil }
        try? FileManager.default.removeItem(at: Self.keptFile(of: url))
        save()
        Engine.shared.log("Sources: removed \(url.absoluteString).")
    }

    private func save() {
        for (key, urls) in [(Self.storeKey, urls), (Self.offKey, Array(off)), (Self.quietKey, Array(quiet))] {
            defaults.set(urls.map(\.absoluteString), forKey: key)
        }
    }

    /// Reads a source again, or leaves it in the list unread: its apps, their
    /// updates and its news go.
    func setRead(_ url: URL, _ isRead: Bool) {
        guard !isBuiltIn(url) else { return }
        if isRead { off.remove(url) } else { off.insert(url) }
        refreshErrors[url] = nil
        if !isRead, pickedSource == url { pickedSource = nil }
        save()
        Engine.shared.log("Sources: \(url.absoluteString) is \(isRead ? "read again" : "turned off").")
        if isRead { Task { await refresh() } }
    }

    func setShowsNews(_ url: URL, _ shows: Bool) {
        if shows { quiet.remove(url) } else { quiet.insert(url) }
        save()
    }

    /// Moves a source `places` down the list, or up when it's negative.
    func move(_ url: URL, by places: Int) {
        guard let from = urls.firstIndex(of: url) else { return }
        let to = min(max(from + places, 0), urls.count - 1)
        guard to != from else { return }
        var moved = urls
        moved.insert(moved.remove(at: from), at: to)
        urls = moved
        save()
    }

    // MARK: Importing and exporting

    /// The most sources one import adds.
    private static let mostImported = 200

    /// The links of the user's sources, one under the other, as siboot has them
    /// too.
    var exported: String { urls.map(\.absoluteString).joined(separator: "\n") + "\n" }

    /// The sources a text names, in its order: links one after another, as they
    /// are exported, or a JSON list of them.
    nonisolated static func links(in text: String) -> [URL] {
        var found: [String] = []
        func walk(_ value: Any) {
            switch value {
            case let text as String:         found.append(text)
            case let list as [Any]:          list.forEach(walk)
            case let object as [String: Any]:
                for key in ["sources", "url", "sourceURL"] { object[key].map(walk) }
            default:                         break
            }
        }
        if let json = try? JSONSerialization.jsonObject(with: Data(text.utf8)) {
            walk(json)
        } else {
            found = text.matches(of: /(?i)(?:https?|altstore|sidestore|feather|sideinstaller):\/\/[^\s"'<>|]+/).map {
                String($0.output).trimmingCharacters(in: CharacterSet(charactersIn: ".,;)"))
            }
        }
        var seen: Set<URL> = []
        return found.filter { $0.contains("://") }.compactMap(sourceLink).filter { seen.insert($0).inserted }
    }

    /// Adds the sources `text` names, each once it was read. One that can't be
    /// is left out, and why is said with how many were added.
    func importSources(from text: String) async {
        let links = Self.links(in: text)
        guard !links.isEmpty else {
            importResult = L("There's no source link in it.")
            return
        }
        guard !isAdding else { return }
        isAdding = true
        defer { isAdding = false }
        let new = links.filter { !urls.contains($0) }.prefix(Self.mostImported)
        var read: [URL: AppSource] = [:], failed: [URL: String] = [:]
        // Eight at a time.
        for start in stride(from: 0, to: new.count, by: 8) {
            await withTaskGroup(of: (URL, Result<(AppSource, Data), Error>).self) { group in
                for url in new.dropFirst(start).prefix(8) {
                    group.addTask {
                        do { return (url, .success(try await Self.fetch(url, retrying: true))) }
                        catch { return (url, .failure(error)) }
                    }
                }
                for await (url, result) in group {
                    switch result {
                    case .success(let (source, data)):
                        Self.keep(data, of: url)
                        read[url] = source
                    case .failure(let error):
                        failed[url] = Self.describe(error)
                    }
                }
            }
        }
        let added = new.filter { read[$0] != nil && !urls.contains($0) }
        for url in added { states[url] = read[url].map(SourceState.loaded) }
        urls += added
        save()
        var said: [String] = []
        if !added.isEmpty { said.append(added.count == 1 ? L("Added 1 source.") : L("Added %d sources.", added.count)) }
        let had = links.count - links.filter { new.contains($0) }.count
        if had > 0 { said.append(had == 1 ? L("You already had 1 of them.") : L("You already had %d of them.", had)) }
        if !failed.isEmpty {
            var names = new.filter { failed[$0] != nil }.map { "\($0.host ?? $0.absoluteString) (\(failed[$0] ?? ""))" }
            if names.count > 5 { names = names.prefix(5) + [L("%d more", names.count - 5)] }
            said.append(L("Not added: %@", names.joined(separator: ", ")))
        }
        importResult = said.joined(separator: "\n")
        Engine.shared.log("Sources: imported \(added.count) of \(links.count).")
    }

    /// The source a pasted link points at.
    nonisolated static func sourceLink(_ text: String) -> URL? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if let components = URLComponents(string: trimmed),
           let scheme = components.scheme?.lowercased(),
           ["altstore", "sidestore", "feather", DeepLink.scheme].contains(scheme),
           let inner = components.queryItems?.first(where: { $0.name.lowercased() == "url" })?.value {
            return Engine.downloadLink(inner)
        }
        return Engine.downloadLink(trimmed)
    }

    // MARK: Fetching

    /// Fetches every source again. Called when the page opens and on pull. It
    /// runs to its end even when the page that asked is gone by then: cut off,
    /// it would leave every source reading as failed.
    func refresh() async {
        await Task { await fetchAll() }.value
    }

    private func fetchAll() async {
        let all = readURLs
        // One that's off is in the list by the name it had.
        for url in off where states[url] == nil { states[url] = Self.kept(of: url).map(SourceState.loaded) }
        guard !all.isEmpty else { return }
        for url in all where !isLoaded(url) {
            // What it had last time shows until it answers, and if it doesn't.
            states[url] = Self.kept(of: url).map(SourceState.loaded) ?? .loading
        }
        await withTaskGroup(of: (URL, SourceState).self) { group in
            for url in all {
                group.addTask {
                    do {
                        let (source, data) = try await Self.fetch(url, retrying: true)
                        Self.keep(data, of: url)
                        return (url, .loaded(source))
                    } catch {
                        return (url, .failed(await Self.describe(error)))
                    }
                }
            }
            for await (url, state) in group where readURLs.contains(url) {
                // A source that fetched before keeps its apps if this fetch fails.
                if case .failed(let message) = state, isLoaded(url) {
                    refreshErrors[url] = message
                    continue
                }
                refreshErrors[url] = nil
                states[url] = state
            }
        }
    }

    private func isLoaded(_ url: URL) -> Bool {
        loadedSource(url) != nil
    }

    /// Fetches the sources when the page opens, if one of them hasn't been
    /// fetched yet or failed (offline at launch, say). The rest were fetched at
    /// launch; pull down or Check for updates fetches them again.
    func refreshMissing() async {
        let isMissing = readURLs.contains { url in
            switch states[url] {
            case nil, .failed?:      return true
            case .loading?, .loaded?: return false
            }
        }
        guard isMissing else { return }
        await refresh()
    }

    enum FetchError: Error {
        case status(Int)
        case notASource
    }

    /// Fetches a source: what it offers, and its JSON as it came. `retrying`
    /// asks again after 1 s, then 3 s, when nothing answered or the server
    /// failed: a connection can get lost just after the app comes back, and a
    /// server that failed at once often answers a moment later. One that took
    /// too long isn't asked again.
    nonisolated static func fetch(_ url: URL, retrying: Bool = false) async throws -> (AppSource, Data) {
        for wait in retrying ? [1.0, 3.0] : [] {
            do {
                return try await fetchOnce(url)
            } catch let error where isPassing(error) {
                try await Task.sleep(for: .seconds(wait))
            }
        }
        return try await fetchOnce(url)
    }

    /// Whether asking again a moment later may go better.
    nonisolated static func isPassing(_ error: Error) -> Bool {
        switch error {
        case FetchError.status(let code):
            return code >= 500
        case let error as URLError:
            return [.networkConnectionLost, .cannotConnectToHost, .cannotFindHost, .dnsLookupFailed,
                    .secureConnectionFailed, .notConnectedToInternet].contains(error.code)
        default:
            return false
        }
    }

    // MARK: The copy kept

    /// The last JSON each source answered with, so its apps still show while
    /// it can't be reached. In Caches: iOS may clear it, and it comes back with
    /// the next fetch.
    private nonisolated static func keptFile(of url: URL) -> URL {
        let name = SHA256.hash(data: Data(url.absoluteString.utf8)).map { String(format: "%02x", $0) }.joined()
        return FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Sources", isDirectory: true)
            .appendingPathComponent(name + ".json")
    }

    nonisolated static func keep(_ data: Data, of url: URL) {
        let file = keptFile(of: url)
        try? FileManager.default.createDirectory(at: file.deletingLastPathComponent(),
                                                 withIntermediateDirectories: true)
        try? data.write(to: file, options: .atomic)
    }

    nonisolated static func kept(of url: URL) -> AppSource? {
        (try? Data(contentsOf: keptFile(of: url))).flatMap { try? JSONDecoder().decode(AppSource.self, from: $0) }
    }

    private nonisolated static func fetchOnce(_ url: URL) async throws -> (AppSource, Data) {
        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 30
        request.setValue("SideInstaller", forHTTPHeaderField: "User-Agent")
        let (data, response) = try await Web.session.data(for: request)
        if let http = response as? HTTPURLResponse, !(200..<300).contains(http.statusCode) {
            throw FetchError.status(http.statusCode)
        }
        guard let source = try? JSONDecoder().decode(AppSource.self, from: data),
              !source.apps.isEmpty || !source.name.isEmpty else {
            throw FetchError.notASource
        }
        return (source, data)
    }

    static func describe(_ error: Error) -> String {
        switch error {
        case FetchError.status(let code):
            return L("The source answered with HTTP %d.", code)
        case FetchError.notASource:
            return L("That link didn't return a source. It has to be the source's JSON file itself.")
        default:
            return L("Couldn't reach the source: %@", error.localizedDescription)
        }
    }

    // MARK: Installing

    /// Puts up the install popup for `version`, as a `sideinstaller://install`
    /// link would. On yes, the Install tab downloads, signs and installs it,
    /// and notes which release of `source` it was.
    func install(_ version: SourceVersion, of app: SourceApp, from source: URL) {
        guard let link = DeepLink.installLink(for: version.downloadURL) else { return }
        Engine.shared.log("Sources: \(app.name) \(version.version) from \(version.downloadURL.absoluteString).")
        Engine.shared.sourceDownload = (link: version.downloadURL,
                                        release: SourceRelease(version, source: source))
        Engine.shared.receiveLink(link)
    }
}

// MARK: - Sources page

/// The Sources tab: add AltStore-format sources, browse their apps, all
/// together or one source's, see which installed ones have updates, and install
/// from them without fetching the IPA by hand.
struct SourcesView: View {
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: SourcesManager
    /// What is installed comes from the Sideloaded apps page's device read.
    @ObservedObject var appsManager: SideloadedAppsManager

    @State private var showSettings = false
    @State private var newSource = ""
    @FocusState private var fieldFocused: Bool
    /// The add-a-source field, opened from its button.
    @State private var showAdd = false
    /// The list of sources, opened from its button.
    @State private var showSources = false
    /// The updates Update all is about to install, while it asks.
    @State private var asking: [AppUpdate] = []
    /// Lists every story, not only the first few.
    @State private var showsAllNews = false

    private var listings: [SourceListing] { manager.listings(installed: appsManager.entries) }

    /// With apps from one source only, there's nothing to filter or tell apart.
    private var hasSeveralSources: Bool { manager.sourcesWithApps.count > 1 }

    var body: some View {
        let all = listings
        let copies = manager.copyListings(installed: appsManager.entries)
        let updates = (all + copies).filter(\.hasUpdate)
        let shownSource = manager.shownSource
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header(updates: updates.count).cascadeItem(0)
                    actionButtons.cascadeItem(1)
                    if showAdd {
                        addCard.transition(.cardAppear)
                    }
                    if appsManager.isUpdate, appsManager.isRefreshing || !failedUpdates.isEmpty {
                        updateCard.transition(.cardAppear)
                    }
                    if !updates.isEmpty {
                        section(title: L("Updates"), listings: updates, namesSource: hasSeveralSources,
                                updates: SourceDownloads.updates(in: all + copies))
                            .transition(.cardAppear)
                            .cascadeItem(3)
                    }
                    if !manager.news.isEmpty {
                        newsCard(all)
                            .transition(.cardAppear)
                            .cascadeItem(3)
                    }
                    if !manager.urls.isEmpty {
                        sourcesButton.cascadeItem(4)
                        if showSources {
                            SourceRowsCard(manager: manager)
                                .transition(.cardAppear)
                        }
                    }
                    if !all.isEmpty {
                        section(title: L("Apps"),
                                listings: shownSource.map { url in all.filter { $0.sourceURL == url } } ?? all,
                                namesSource: hasSeveralSources && shownSource == nil,
                                hasFilter: hasSeveralSources)
                            .cascadeItem(5)
                    }
                }
                .padding(20)
                .pageColumn()
                .animation(.smooth(duration: 0.3), value: manager.states)
                .animation(.smooth(duration: 0.3), value: manager.urls)
                .animation(.smooth(duration: 0.3), value: appsManager.entries)
                .animation(.smooth(duration: 0.3), value: showAdd)
                .animation(.smooth(duration: 0.3), value: showSources)
                .animation(.smooth(duration: 0.3), value: appsManager.jobs)
            }
            .alert(asking.count == 1 ? L("Update %@?", asking[0].name) : L("Update %d apps?", asking.count),
                   isPresented: Binding(get: { !asking.isEmpty }, set: { if !$0 { asking = [] } })) {
                Button(asking.count == 1 ? L("Update") : L("Update all")) { appsManager.update(asking) }
                Button(L("Cancel"), role: .cancel) { }
            } message: {
                Text(L("They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.")
                     + "\n\n" + asking.map {
                         Localizer.line(["\($0.name): \(Localizer.change(from: $0.from, to: $0.to))", $0.sourceName])
                     }.joined(separator: "\n"))
            }
            .scrollDismissesKeyboard(.interactively)
            .background(AppBackground())
            .refreshable { await manager.refresh() }
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
            .task {
                appsManager.autoLoad()
                await manager.refreshMissing()
            }
        }
    }

    // MARK: Header

    private func header(updates: Int) -> some View {
        BrandHeader(icon: "square.stack.3d.down.right", image: "SourcesLogo", title: L("Sources")) {
            if updates > 0 {
                StatusDot(text: updates == 1 ? L("%d update", updates) : L("%d updates", updates),
                          color: Theme.warning)
            } else if !manager.urls.isEmpty {
                StatusDot(text: manager.urls.count == 1 ? L("%d source", manager.urls.count)
                                                        : L("%d sources", manager.urls.count),
                          color: Theme.positive, idle: manager.isRefreshing)
            }
        }
    }

    // MARK: Add

    private var addCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    TextField(String("https://example.com/source.json"), text: $newSource)
                        .startsWithLanguage()
                        .textFieldStyle(.plain)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.done)
                        .focused($fieldFocused)
                        .onSubmit(add)
                        .fieldBackground()
                    Button(action: add) {
                        if manager.isAdding {
                            ProgressView()
                        } else {
                            Text(L("Add"))
                        }
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .disabled(manager.isAdding || newSource.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                if let error = manager.addError {
                    Label(error, systemImage: "exclamationmark.triangle")
                        .font(.caption)
                        .foregroundStyle(Theme.negative)
                        .fixedSize(horizontal: false, vertical: true)
                        .transition(.cardAppear)
                }
                Text(L("Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here."))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .fixedSize(horizontal: false, vertical: true)
                if !manager.openSuggestions.isEmpty {
                    Divider().overlay(Theme.hairline)
                    Text(L("Suggested"))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    ForEach(manager.openSuggestions) { suggestion in
                        suggestionRow(suggestion)
                            .transition(.opacity)
                    }
                }
            }
            .animation(.smooth(duration: 0.25), value: manager.urls)
            .animation(.smooth(duration: 0.25), value: manager.addError)
        }
    }

    private func suggestionRow(_ suggestion: SourcesManager.Suggestion) -> some View {
        HStack(spacing: 12) {
            AppIconView(url: suggestion.picture, side: 36, round: true)
            VStack(alignment: .leading, spacing: 2) {
                Text(suggestion.name)
                    .font(.subheadline.weight(.medium))
                    .lineLimit(1)
                Text(suggestion.developer)
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
            }
            Spacer(minLength: 8)
            Button(L("Add")) {
                Task { await manager.add(suggestion.url.absoluteString) }
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            .controlSize(.small)
            .disabled(manager.isAdding)
        }
    }

    private func add() {
        let text = newSource
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        Task {
            if await manager.add(text) {
                newSource = ""
                fieldFocused = false
                showAdd = false
            }
        }
    }

    // MARK: Buttons

    /// "Add a source", which opens the field, and "Check for updates", which
    /// reads which apps are on this iPhone (LocalDevVPN on, as Sideloaded apps
    /// needs) and fetches every source again.
    private var actionButtons: some View {
        HStack(spacing: 12) {
            Button {
                showAdd.toggle()
                manager.addError = nil
                fieldFocused = showAdd
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: showAdd ? "xmark" : "plus")
                        .contentTransition(.symbolEffect(.replace))
                    Text(L("Add a source"))
                }
                .font(.subheadline.weight(.medium))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
            if !manager.urls.isEmpty {
                Button(action: checkForUpdates) {
                    HStack(spacing: 6) {
                        if appsManager.isWorking || manager.isRefreshing {
                            ProgressView().tint(Theme.accent).controlSize(.small)
                        } else {
                            Image(systemName: "arrow.clockwise")
                        }
                        Text(L("Check for updates"))
                    }
                    .font(.subheadline.weight(.medium))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .disabled(appsManager.isWorking || manager.isRefreshing)
            }
        }
    }

    private func checkForUpdates() {
        appsManager.load()
        Task { await manager.refresh() }
    }

    // MARK: Apps

    /// What the sources have to say, the newest first: three stories, until the
    /// rest is asked for.
    private func newsCard(_ listings: [SourceListing]) -> some View {
        let news = manager.news
        let shown = showsAllNews ? news : Array(news.prefix(3))
        return PanelCard {
            VStack(alignment: .leading, spacing: 4) {
                Text(L("News"))
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 8)
                ForEach(Array(shown.enumerated()), id: \.element.id) { index, item in
                    if index > 0 { Divider().overlay(Theme.hairline) }
                    let about = listings.first { $0.app.bundleIdentifier == item.story.appID && $0.sourceURL == item.sourceURL }
                    NavigationLink {
                        SourceStoryView(item: item, about: about, manager: manager)
                    } label: {
                        HStack(spacing: 12) {
                            if let about { AppIconView(url: about.app.iconURL, side: 36) }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.story.title)
                                    .font(.subheadline.weight(.medium))
                                    .multilineTextAlignment(.leading)
                                    .lineLimit(2)
                                Text(item.byline)
                                    .font(.caption)
                                    .foregroundStyle(Theme.muted)
                                    .lineLimit(1)
                            }
                            Spacer(minLength: 8)
                            Image(systemName: "chevron.forward")
                                .font(.footnote.weight(.semibold))
                                .foregroundStyle(Theme.muted)
                        }
                        .padding(.vertical, 8)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain, sound: .tick)
                }
                if news.count > shown.count {
                    Button(L("Show all %d", news.count)) { withAnimation(.smooth(duration: 0.3)) { showsAllNews = true } }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                        .controlSize(.small)
                        .padding(.top, 8)
                }
            }
        }
    }

    private var failedUpdates: [(name: String, why: String)] {
        appsManager.jobs.compactMap { job in
            guard job.update != nil, let why = job.problem else { return nil }
            return (job.name, why)
        }
    }

    /// How Update all is going, and what it couldn't install.
    private var updateCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                if appsManager.isRefreshing {
                    HStack(spacing: 8) {
                        ProgressView().controlSize(.small)
                        Text(appsManager.refreshStatus ?? L("Getting ready"))
                            .font(.subheadline.weight(.medium))
                            .lineLimit(1)
                        Spacer(minLength: 8)
                        Button(L("Cancel")) { appsManager.cancelRefresh() }
                            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                            .controlSize(.small)
                    }
                    UpdateProgressBar()
                    SelfReplacementNotice()
                } else if let summary = appsManager.refreshSummary {
                    Text(summary).font(.subheadline.weight(.medium))
                }
                ForEach(failedUpdates, id: \.name) { failed in
                    VStack(alignment: .leading, spacing: 2) {
                        Text(failed.name).font(.caption.weight(.semibold))
                        Text(failed.why)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }

    /// A card of apps. `namesSource` has each row say which source it's from,
    /// `hasFilter` puts the source picker beside the title, and `updates` a
    /// button that installs them all.
    private func section(title: String, listings: [SourceListing], namesSource: Bool,
                         hasFilter: Bool = false, updates: [AppUpdate] = []) -> some View {
        PanelCard {
            // Lazy, so only the rows on screen are built and only their icons
            // are fetched: one source can list thousands of apps.
            LazyVStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 12) {
                    Text(title)
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    if hasFilter {
                        Spacer(minLength: 0)
                        sourceFilter
                    }
                    if !updates.isEmpty {
                        Spacer(minLength: 0)
                        Button(updates.count == 1 ? L("Update") : L("Update all")) { asking = updates }
                            .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                            .controlSize(.small)
                            .disabled(appsManager.isRefreshing || appsManager.isWorking)
                    }
                }
                .padding(.bottom, 8)
                ForEach(Array(listings.enumerated()), id: \.element.id) { index, listing in
                    if index > 0 { Divider().overlay(Theme.hairline) }
                    if listing.installedName == nil {
                        NavigationLink {
                            SourceAppView(listing: listing, manager: manager)
                        } label: {
                            SourceAppRow(listing: listing, namesSource: namesSource)
                        }
                        .buttonStyle(.plain, sound: .tick)
                    } else {
                        // LiveContainer's page installs LiveContainer; its
                        // copies are updated from here.
                        SourceAppRow(listing: listing, namesSource: namesSource, opensPage: false)
                    }
                }
            }
        }
    }

    /// Picks the source whose apps are listed, or all of them.
    private var sourceFilter: some View {
        let picked = manager.shownSource.map(manager.name(of:)) ?? L("All sources")
        return Menu {
            Picker(L("Sources"), selection: Binding(get: { manager.shownSource },
                                                    set: { url in
                                                        SoundEffects.play(.tick)
                                                        manager.pickedSource = url
                                                    })) {
                Text(L("All sources")).tag(URL?.none)
                ForEach(manager.sourcesWithApps, id: \.self) { url in
                    // The second text is the row's subtitle.
                    Button { } label: {
                        Text(manager.name(of: url))
                        Text(sourceDetail(url))
                    }
                    .tag(URL?.some(url))
                }
            }
            .pickerStyle(.inline)
            .labelsHidden()
        } label: {
            HStack(spacing: 4) {
                Text(picked)
                    .lineLimit(1)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption.weight(.semibold))
            }
            .font(.subheadline.weight(.medium))
            .foregroundStyle(Theme.accent)
            .frame(minHeight: 32)
            .contentShape(Rectangle())
        }
        .accessibilityLabel(L("Sources"))
        .accessibilityValue(picked)
    }

    /// Who publishes the source and how much it offers, which tells apart two
    /// sources of the same name.
    private func sourceDetail(_ url: URL) -> String {
        let source = manager.loadedSource(url)
        let count = source?.apps.count ?? 0
        return Localizer.line([source?.developerName, count == 1 ? L("%d app", count) : L("%d apps", count)]
            .compactMap { $0 })
    }

    // MARK: Sources

    /// Opens and closes the list of sources below it, so the apps keep the
    /// room until it is wanted.
    private var sourcesButton: some View {
        Button { showSources.toggle() } label: {
            HStack(spacing: 12) {
                Image(systemName: "square.stack.3d.up")
                    .foregroundStyle(Theme.accent)
                Text(L("Your sources"))
                    .font(.body.weight(.medium))
                Spacer(minLength: 8)
                // The list says which source, and why.
                if manager.hasErrors {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.subheadline)
                        .foregroundStyle(Theme.negative)
                        .accessibilityLabel(L("Something went wrong"))
                        .transition(.opacity)
                }
                Text("\(manager.urls.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Image(systemName: "chevron.down")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Theme.muted)
                    .rotationEffect(.degrees(showSources ? 180 : 0))
            }
            .padding(.horizontal, 16)
            .frame(minHeight: 52)
            .cardSurface(in: RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tick)
    }
}

/// How far the download or the install of an update is, while one says.
private struct UpdateProgressBar: View {
    @Environment(Engine.self) private var engine

    var body: some View {
        if engine.installProgress > 0, engine.installProgress < 1 {
            ProgressView(value: engine.installProgress).tint(Theme.accent)
        }
    }
}

/// Every source added, with who publishes it, what it offers and its link;
/// each can be copied, moved, turned off or removed, and all of them exported
/// and imported again.
struct SourceRowsCard: View {
    @ObservedObject var manager: SourcesManager
    @State private var isImporting = false

    var body: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 4) {
                ForEach(Array(manager.urls.enumerated()), id: \.element) { index, url in
                    if index > 0 { Divider().overlay(Theme.hairline) }
                    sourceRow(url, at: index)
                }
                HStack(spacing: 12) {
                    Button { isImporting = true } label: {
                        HStack(spacing: 6) {
                            if manager.isAdding { ProgressView().controlSize(.small) } else { Image(systemName: "square.and.arrow.down") }
                            Text(L("Import"))
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .disabled(manager.isAdding)
                    Menu {
                        Button { UIPasteboard.general.string = manager.exported } label: {
                            Label(L("Copy the links"), systemImage: "doc.on.doc")
                        }
                        Button(action: saveExport) { Label(L("Save as a file"), systemImage: "square.and.arrow.up") }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "square.and.arrow.up")
                            Text(L("Export"))
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .menuStyle(.button)
                    .buttonStyle(SecondaryButtonStyle())
                }
                .font(.subheadline.weight(.medium))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .padding(.top, 8)
            }
        }
        .sheet(isPresented: $isImporting) { ImportSourcesSheet(manager: manager) }
        .alert(L("Import sources"), isPresented: Binding(get: { manager.importResult != nil },
                                                         set: { if !$0 { manager.importResult = nil } })) {
            Button(L("OK"), role: .cancel) { }
        } message: {
            Text(manager.importResult ?? "")
        }
    }

    /// Offers the links as a text file.
    private func saveExport() {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("Sources export", isDirectory: true)
        let file = folder.appendingPathComponent("sources.txt")
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        guard (try? Data(manager.exported.utf8).write(to: file, options: .atomic)) != nil else { return }
        FileShare.present(file)
    }

    private func sourceRow(_ url: URL, at index: Int) -> some View {
        let isOff = manager.off.contains(url)
        return HStack(spacing: 12) {
            let picture = SourcesManager.picture(of: manager.loadedSource(url), at: url)
            AppIconView(url: picture.primary, fallback: picture.fallback, side: 40, round: true)
            VStack(alignment: .leading, spacing: 2) {
                Text(manager.loadedSource(url)?.developerName ?? manager.name(of: url))
                    .font(.subheadline.weight(.medium))
                    .lineLimit(1)
                Group {
                    switch manager.states[url] {
                    case _ where isOff:
                        Text(L("Off"))
                    case .loaded(let source)?:
                        Text(Localizer.line([manager.name(of: url), source.apps.count == 1
                                ? L("%d app", source.apps.count)
                                : L("%d apps", source.apps.count)]))
                        if let message = manager.refreshErrors[url] {
                            Text(message).foregroundStyle(Theme.negative)
                        }
                    case .failed(let message)?:
                        Text(message).foregroundStyle(Theme.negative)
                    default:
                        Text(L("Loading…"))
                    }
                }
                .font(.caption)
                .foregroundStyle(Theme.muted)
                .lineLimit(2)
                Text(url.absoluteString)
                    .font(.caption2)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            Spacer(minLength: 8)
            Menu {
                Button { UIPasteboard.general.string = url.absoluteString } label: {
                    Label(L("Copy link"), systemImage: "doc.on.doc")
                }
                if let link = DeepLink.sourceLink(for: url) {
                    Button { UIPasteboard.general.string = link.absoluteString } label: {
                        Label(L("Copy a link that adds it"), systemImage: "link")
                    }
                }
                Divider()
                if !manager.isBuiltIn(url) {
                    Toggle(L("Read this source"), isOn: Binding(get: { !isOff }, set: { manager.setRead(url, $0) }))
                }
                if !isOff {
                    Toggle(L("Show its news"), isOn: Binding(get: { !manager.quiet.contains(url) },
                                                             set: { manager.setShowsNews(url, $0) }))
                }
                if index > 0 {
                    Button { manager.move(url, by: -1) } label: { Label(L("Move up"), systemImage: "arrow.up") }
                }
                if index < manager.urls.count - 1 {
                    Button { manager.move(url, by: 1) } label: { Label(L("Move down"), systemImage: "arrow.down") }
                }
                if !manager.isBuiltIn(url) {
                    Button(role: .destructive) { manager.remove(url) } label: {
                        Label(L("Remove"), systemImage: "trash")
                    }
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel(L("Source options"))
        }
        .padding(.vertical, 6)
    }
}

/// Links of sources, pasted or in a file, as SideInstaller and siboot export
/// them.
private struct ImportSourcesSheet: View {
    @ObservedObject var manager: SourcesManager
    @EnvironmentObject private var loc: Localizer
    @Environment(\.dismiss) private var dismiss
    @State private var text = ""
    @State private var picksFile = false
    @FocusState private var isTyping: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextEditor(text: $text)
                        .font(.footnote.monospaced())
                        .frame(minHeight: 140)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .focused($isTyping)
                } footer: {
                    Text(L("Paste the links of sources, one under the other, or choose a file with them."))
                }
                Button { picksFile = true } label: { Label(L("Choose a file"), systemImage: "folder") }
            }
            .scrollContentBackground(.hidden)
            .background(AppBackground())
            .navigationTitle(L("Import sources"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) { Button(L("Cancel")) { dismiss() } }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Add")) { add(text) }
                        .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
        .presentationDetents([.medium, .large])
        .sheet(isPresented: $picksFile) {
            FileImporterRepresentableView(allowedContentTypes: [.json, .text]) { urls in
                guard let url = urls.first else { return }
                defer { Engine.discardInboxCopy(url) }
                // A list of links is small; anything far bigger isn't one.
                guard let size = try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize, size <= 1 << 20,
                      let data = try? Data(contentsOf: url) else {
                    manager.importResult = L("There's no source link in it.")
                    return dismiss()
                }
                add(String(decoding: data, as: UTF8.self))
            }
            .ignoresSafeArea()
        }
        .onAppear { isTyping = true }
    }

    private func add(_ text: String) {
        dismiss()
        Task {
            // The sheet's own way out goes first, so the result can show.
            try? await Task.sleep(for: .milliseconds(600))
            await manager.importSources(from: text)
        }
    }
}

/// One of a source's news: its picture, what it says, the app it's about and
/// where there's more.
private struct SourceStoryView: View {
    let item: SourceNews
    let about: SourceListing?
    @ObservedObject var manager: SourcesManager
    @EnvironmentObject private var loc: Localizer
    @Environment(\.openURL) private var openURL

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let picture = item.story.imageURL {
                    WebImage(url: picture) { phase in
                        // One that can't be loaded takes no room.
                        if let image = phase.image {
                            image.resizable().scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous))
                        }
                    }
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.story.title)
                        .font(.title2.weight(.semibold))
                    Text(item.byline)
                        .font(.footnote)
                        .foregroundStyle(Theme.muted)
                }
                if let caption = item.story.caption, !caption.isEmpty { ReleaseNotesText(text: caption) }
                if let about {
                    NavigationLink {
                        SourceAppView(listing: about, manager: manager)
                    } label: {
                        Text(L("Show %@", about.app.name)).frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PrimaryButtonStyle())
                }
                if let link = item.story.link {
                    Button { openURL(link) } label: {
                        Label(L("Read more"), systemImage: "safari").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                }
            }
            .padding(20)
            .pageColumn()
        }
        .background(AppBackground())
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// One app in a list: its icon, name, developer and version, with an Update
/// tag when the source has a newer one than the iPhone. `namesSource` adds the
/// source, as two of them can offer the same app.
private struct SourceAppRow: View {
    let listing: SourceListing
    let namesSource: Bool
    var opensPage = true

    var body: some View {
        HStack(spacing: 12) {
            AppIconView(url: listing.app.iconURL, side: 48)
            VStack(alignment: .leading, spacing: 2) {
                Text(listing.installedName ?? listing.app.name)
                    .font(.body.weight(.medium))
                    .lineLimit(1)
                Text(listing.app.developerName ?? listing.sourceName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .lineLimit(1)
            }
            Spacer(minLength: 8)
            if listing.hasUpdate {
                Tag(text: L("Update"), color: Theme.warning)
            } else if listing.installedVersion != nil {
                Tag(text: L("Installed"), color: Theme.positive)
            }
            if opensPage {
                Image(systemName: "chevron.forward")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Theme.muted)
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
    }

    /// The version, and the source where the line above doesn't name it.
    private var detail: String {
        let version = listing.update.map { Localizer.change(from: $0.from, to: $0.to) } ?? listing.app.latest?.version
        let source = namesSource && listing.app.developerName != nil ? listing.sourceName : nil
        return Localizer.line([version, source].compactMap { $0 })
    }
}

/// A small outlined tag, like the Beta badge.
private struct Tag: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.caption.weight(.medium))
            .foregroundStyle(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .overlay(Capsule().strokeBorder(color.opacity(0.4), lineWidth: 1))
            .fixedSize()
    }
}

/// Pictures read from a link at the size they are drawn. A source's icons are
/// often full-size PNGs; decoded whole on the main thread, a few hundred of
/// them hang the page. These are decoded small, off it, and kept while the
/// app is open.
enum IconThumbnails {
    private static let cache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 500
        return cache
    }()

    private static func key(_ url: URL, _ pixels: Int) -> NSString {
        "\(pixels)|\(url.absoluteString)" as NSString
    }

    /// The picture, when it was read before.
    static func kept(_ url: URL, pixels: Int) -> UIImage? {
        cache.object(forKey: key(url, pixels))
    }

    /// Fetches and decodes the picture; nil when it can't be fetched or isn't
    /// a picture.
    static func load(_ url: URL, pixels: Int) async -> UIImage? {
        if let image = kept(url, pixels: pixels) { return image }
        let image = await fetch(url, pixels: pixels)
        if let image { cache.setObject(image, forKey: key(url, pixels)) }
        return image
    }

    /// The same, without keeping it.
    static func fetch(_ url: URL, pixels: Int) async -> UIImage? {
        guard let fetched = try? await Web.session.data(from: url), !Task.isCancelled else { return nil }
        let data = fetched.0
        return await Task.detached(priority: .utility) { Self.thumbnail(of: data, pixels: pixels) }.value
    }

    /// `data` as a picture no larger than `pixels` on its longer side, already
    /// decoded. Nil when `data` isn't a picture.
    static func thumbnail(of data: Data, pixels: Int) -> UIImage? {
        let unread: [CFString: Any] = [kCGImageSourceShouldCache: false]
        guard pixels > 0,
              let source = CGImageSourceCreateWithData(data as CFData, unread as CFDictionary) else { return nil }
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceThumbnailMaxPixelSize: pixels,
        ]
        guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary) else { return nil }
        return UIImage(cgImage: image)
    }
}

/// A large picture from a link, as `AsyncImage` shows one, which knows no proxy.
struct WebImage<Content: View>: View {
    let url: URL
    @ViewBuilder let content: (AsyncImagePhase) -> Content

    @State private var phase = AsyncImagePhase.empty

    var body: some View {
        content(phase)
            .task(id: url) {
                let image = await IconThumbnails.fetch(url, pixels: 1600)
                guard !Task.isCancelled else { return }
                withAnimation(.smooth(duration: 0.2)) {
                    phase = image.map { .success(Image(uiImage: $0)) } ?? .failure(URLError(.cannotDecodeContentData))
                }
            }
    }
}

/// An app's icon from its source, or a plain tile while it loads or when it
/// has none. With `fallback`, that picture is tried when `url` fails (a
/// developer with no GitHub picture shows their app's icon). `round` draws a
/// person's picture in a circle.
struct AppIconView: View {
    let url: URL?
    var fallback: URL? = nil
    let side: CGFloat
    var round = false
    /// The symbol on the plain tile.
    var emptyIcon = "app.dashed"

    @Environment(\.displayScale) private var displayScale
    /// The picture once it is read, with the link it was read for.
    @State private var loaded: (url: URL, image: UIImage)?

    /// The side in pixels: pictures are decoded at this size, not at their own.
    private var pixels: Int { Int((side * displayScale).rounded(.up)) }

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: round ? side / 2 : side * 0.225, style: .continuous)
        Group {
            if let image = shownImage {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                placeholder
            }
        }
        .frame(width: side, height: side)
        .clipShape(shape)
        .overlay(shape.strokeBorder(Theme.hairline, lineWidth: 1))
        .task(id: url) {
            guard let url, shownImage == nil else { return }
            var image = await IconThumbnails.load(url, pixels: pixels)
            if image == nil, let fallback {
                image = await IconThumbnails.load(fallback, pixels: pixels)
            }
            if let image, !Task.isCancelled { loaded = (url, image) }
        }
    }

    /// A row scrolled back into view has its picture at once, from the ones
    /// already read.
    private var shownImage: UIImage? {
        guard let url else { return nil }
        if let loaded, loaded.url == url { return loaded.image }
        return IconThumbnails.kept(url, pixels: pixels)
    }

    private var placeholder: some View {
        ZStack {
            Rectangle().fill(Theme.raised)
            Image(systemName: emptyIcon)
                .font(.system(size: side * 0.4))
                .foregroundStyle(Theme.muted)
        }
    }
}

// MARK: - App page

/// One source app: install or update it, what's new, its description, and
/// every version with its release notes.
struct SourceAppView: View {
    @EnvironmentObject private var loc: Localizer
    let listing: SourceListing
    @ObservedObject var manager: SourcesManager
    @Environment(Engine.self) private var engine

    @State private var showSettings = false
    @State private var confirm: SourceVersion?
    /// The beta track `confirm` is from, when it's from one.
    @State private var confirmTrack: String?

    private var app: SourceApp { listing.app }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                installButton.cascadeItem(1)
                if !app.screenshots.isEmpty {
                    screenshots.cascadeItem(2)
                }
                if let latest = app.latest {
                    whatsNew(latest).cascadeItem(2)
                }
                if !app.betaTracks.isEmpty {
                    betaTracks.cascadeItem(3)
                }
                if let description = app.localizedDescription, !description.isEmpty {
                    PanelCard {
                        VStack(alignment: .leading, spacing: 8) {
                            cardTitle(L("About"))
                            ReleaseNotesText(text: description)
                        }
                    }
                    .cascadeItem(3)
                }
                if !app.history.isEmpty {
                    history.cascadeItem(4)
                }
            }
            .padding(20)
            .pageColumn()
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .alert(confirm.map { L("Install %@ %@?", app.name, $0.version) } ?? "",
               isPresented: Binding(get: { confirm != nil }, set: { if !$0 { confirm = nil } })) {
            Button(L("Install")) {
                if let confirm { manager.install(confirm, of: app, from: listing.sourceURL) }
                confirm = nil
            }
            Button(L("Cancel"), role: .cancel) { confirm = nil }
        } message: {
            if let confirm, listing.isDowngrade(to: confirm), let installed = listing.installedVersion {
                Text(L("This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.", installed))
            } else if confirmTrack != nil {
                Text(L("This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data."))
            } else {
                Text(L("This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved."))
            }
        }
    }

    private var header: some View {
        VStack(spacing: 12) {
            AppIconView(url: app.iconURL, side: 96)
            VStack(spacing: 4) {
                Text(app.name)
                    .font(.title.weight(.semibold))
                    .multilineTextAlignment(.center)
                if let developer = app.developerName {
                    Text(developer)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                if let subtitle = app.subtitle, !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.footnote)
                        .foregroundStyle(Theme.muted)
                        .multilineTextAlignment(.center)
                }
            }
            StatusDot(text: statusText, color: listing.hasUpdate ? Theme.warning : Theme.positive,
                      idle: listing.installedVersion == nil)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
    }

    private var statusText: String {
        let latest = app.latest?.version ?? ""
        guard let installed = listing.installedVersion else {
            return L("Version %@ · from %@", latest, listing.sourceName)
        }
        if let update = listing.update {
            return L("%@ installed · %@ available", update.from, update.to)
        }
        return L("%@ installed · up to date", installed)
    }

    @ViewBuilder
    private var installButton: some View {
        if let latest = app.latest {
            VStack(spacing: 8) {
                Button {
                    // Asks first when the iPhone's copy is newer than the source's.
                    if listing.isDowngrade(to: latest) {
                        ask(latest)
                    } else {
                        manager.install(latest, of: app, from: listing.sourceURL)
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: listing.hasUpdate ? "arrow.down.circle" : "square.and.arrow.down")
                        Text(listing.update.map { L("Update to %@", $0.to) }
                             ?? L("Install %@", latest.version))
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(!latest.runsHere)
                Text(installNote(latest))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center)
                if engine.liveContainerInstalled {
                    Button { engine.installInLiveContainer(latest.downloadURL) } label: {
                        Label(L("Install it in LiveContainer"), systemImage: "shippingbox").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .font(.subheadline.weight(.medium))
                    .disabled(!latest.runsHere)
                    .padding(.top, 4)
                    Text(L("It takes no App ID there, and isn't one of a free Apple ID's 3 apps."))
                        .font(.caption)
                        .foregroundStyle(Theme.muted)
                        .multilineTextAlignment(.center)
                }
            }
        }
    }

    /// Under the Install button: what it does, or why it can't.
    private func installNote(_ latest: SourceVersion) -> String {
        if !latest.runsHere {
            let iOS = ProcessInfo.processInfo.operatingSystemVersion
            if let needed = latest.minimumOS,
               !SideStoreDownloader.runs(on: iOS, from: needed, to: nil) {
                return L("%@ needs iOS %@ or later. This iPhone runs iOS %@.",
                         app.name, needed, SideStoreDownloader.osText(iOS))
            }
            return latest.osRange ?? ""
        }
        return L("Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.")
    }

    private func whatsNew(_ latest: SourceVersion) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    cardTitle(L("What's new"))
                    Spacer()
                    Text(Localizer.line(versionMeta(latest)))
                        .font(.caption)
                        .foregroundStyle(Theme.muted)
                }
                if let notes = latest.notes, !notes.isEmpty {
                    ReleaseNotesText(text: notes)
                } else {
                    Text(L("This version has no release notes."))
                        .font(.footnote)
                        .foregroundStyle(Theme.muted)
                }
            }
        }
    }

    /// The newest build of each beta track, such as nightly.
    private var betaTracks: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    cardTitle(L("Beta builds"))
                    Text(L("Builds from before a release. They may be unstable."))
                        .font(.caption)
                        .foregroundStyle(Theme.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(app.betaTracks) { track in
                    Divider().overlay(Theme.hairline)
                    row(track.latest, track: track.name)
                }
            }
        }
    }

    private var history: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                cardTitle(L("Version history"))
                ForEach(Array(app.history.enumerated()), id: \.offset) { index, entry in
                    if index > 0 { Divider().overlay(Theme.hairline) }
                    row(entry.version, track: entry.track)
                }
            }
        }
    }

    /// One version, with its release notes and a button to install it.
    private func row(_ version: SourceVersion, track: String?) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(version.version)
                    .font(.subheadline.weight(.semibold))
                Text(Localizer.line(([track?.capitalized] + versionMeta(version)).compactMap { $0 }.filter { !$0.isEmpty }))
                    .font(.caption)
                    .foregroundStyle(Theme.muted)
                Spacer()
                if engine.liveContainerInstalled {
                    Menu(L("Install")) {
                        Button { ask(version, track: track) } label: {
                            Label(L("Install"), systemImage: "square.and.arrow.down")
                        }
                        Button { engine.installInLiveContainer(version.downloadURL) } label: {
                            Label(L("Install it in LiveContainer"), systemImage: "shippingbox")
                        }
                    }
                    .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                    .controlSize(.small)
                    .disabled(!version.runsHere)
                } else {
                    Button(L("Install")) { ask(version, track: track) }
                        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                        .controlSize(.small)
                        .disabled(!version.runsHere)
                }
            }
            if let notes = version.notes, !notes.isEmpty {
                ReleaseNotesText(text: notes)
            }
        }
    }

    private func ask(_ version: SourceVersion, track: String? = nil) {
        confirmTrack = track
        confirm = version
    }

    /// The source's pictures of the app, side by side.
    private var screenshots: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Array(app.screenshots.enumerated()), id: \.offset) { _, url in
                    let shape = RoundedRectangle(cornerRadius: 16, style: .continuous)
                    WebImage(url: url) { phase in
                        // One that can't be loaded takes no room.
                        if phase.error == nil {
                            Group {
                                if let image = phase.image {
                                    image.resizable().scaledToFit()
                                } else {
                                    Rectangle().fill(Theme.raised).aspectRatio(9 / 19.5, contentMode: .fit)
                                }
                            }
                            .frame(height: 360)
                            .clipShape(shape)
                            .overlay(shape.strokeBorder(Theme.hairline, lineWidth: 1))
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        // Edge to edge, past the page's own margins.
        .padding(.horizontal, -20)
        .accessibilityLabel(L("Screenshots"))
    }

    private func cardTitle(_ text: String) -> some View {
        Text(text)
            .font(.subheadline.weight(.medium))
            .foregroundStyle(.secondary)
    }

    /// "16 Nov 2026 · 10.4 MB", with what the source gives, and the iOS it's
    /// for when this iPhone's isn't one.
    private func versionMeta(_ version: SourceVersion) -> [String] {
        var parts: [String] = []
        if let date = version.date {
            parts.append(date.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
                .locale(Localizer.locale)))
        }
        if let size = version.size, size > 0 {
            parts.append(Localizer.size(size))
        }
        if !version.runsHere, let range = version.osRange { parts.append(range) }
        return parts
    }
}

/// Release notes as sources write them: Markdown headings, bullets and inline
/// bold, italics and links. Anything else shows as plain text.
struct ReleaseNotesText: View {
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ForEach(Array(Self.blocks(text).enumerated()), id: \.offset) { _, block in
                switch block {
                case .heading(let line):
                    Text(Self.inline(line))
                        .font(.footnote.weight(.semibold))
                        .padding(.top, 4)
                case .bullet(let line):
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text("•").foregroundStyle(Theme.muted)
                        Text(Self.inline(line))
                    }
                    .font(.footnote)
                case .paragraph(let line):
                    Text(Self.inline(line)).font(.footnote)
                }
            }
        }
        .foregroundStyle(.primary.opacity(0.9))
        .tint(Theme.accent)
        .frame(maxWidth: .infinity, alignment: .leading)
        .fixedSize(horizontal: false, vertical: true)
        .textSelection(.enabled)
        // Anyone can publish a source, so its links open only web pages. An
        // app's link acts as soon as it's tapped: sidestore://pairing?urlname=
        // hands SideStore's pairing file to the app it names.
        .environment(\.openURL, OpenURLAction { url in
            Self.opensLink(url) ? .systemAction : .discarded
        })
    }

    /// Whether a link in a source's text opens: http(s) only.
    static func opensLink(_ url: URL) -> Bool {
        ["http", "https"].contains(url.scheme?.lowercased() ?? "")
    }

    enum Block: Equatable {
        case heading(String)
        case bullet(String)
        case paragraph(String)
    }

    static func blocks(_ text: String) -> [Block] {
        text.replacingOccurrences(of: "\r\n", with: "\n")
            .split(separator: "\n", omittingEmptySubsequences: true)
            .compactMap { raw -> Block? in
                let line = raw.trimmingCharacters(in: .whitespaces)
                guard !line.isEmpty else { return nil }
                if line.hasPrefix("#") {
                    return .heading(line.drop { $0 == "#" }.trimmingCharacters(in: .whitespaces))
                }
                for marker in ["- ", "* ", "• "] where line.hasPrefix(marker) {
                    return .bullet(String(line.dropFirst(marker.count)))
                }
                return .paragraph(line)
            }
    }

    static func inline(_ line: String) -> AttributedString {
        (try? AttributedString(markdown: line,
                               options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)))
            ?? AttributedString(line)
    }
}
