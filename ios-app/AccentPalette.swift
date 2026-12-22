import SwiftUI

/// An opaque sRGB colour, a byte a channel: what a hex code can say, and what
/// contrast is worked out from.
struct RGBColor: Codable, Hashable, Sendable {
    var red: UInt8
    var green: UInt8
    var blue: UInt8

    init(_ red: UInt8, _ green: UInt8, _ blue: UInt8) {
        self.red = red
        self.green = green
        self.blue = blue
    }

    /// Reads "#2669ED" or "26e", with or without the "#"; nil for anything
    /// else.
    init?(hex: String) {
        var digits = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if digits.hasPrefix("#") { digits.removeFirst() }
        // `UInt32(_:radix:)` alone would take a sign.
        guard digits.allSatisfy({ $0.isASCII && $0.isHexDigit }) else { return nil }
        if digits.count == 3 { digits = digits.map { "\($0)\($0)" }.joined() }
        guard digits.count == 6, let value = UInt32(digits, radix: 16) else { return nil }
        self.init(UInt8(value >> 16 & 0xFF), UInt8(value >> 8 & 0xFF), UInt8(value & 0xFF))
    }

    /// Six digits, without the "#".
    var hexDigits: String { String(format: "%02X%02X%02X", red, green, blue) }

    var color: Color {
        Color(red: Double(red) / 255, green: Double(green) / 255, blue: Double(blue) / 255)
    }

    /// WCAG's relative luminance, 0 for black to 1 for white.
    var luminance: Double {
        func linear(_ byte: UInt8) -> Double {
            let value = Double(byte) / 255
            return value <= 0.04045 ? value / 12.92 : pow((value + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }

    /// WCAG's contrast ratio, from 1 to 21.
    func contrast(with other: RGBColor) -> Double {
        let (a, b) = (luminance, other.luminance)
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// This colour, `share` (0…1) of the way to `other`.
    func mixed(with other: RGBColor, by share: Double) -> RGBColor {
        func mix(_ from: UInt8, _ to: UInt8) -> UInt8 {
            UInt8((Double(from) + (Double(to) - Double(from)) * share).rounded())
        }
        return RGBColor(mix(red, other.red), mix(green, other.green), mix(blue, other.blue))
    }

    /// This colour, mixed with white only until it stands out from `surface`
    /// by `ratio`.
    func lightened(toContrast ratio: Double, on surface: RGBColor) -> RGBColor {
        for share in stride(from: 0, to: 1, by: 0.01) {
            let mixed = mixed(with: .white, by: share)
            if mixed.contrast(with: surface) >= ratio { return mixed }
        }
        return .white
    }

    /// How much colour is in it, 0 for a grey to 1.
    var saturation: Double {
        let (high, low) = (max(red, green, blue), min(red, green, blue))
        return high == 0 ? 0 : Double(high - low) / Double(high)
    }

    /// This colour's hue, as bright as `model` and as strong: a pale colour
    /// comes out weaker, a grey as a grey.
    func toned(like model: RGBColor) -> RGBColor {
        let (high, low) = (max(red, green, blue), min(red, green, blue))
        let strength = model.saturation * min(saturation / 0.6, 1)
        func channel(_ byte: UInt8, at value: Double) -> UInt8 {
            let hue = high == low ? 1 : Double(byte - low) / Double(high - low)
            return UInt8((value * (1 - strength * (1 - hue))).rounded())
        }
        for value in stride(from: 255.0, through: 0, by: -1) {
            let toned = RGBColor(channel(red, at: value), channel(green, at: value), channel(blue, at: value))
            if toned.luminance <= model.luminance { return toned }
        }
        return .black
    }

    /// This colour, mixed with black by `share` or more, until `isEnough`.
    func darkened(from share: Double = 0, until isEnough: (RGBColor) -> Bool) -> RGBColor {
        for share in stride(from: share, to: 1, by: 0.01) {
            let mixed = mixed(with: .black, by: share)
            if isEnough(mixed) { return mixed }
        }
        return .black
    }
}

extension RGBColor {
    static let white = RGBColor(255, 255, 255)
    static let black = RGBColor(0, 0, 0)

    /// The page behind everything: a navy so deep it reads as black until a
    /// card sits on it. Also what the logo art's tiles are filled with.
    static let page = RGBColor(5, 11, 24)
    /// A card on the page, in the app's own navy.
    static let card = RGBColor(13, 21, 36)
    /// One step above a card: popups, which float over the dimmed app.
    static let raised = RGBColor(20, 30, 49)

    /// The app's own colour, main and secondary, until another is picked in
    /// Settings.
    static let standardAccent = RGBColor(38, 105, 237)
    /// The deep blue the logo art's patterns are drawn in, in the asset
    /// catalog.
    static let artNavy = RGBColor(9, 50, 143)
}

/// The shades the app draws from the main colour picked in Settings, a job
/// each. The picked colour fills the buttons as it is; the others come from
/// it, moved just far enough to be readable where they're used. The surfaces
/// behind them are `SurfacePalette`'s, as bright as the app's own whatever
/// their colour, so what's readable on those is readable on all of them.
///
/// Compiled into the widget extension too, so a Live Activity matches.
struct AccentPalette: Hashable, Sendable {
    /// Filled areas: the main button and a ticked box.
    let fill: RGBColor
    /// What's drawn on `fill`: white, or the page's near-black on a fill too
    /// light for white, such as yellow.
    let onFill: RGBColor
    /// Text, icons and lines on the dark: at least 4.5:1 on every surface.
    let accent: RGBColor
    /// The logo art's patterns. White art on it reads at 4.5:1 at least.
    let shade: RGBColor
    /// The wash at the top of every page: `shade`, toned down for a bright
    /// colour such as yellow, so the page still reads as black.
    let wash: RGBColor

    init(_ color: RGBColor) {
        // The app's own blues were picked by hand.
        if color == .standardAccent {
            fill = color
            onFill = .white
            accent = RGBColor(96, 167, 253)
            shade = .artNavy
            wash = .artNavy
            return
        }
        // A colour as dark as the page would hide its buttons.
        let fill = color.lightened(toContrast: 2, on: .card)
        self.fill = fill
        onFill = fill.contrast(with: .white) >= 3 ? .white : .page
        accent = fill.lightened(toContrast: 4.5, on: .raised)
        // Six tenths of the colour's strength, or less for one so light that
        // the white art wouldn't show on it.
        shade = fill.darkened(from: 0.4) { $0.contrast(with: .white) >= 4.5 }
        wash = shade.darkened { $0.contrast(with: .page) <= 2.2 }
    }
}

/// What the app's cards, popups and quiet controls are drawn in, from the
/// secondary colour picked in Settings. Always as dark, or as pale, as the
/// app's own navy ramp, with only the hue changed, so text reads the same on
/// any of them. The page behind them stays near-black.
struct SurfacePalette: Hashable, Sendable {
    /// A card on the page.
    let card: RGBColor
    /// One step above a card: popups.
    let raised: RGBColor
    /// The pale tone that controls and edges are drawn in, faintly.
    let ice: RGBColor
    /// Captions, meta and quiet icons: at least 4.5:1 on a popup.
    let muted: RGBColor

    /// The app's own navy, picked by hand.
    static let standard = SurfacePalette(card: .card, raised: .raised,
                                         ice: RGBColor(185, 211, 249), muted: RGBColor(127, 141, 165))

    private init(card: RGBColor, raised: RGBColor, ice: RGBColor, muted: RGBColor) {
        self.card = card
        self.raised = raised
        self.ice = ice
        self.muted = muted
    }

    init(_ color: RGBColor) {
        let own = Self.standard
        self = color == .standardAccent ? own
            : SurfacePalette(card: color.toned(like: own.card), raised: color.toned(like: own.raised),
                             ice: color.toned(like: own.ice), muted: color.toned(like: own.muted))
    }
}
