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
        // Japanese and Turkish have one word for both.
        for language in ["Spanish", "Italian", "Vietnamese", "French", "Chinese", "Korean", "Portuguese"] {
            #expect(tables[language]?["My apps|Refresh"] != tables[language]?["Refresh"], "\(language)")
        }
    }
}
