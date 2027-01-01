import SwiftUI
import UIKit

/// The two colours picked in Settings, which the app is drawn in through
/// `Theme`: the main one for the buttons and icons, the secondary one for the
/// cards and quiet controls behind them. Observed, so every view that reads
/// one of `Theme`'s colours in its body redraws as it changes.
@Observable
final class AppColor {
    static let shared = AppColor()

    static let defaultsKey = "accentColor"
    static let secondaryDefaultsKey = "secondaryColor"

    private(set) var color: RGBColor
    /// The shades drawn from `color`.
    private(set) var palette: AccentPalette
    private(set) var secondary: RGBColor
    /// The surfaces drawn from `secondary`.
    private(set) var surfaces: SurfacePalette

    @ObservationIgnored private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        func stored(_ key: String) -> RGBColor {
            defaults.string(forKey: key).flatMap(RGBColor.init(hex:)) ?? .standardAccent
        }
        let (color, secondary) = (stored(Self.defaultsKey), stored(Self.secondaryDefaultsKey))
        self.color = color
        palette = AccentPalette(color)
        self.secondary = secondary
        surfaces = SurfacePalette(secondary)
    }

    func choose(_ newColor: RGBColor) {
        guard newColor != color else { return }
        color = newColor
        palette = AccentPalette(newColor)
        store(newColor, forKey: Self.defaultsKey)
    }

    func chooseSecondary(_ newColor: RGBColor) {
        guard newColor != secondary else { return }
        secondary = newColor
        surfaces = SurfacePalette(newColor)
        store(newColor, forKey: Self.secondaryDefaultsKey)
    }

    /// Nothing is stored for the app's own colour, so it follows a new one in
    /// a later version.
    private func store(_ color: RGBColor, forKey key: String) {
        if color == .standardAccent {
            defaults.removeObject(forKey: key)
        } else {
            defaults.set(color.hexDigits, forKey: key)
        }
    }
}

/// The colours Settings offers with one tap.
enum AccentPreset: CaseIterable, Identifiable {
    case blue, purple, pink, red, orange, yellow, green, teal

    var id: Self { self }

    var color: RGBColor {
        switch self {
        case .blue:   .standardAccent
        case .purple: RGBColor(130, 74, 228)
        case .pink:   RGBColor(219, 44, 135)
        case .red:    RGBColor(219, 43, 51)
        case .orange: RGBColor(249, 125, 20)
        case .yellow: RGBColor(245, 191, 13)
        case .green:  RGBColor(17, 138, 65)
        case .teal:   RGBColor(11, 133, 137)
        }
    }

    var name: String {
        switch self {
        case .blue:   L("Blue")
        case .purple: L("Purple")
        case .pink:   L("Pink")
        case .red:    L("Red")
        case .orange: L("Orange")
        case .yellow: L("Yellow")
        case .green:  L("Green")
        case .teal:   L("Teal")
        }
    }
}

// MARK: - Settings

/// Settings' two colours, main and secondary, with a small picture of both:
/// Settings itself has none of the cards the secondary one is for.
struct ColorSections: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @FocusState private var typing: ColorRows.Role?

    var body: some View {
        Section {
            ColorPreview()
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
            ColorRows(role: .main, typing: $typing)
        } header: {
            Text(L("Main color"))
        }
        Section {
            ColorRows(role: .secondary, typing: $typing)
        } header: {
            Text(L("Secondary color"))
        } footer: {
            Text(L("Cards, popups and quiet buttons use a dark shade of it."))
        }
    }
}

/// A page in miniature: a logo tile, the main button and a quiet one, on a
/// card.
private struct ColorPreview: View {
    var body: some View {
        let tile = RoundedRectangle(cornerRadius: 11, style: .continuous)
        HStack(spacing: 12) {
            LogoArt("AppLogo")
                .frame(width: 42, height: 42)
                .clipShape(tile)
                .overlay(tile.strokeBorder(Theme.hairline, lineWidth: 1))
            VStack(alignment: .leading, spacing: 8) {
                Capsule().fill(.white.opacity(0.9)).frame(width: 74, height: 7)
                Capsule().fill(Theme.muted).frame(width: 50, height: 6)
            }
            Spacer(minLength: 0)
            button("ellipsis", on: Theme.control, edge: Theme.hairline)
                .foregroundStyle(.white)
            button("arrow.down", on: Theme.fill, edge: .clear)
                .foregroundStyle(Theme.onFill)
        }
        .padding(14)
        .cardSurface(in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .padding(16)
        .background {
            Theme.page.overlay {
                LinearGradient(colors: [Theme.wash.opacity(0.4), Theme.wash.opacity(0)],
                               startPoint: .top, endPoint: .bottom)
            }
        }
        .accessibilityHidden(true)
    }

    private func button(_ icon: String, on fill: Color, edge: Color) -> some View {
        let shape = RoundedRectangle(cornerRadius: 10, style: .continuous)
        return Image(systemName: icon)
            .font(.system(size: 15, weight: .semibold))
            .frame(width: 46, height: 36)
            .background(shape.fill(fill))
            .overlay(shape.strokeBorder(edge, lineWidth: 1))
    }
}

/// One of the two colours: the presets, and any other colour by its hex code
/// or from the system's colour picker.
private struct ColorRows: View {
    enum Role { case main, secondary }

    let role: Role
    /// Which colour's hex field is being typed in.
    @FocusState.Binding var typing: Role?

    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    /// What the hex field holds, which may be half typed.
    @State private var hex: String

    init(role: Role, typing: FocusState<Role?>.Binding) {
        self.role = role
        _typing = typing
        _hex = State(initialValue: Self.color(of: role).hexDigits)
    }

    private static func color(of role: Role) -> RGBColor {
        role == .main ? AppColor.shared.color : AppColor.shared.secondary
    }

    private var color: RGBColor { Self.color(of: role) }

    private func choose(_ color: RGBColor) {
        switch role {
        case .main:      AppColor.shared.choose(color)
        case .secondary: AppColor.shared.chooseSecondary(color)
        }
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AccentPreset.allCases) { swatch($0) }
        }
        // The outer swatches line up with the rows' text.
        .padding(.horizontal, -4)
        customRow
    }

    private func swatch(_ preset: AccentPreset) -> some View {
        let palette = AccentPalette(preset.color)
        let selected = color == preset.color
        return Button {
            typing = nil
            choose(preset.color)
        } label: {
            Circle()
                .fill(palette.fill.color)
                .overlay(Circle().strokeBorder(.white.opacity(0.1), lineWidth: 1))
                .overlay {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(palette.onFill.color)
                        .opacity(selected ? 1 : 0)
                        .animation(.smooth(duration: 0.2), value: selected)
                }
                .frame(width: 30, height: 30)
                .frame(maxWidth: .infinity, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain, sound: .tick)
        .accessibilityLabel(preset.name)
        .accessibilityAddTraits(selected ? .isSelected : [])
        // Without this, the swatch picked before can stay marked as selected.
        .accessibilityRemoveTraits(selected ? [] : .isSelected)
    }

    private var customRow: some View {
        HStack(spacing: 12) {
            Text(L("Custom"))
            Spacer(minLength: 8)
            HStack(spacing: 1) {
                Text(verbatim: "#")
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
                TextField(RGBColor.standardAccent.hexDigits, text: $hex)
                    .frame(width: 76)
                    .focused($typing, equals: role)
                    .keyboardType(.asciiCapable)
                    .textInputAutocapitalization(.characters)
                    .autocorrectionDisabled()
                    .submitLabel(.done)
                    .accessibilityLabel(L("Hex code"))
            }
            .font(.body.monospaced())
            .alwaysLeftToRight()
            ColorPicker(L("Custom"), selection: pickerColor, supportsOpacity: false)
                .labelsHidden()
        }
        .onChange(of: hex) { _, typed in take(typed) }
        .onChange(of: typing) { old, _ in
            if old == role { finishTyping() }
        }
        // Tapping the field selects the code, so typing or pasting replaces it
        // instead of adding to one that's already full.
        .onReceive(NotificationCenter.default.publisher(for: UITextField.textDidBeginEditingNotification)) { note in
            guard let field = note.object as? UITextField, field.text == hex else { return }
            field.selectAll(nil)
        }
        .onChange(of: color) { _, color in hex = color.hexDigits }
    }

    /// The colour picker's selection, which may lie outside sRGB.
    private var pickerColor: Binding<Color> {
        Binding(get: { color.color }, set: { choose(RGBColor($0)) })
    }

    /// Keeps the field to six hex digits, and uses them once they're all in.
    private func take(_ typed: String) {
        let digits = String(typed.uppercased().filter { $0.isASCII && $0.isHexDigit }.prefix(6))
        if digits != typed { hex = digits }
        if digits.count == 6, let color = RGBColor(hex: digits) { choose(color) }
    }

    /// A short code ("26E") counts once typing ends; anything else goes back
    /// to the colour in use.
    private func finishTyping() {
        if let color = RGBColor(hex: hex) { choose(color) }
        hex = color.hexDigits
    }
}

extension View {
    /// Makes a menu picker anew when another colour is picked: UIKit draws its
    /// value, and keeps the tint it was made with. The tint is set here because
    /// a sheet gets a new one from the page behind it only after its own update.
    func redrawsWithAppColor() -> some View {
        tint(Theme.accent).id(AppColor.shared.color)
    }
}

extension RGBColor {
    /// The nearest sRGB colour, without its opacity.
    init(_ color: Color) {
        var (red, green, blue): (CGFloat, CGFloat, CGFloat) = (0, 0, 0)
        UIColor(color).getRed(&red, green: &green, blue: &blue, alpha: nil)
        func byte(_ value: CGFloat) -> UInt8 { UInt8((min(max(value, 0), 1) * 255).rounded()) }
        self.init(byte(red), byte(green), byte(blue))
    }
}

// MARK: - Logo art

/// A logo tile's art, filling its frame. SideInstaller's own tiles are white
/// art and a pattern on near-black, and the pattern takes the colour picked in
/// Settings; another app's icon keeps its colours. Always beside the name of
/// what it stands for, so VoiceOver skips it.
struct LogoArt: View {
    var name: String

    init(_ name: String) { self.name = name }

    var body: some View {
        image
            .resizable()
            .scaledToFill()
            .accessibilityHidden(true)
    }

    private var image: Image {
        LogoTiles.recoloured(name, shade: AppColor.shared.palette.shade).map(Image.init(uiImage:)) ?? Image(name)
    }
}

/// SideInstaller's own logo tiles, redrawn with their patterns in the picked
/// colour. A new tile goes in `own`, drawn in the same three colours: `page`,
/// `artNavy` and white.
@MainActor
enum LogoTiles {
    nonisolated static let own: Set<String> = [
        "AppLogo", "AppsLogo", "CertsLogo", "DownloadsLogo", "EntitlementsLogo",
        "JITLogo", "LocationLogo", "PairingLogo", "PortalLogo", "SideBySideLogo", "SourcesLogo",
    ]

    /// The tiles drawn so far, all in `drawnShade`.
    private static var drawn: [String: UIImage] = [:]
    private static var drawnShade = RGBColor.artNavy

    /// Nil when the asset is right as it is: another app's icon, or the app's
    /// own blue.
    static func recoloured(_ name: String, shade: RGBColor) -> UIImage? {
        guard shade != .artNavy, own.contains(name) else { return nil }
        if shade != drawnShade {
            drawn = [:]
            drawnShade = shade
        }
        if let image = drawn[name] { return image }
        guard let art = UIImage(named: name)?.cgImage,
              let image = recoloured(art, shade: shade).map(UIImage.init(cgImage:)) else { return nil }
        drawn[name] = image
        return image
    }

    /// `art` with its navy swapped for `shade`. Every pixel is a mix of the
    /// near-black, the navy and white, so only its share of navy moves: black
    /// stays black, white stays white, and soft edges stay soft.
    nonisolated static func recoloured(_ art: CGImage, shade: RGBColor) -> CGImage? {
        guard let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil, width: art.width, height: art.height,
                                      bitsPerComponent: 8, bytesPerRow: art.width * 4, space: space,
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return nil }
        context.draw(art, in: CGRect(x: 0, y: 0, width: art.width, height: art.height))
        guard let data = context.data else { return nil }

        let black = SIMD3<Float>(.page)
        let navy = SIMD3<Float>(.artNavy) - black
        let white = SIMD3<Float>(.white) - black
        // Dotted with a pixel, `share` gives how much navy is in it: 1 for
        // the navy itself, 0 for the near-black and for white.
        let (ww, wn, nn) = ((white * white).sum(), (white * navy).sum(), (navy * navy).sum())
        let share = (navy * ww - white * wn) / (ww * nn - wn * wn)
        let change = SIMD3<Float>(shade) - SIMD3<Float>(.artNavy)

        let count = art.width * art.height * 4
        let bytes = data.bindMemory(to: UInt8.self, capacity: count)
        for i in stride(from: 0, to: count, by: 4) {
            let pixel = SIMD3<Float>(Float(bytes[i]), Float(bytes[i + 1]), Float(bytes[i + 2]))
            // Below zero is a black darker than the page's, which stays.
            let amount = ((pixel - black) * share).sum()
            guard amount > 0 else { continue }
            let moved = (pixel + change * amount).rounded(.toNearestOrEven)
                .clamped(lowerBound: .zero, upperBound: SIMD3(repeating: 255))
            bytes[i] = UInt8(moved.x)
            bytes[i + 1] = UInt8(moved.y)
            bytes[i + 2] = UInt8(moved.z)
        }
        return context.makeImage()
    }
}

private extension SIMD3<Float> {
    init(_ color: RGBColor) {
        self.init(Float(color.red), Float(color.green), Float(color.blue))
    }
}
