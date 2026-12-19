import Foundation

/// Compares this build's version against the tag of the latest GitHub release
/// and reveals the Install screen's update banner if that one is newer. Betas
/// (prereleases) and drafts are never "latest", so they don't trigger it.
/// Every failure is silent: it only ever means there's nothing to show.
@MainActor
final class UpdateChecker: ObservableObject {

    /// The newest published, non-prerelease release; its `tag_name` is e.g. "v1.5.3".
    static let latestReleaseAPIURL =
        "https://api.github.com/repos/Kush-009/Sideinstaller-multi/releases/latest"
    /// The install page the banner offers first, which carries the OTA links.
    static let installPageURL = "https://github.com/Kush-009/Sideinstaller-multi"
    /// The latest release's unsigned IPA, for the banner's other two ways:
    /// signed with the Apple ID's certificate, or installed in LiveContainer.
    static let releaseIPAURL =
        "https://github.com/Kush-009/Sideinstaller-multi/releases/latest/download/SideInstaller.ipa"

    /// The newest version GitHub advertises, once fetched.
    @Published private(set) var latestVersion: String?
    /// True once a newer version is found, until the banner is dismissed.
    @Published private(set) var showBanner = false
    @Published private(set) var assetURL: URL?
    private var lastCheck: Date?
    private var dismissedVersion: String?

    /// This build's marketing version, e.g. "0.5.0".
    let currentVersion =
        (Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String) ?? "0"

    private struct Release: Decodable {
        let tag_name: String
        let draft: Bool
        let prerelease: Bool
        let assets: [Asset]
        struct Asset: Decodable { let name: String; let browser_download_url: URL; let size: Int64 }
    }

    /// Fetch the latest release's tag and reveal the banner if it's newer.
    func check() async {
        if let lastCheck, Date().timeIntervalSince(lastCheck) < 300 { return }
        lastCheck = Date()
        guard let url = URL(string: Self.latestReleaseAPIURL) else { return }
        var req = URLRequest(url: url)
        req.cachePolicy = .reloadIgnoringLocalCacheData
        req.setValue("SideInstaller", forHTTPHeaderField: "User-Agent")
        req.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")

        guard let (data, response) = try? await URLSession.shared.data(for: req),
              (response as? HTTPURLResponse)?.statusCode == 200,
              let release = try? JSONDecoder().decode(Release.self, from: data),
              !release.draft, !release.prerelease,
              let latest = Self.version(fromTag: release.tag_name) else { return }

        // An update is offered only for a stable, explicitly named IPA asset
        // published by this fork, not a source archive or an upstream release.
        let asset = release.assets.first { asset in
            (asset.name == "SideInstaller.ipa" || asset.name == "SideInstaller-\(latest)-linux.ipa") &&
            asset.size > 0 && asset.browser_download_url.scheme == "https" &&
            asset.browser_download_url.host == "github.com" &&
            asset.browser_download_url.path.lowercased().hasPrefix("/kush-009/sideinstaller-multi/releases/download/")
        }
        assetURL = asset?.browser_download_url
        latestVersion = latest
        showBanner = assetURL != nil && dismissedVersion != latest && Self.isNewer(latest, than: currentVersion)
    }

    /// "v1.5.3" → "1.5.3". Nil for an empty tag.
    nonisolated static func version(fromTag tag: String) -> String? {
        var v = tag.trimmingCharacters(in: .whitespacesAndNewlines)
        if v.first == "v" || v.first == "V" { v.removeFirst() }
        return v.isEmpty ? nil : v
    }

    /// Close the banner for this launch.
    func dismiss() { dismissedVersion = latestVersion; showBanner = false }

    /// Compare dotted versions numerically, so "0.10.0" > "0.9.0". Anything
    /// after a "-" (e.g. "-beta.1") is ignored.
    nonisolated static func isNewer(_ lhs: String, than rhs: String) -> Bool {
        func parts(_ v: String) -> [Int] {
            let core = v.split(separator: "-", maxSplits: 1).first ?? ""
            return core.split(separator: ".").map { Int($0) ?? 0 }
        }
        let a = parts(lhs)
        let b = parts(rhs)
        for i in 0..<max(a.count, b.count) {
            let l = i < a.count ? a[i] : 0
            let r = i < b.count ? b[i] : 0
            if l != r { return l > r }
        }
        return false
    }
}
