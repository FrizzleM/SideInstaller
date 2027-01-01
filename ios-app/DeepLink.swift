import Foundation

/// A `sideinstaller://` link opened from a web page, a chat or another app.
/// Nothing acts on one until the user says yes to its popup, with two
/// exceptions: opening an app with JIT, where the tap on its icon is the yes,
/// and a refresh link once the user has let those run without it.
enum DeepLink: Hashable {
    /// `sideinstaller://install?url=<link to an .ipa>`: download that IPA as the
    /// custom build, then install it.
    case install(URL)
    /// `sideinstaller://source?url=<link to a source>`: add that source.
    case source(URL)
    /// `sideinstaller://jit?app=<bundle ID>`: open that app with JIT, as the
    /// Home Screen icons made on the JIT page do. "lc:" before the bundle ID
    /// is an app inside LiveContainer.
    case openWithJIT(String)
    /// `sideinstaller://pairingFile?data=<base64 plist>`: a pairing file to
    /// import. SideStore sends one back when asked with
    /// `sidestore://pairing?urlname=sideinstaller`.
    case pairingFile(LinkedPairingFile)
    /// `sideinstaller://certificate?data=<base64 PKCS#12>&password=<password>`:
    /// a signing certificate and its private key to sign with. SideStore sends
    /// its own when asked with `sidestore://certificate?callback_template=`.
    case certificate(LinkedCertificate)
    /// `sideinstaller://import-certificate?p12=<base64 PKCS#12>&mobileprovision=<base64 profile>&password=<base64 password>`,
    /// as Feather takes them, or `certificate?data=…&mobileprovision=…` with
    /// the password as it is: a certificate and its provisioning profile to
    /// sign with in place of the Apple ID (`SigningIdentityStore`).
    case signingIdentity(LinkedSigningIdentity)
    /// `sideinstaller://refresh`: refresh every app that can be, as Refresh
    /// all does. The one link a setting lets run without its popup
    /// (`Engine.refreshLinksRunUnasked`), for automations.
    case refresh

    /// The scheme registered in Info.plist.
    static let scheme = "sideinstaller"

    /// What a `sideinstaller://` URL asks for.
    enum Parsed {
        case link(DeepLink)
        /// Nothing to do: LocalDevVPN returning to the app, or an action this
        /// version doesn't know (named, when there is one).
        case ignored(action: String?)
        /// A known action carrying something unusable; the message says why.
        case invalid(String)
        /// `sideinstaller://order?id=<order id>`: a certificate bought on
        /// sideinstaller.net, downloaded from its store (`CertificateStore`)
        /// before its popup asks.
        case storeOrder(String)
    }

    /// A pairing file is a few KB; anything far bigger isn't one.
    private static let maxPairingFileBytes = 1 << 20

    /// A provisioning profile is a few KB, more with a hundred devices in it.
    private static let maxProfileBytes = 1 << 20

    /// The link SideStore is asked to open with its certificate. SideStore puts
    /// the PKCS#12 archive, base64 and percent-encoded, in place of
    /// `$(BASE64_CERT)`, and its password, as it is, in place of `$(PASSWORD)`;
    /// the password goes last, so one with an `&` in it loses only its end.
    static let certificateCallbackTemplate =
        "\(scheme)://certificate?data=$(BASE64_CERT)&password=$(PASSWORD)"

    /// Reads a link. `answersSideStore` says SideInstaller asked SideStore for
    /// its pairing file a moment ago, so a pairing file arriving now is its
    /// reply; `answersCertificateRequest` says the same of its certificate.
    static func parse(_ url: URL, answersSideStore: Bool,
                      answersCertificateRequest: Bool = false) -> Parsed {
        guard url.scheme?.lowercased() == scheme,
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let action = components.host?.lowercased(), !action.isEmpty
        else { return .ignored(action: nil) }
        // Names compared case-insensitively, as SideStore does.
        var query: [String: String] = [:]
        for item in components.queryItems ?? [] {
            if let value = item.value { query[item.name.lowercased()] = value }
        }

        // A certificate with its provisioning profile, to sign with in place of
        // the Apple ID, rather than a certificate of the Apple ID's own.
        if action == "import-certificate" || (action == "certificate" && query["mobileprovision"] != nil) {
            return signingIdentityLink(query)
        }

        switch action {
        case "install":
            guard let raw = unencodedLink(in: components) ?? query["url"],
                  let link = Engine.downloadLink(raw)
            else {
                return .invalid(L("That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from."))
            }
            return .link(.install(link))

        case "source":
            guard let raw = unencodedLink(in: components) ?? query["url"],
                  let link = Engine.downloadLink(raw)
            else {
                return .invalid(L("That link has no source in it. It needs ?url= followed by the https:// address of the source."))
            }
            return .link(.source(link))

        case "jit":
            guard let app = query["app"]?.trimmingCharacters(in: .whitespacesAndNewlines), !app.isEmpty else {
                return .invalid(L("That link names no app. It needs ?app= followed by the app's bundle ID."))
            }
            return .link(.openWithJIT(app))

        case "pairingfile":
            guard let raw = query["data"], let data = decodeBase64(raw),
                  data.count <= maxPairingFileBytes
            else {
                return .invalid(L("That link was meant to carry a pairing file, but what it holds can't be read."))
            }
            let kind = PairingFileKind.of(data: data)
            guard kind.isUsable else {
                return .invalid(L("That link carries a file, but it isn't a pairing file."))
            }
            return .link(.pairingFile(LinkedPairingFile(data: data, kind: kind,
                                                        fromSideStore: answersSideStore)))

        case "order":
            guard let id = (query["id"] ?? query["order"])?
                    .trimmingCharacters(in: .whitespaces).lowercased(),
                  CertificateStore.isOrderID(id)
            else {
                return .invalid(L("That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read."))
            }
            return .storeOrder(id)

        case "certificate":
            guard let raw = query["data"], let data = decodeBase64(raw),
                  LinkedCertificate.isPlausibleArchive(data)
            else {
                return .invalid(L("That link was meant to carry a signing certificate, but what it holds can't be read."))
            }
            return .link(.certificate(LinkedCertificate(data: data, password: query["password"] ?? "",
                                                        fromSideStore: answersCertificateRequest)))

        case "refresh":
            // Nothing in its query is read: which apps, and how, is the app's.
            return .link(.refresh)

        default:
            return .ignored(action: action)
        }
    }

    /// The install link the app writes for an .ipa it already has the address
    /// of, as the Sources page does. Everything but letters and digits is
    /// escaped, so an address with a query of its own (`?token=a&sig=b%20c`)
    /// is read back whole and as it was: with `://` and `?` left in, it would
    /// be taken for a link whose sender didn't encode it, and its escapes kept.
    static func installLink(for ipa: URL) -> URL? { link("install", for: ipa) }

    /// The link that adds a source to SideInstaller, to be shared.
    static func sourceLink(for source: URL) -> URL? { link("source", for: source) }

    /// The link that opens the app with this `JITApp.id` with JIT.
    static func jitLink(for id: String) -> URL? { link("jit", "app", id) }

    private static func link(_ action: String, for url: URL) -> URL? { link(action, "url", url.absoluteString) }

    private static func link(_ action: String, _ name: String, _ value: String) -> URL? {
        guard let encoded = value.addingPercentEncoding(withAllowedCharacters: .alphanumerics)
        else { return nil }
        var components = URLComponents()
        components.scheme = scheme
        components.host = action
        components.percentEncodedQueryItems = [URLQueryItem(name: name, value: encoded)]
        return components.url
    }

    /// The link in an install or source link whose sender left it unencoded,
    /// though it has a query of its own
    /// (`install?url=https://example.com/App.ipa?token=a&sig=b%2Bc`): all that
    /// follows `url=`, as it's written. Read as the install link's own query,
    /// it would end at its first `&`, and what is encoded in it be decoded.
    /// Nil for any other link.
    private static func unencodedLink(in components: URLComponents) -> String? {
        guard let parts = components.percentEncodedQuery?
                .split(separator: "&", omittingEmptySubsequences: false),
              let start = parts.firstIndex(where: { $0.lowercased().hasPrefix("url=") })
        else { return nil }
        let first = parts[start].dropFirst("url=".count)
        guard first.contains("://"), first.contains("?") else { return nil }
        return ([first] + parts[(start + 1)...]).joined(separator: "&")
    }

    /// Reads an `import-certificate` link, or a `certificate` one with a
    /// profile. What's in the pair is read once it's here (`Engine.receiveLink`),
    /// trying each of `passwords`: Feather's links carry the password base64,
    /// others as it is.
    private static func signingIdentityLink(_ query: [String: String]) -> Parsed {
        guard let p12 = (query["p12"] ?? query["data"]).flatMap(decodeBase64),
              LinkedCertificate.isPlausibleArchive(p12),
              let profile = query["mobileprovision"].flatMap(decodeBase64),
              profile.count <= maxProfileBytes, profile.first == 0x30
        else {
            return .invalid(L("That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read."))
        }
        let raw = query["password"] ?? ""
        var passwords: [String] = []
        if let data = decodeBase64(raw), let text = String(data: data, encoding: .utf8),
           text.unicodeScalars.allSatisfy({ $0.value >= 0x20 && $0.value != 0x7F }) {
            passwords.append(text)
        }
        for candidate in [raw, ""] where !passwords.contains(candidate) {
            passwords.append(candidate)
        }
        return .link(.signingIdentity(LinkedSigningIdentity(p12: p12, profile: profile, passwords: passwords)))
    }

    /// Base64 as senders actually write it: `+` turned into a space by form
    /// decoding, base64url's `-` and `_`, line breaks, and padding left off.
    static func decodeBase64(_ text: String) -> Data? {
        var cleaned = text.replacingOccurrences(of: " ", with: "+")
            .replacingOccurrences(of: "-", with: "+")
            .replacingOccurrences(of: "_", with: "/")
            .filter { !$0.isWhitespace }
        guard !cleaned.isEmpty else { return nil }
        let remainder = cleaned.count % 4
        if remainder != 0 { cleaned += String(repeating: "=", count: 4 - remainder) }
        return Data(base64Encoded: cleaned)
    }

    /// One line for the log, without the pairing file's contents.
    var logDescription: String {
        switch self {
        case .install(let url):
            return "install \(url.absoluteString)"
        case .source(let url):
            return "add the source \(url.absoluteString)"
        case .openWithJIT(let id):
            return "open \(id) with JIT"
        case .pairingFile(let file):
            let records = [file.kind.hasLockdown ? "lockdown" : nil,
                           file.kind.hasRemotePairing ? "remote-pairing" : nil]
                .compactMap { $0 }.joined(separator: " + ")
            return "pairing file\(file.fromSideStore ? " from SideStore" : "") (\(file.data.count) bytes, \(records))"
        case .certificate(let cert):
            return "signing certificate\(cert.fromSideStore ? " from SideStore" : "") (\(cert.data.count) bytes)"
        case .signingIdentity(let pair):
            let what = pair.info.map { " \($0.certificate.name), profile “\($0.profile.name)” (\($0.profile.kind.rawValue))" } ?? ""
            return "certificate and provisioning profile\(pair.fromStore ? " from sideinstaller.net" : "")\(what) (\(pair.p12.count) + \(pair.profile.count) bytes)"
        case .refresh:
            return "refresh all apps"
        }
    }
}

/// A pairing file a link carried, checked and waiting to be imported.
struct LinkedPairingFile: Hashable {
    let data: Data
    let kind: PairingFileKind
    /// True when it came back soon after SideStore was asked for its file.
    let fromSideStore: Bool

    /// The name the Install tab shows for it once imported, as it does a
    /// picked file's.
    var displayName: String {
        fromSideStore ? "SideStore.plist" : "pairingFile.plist"
    }
}

/// A signing certificate a link carried: a PKCS#12 archive and its password.
/// Imported only once the Apple ID's own certificates include it.
struct LinkedCertificate: Hashable {
    let data: Data
    /// SideStore's: the certificate's serial number. The archives SideStore
    /// writes now aren't encrypted, so it often goes unused.
    let password: String
    /// True when it came back soon after SideStore was asked for it, or was
    /// read from where LiveContainer keeps SideStore's.
    let fromSideStore: Bool

    /// A certificate archive is about 2.5 KB.
    private static let maxBytes = 64 << 10

    /// True when `data` can be a PKCS#12 archive: a DER SEQUENCE of a sane
    /// size. What's in it is checked by the import, against the Apple ID's
    /// own certificates.
    static func isPlausibleArchive(_ data: Data) -> Bool {
        data.count <= maxBytes && data.first == 0x30
    }
}

/// A certificate and provisioning profile a link carried, to sign with in
/// place of the Apple ID.
struct LinkedSigningIdentity: Hashable {
    let p12: Data
    let profile: Data
    /// The passwords to try, in turn.
    let passwords: [String]
    /// What the pair holds, and the password that opened it, once read.
    var info: SigningIdentityInfo?
    var password: String?
    /// Bought on sideinstaller.net, rather than sent by any link.
    var fromStore = false
}

/// A certificate on its way to the Certificates manager's import.
struct CertificateImport: Equatable {
    let certificate: LinkedCertificate
    /// Runs the install again afterwards, as asked from the error 7460 popup.
    let retryInstall: Bool
}
