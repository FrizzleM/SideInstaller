import SwiftUI
import UIKit

/// Arabic runs from right to left, and the interface with it. The app's bundle
/// is in English only, so iOS lays the app out from the left on every iPhone,
/// and the app turns itself around for the language picked in it.
extension Localizer {
    var layoutDirection: LayoutDirection { language.isRightToLeft ? .rightToLeft : .leftToRight }

    /// Goes before a line that starts with a name or a number, neither of which
    /// says that the line runs from the right. Nothing in other languages.
    static var lineStart: String { shared.language.isRightToLeft ? "\u{200F}" : "" }

    /// Several facts on one line, "Example Source · 3 apps". From the right each
    /// keeps to itself (a first strong isolate): the 3 would join the name.
    static func line(_ facts: [String]) -> String {
        guard shared.language.isRightToLeft else { return facts.joined(separator: " · ") }
        return lineStart + facts.map { "\u{2068}\($0)\u{2069}" }.joined(separator: " · ")
    }

    /// "1.4 → 1.5", the arrow pointing the way the line runs.
    static func change(from old: String, to new: String) -> String {
        "\(lineStart)\(old) \(shared.language.isRightToLeft ? "←" : "→") \(new)"
    }
}

extension View {
    /// Lays the view out from the side the app's language starts from. Once,
    /// on what the window shows: everything in it follows.
    func laidOutForLanguage(_ localizer: Localizer) -> some View {
        environment(\.layoutDirection, localizer.layoutDirection)
            .background { SceneDirection(direction: localizer.layoutDirection).accessibilityHidden(true) }
    }

    /// Keeps a code or an address running from the left in every language: a
    /// row of its own for each digit would come out in reverse.
    func alwaysLeftToRight() -> some View {
        environment(\.layoutDirection, .leftToRight)
    }
}

extension View {
    /// For a text field, right after it. What's typed in one, and what stands
    /// in an empty one, start at the side of the app's bundle, the left: this
    /// has them start where the language does.
    func startsWithLanguage() -> some View { modifier(FieldStart()) }
}

private struct FieldStart: ViewModifier {
    @Environment(\.layoutDirection) private var direction

    func body(content: Content) -> some View {
        // From the right, `.leading` and `.trailing` both leave an empty field's
        // text on the left; laid out from the left, `.trailing` is the right.
        content
            .environment(\.layoutDirection, .leftToRight)
            .multilineTextAlignment(direction == .rightToLeft ? .trailing : .leading)
    }
}

/// Tells the scene too, for what UIKit draws and what comes up over the app:
/// the tab bar, navigation bars, sheets, menus, alerts and the app's second
/// window (`MobileDataOverlay`), none of which is in the root view's
/// environment.
private struct SceneDirection: UIViewRepresentable {
    var direction: LayoutDirection

    func makeUIView(context: Context) -> SceneView { SceneView() }

    func updateUIView(_ view: SceneView, context: Context) {
        view.direction = direction == .rightToLeft ? .rightToLeft : .leftToRight
    }

    final class SceneView: UIView {
        var direction: UITraitEnvironmentLayoutDirection = .leftToRight {
            didSet { if direction != oldValue { apply() } }
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            apply()
        }

        private func apply() {
            guard let scene = window?.windowScene,
                  scene.traitCollection.layoutDirection != direction else { return }
            scene.traitOverrides.layoutDirection = direction
        }
    }
}
