import Foundation
#if os(iOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

/// Tactile feedback for choices, navigation, and outcomes.
/// iOS uses UIKit generators; macOS uses the trackpad haptic engine when available.
@MainActor
final class HapticsManager {
    static let shared = HapticsManager()

    var isEnabled: Bool = true

    private init() {}

    func tap() {
        performLight()
    }

    func select() {
        performMedium()
    }

    func success() {
        performSuccess()
    }

    func warning() {
        performWarning()
    }

    private func performLight() {
        guard isEnabled else { return }
        #if os(iOS)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        #endif
    }

    private func performMedium() {
        guard isEnabled else { return }
        #if os(iOS)
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.alignment, performanceTime: .now)
        #endif
    }

    private func performSuccess() {
        guard isEnabled else { return }
        #if os(iOS)
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.levelChange, performanceTime: .now)
        #endif
    }

    private func performWarning() {
        guard isEnabled else { return }
        #if os(iOS)
        UINotificationFeedbackGenerator().notificationOccurred(.warning)
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        #endif
    }
}

@MainActor
enum GameFeel {
    static func tap() {
        SoundManager.shared.playSFX(.buttonTap)
        HapticsManager.shared.tap()
    }

    static func select() {
        SoundManager.shared.playSFX(.choiceSelect)
        HapticsManager.shared.select()
    }

    static func transition() {
        SoundManager.shared.playSFX(.pageTransition)
        HapticsManager.shared.tap()
    }

    static func success() {
        SoundManager.shared.playSFX(.completion)
        HapticsManager.shared.success()
    }

    static func unlock() {
        SoundManager.shared.playSFX(.unlock)
        HapticsManager.shared.success()
    }

    static func locked() {
        HapticsManager.shared.warning()
    }
}
