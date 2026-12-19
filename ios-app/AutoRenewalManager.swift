import BackgroundTasks
import Foundation
import SwiftUI
import UIKit
import UserNotifications

/// Only local, non-secret results are saved. A pending/working row is never
/// counted as renewed until the signing and installation actually finish.
struct RenewalReport: Codable, Identifiable, Equatable {
    let id: UUID
    let date: Date
    var summary: String
    var details: [String]
    var inProgress: Bool

    init(id: UUID = UUID(), date: Date = Date(), summary: String,
         details: [String] = [], inProgress: Bool = false) {
        self.id = id
        self.date = date
        self.summary = summary
        self.details = details
        self.inProgress = inProgress
    }

    static func details(for jobs: [RefreshJob], omitted: [String]) -> [String] {
        jobs.map { job in
            switch job.state {
            case .pending: return "\(job.name): Waiting"
            case .working: return "\(job.name): Renewing (not yet verified)"
            case .done: return "\(job.name): Renewed"
            case .failed(let reason): return "\(job.name): \(reason)"
            }
        } + omitted
    }

    /// Old versions saved a report every time there was nothing to renew.
    /// These are checks, not refresh attempts.
    var isNoOp: Bool {
        details.isEmpty && !inProgress && summary == "No apps need renewal yet."
    }

    func afterInterruption() -> RenewalReport {
        var result = self
        if result.inProgress {
            result.inProgress = false
            result.summary = "The previous renewal was interrupted. Finished apps are listed below; unfinished apps will be checked again."
        }
        return result
    }
}

/// Opt-in, app-owned renewal: when the app is active and, when iOS grants
/// it, through a BGProcessingTask. Never changes another app's VPN or
/// assumes background execution is guaranteed.
@MainActor
final class AutoRenewalManager: ObservableObject {
    static let shared = AutoRenewalManager()

    static let daysBeforeExpiry = 3
    private static let checkInterval: TimeInterval = 30 * 60
    private static let backgroundInterval: TimeInterval = 4 * 60 * 60
    private static let enabledKey = "nativeRenewal.enabled"
    private static let notificationsKey = "nativeRenewal.notifications"
    private static let historyKey = "nativeRenewal.history"
    private static let lastCheckKey = "nativeRenewal.lastCheck"

    @Published private(set) var enabled: Bool
    @Published private(set) var notifications: Bool
    @Published private(set) var reports: [RenewalReport]
    @Published private(set) var lastCheck: Date?
    @Published private(set) var isRunning = false
    @Published private(set) var backgroundAvailable = false

    private var registrationAttempted = false
    private var scheduling = false
    private var worker: Task<Bool, Never>?

    private var taskIdentifier: String? {
        let permitted = Bundle.main.object(forInfoDictionaryKey: "BGTaskSchedulerPermittedIdentifiers") as? [String] ?? []
        return permitted.first { $0.hasSuffix(".auto-renew") }
    }

    private init() {
        let defaults = UserDefaults.standard
        enabled = defaults.bool(forKey: Self.enabledKey)
        notifications = defaults.bool(forKey: Self.notificationsKey)
        lastCheck = defaults.object(forKey: Self.lastCheckKey) as? Date
        let history = defaults.data(forKey: Self.historyKey)
            .flatMap { try? JSONDecoder().decode([RenewalReport].self, from: $0) } ?? []
        reports = history.filter { !$0.isNoOp }.map { $0.afterInterruption() }
        if let data = try? JSONEncoder().encode(reports) {
            defaults.set(data, forKey: Self.historyKey)
        }
    }

    /// Register once at app startup, before iOS finishes launching.
    func registerBackgroundTask() {
        guard !registrationAttempted else { return }
        registrationAttempted = true
        guard let identifier = taskIdentifier else { return }
        backgroundAvailable = BGTaskScheduler.shared.register(forTaskWithIdentifier: identifier, using: .main) {
            [weak self] task in
            MainActor.assumeIsolated {
                guard let self, let processing = task as? BGProcessingTask else {
                    task.setTaskCompleted(success: false)
                    return
                }
                self.handleBackground(processing)
            }
        }
    }

    func setEnabled(_ value: Bool) {
        enabled = value
        UserDefaults.standard.set(value, forKey: Self.enabledKey)
        if value {
            scheduleIfNeeded()
            if UIApplication.shared.applicationState == .active { _ = start(force: true) }
        } else {
            worker?.cancel()
            if let identifier = taskIdentifier {
                BGTaskScheduler.shared.cancel(taskRequestWithIdentifier: identifier)
            }
        }
    }

    func setNotifications(_ value: Bool) {
        notifications = value
        UserDefaults.standard.set(value, forKey: Self.notificationsKey)
        if value {
            Task {
                let granted = (try? await UNUserNotificationCenter.current()
                    .requestAuthorization(options: [.alert, .sound])) ?? false
                if !granted {
                    notifications = false
                    UserDefaults.standard.set(false, forKey: Self.notificationsKey)
                }
            }
        }
    }

    func scheduleIfNeeded() {
        guard enabled, backgroundAvailable, !scheduling, let identifier = taskIdentifier else { return }
        scheduling = true
        BGTaskScheduler.shared.getPendingTaskRequests { [weak self] requests in
            Task { @MainActor in
                guard let self else { return }
                defer { self.scheduling = false }
                guard self.enabled, !requests.contains(where: { $0.identifier == identifier }) else { return }
                let request = BGProcessingTaskRequest(identifier: identifier)
                request.requiresNetworkConnectivity = true
                request.requiresExternalPower = false
                request.earliestBeginDate = Date().addingTimeInterval(Self.backgroundInterval)
                if #available(iOS 27.0, *) {
                    Task.detached {
                        do {
                            try await BGTaskScheduler.shared.submitTaskRequest(request)
                        } catch {
                            await MainActor.run {
                                Engine.shared.log("Auto renewal: iOS could not schedule background processing: \(error.localizedDescription)")
                            }
                        }
                    }
                } else {
                    do {
                        try BGTaskScheduler.shared.submit(request)
                    } catch {
                        Engine.shared.log("Auto renewal: iOS could not schedule background processing: \(error.localizedDescription)")
                    }
                }
            }
        }
    }

    func foregroundCheck() {
        guard UIApplication.shared.applicationState == .active else { return }
        _ = start(force: false)
    }

    func checkNow() {
        guard UIApplication.shared.applicationState == .active else { return }
        _ = start(force: true)
    }

    static func shouldCheck(last: Date?, now: Date) -> Bool {
        guard let last else { return true }
        return now.timeIntervalSince(last) >= checkInterval || now < last
    }

    @discardableResult
    private func start(force: Bool) -> Task<Bool, Never>? {
        guard enabled, !isRunning,
              UserDefaults.standard.bool(forKey: SetupView.acceptedTermsKey),
              UserDefaults.standard.bool(forKey: "hasCompletedAccountSetup"),
              force || Self.shouldCheck(last: lastCheck, now: Date()) else { return nil }
        let apps = SideloadedAppsManager.shared
        guard !Engine.shared.isRunning, !apps.isWorking, !apps.isRefreshing else { return nil }
        isRunning = true
        let task = Task { () -> Bool in
            defer {
                isRunning = false
                worker = nil
                WireGuardServer.shared.keepUp()
                scheduleIfNeeded()
            }
            return await perform()
        }
        worker = task
        return task
    }

    private final class Completion {
        private var finished = false
        func complete(_ task: BGTask, success: Bool) {
            guard !finished else { return }
            finished = true
            task.setTaskCompleted(success: success)
        }
    }

    private func handleBackground(_ task: BGProcessingTask) {
        scheduleIfNeeded()
        guard let work = start(force: true) else {
            task.setTaskCompleted(success: false)
            return
        }
        let completion = Completion()
        task.expirationHandler = {
            Task { @MainActor in
                work.cancel()
                completion.complete(task, success: false)
            }
        }
        Task {
            let ok = await work.value
            completion.complete(task, success: ok)
        }
    }

    private func persist(_ report: RenewalReport) {
        reports.removeAll { $0.id == report.id }
        reports.insert(report, at: 0)
        reports = Array(reports.prefix(10))
        if let encoded = try? JSONEncoder().encode(reports) {
            UserDefaults.standard.set(encoded, forKey: Self.historyKey)
        }
    }

    private func deferred(_ summary: String, date: Date) {
        // Don't replace useful history with the same unavailable-VPN check
        // repeatedly. The next actual attempt still runs.
        if let first = reports.first, first.summary == summary,
           date.timeIntervalSince(first.date) < 6 * 60 * 60 { return }
        persist(RenewalReport(date: date, summary: summary))
    }

    private func perform() async -> Bool {
        let now = Date()
        lastCheck = now
        UserDefaults.standard.set(now, forKey: Self.lastCheckKey)
        let engine = Engine.shared
        guard !AccountStore.shared.accounts.isEmpty else {
            deferred("Waiting for a saved Apple account.", date: now)
            return false
        }
        await WireGuardServer.shared.ready()
        await engine.settleNetworkStatus()
        guard !Task.isCancelled else { return false }
        guard engine.vpnConnected, await engine.wireGuardProblem() == nil else {
            deferred("Waiting for the approved local VPN. No other app was opened.", date: now)
            return false
        }
        guard !NetworkStatus.links().mobileDataOnly || MobileDataMode.shared.mayHaveOpenTunnel else {
            deferred("Waiting for Wi-Fi or an existing mobile-data tunnel.", date: now)
            return false
        }

        let id = UUID()
        // Apple can require authentication again. Don't leave a background
        // task waiting indefinitely for a sheet the user cannot see.
        let watcher = Task { @MainActor in
            while !Task.isCancelled {
                do { try await Task.sleep(for: .milliseconds(500)) } catch { return }
                guard self.worker?.isCancelled == true || UIApplication.shared.applicationState != .active else { continue }
                if let phase = engine.twoFactor, phase.isAsking {
                    engine.cancelTwoFactor(phase)
                }
                if let question = engine.teamQuestion {
                    engine.cancelTeamQuestion(question)
                }
            }
        }
        defer { watcher.cancel() }

        do {
            let outcome = try await SideloadedAppsManager.shared.refreshAutomatically(
                expiringWithinDays: Self.daysBeforeExpiry
            ) { [weak self] jobs, omitted in
                // Save before each installation; replacing SideInstaller can
                // end its process before its own success can be returned.
                self?.persist(RenewalReport(id: id, date: now,
                    summary: "Renewal in progress (\(jobs.filter { $0.state == .done }.count)/\(jobs.count + omitted.count))",
                    details: RenewalReport.details(for: jobs, omitted: omitted), inProgress: true))
            }
            let total = outcome.jobs.count + outcome.omitted.count
            let summary = total == 0
                ? "No apps need renewal yet."
                : "Renewed \(outcome.refreshed) of \(total) apps."
            if total > 0 {
                let report = RenewalReport(id: id, date: now, summary: summary,
                    details: RenewalReport.details(for: outcome.jobs, omitted: outcome.omitted))
                persist(report)
                notify(summary)
            } else {
                engine.log("Auto renewal: no apps need renewal yet.")
            }
            return !Task.isCancelled && outcome.refreshed == total
        } catch {
            let prior = reports.first { $0.id == id }
            let summary = Task.isCancelled ? "Renewal interrupted. Remaining apps will be checked again."
                : "Renewal could not finish: \(error.localizedDescription)"
            persist(RenewalReport(id: id, date: now, summary: summary,
                                 details: prior?.details ?? []))
            if !Task.isCancelled { notify("Automatic renewal needs attention. Open SideInstaller for the report.") }
            return false
        }
    }

    private func notify(_ summary: String) {
        guard notifications else { return }
        let content = UNMutableNotificationContent()
        content.title = "SideInstaller renewal"
        content.body = summary
        content.sound = .default
        UNUserNotificationCenter.current().add(UNNotificationRequest(
            identifier: "native-renewal-result", content: content, trigger: nil))
    }
}
