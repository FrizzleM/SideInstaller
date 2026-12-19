import SwiftUI
import UIKit

/// Shared read-only reload. Never re-signs apps, requests account credentials,
/// restarts VPN apps, resets navigation, or changes user settings.
@MainActor
final class AppReloadCoordinator: ObservableObject {
    static let shared = AppReloadCoordinator()
    @Published private(set) var isRunning = false
    @Published private(set) var status: String? = nil
    weak var sources: SourcesManager?
    private var generation = 0

    func start() {
        guard !isRunning else { return }
        let engine = Engine.shared
        let apps = SideloadedAppsManager.shared
        guard !engine.isRunning, !apps.isRefreshing else {
            showStatus("Busy")
            return
        }
        generation += 1
        isRunning = true
        status = "Reading the device…"
        SoundEffects.play(.tick)
        Task { @MainActor in
            engine.refreshNetworkStatus()
            PairingManager.shared.refresh()
            if !engine.isImportingIPA { engine.refreshCustomIPA() }
            // Re-read inventory and profiles once, then configured source data.
            // This never launches another app if the connection is unavailable.
            let read = await apps.reloadQuietly()
            if let sources, !sources.isAdding { await sources.refresh() }
            isRunning = false
            if !read { showStatus("Device unavailable") }
            else { showStatus(nil) }
        }
    }

    private func showStatus(_ value: String?) {
        generation += 1
        let token = generation
        status = value
        guard value != nil else { return }
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(3))
            if generation == token && !isRunning { status = nil }
        }
    }
}

/// Toolbar-only artwork. SettingsLogoGlyph occupies 124/256 of the
/// 30-point canvas used by BundledLogo.glyph: about 14.5 visible points.
/// Match that optical size and use the same templated UIImage representation
/// (rather than an SF Symbol that the toolbar may scale independently).
@MainActor
enum CompactToolbarGlyph {
    static let search = draw { context in
        context.addEllipse(in: CGRect(x: 8.4, y: 8.4, width: 10.2, height: 10.2))
        context.strokePath()
        context.move(to: CGPoint(x: 17.1, y: 17.1))
        context.addLine(to: CGPoint(x: 21.6, y: 21.6))
        context.strokePath()
    }

    static let reload = draw { context in
        let center = CGPoint(x: 15, y: 15)
        // Leave a small gap at the upper right for the arrowhead.
        context.addArc(center: center, radius: 6.4,
                       startAngle: .pi / 7, endAngle: .pi * 1.78,
                       clockwise: false)
        context.strokePath()
        context.move(to: CGPoint(x: 19.75, y: 7.9))
        context.addLine(to: CGPoint(x: 19.93, y: 10.92))
        context.addLine(to: CGPoint(x: 16.85, y: 11.2))
        context.strokePath()
    }

    private static func draw(_ paths: (CGContext) -> Void) -> UIImage {
        let image = UIGraphicsImageRenderer(size: CGSize(width: 30, height: 30)).image { renderer in
            let context = renderer.cgContext
            context.setStrokeColor(UIColor.white.cgColor)
            context.setLineWidth(1.3)
            context.setLineCap(.round)
            context.setLineJoin(.round)
            paths(context)
        }
        return image.withRenderingMode(.alwaysTemplate)
    }
}

struct AppReloadButton: View {
    @ObservedObject private var reload = AppReloadCoordinator.shared
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button(action: reload.start) {
            VStack(alignment: .trailing, spacing: 2) {
                TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: !reload.isRunning || reduceMotion)) { timeline in
                    Image(uiImage: CompactToolbarGlyph.reload)
                        .rotationEffect(.degrees(reload.isRunning && !reduceMotion
                            ? timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1) * 360
                            : 0))
                        .frame(width: 30, height: 30)
                }
                if let status = reload.status {
                    Text(L(status))
                        .font(.system(size: 8, weight: .medium))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .fixedSize(horizontal: true, vertical: false)
                        .frame(maxWidth: 76, alignment: .trailing)
                }
            }
            .frame(minWidth: 30, minHeight: 44, alignment: .trailing)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .foregroundStyle(.primary)
        .disabled(reload.isRunning)
        .accessibilityLabel(L("Reload app data"))
        .accessibilityValue(reload.status.map { L($0) } ?? "")
    }
}
