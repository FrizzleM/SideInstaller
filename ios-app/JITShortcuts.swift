import AppIntents
import Foundation

// MARK: - JIT action
//
// Tools › JIT's Enable JIT as a Shortcuts action, so an app can be opened with
// JIT from its own icon on the Home Screen, an automation or Siri.

/// An app on this iPhone that can have JIT, as the JIT page lists it: one a
/// debugger can attach to, or one inside LiveContainer.
struct JITAppEntity: AppEntity {
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "App with JIT"
    static let defaultQuery = JITAppQuery()

    /// `JITApp.id`: the bundle ID, after "lc:" for an app inside LiveContainer.
    let id: String

    @Property(title: "Name")
    var name: String

    @Property(title: "Bundle ID")
    var bundleID: String

    @Property(title: "In LiveContainer")
    var isInLiveContainer: Bool

    init(_ app: JITApp) {
        id = app.id
        name = app.name
        bundleID = app.shownBundleID
        isInLiveContainer = app.guest != nil
    }

    /// Stands in for an app chosen in a shortcut before the device was read in
    /// this run; the action reads it then.
    init(placeholder id: String) {
        self.id = id
        let isGuest = id.hasPrefix(JITApp.guestPrefix)
        let bundleID = isGuest ? String(id.dropFirst(JITApp.guestPrefix.count)) : id
        name = bundleID
        self.bundleID = bundleID
        isInLiveContainer = isGuest
    }

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)",
                              subtitle: isInLiveContainer ? "In LiveContainer" : "\(bundleID)",
                              image: DisplayRepresentation.Image(systemName: "bolt"))
    }
}

struct JITAppQuery: EntityQuery {
    @MainActor
    func entities(for identifiers: [JITAppEntity.ID]) async throws -> [JITAppEntity] {
        let known = JITManager.shared.appEntities
        return identifiers.map { id in
            known.first { $0.id == id } ?? JITAppEntity(placeholder: id)
        }
    }

    @MainActor
    func suggestedEntities() async throws -> [JITAppEntity] {
        let manager = JITManager.shared
        do {
            try await Shortcuts.run("List the apps that can use JIT") {
                try await manager.loadForShortcut()
            }
        } catch {
            // The last list read is better than none.
            guard manager.hasLoaded else { throw error }
        }
        return manager.appEntities
    }
}

extension JITManager {
    /// The page's list as Shortcuts entities.
    var appEntities: [JITAppEntity] { (apps + (guests ?? [])).map(JITAppEntity.init) }
}

/// How JIT stays on, as the menu under an app on the JIT page has it.
enum JITModeOption: String, AppEnum {
    case asSet
    case universal
    case legacy
    case geode
    case detach

    static let typeDisplayRepresentation: TypeDisplayRepresentation = "JIT Mode"
    static let caseDisplayRepresentations: [JITModeOption: DisplayRepresentation] = [
        .asSet: "As Set in SideInstaller",
        .universal: "Universal",
        .legacy: "Legacy",
        .geode: "Geode",
        .detach: "Attach and Detach",
    ]

    /// Nil for what the JIT page has for the app.
    var mode: JITMode? {
        switch self {
        case .asSet:     return nil
        case .universal: return .universal
        case .legacy:    return .legacy
        case .geode:     return .geode
        case .detach:    return .detach
        }
    }
}

struct OpenAppWithJITIntent: AppIntent, ForegroundContinuableIntent {
    static let title: LocalizedStringResource = "Open App with JIT"
    static let description = IntentDescription(
        "Opens an app with JIT on, as Enable JIT in Tools › JIT does: an app signed with SideStore or SideInstaller, or one inside LiveContainer. SideInstaller stays in the background while the app needs it. Needs Developer Mode and Wi-Fi, with Loopback on unless your pairing file connects without it.",
        categoryName: "JIT",
        searchKeywords: ["jit", "emulator", "debugger", "livecontainer", "stikdebug"])

    @Parameter(title: "App", requestValueDialog: "Which app?")
    var app: JITAppEntity

    @Parameter(title: "Mode", default: .asSet)
    var mode: JITModeOption

    static var parameterSummary: some ParameterSummary {
        Summary("Open \(\.$app) with JIT") {
            \.$mode
        }
    }

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let (id, mode) = (app.id, mode.mode)
        let message = try await Shortcuts.run("Open App with JIT") { () -> String in
            try Shortcuts.requireNoInstall()
            try await Shortcuts.ensureTunnel(for: self)
            return try await JITManager.shared.openForShortcut(id, mode: mode)
        }
        return .result(dialog: Shortcuts.dialog(message))
    }
}
