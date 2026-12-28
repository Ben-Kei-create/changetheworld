import Foundation
import SwiftUI

enum AppLanguage: String, CaseIterable {
    case system  = "system"
    case english = "en"
    case japanese = "ja"

    var label: String {
        switch self {
        case .system:   return "Auto"
        case .english:  return "EN"
        case .japanese: return "日本語"
        }
    }

    var localeId: String {
        switch self {
        case .system:
            return Locale.current.identifier.lowercased().hasPrefix("ja") ? "ja" : "en"
        case .english:  return "en"
        case .japanese: return "ja"
        }
    }
}

@MainActor
final class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()

    @Published var language: AppLanguage {
        didSet { persist() }
    }

    private let key = "terra_language_v1"

    private init() {
        if let raw = UserDefaults.standard.string(forKey: key),
           let stored = AppLanguage(rawValue: raw) {
            language = stored
        } else {
            language = .system
        }
    }

    var resolvedCode: String { language.localeId }

    func t(_ key: String) -> String {
        let bundle = stringsBundle(for: resolvedCode)
        let value = bundle.localizedString(forKey: key, value: nil, table: "Localizable")
        if value != key { return value }
        let fallback = stringsBundle(for: "en").localizedString(forKey: key, value: key, table: "Localizable")
        return fallback
    }

    func t(_ key: String, _ args: CVarArg...) -> String {
        String(format: t(key), arguments: args)
    }

    private func persist() {
        UserDefaults.standard.set(language.rawValue, forKey: key)
        UserDefaults.standard.set([resolvedCode], forKey: "AppleLanguages")
    }

    private func stringsBundle(for code: String) -> Bundle {
        if let path = Bundle.main.path(forResource: code, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle
        }
        #if SWIFT_PACKAGE
        if let path = Bundle.module.path(forResource: code, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle
        }
        return Bundle.module
        #else
        return Bundle.main
        #endif
    }
}

extension String {
    @MainActor
    static func loc(_ key: String) -> String {
        LocalizationManager.shared.t(key)
    }
}
