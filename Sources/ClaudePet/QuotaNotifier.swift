import Foundation
import UserNotifications

/// macOS notifications for quota alerts (levels in `QuotaStore.alertLevels`). Turn them off with
/// `defaults write fr.thomaslorenzini.claude-pet quotaAlerts -bool NO`.
enum QuotaNotifier {
    static let enabledKey = "quotaAlerts"

    static func quotaAlert(_ kind: QuotaStore.Kind, _ window: QuotaStore.Window, _ level: Double) {
        guard UserDefaults.standard.object(forKey: enabledKey) as? Bool ?? true else { return }
        let name = kind == .week ? tr("Quota semaine", "Weekly quota") : tr("Quota 5 h", "5-hour quota")
        let used = Int(window.usedPercentage.rounded())
        var body = tr("\(name) à \(used) %", "\(name) at \(used)%", "\(name) به \(used)٪")
        if let reset = window.resetsAt {
            body += tr(" · reset dans ", " · resets in ") + QuotaStore.duration(Date(), reset)
        }
        post(title: "Claude Pet", body: body)
    }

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
