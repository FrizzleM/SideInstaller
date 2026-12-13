import SwiftUI

struct MultiPageHeading: View {
    var title: String
    var subtitle: String
    var icon: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.title.weight(.semibold)).foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
            Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
struct MultiStepHeading: View {
    var number: String
    var title: String
    var body: some View {
        HStack(spacing: 9) {
            Text(title).font(.subheadline.weight(.semibold)).foregroundStyle(.secondary)
            Spacer()
        }
    }
}
struct MultiSearchField: View {
    @Binding var text: String
    var placeholder: String
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").foregroundStyle(Theme.muted)
            TextField(placeholder, text: $text).autocorrectionDisabled()
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.muted)
                }.buttonStyle(.plain).accessibilityLabel("Clear search")
            }
        }.padding(12).background(Theme.raised, in: RoundedRectangle(cornerRadius: 14))
    }
}
struct MultiStat: View {
    var value: String
    var title: String
    var icon: String
    var color: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(value).font(.title2.weight(.semibold)).monospacedDigit().foregroundStyle(color)
            Text(title).font(.caption2).foregroundStyle(.secondary).lineLimit(2)
        }.frame(maxWidth: .infinity, alignment: .leading).padding(.vertical, 8).padding(.horizontal, 12)
        .accessibilityElement(children: .combine)
    }
}
struct MultiDirectoryRow: View {
    var title: String
    var detail: String
    var icon: String
    var showsChevron = true
    var image: String? = nil
    var body: some View {
        HStack(spacing: 12) {
            Group {
                if let image {
                    Image(image).logoArt()
                } else {
                    MultiToolArtwork(symbol: icon)
                }
            }
            .frame(width: 42, height: 42)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.subheadline.weight(.semibold)).foregroundStyle(.primary)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 5)
            if showsChevron { Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(Theme.muted) }
        }
        .padding(.horizontal, 12).padding(.vertical, 9)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }
}


// New original artwork: deep navy, fine cobalt geometric patterns and a
// high-contrast white glyph, matching the visual language of upstream tiles.
// The pattern is vector-drawn at the actual display size in both layouts.
struct MultiToolArtwork: View {
    var symbol: String
    private var pattern: Int {
        switch symbol {
        case "waveform.path.ecg": return 0
        case "battery.100": return 1
        case "terminal": return 2
        case "wifi": return 3
        case "server.rack": return 4
        case "arrow.left.arrow.right": return 5
        default: return 0
        }
    }
    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            ZStack {
                Color(red: 0.018, green: 0.035, blue: 0.08)
                Canvas { ctx, size in
                    let w = size.width
                    let h = size.height
                    let unit = min(w, h)
                    let step = unit / 7
                    let cobalt = Color(red: 0.04, green: 0.29, blue: 0.78)
                    var path = Path()
                    switch pattern {
                    case 0: // oscillating traces
                        for row in -1...8 {
                            for col in 0...28 {
                                let x = CGFloat(col) * w / 28
                                let y = CGFloat(row) * step + CGFloat(sin(Double(col) * 0.52)) * step * 0.45
                                if col == 0 { path.move(to: CGPoint(x: x, y: y)) }
                                else { path.addLine(to: CGPoint(x: x, y: y)) }
                            }
                        }
                    case 1: // diagonal parallel traces
                        for i in -7...14 {
                            let x = CGFloat(i) * step
                            path.move(to: CGPoint(x: x, y: 0))
                            path.addLine(to: CGPoint(x: x + h, y: h))
                        }
                    case 2: // terminal crosshatch
                        for i in -7...14 {
                            let x = CGFloat(i) * step
                            path.move(to: CGPoint(x: x, y: 0))
                            path.addLine(to: CGPoint(x: x + h, y: h))
                            path.move(to: CGPoint(x: x, y: h))
                            path.addLine(to: CGPoint(x: x + h, y: 0))
                        }
                    case 3: // concentric radio waves
                        for i in 1...10 {
                            let r = CGFloat(i) * step
                            path.addEllipse(in: CGRect(x: w * 0.12 - r, y: h * 0.85 - r, width: r * 2, height: r * 2))
                        }
                    case 4: // staggered rack grid
                        for row in -1...8 {
                            for col in -1...8 {
                                let x = CGFloat(col) * step + (row % 2 == 0 ? 0 : step / 2)
                                let y = CGFloat(row) * step
                                path.addRect(CGRect(x: x, y: y, width: step * 0.72, height: step * 0.58))
                            }
                        }
                    default: // alternating chevrons
                        for row in -2...10 {
                            let y = CGFloat(row) * step
                            path.move(to: CGPoint(x: -step, y: y))
                            path.addLine(to: CGPoint(x: w / 2, y: y + step * 2))
                            path.addLine(to: CGPoint(x: w + step, y: y))
                        }
                    }
                    ctx.stroke(path, with: .color(cobalt.opacity(0.67)), lineWidth: max(0.6, unit / 55))
                }
                Image(systemName: symbol)
                    .font(.system(size: side * 0.48, weight: .semibold))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.9), radius: 2)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .clipped()
        }
        .accessibilityHidden(true)
    }
}
