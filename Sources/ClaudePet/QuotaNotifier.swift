import Foundation
import UserNotifications

/// macOS notifications for quota alerts (levels in `QuotaStore.alertLevels`). Turn them off with
/// `defaults write fr.thomaslorenzini.claude-pet quotaAlerts -bool NO`.
enum QuotaNotifier {
    static let enabledKey = "quotaAlerts"

    static var quotaEnabled: Bool {
        UserDefaults.standard.object(forKey: enabledKey) as? Bool ?? true
    }

    /// The quota alert's line, shown on the notch when docked, or as a macOS notification otherwise.
    static func quotaText(_ kind: QuotaStore.Kind, _ window: QuotaStore.Window) -> String {
        let name = kind == .week ? tr("Quota semaine", "Weekly quota") : tr("Quota 5 h", "5-hour quota")
        let used = Int(window.usedPercentage.rounded())
        var body = tr("\(name) à \(used) %", "\(name) at \(used)%", "\(name) به \(used)٪")
        if let reset = window.resetsAt {
            body += tr(" · reset dans ", " · resets in ") + QuotaStore.duration(Date(), reset)
        }
        return body
    }

    static func quotaNotification(_ text: String) {
        post(title: "Claude Pet", body: text)
    }

    /// Session notifications: a session waits for you, fails, or finished a long turn. Turn them off with
    /// `defaults write fr.thomaslorenzini.claude-pet sessionAlerts -bool NO`.
    static var sessionEnabled: Bool {
        UserDefaults.standard.object(forKey: sessionEnabledKey) as? Bool ?? true
    }

    /// The line for a session notice, shown on the notch or as a macOS notification.
    static func sessionText(_ notice: SessionNotice) -> String {
        let project = notice.folder ?? tr("une session", "a session", "یک جلسه")
        switch notice.kind {
        case .needsYou:
            return tr("\(project) attend votre réponse", "\(project) needs your answer", "\(project) منتظر جواب توست")
                + " · " + Quip.waitingForYou()
        case .failed:
            return tr("\(project) a rencontré une erreur", "\(project) hit an error", "\(project) با خطا روبه‌رو شد")
                + " · " + Quip.failed()
        case .finished(let seconds):
            let took = QuotaStore.duration(Date(timeIntervalSinceNow: -seconds), Date())
            return tr("\(project) a terminé", "\(project) finished", "\(project) تمام شد") + " · " + took
                + " · " + Quip.finished()
        }
    }

    /// As a macOS notification: used when the pet is not docked in the notch.
    static func sessionNotice(_ notice: SessionNotice) {
        guard sessionEnabled else { return }
        post(title: "Claude Pet", body: sessionText(notice))
    }

    private static let sessionEnabledKey = "sessionAlerts"

    private static func post(title: String, body: String) {
        // `swift run` has no app bundle, and UNUserNotificationCenter needs one: log instead of crashing.
        guard Bundle.main.bundleIdentifier != nil else {
            NSLog("Claude Pet: quota alert not shown, no app bundle: %@", body)
            return
        }
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound]) { granted, error in
            if let error { NSLog("Claude Pet: notification permission failed: %@", error.localizedDescription) }
            guard granted else { return }
            let content = UNMutableNotificationContent()
            content.title = title
            content.body = body
            content.sound = .default
            center.add(UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)) { error in
                if let error { NSLog("Claude Pet: notification failed: %@", error.localizedDescription) }
            }
        }
    }
}
