import Foundation
import Testing
@testable import SideInstaller

/// `L`'s keys for English words that other languages need two words for. The
/// copy is translated, so nothing here depends on the language the tests run in.
@Suite("Localization")
struct LocalizationTests {

    private let tables = [
        "Spanish": spanishStrings, "Italian": italianStrings, "Vietnamese": vietnameseStrings,
        "French": frenchStrings, "Chinese": chineseStrings, "Japanese": japaneseStrings,
        "Korean": koreanStrings, "Portuguese": portugueseStrings, "Turkish": turkishStrings,
        "Dutch": dutchStrings, "Russian": russianStrings, "Arabic": arabicStrings,
        "Traditional Chinese": traditionalChineseStrings,
    ]

    @Test("What a key says before its | never shows")
    func contextIsLeftOut() {
        // In no table, so every language falls back to the English in the key.
        #expect(L("Some page|Words in no table") == "Words in no table")
        #expect(L("Words in no table") == "Words in no table")
        #expect(L("Some page|%d words in no table", 3) == "3 words in no table")
        #expect(!L("My apps|Refresh").contains("|"))
        for (language, table) in tables {
            #expect(!table.values.contains { $0.contains("|") }, "\(language)")
        }
    }

    @Test("Refreshing an app isn't said with the word for reloading a list")
    func refreshingAnApp() {
        // Japanese, Turkish and Dutch have one word for both.
        for language in ["Spanish", "Italian", "Vietnamese", "French", "Chinese", "Korean", "Portuguese",
                         "Russian", "Arabic", "Traditional Chinese"] {
            #expect(tables[language]?["My apps|Refresh"] != tables[language]?["Refresh"], "\(language)")
        }
    }
    @Test("Auto follows the iPhone's language, and its script for Chinese")
    func matchesTheIPhone() {
        let expected: [String: AppLanguage] = [
            "en-GB": .english, "de-DE": .english, "es-419": .spanish, "pt-PT": .portuguese, "nl-BE": .dutch,
            "ru-RU": .russian, "ar": .arabic, "ar-SA": .arabic, "zh-Hans-CN": .chinese, "zh-CN": .chinese, "zh": .chinese,
            "zh-Hans-HK": .chinese, "zh-Hant-TW": .traditionalChinese, "zh-Hant-HK": .traditionalChinese,
            "zh-TW": .traditionalChinese, "zh-HK": .traditionalChinese,
            // Mapudungun, which only starts like Arabic.
            "arn-CL": .english,
        ]
        for (identifier, language) in expected {
            #expect(AppLanguage.matching(identifier) == language, "\(identifier)")
        }
    }

    @Test("Only Arabic is laid out from the right")
    func direction() {
        #expect(AppLanguage.allCases.filter { $0 != .auto && $0.isRightToLeft } == [.arabic])
    }

    @Test("Arabic copy that starts with a Latin name says which way it runs")
    func arabicStartsFromTheRight() {
        // Text takes its direction from its first letter, so "SideInstaller …"
        // would run from the left. A key with nothing to translate stays as is.
        let arabic = CharacterSet(charactersIn: "\u{0600}"..."\u{06FF}")
        for (key, value) in arabicStrings where value.unicodeScalars.contains(where: arabic.contains) {
            let first = value.unicodeScalars.first { CharacterSet.letters.contains($0) || $0 == "\u{200F}" || $0 == "%" }
            #expect(first.map { arabic.contains($0) || $0 == "\u{200F}" } == true, "\(key)")
        }
    }
}
