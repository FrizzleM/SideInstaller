import SwiftUI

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

struct AppReloadButton: View {
    @ObservedObject private var reload = AppReloadCoordinator.shared
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button(action: reload.start) {
            VStack(spacing: 2) {
                TimelineView(.animation(minimumInterval: 1.0 / 30.0, paused: !reload.isRunning || reduceMotion)) { timeline in
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 17, weight: .medium))
                        .rotationEffect(.degrees(reload.isRunning && !reduceMotion
                            ? timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1) * 360
                            : 0))
                        .frame(width: 22, height: 22)
                }
                if let status = reload.status {
                    Text(L(status))
                        .font(.system(size: 8, weight: .medium))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .frame(maxWidth: 76)
                }
            }
            .frame(minWidth: 28, minHeight: 34)
            .contentShape(Rectangle())
        }
        .tint(.primary)
        .disabled(reload.isRunning)
        .accessibilityLabel(L("Reload app data"))
        .accessibilityValue(reload.status.map { L($0) } ?? "")
    }
}
