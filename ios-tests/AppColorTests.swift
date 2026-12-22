import CoreGraphics
import Foundation
import Testing
import UIKit
@testable import SideInstaller

/// Settings' main and secondary colours: reading a hex code, the shades and
/// surfaces drawn from them, and recolouring the logo tiles without touching
/// their black.
@Suite("App color")
@MainActor
struct AppColorTests {

    /// Colours no preset covers, the hardest to keep readable among them.
    private nonisolated static let awkward = ["000000", "FFFFFF", "000080", "8B0000", "FFFF00", "00FF00", "808080", "050B18"]
        .compactMap(RGBColor.init(hex:))

    private nonisolated static let all = AccentPreset.allCases.map(\.color) + awkward

    @Test("A hex code is read with or without the #, short or full")
    func hexCodes() {
        #expect(RGBColor(hex: "#2669ED") == .standardAccent)
        #expect(RGBColor(hex: " 2669ed\n") == .standardAccent)
        #expect(RGBColor(hex: "#f0a") == RGBColor(255, 0, 170))
        #expect(RGBColor(255, 0, 170).hexDigits == "FF00AA")
        #expect(RGBColor(0, 0, 9).hexDigits == "000009")
        for bad in ["", "#", "12", "12345", "1234567", "GGGGGG", "+12345", "-1", "１２３４５６"] {
            #expect(RGBColor(hex: bad) == nil, "\(bad)")
        }
    }

    @Test("Blue keeps the app's own shades")
    func standardShades() {
        let palette = AccentPalette(.standardAccent)
        #expect(palette.fill.hexDigits == "2669ED")
        #expect(palette.onFill == .white)
        #expect(palette.accent.hexDigits == "60A7FD")
        #expect(palette.shade.hexDigits == "09328F")
        #expect(palette.wash.hexDigits == "09328F")
    }

    @Test("Every colour's shades can be read where they're used", arguments: all)
    func contrast(color: RGBColor) {
        let palette = AccentPalette(color)
        #expect(palette.fill.contrast(with: .card) >= 2)
        #expect(palette.onFill.contrast(with: palette.fill) >= 3)
        for surface in [RGBColor.page, .card, .raised] {
            #expect(palette.accent.contrast(with: surface) >= 4.5)
        }
        #expect(palette.shade.contrast(with: .white) >= 4.5)
        // The page behind the wash still reads as black.
        #expect(palette.wash.contrast(with: .page) <= 2.2)
    }

    @Test("Blue keeps the app's own navy surfaces")
    func standardSurfaces() {
        let surfaces = SurfacePalette(.standardAccent)
        #expect(surfaces == .standard)
        #expect(surfaces.card.hexDigits == "0D1524")
        #expect(surfaces.raised.hexDigits == "141E31")
        #expect(surfaces.ice.hexDigits == "B9D3F9")
        #expect(surfaces.muted.hexDigits == "7F8DA5")
    }

    @Test("Every secondary colour's surfaces are as dark as the navy, under any main colour", arguments: all)
    func surfaces(secondary: RGBColor) {
        let surfaces = SurfacePalette(secondary)
        let own = SurfacePalette.standard
        for (tone, model) in [(surfaces.card, own.card), (surfaces.raised, own.raised), (surfaces.muted, own.muted)] {
            #expect(tone.luminance <= model.luminance)
            #expect(tone.contrast(with: model) < 1.02)
        }
        // Drawn faintly, under no text. A violet runs out of brightness before
        // it's as pale as the navy's.
        #expect(surfaces.ice.luminance <= own.ice.luminance)
        #expect(surfaces.ice.contrast(with: own.ice) < 1.2)
        // A popup is still a step above a card, and a card above the page.
        #expect(surfaces.raised.luminance > surfaces.card.luminance)
        #expect(surfaces.card.luminance > RGBColor.page.luminance)
        #expect(surfaces.muted.contrast(with: surfaces.raised) >= 4.5)
        for main in Self.all {
            let palette = AccentPalette(main)
            #expect(palette.accent.contrast(with: surfaces.raised) >= 4.5)
            #expect(palette.accent.contrast(with: surfaces.card) >= 4.5)
            #expect(palette.fill.contrast(with: surfaces.card) >= 2)
        }
    }

    @Test("A secondary colour's surfaces take its hue, and a grey's have none")
    func surfaceHues() {
        let red = SurfacePalette(RGBColor(219, 43, 51)).card
        #expect(red.red > red.green && red.red > red.blue)
        let green = SurfacePalette(RGBColor(17, 138, 65)).card
        #expect(green.green > green.red && green.green > green.blue)
        for grey in [RGBColor.black, .white, RGBColor(128, 128, 128)] {
            #expect(SurfacePalette(grey).card.saturation == 0)
            #expect(SurfacePalette(grey).muted.saturation == 0)
        }
        #expect(Set(AccentPreset.allCases.map { SurfacePalette($0.color).card }).count == AccentPreset.allCases.count)
    }

    @Test("A preset fills the buttons exactly as it is")
    func presetsAreExact() {
        for preset in AccentPreset.allCases {
            #expect(AccentPalette(preset.color).fill == preset.color)
        }
        #expect(Set(AccentPreset.allCases.map(\.color)).count == AccentPreset.allCases.count)
    }

    @Test("The picked colours are kept, and the app's own stores nothing")
    func storage() throws {
        let suite = "AppColorTests"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defaults.removePersistentDomain(forName: suite)
        defer { defaults.removePersistentDomain(forName: suite) }

        let appColor = AppColor(defaults: defaults)
        #expect(appColor.color == .standardAccent)
        appColor.choose(RGBColor(219, 43, 51))
        #expect(appColor.palette == AccentPalette(RGBColor(219, 43, 51)))
        #expect(AppColor(defaults: defaults).color == RGBColor(219, 43, 51))
        appColor.choose(.standardAccent)
        #expect(defaults.string(forKey: AppColor.defaultsKey) == nil)

        // The secondary colour is kept apart from the main one.
        appColor.chooseSecondary(RGBColor(17, 138, 65))
        #expect(appColor.color == .standardAccent)
        #expect(appColor.surfaces == SurfacePalette(RGBColor(17, 138, 65)))
        #expect(AppColor(defaults: defaults).secondary == RGBColor(17, 138, 65))
        #expect(AppColor(defaults: defaults).color == .standardAccent)
        appColor.chooseSecondary(.standardAccent)
        #expect(defaults.string(forKey: AppColor.secondaryDefaultsKey) == nil)

        defaults.set("not a color", forKey: AppColor.defaultsKey)
        defaults.set("12", forKey: AppColor.secondaryDefaultsKey)
        #expect(AppColor(defaults: defaults).color == .standardAccent)
        #expect(AppColor(defaults: defaults).secondary == .standardAccent)
    }

    @Test("Recolouring moves the navy, and leaves black and white alone")
    func recolouring() throws {
        let shade = AccentPalette(RGBColor(219, 43, 51)).shade
        let pixels: [RGBColor] = [.page, .black, .white, .artNavy, RGBColor.page.mixed(with: .white, by: 0.5)]
        let result = try #require(LogoTiles.recoloured(image(pixels), shade: shade)).pixels()
        #expect(result[0] == .page)
        #expect(result[1] == .black)
        #expect(result[2] == .white)
        #expect(result[3] == shade)
        #expect(isClose(result[4], pixels[4]))
    }

    @Test("Every tile of the app's own is there, and changes", arguments: LogoTiles.own.sorted())
    func tiles(name: String) throws {
        let art = try #require(UIImage(named: name)?.cgImage)
        let red = AccentPalette(RGBColor(219, 43, 51)).shade
        let recoloured = try #require(LogoTiles.recoloured(name, shade: red)?.cgImage)
        let (before, after) = (try art.pixels(), try recoloured.pixels())
        #expect(before.count == after.count)
        #expect(before != after)
        // Whatever was black or white still is.
        for (old, new) in zip(before, after) where old == .page || old == .black || old == .white {
            #expect(new == old)
            if new != old { break }
        }
        // No pixel is left the old navy.
        #expect(!after.contains(.artNavy))
    }

    @Test("Another app's icon, and the app's own blue, stay as they are")
    func untouched() {
        #expect(LogoTiles.recoloured("SideStoreLogo", shade: RGBColor(131, 26, 31)) == nil)
        #expect(LogoTiles.recoloured("AppLogo", shade: .artNavy) == nil)
    }

    @Test("A Live Activity from before the colour was picked still reads")
    func oldActivityState() throws {
        let old = Data(#"{"stage":"running","title":"Installing","detail":"","progress":0.5}"#.utf8)
        let state = try JSONDecoder().decode(InstallActivityAttributes.ContentState.self, from: old)
        #expect(state.accent == nil)
    }

    // MARK: Pixels

    private func isClose(_ a: RGBColor, _ b: RGBColor) -> Bool {
        [(a.red, b.red), (a.green, b.green), (a.blue, b.blue)].allSatisfy { abs(Int($0) - Int($1)) <= 2 }
    }

    /// A one-pixel-high image of `colors`.
    private func image(_ colors: [RGBColor]) throws -> CGImage {
        let bytes: [UInt8] = colors.flatMap { [$0.red, $0.green, $0.blue, 255] as [UInt8] }
        let provider = try #require(CGDataProvider(data: Data(bytes) as CFData))
        let space = try #require(CGColorSpace(name: CGColorSpace.sRGB))
        return try #require(CGImage(width: colors.count, height: 1, bitsPerComponent: 8, bitsPerPixel: 32,
                                    bytesPerRow: colors.count * 4, space: space,
                                    bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
                                    provider: provider, decode: nil, shouldInterpolate: false,
                                    intent: .defaultIntent))
    }
}

private extension CGImage {
    /// The image's pixels in sRGB, row by row.
    func pixels() throws -> [RGBColor] {
        let space = try #require(CGColorSpace(name: CGColorSpace.sRGB))
        let context = try #require(CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                                             bytesPerRow: width * 4, space: space,
                                             bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        context.draw(self, in: CGRect(x: 0, y: 0, width: width, height: height))
        let bytes = try #require(context.data).bindMemory(to: UInt8.self, capacity: width * height * 4)
        return stride(from: 0, to: width * height * 4, by: 4).map {
            RGBColor(bytes[$0], bytes[$0 + 1], bytes[$0 + 2])
        }
    }
}
