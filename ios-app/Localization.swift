import Foundation

/// The language the interface is drawn in; `auto` follows the iPhone's.
enum AppLanguage: String, CaseIterable, Identifiable {
    case auto
    case english
    case spanish
    case italian
    case vietnamese
    case french
    case chinese
    case traditionalChinese
    case japanese
    case korean
    case portuguese
    case turkish
    case dutch
    case russian
    case arabic

    var id: String { rawValue }

    /// Picker label, each language named in itself so it can be recognised.
    var displayName: String {
        switch self {
        case .auto:       return L("Auto")
        case .english:    return "English"
        case .spanish:    return "Español"
        case .italian:    return "Italiano"
        case .vietnamese: return "Tiếng Việt"
        case .french:     return "Français"
        case .chinese:    return "简体中文"
        case .traditionalChinese: return "繁體中文"
        case .japanese:   return "日本語"
        case .korean:     return "한국어"
        case .portuguese: return "Português"
        case .turkish:    return "Türkçe"
        case .dutch:      return "Nederlands"
        case .russian:    return "Русский"
        case .arabic:     return "العربية"
        }
    }

    /// `auto` resolved against the phone, falling back to English, the source
    /// language; a pinned case returns itself.
    var resolved: AppLanguage {
        guard self == .auto else { return self }
        return Self.matching(Locale.preferredLanguages.first ?? "en")
    }

    /// The one to use for a language of iOS's, such as "pt-BR" or "zh-Hant-TW".
    static func matching(_ identifier: String) -> AppLanguage {
        let parts = identifier.split { $0 == "-" || $0 == "_" }
        switch parts.first {
        case "es": return .spanish
        case "it": return .italian
        case "vi": return .vietnamese
        case "fr": return .french
        // Taiwan, Hong Kong and Macau write Traditional Chinese, whether or
        // not the identifier says so. The rest gets Simplified Chinese.
        case "zh":
            if parts.contains("Hant") { return .traditionalChinese }
            let region = parts.last.map(String.init) ?? ""
            return !parts.contains("Hans") && ["TW", "HK", "MO"].contains(region) ? .traditionalChinese : .chinese
        case "ja": return .japanese
        case "ko": return .korean
        // All Portuguese variants use the Brazilian Portuguese translation.
        case "pt": return .portuguese
        case "tr": return .turkish
        case "nl": return .dutch
        case "ru": return .russian
        case "ar": return .arabic
        default:   return .english
        }
    }

    /// Whether it's written from right to left.
    var isRightToLeft: Bool { resolved == .arabic }

    /// The copy for this language, or nil for the source language.
    fileprivate var table: [String: String]? {
        switch self {
        case .spanish:        return spanishStrings
        case .italian:        return italianStrings
        case .vietnamese:     return vietnameseStrings
        case .french:         return frenchStrings
        case .chinese:        return chineseStrings
        case .traditionalChinese: return traditionalChineseStrings
        case .japanese:       return japaneseStrings
        case .korean:         return koreanStrings
        case .portuguese:     return portugueseStrings
        case .turkish:        return turkishStrings
        case .dutch:          return dutchStrings
        case .russian:        return russianStrings
        case .arabic:         return arabicStrings
        case .auto, .english: return nil
        }
    }
}

/// Owns and persists the language choice, republishing it so views holding a
/// `@EnvironmentObject var loc: Localizer` redraw. A singleton because `L(_:)`
/// is a free function called from background queues too.
final class Localizer: ObservableObject {

    static let shared = Localizer()

    private static let defaultsKey = "appLanguage"

    @Published var language: AppLanguage {
        didSet {
            guard language != oldValue else { return }
            UserDefaults.standard.set(language.rawValue, forKey: Self.defaultsKey)
            Localizer.effective = language.resolved
        }
    }

    /// `language` with `.auto` resolved, as a static `L(_:)` can read from any
    /// thread. Nil until the singleton has been built.
    fileprivate static var effective: AppLanguage?

    /// Language used by `L(_:)`. Falls back to `shared` (creating it) when `L`
    /// is called before the singleton exists.
    fileprivate static var effectiveLanguage: AppLanguage {
        effective ?? shared.language.resolved
    }

    private init() {
        let stored = UserDefaults.standard.string(forKey: Self.defaultsKey)
            .flatMap(AppLanguage.init(rawValue:)) ?? .auto
        language = stored                       // didSet doesn't run in init, so set `effective` below
        Localizer.effective = stored.resolved
    }
}

extension Localizer {
    /// Locale for dates and numbers, so they match the copy around them.
    static var locale: Locale {
        switch shared.language {
        case .auto:       return phoneLocale
        case .english:    return Locale(identifier: "en_US")
        case .spanish:    return Locale(identifier: "es_ES")
        case .italian:    return Locale(identifier: "it_IT")
        case .vietnamese: return Locale(identifier: "vi_VN")
        case .french:     return Locale(identifier: "fr_FR")
        case .chinese:    return Locale(identifier: "zh_Hans_CN")
        case .traditionalChinese: return Locale(identifier: "zh_Hant_TW")
        case .japanese:   return Locale(identifier: "ja_JP")
        case .korean:     return Locale(identifier: "ko_KR")
        case .portuguese: return Locale(identifier: "pt_BR")
        case .turkish:    return Locale(identifier: "tr_TR")
        case .dutch:      return Locale(identifier: "nl_NL")
        case .russian:    return Locale(identifier: "ru_RU")
        case .arabic:     return Locale(identifier: "ar_AE" + westernDigits)
        }
    }

    /// The phone's region in the language the copy resolved to. The app's own
    /// current locale takes its language from the bundle, which is English
    /// only, so an Italian phone got "en_IT": Italian copy next to English
    /// unit and month names ("1 min, 30 secs").
    private static var phoneLocale: Locale {
        let language: String
        switch AppLanguage.auto.resolved {
        case .spanish:        language = "es"
        case .italian:        language = "it"
        case .vietnamese:     language = "vi"
        case .french:         language = "fr"
        case .chinese:        language = "zh_Hans"
        case .traditionalChinese: language = "zh_Hant"
        case .japanese:       language = "ja"
        case .korean:         language = "ko"
        case .portuguese:     language = "pt"
        case .turkish:        language = "tr"
        case .dutch:          language = "nl"
        case .russian:        language = "ru"
        case .arabic:         language = "ar"
        case .auto, .english: return .autoupdatingCurrent
        }
        let digits = language == "ar" ? westernDigits : ""
        guard let region = Locale.autoupdatingCurrent.region?.identifier else {
            return Locale(identifier: language + digits)
        }
        return Locale(identifier: "\(language)_\(region)\(digits)")
    }

    /// A file's size, in the units the copy's language has: "24 MB", "24 Mo".
    static func size(_ bytes: some BinaryInteger) -> String {
        Int64(clamping: bytes).formatted(.byteCount(style: .file).locale(locale))
    }

    /// For Arabic, whose dates and sizes would otherwise have digits of their
    /// own next to the ones `L` puts in the copy.
    private static let westernDigits = "@numbers=latn"
}

/// Translate one source string, falling back to the English key itself.
///
/// Where other languages need two words for one English one, the key says which
/// is meant before a `|`, a part that never shows: `L("My apps|Refresh")` gives
/// an app its seven days back ("Rinnova"), `L("Refresh")` reads a list again
/// ("Aggiorna").
func L(_ key: String) -> String {
    if let translation = Localizer.effectiveLanguage.table?[key] { return translation }
    guard let bar = key.firstIndex(of: "|") else { return key }
    return String(key[key.index(after: bar)...])
}

/// `L` for copy with values in it, as a `String(format:)` pattern.
///
/// In copy that runs from the right, each piece of text put in keeps to itself
/// (a first strong isolate): "+39 ••• ••12" and "Player 2 (beta)" would
/// otherwise come out in another order.
func L(_ key: String, _ arguments: CVarArg...) -> String {
    guard Localizer.effectiveLanguage.isRightToLeft else { return String(format: L(key), arguments: arguments) }
    return String(format: L(key), arguments: arguments.map { value in
        (value as? String).map { "\u{2068}\($0)\u{2069}" } ?? value
    })
}
