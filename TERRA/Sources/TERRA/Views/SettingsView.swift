import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var gameState: GameState
    @ObservedObject private var loc = LocalizationManager.shared
    @State private var showResetConfirm = false

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.15)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: {
                        GameFeel.tap()
                        gameState.currentScreen = .mainMenu
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "chevron.left")
                            Text(loc.t("settings.back"))
                        }
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.78))
                    }
                    .buttonStyle(TerraPressStyle())

                    Spacer()
                    Text(loc.t("settings.title"))
                        .font(.system(size: 14, weight: .medium))
                        .tracking(4)
                        .foregroundColor(.white.opacity(0.78))
                    Spacer()
                    Color.clear.frame(width: 60)
                }
                .padding(.horizontal, 32)
                .padding(.vertical, 20)
                .background(TerraColor.hudBar)

                ScrollView {
                    VStack(spacing: 24) {
                        SettingsSection(title: loc.t("settings.accessibility")) {
                            TextSizeRow()
                            SettingsToggle(
                                label: loc.t("settings.reduce_motion"),
                                icon: "waveform.path",
                                isOn: Binding(
                                    get: { AccessibilitySettings.shared.reducedMotion },
                                    set: { AccessibilitySettings.shared.reducedMotion = $0 }
                                )
                            )
                            SettingsToggle(
                                label: loc.t("settings.high_contrast"),
                                icon: "circle.lefthalf.filled",
                                isOn: Binding(
                                    get: { AccessibilitySettings.shared.highContrastMode },
                                    set: { AccessibilitySettings.shared.highContrastMode = $0 }
                                )
                            )
                        }

                        SettingsSection(title: loc.t("settings.audio")) {
                            SettingsToggle(label: loc.t("settings.music"), icon: "music.note", isOn: $gameState.musicEnabled)
                            SettingsToggle(label: loc.t("settings.sfx"), icon: "speaker.wave.2.fill", isOn: $gameState.soundEnabled)
                        }

                        SettingsSection(title: loc.t("settings.game")) {
                            SettingsRow(label: loc.t("settings.stories_completed"), value: "\(gameState.worldData.storiesCompleted)")
                            SettingsRow(label: loc.t("settings.total_score"), value: "\(gameState.totalImpactScore)")
                            SettingsRow(label: loc.t("settings.version"), value: "1.0.0")
                        }

                        SettingsSection(title: loc.t("settings.support_section")) {
                            SettingsLinkRow(label: loc.t("settings.support"), icon: "questionmark.circle") {
                                TerraLinks.open(TerraLinks.support)
                            }
                            SettingsLinkRow(label: loc.t("settings.privacy"), icon: "hand.raised") {
                                TerraLinks.open(TerraLinks.privacy)
                            }
                            SettingsLinkRow(label: loc.t("settings.product"), icon: "globe") {
                                TerraLinks.open(TerraLinks.product)
                            }
                        }

                        SettingsSection(title: loc.t("settings.data")) {
                            Button(action: { showResetConfirm = true }) {
                                HStack {
                                    Image(systemName: "arrow.counterclockwise")
                                        .foregroundColor(.red.opacity(0.85))
                                    Text(loc.t("settings.reset"))
                                        .foregroundColor(.red.opacity(0.85))
                                    Spacer()
                                }
                                .font(.system(size: 14, weight: .regular))
                                .padding(.vertical, 4)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .frame(maxWidth: 520)
                    .padding(.top, 32)
                    .padding(.bottom, 40)
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .alert(loc.t("settings.reset_confirm_title"), isPresented: $showResetConfirm) {
            Button(loc.t("settings.cancel"), role: .cancel) {}
            Button(loc.t("settings.reset_confirm_cta"), role: .destructive) {
                gameState.resetGame()
            }
        } message: {
            Text(loc.t("settings.reset_confirm_body"))
        }
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .tracking(3)
                .foregroundColor(.white.opacity(0.62))

            VStack(spacing: 0) {
                content
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.07))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.white.opacity(0.14), lineWidth: 1)
            )
        }
    }
}

struct SettingsToggle: View {
    let label: String
    let icon: String
    @Binding var isOn: Bool

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white.opacity(0.7))
                .frame(width: 20)
            Text(label)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.white.opacity(0.92))
            Spacer()
            Toggle("", isOn: $isOn)
                .toggleStyle(.switch)
                .labelsHidden()
                .tint(Color(red: 0.3, green: 0.8, blue: 0.5))
        }
        .padding(.vertical, 10)
    }
}

struct SettingsLinkRow: View {
    let label: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.white.opacity(0.7))
                    .frame(width: 20)
                Text(label)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(.white.opacity(0.92))
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(TerraColor.textAccent)
            }
            .padding(.vertical, 10)
        }
        .buttonStyle(TerraPressStyle())
    }
}

struct TextSizeRow: View {
    @ObservedObject private var a11y = AccessibilitySettings.shared
    @ObservedObject private var loc = LocalizationManager.shared

    private let steps: [CGFloat] = [1.0, 1.25, 1.5]
    private var labels: [String] {
        [loc.t("settings.text_standard"), loc.t("settings.text_large"), loc.t("settings.text_largest")]
    }

    var body: some View {
        HStack {
            Image(systemName: "textformat.size")
                .foregroundColor(.white.opacity(0.7))
                .frame(width: 20)
            Text(loc.t("settings.text_size"))
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.white.opacity(0.92))
            Spacer()
            HStack(spacing: 4) {
                ForEach(0..<steps.count, id: \.self) { i in
                    Button(labels[i]) {
                        GameFeel.tap()
                        a11y.textSizeMultiplier = steps[i]
                    }
                    .buttonStyle(.plain)
                    .font(.system(size: 12, weight: a11y.textSizeMultiplier == steps[i] ? .semibold : .regular))
                    .foregroundColor(a11y.textSizeMultiplier == steps[i]
                        ? Color(red: 0.3, green: 0.8, blue: 0.5)
                        : .white.opacity(0.62))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(a11y.textSizeMultiplier == steps[i]
                        ? Color(red: 0.3, green: 0.8, blue: 0.5).opacity(0.16)
                        : Color.clear)
                    .cornerRadius(3)
                }
            }
        }
        .padding(.vertical, 10)
    }
}

struct SettingsRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(.white.opacity(0.86))
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
        }
        .padding(.vertical, 10)
    }
}

struct AboutView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject private var loc = LocalizationManager.shared

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.15)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Image(systemName: "globe.europe.africa.fill")
                    .font(.system(size: 56))
                    .foregroundColor(Color(red: 0.3, green: 0.7, blue: 0.9))

                VStack(spacing: 8) {
                    Text("TERRA")
                        .font(.system(size: 32, weight: .ultraLight))
                        .tracking(8)
                        .foregroundColor(.white)
                    Text(loc.t("app.tagline"))
                        .font(.system(size: 14, weight: .light))
                        .foregroundColor(.white.opacity(0.7))
                }

                Text(loc.t("about.description"))
                    .font(.system(size: 14, weight: .light))
                    .foregroundColor(.white.opacity(0.82))
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
                    .frame(maxWidth: 440)

                Text(loc.t("about.version"))
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.white.opacity(0.55))

                HStack(spacing: 16) {
                    Button(loc.t("settings.support")) { TerraLinks.open(TerraLinks.support) }
                    Button(loc.t("settings.privacy")) { TerraLinks.open(TerraLinks.privacy) }
                }
                .buttonStyle(TerraPressStyle())
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(TerraColor.textAccent)

                Button(loc.t("about.close")) { dismiss() }
                    .buttonStyle(TerraPressStyle())
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.85))
                    .frame(width: 120, height: 36)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color.white.opacity(0.28), lineWidth: 1)
                    )
            }
            .padding(48)
        }
        .frame(width: 560, height: 560)
    }
}
