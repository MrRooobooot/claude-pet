import Foundation

/// Interface language, picked once at launch from the system's preferred languages (which include
/// the per-app choice of System Settings › Language & Region): French, Persian, or English for anything else.
/// French and English stay next to their use, as pairs. Persian is keyed by the English text in
/// `Persian.swift`, so a call can pass it inline instead (the third argument of `tr`) when the text
/// has interpolations or is built from several pieces.
enum L10n {
    enum Language { case english, french, persian }

    /// The choice made in Settings: "system" (the default), "en", "fr" or "fa". Read once, at launch.
    static let preferenceKey = "interfaceLanguage"
    static var preference: String { UserDefaults.standard.string(forKey: preferenceKey) ?? "system" }

    static let language: Language = {
        switch preference {
        case "en": return .english
        case "fr": return .french
        case "fa": return .persian
        default: break
        }
        let first = Locale.preferredLanguages.first ?? "en"
        if first.hasPrefix("fr") { return .french }
        if first.hasPrefix("fa") { return .persian }
        return .english
    }()

    static var isFrench: Bool { language == .french }
    static var isPersian: Bool { language == .persian }

    /// "1 session" / "3 sessions": both languages add an "s", and French counts 0 as singular.
    /// Persian has no plural after a number, and `word` is already the localized noun.
    static func plural(_ count: Int, _ word: String) -> String {
        if isPersian { return "\(count) \(word)" }
        let one = isFrench ? count <= 1 : count == 1
        return "\(count) \(word)\(one ? "" : "s")"
    }
}

/// The French, English or Persian text, following `L10n.language`. For Persian: the `persian` argument if
/// the call gives one, else `Persian.table[english]`. A missing Persian entry is a bug: debug builds stop on it.
func tr(_ french: String, _ english: String, _ persian: String? = nil) -> String {
    switch L10n.language {
    case .french: return french
    case .english: return english
    case .persian:
        if let persian { return persian }
        guard let text = Persian.table[english] else {
            assertionFailure("No Persian text for \"\(english)\"")
            return english
        }
        return text
    }
}
