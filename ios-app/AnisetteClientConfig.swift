import Foundation
import SideInstallerFFI

/// What sign-in tells Apple about the device it signs in from, where the user
/// set it by hand (Settings › Anisette Server › Client config), ported from
/// siboot. The fields are SideStore's, by the names its config file has for
/// them, so each app reads the others' file. One that isn't set is
/// SideInstaller's own value. rust-core signs in with it
/// (`si_set_client_config`).
struct AnisetteClientConfig: Equatable {

    enum Field: String, CaseIterable, Identifiable {
        case clientInfo, userAgent
        case customDeviceID, customLocalUserID, customSerialNumber, customRoutingInfo
        case customLocale, customTimeZone, customXcodeVersion

        var id: String { rawValue }

        /// The header it goes in.
        var header: String {
            switch self {
            case .clientInfo:         "X-Mme-Client-Info"
            case .userAgent:          "User-Agent"
            case .customDeviceID:     "X-Mme-Device-Id"
            case .customLocalUserID:  "X-Apple-I-MD-LU"
            case .customSerialNumber: "X-Apple-I-SRL-NO"
            case .customRoutingInfo:  "X-Apple-I-MD-RINFO"
            case .customLocale:       "X-Apple-Locale"
            case .customTimeZone:     "X-Apple-I-TimeZone"
            case .customXcodeVersion: "X-Xcode-Version"
            }
        }

        /// SideInstaller's own value, where it has one for every server on
        /// Apple's macOS library (isideload's). The serial number isn't one:
        /// only identities made after 2.7.2 have SideInstaller's, and the same
        /// one typed by hand before then has to stay, or that sign-in is lost.
        var ownValue: String? {
            switch self {
            case .clientInfo:         SideStoreAnisetteHandoff.clientInfo
            case .userAgent:          SideStoreAnisetteHandoff.userAgent
            case .customXcodeVersion: "14.2 (14C18)"
            default:                  nil
            }
        }

        /// Whether it says which device it is: a sign-in, and the anisette
        /// identity it was made with, belong to that device.
        var namesTheDevice: Bool {
            switch self {
            case .clientInfo, .customDeviceID, .customLocalUserID, .customSerialNumber: true
            default: false
            }
        }

        /// What else a config file may call it, as SideStore reads one.
        fileprivate var otherNames: [String] {
            switch self {
            case .clientInfo:         ["client_info"]
            case .userAgent:          ["user_agent"]
            case .customDeviceID:     ["custom_device_id", "deviceUniqueIdentifier"]
            case .customLocalUserID:  ["custom_local_user_id", "localUserID"]
            case .customSerialNumber: ["custom_serial_number", "serialNumber"]
            case .customRoutingInfo:  ["custom_routing_info", "routingInfo"]
            case .customLocale:       ["custom_locale", "locale"]
            case .customTimeZone:     ["custom_time_zone", "timeZone"]
            case .customXcodeVersion: ["custom_xcode_version", "xcodeVersion"]
            }
        }

        /// The preference SideStore keeps it in.
        var sideStoreKey: String {
            let name = rawValue.hasPrefix("custom") ? String(rawValue.dropFirst("custom".count))
                : rawValue.prefix(1).uppercased() + rawValue.dropFirst()
            return "customAnisette" + name
        }
    }

    private var values: [Field: String] = [:]

    subscript(field: Field) -> String {
        get { values[field] ?? "" }
        // One line, as a header is: a pasted one may not be.
        set {
            let line = newValue.split(whereSeparator: \.isNewline)
                .map { $0.trimmingCharacters(in: .whitespaces) }.joined(separator: " ")
            values[field] = newValue.contains(where: \.isNewline) ? line : newValue
        }
    }

    /// True when every value is SideInstaller's own.
    var isEmpty: Bool { cleaned.values.isEmpty }

    /// The fields that are set, without the spaces around them and without
    /// SideInstaller's own values.
    var cleaned: AnisetteClientConfig {
        var config = AnisetteClientConfig()
        for (field, value) in values {
            let value = value.trimmingCharacters(in: .whitespacesAndNewlines)
            if !value.isEmpty, value != field.ownValue { config.values[field] = value }
        }
        return config
    }

    /// The first field whose value no header can hold: only printable ASCII
    /// goes in one.
    var unusable: Field? {
        Field.allCases.first { !self[$0].utf8.allSatisfy { (0x20...0x7E).contains($0) } }
    }

    /// Whether Apple takes this for another device than `other`: SideInstaller
    /// has to sign in again then.
    func isAnotherDevice(than other: AnisetteClientConfig) -> Bool {
        let mine = cleaned, others = other.cleaned
        return Field.allCases.contains { $0.namesTheDevice && mine[$0] != others[$0] }
    }

    // MARK: Files

    struct NotAConfig: LocalizedError {
        var errorDescription: String? {
            L("That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.")
        }
    }

    init() {}

    /// Reads a config file, SideStore's, siboot's or SideInstaller's.
    init(file data: Data) throws {
        let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
        for field in Field.allCases {
            let value = ([field.rawValue] + field.otherNames).lazy
                .compactMap { object?[$0] as? String }.first ?? ""
            if !value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { self[field] = value }
        }
        guard !values.isEmpty else { throw NotAConfig() }
    }

    /// The config as a file. SideStore takes none without a client info and a
    /// user agent, so SideInstaller's own are in it when none are set.
    func file() throws -> Data {
        var fields = cleaned.dictionary
        for field in [Field.clientInfo, .userAgent] where fields[field.rawValue] == nil {
            fields[field.rawValue] = field.ownValue
        }
        return try JSONSerialization.data(withJSONObject: fields,
                                          options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes])
    }

    private var dictionary: [String: String] {
        Dictionary(uniqueKeysWithValues: values.map { ($0.key.rawValue, $0.value) })
    }

    // MARK: Keeping it

    static let defaultsKey = "anisetteClientConfig"

    /// The one saved in Settings; empty for SideInstaller's own values.
    static var saved: AnisetteClientConfig {
        get {
            let kept = UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: String] ?? [:]
            var config = AnisetteClientConfig()
            for (name, value) in kept { Field(rawValue: name).map { config[$0] = value } }
            return config.cleaned
        }
        set {
            let fields = newValue.cleaned.dictionary
            if fields.isEmpty {
                UserDefaults.standard.removeObject(forKey: defaultsKey)
            } else {
                UserDefaults.standard.set(fields, forKey: defaultsKey)
            }
        }
    }

    /// Makes every sign-in from now on use it.
    func use() {
        guard let json = try? JSONSerialization.data(withJSONObject: cleaned.dictionary) else { return }
        _ = si_set_client_config(String(decoding: json, as: UTF8.self), nil)
    }

    // MARK: The server's

    /// What the first of `servers` that answers says it is. Throws the last
    /// one's failure when none does.
    static func ofServer(_ servers: [String]) async throws -> (server: String, config: AnisetteClientConfig) {
        var failure = L("no anisette servers configured")
        for server in servers {
            let answer = await Task.detached { () -> Result<Data, EngineError> in
                var json: UnsafeMutablePointer<CChar>?
                var error: UnsafeMutablePointer<CChar>?
                let rc = si_server_client_config(server, &json, &error)
                defer {
                    json.map { si_string_free($0) }
                    error.map { si_string_free($0) }
                }
                guard rc == 0, let json else {
                    return .failure(.message(error.map { String(cString: $0) } ?? "rc=\(rc)"))
                }
                return .success(Data(String(cString: json).utf8))
            }.value
            switch answer {
            case .success(let data): return (server, try AnisetteClientConfig(file: data))
            case .failure(let error): failure = Engine.oneLine(error.errorDescription ?? failure)
            }
        }
        throw EngineError.message(L("The anisette server didn't say: %@", failure))
    }
}
