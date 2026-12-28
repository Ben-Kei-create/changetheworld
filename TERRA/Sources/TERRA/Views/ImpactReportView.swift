import SwiftUI

struct ImpactReportView: View {
    @EnvironmentObject var gameState: GameState
    @ObservedObject private var loc = LocalizationManager.shared

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.15)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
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
                        .foregroundColor(.white.opacity(0.82))
                    }
                    .buttonStyle(TerraPressStyle())

                    Spacer()

                    Text(loc.t("impact.title"))
                        .font(.system(size: 14, weight: .medium))
                        .tracking(3)
                        .foregroundColor(.white.opacity(0.78))

                    Spacer()
                    Color.clear.frame(width: 60)
                }
                .padding(.horizontal, 32)
                .padding(.vertical, 20)

                ScrollView {
                    VStack(spacing: 48) {
                        // Headline
                        VStack(spacing: 12) {
                            Text(loc.t("impact.headline"))
                                .font(.system(size: 36, weight: .ultraLight, design: .serif))
                                .foregroundColor(.white)
                            Text(loc.t("impact.subhead"))
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(.white.opacity(0.75))
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, 20)

                        // Player stats
                        if gameState.worldData.storiesCompleted > 0 {
                            PlayerStatsCard(gameState: gameState)
                        }

                        // World data section
                        VStack(alignment: .leading, spacing: 24) {
                            Text(loc.t("impact.real_numbers"))
                                .font(.system(size: 11, weight: .semibold))
                                .tracking(4)
                                .foregroundColor(.white.opacity(0.62))

                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                                WorldStatCard(
                                    value: "1.2°C",
                                    label: "Global Temperature Rise",
                                    context: "above pre-industrial levels",
                                    color: ChallengeType.climate.color,
                                    icon: ChallengeType.climate.icon
                                )
                                WorldStatCard(
                                    value: "170M",
                                    label: "Tons of Ocean Plastic",
                                    context: "and growing by 11M tons/year",
                                    color: ChallengeType.pollution.color,
                                    icon: ChallengeType.pollution.icon
                                )
                                WorldStatCard(
                                    value: "10M ha",
                                    label: "Forest Lost Per Year",
                                    context: "that's 27,000 hectares daily",
                                    color: ChallengeType.deforestation.color,
                                    icon: ChallengeType.deforestation.icon
                                )
                                WorldStatCard(
                                    value: "250M",
                                    label: "Children Out of School",
                                    context: "globally right now",
                                    color: ChallengeType.inequality.color,
                                    icon: ChallengeType.inequality.icon
                                )
                                WorldStatCard(
                                    value: "733M",
                                    label: "People Hungry",
                                    context: "while food waste reaches 1/3 of production",
                                    color: ChallengeType.poverty.color,
                                    icon: ChallengeType.poverty.icon
                                )
                                WorldStatCard(
                                    value: "1 in 4",
                                    label: "Adults Feel Lonely",
                                    context: "equivalent health risk to smoking",
                                    color: ChallengeType.isolation.color,
                                    icon: ChallengeType.isolation.icon
                                )
                                WorldStatCard(
                                    value: "59%",
                                    label: "Young People Climate-Anxious",
                                    context: "very or extremely worried, Lancet study 2021",
                                    color: ChallengeType.futureAnxiety.color,
                                    icon: ChallengeType.futureAnxiety.icon
                                )
                            }
                        }
                        .padding(.horizontal, 60)

                        // Call to action
                        ImpactCTASection()
                            .padding(.horizontal, 60)
                            .padding(.bottom, 60)
                    }
                }
            }
        }
    }
}

struct PlayerStatsCard: View {
    let gameState: GameState

    var body: some View {
        HStack(spacing: 0) {
            Spacer()

            VStack(spacing: 16) {
                Text(LocalizationManager.shared.t("impact.player_stats"))
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(4)
                    .foregroundColor(.white.opacity(0.62))

                HStack(spacing: 60) {
                    StatPill(value: "\(gameState.worldData.storiesCompleted)", label: LocalizationManager.shared.t("impact.stories_completed"))
                    StatPill(value: "\(gameState.totalImpactScore)", label: LocalizationManager.shared.t("impact.impact_points"))
                    StatPill(value: "\(gameState.characters.filter { $0.isUnlocked }.count)", label: LocalizationManager.shared.t("impact.characters_unlocked"))
                }
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.04))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.08), lineWidth: 1)
                    )
            )

            Spacer()
        }
        .padding(.horizontal, 60)
    }
}

struct StatPill: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 6) {
            Text(value)
                .font(.system(size: 42, weight: .ultraLight))
                .foregroundColor(.white)
            Text(label)
                .font(.system(size: 12, weight: .light))
                .foregroundColor(.white.opacity(0.4))
                .multilineTextAlignment(.center)
                .lineSpacing(3)
        }
    }
}

struct WorldStatCard: View {
    let value: String
    let label: String
    let context: String
    let color: Color
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(color)

            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.system(size: 32, weight: .light))
                    .foregroundColor(color)
                Text(label)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white.opacity(0.9))
                Text(context)
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(.white.opacity(0.68))
                    .lineSpacing(3)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.06))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(color.opacity(0.15), lineWidth: 1)
        )
        .cornerRadius(10)
    }
}

struct ImpactCTASection: View {
    var body: some View {
        VStack(spacing: 20) {
            Text(LocalizationManager.shared.t("impact.cta_title"))
                .font(.system(size: 11, weight: .semibold))
                .tracking(4)
                .foregroundColor(.white.opacity(0.62))

            Text(LocalizationManager.shared.t("impact.cta_body"))
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.white.opacity(0.78))
                .multilineTextAlignment(.center)

            HStack(spacing: 16) {
                CTAOrgButton(name: "Solar Sister", focus: "Solar energy access in Africa", color: ChallengeType.climate.color, url: TerraLinks.solarSister)
                CTAOrgButton(name: "Ocean Conservancy", focus: "Ocean plastic research & cleanup", color: ChallengeType.pollution.color, url: TerraLinks.oceanConservancy)
                CTAOrgButton(name: "Amazon Watch", focus: "Indigenous land rights", color: ChallengeType.deforestation.color, url: TerraLinks.amazonWatch)
            }

            Text(LocalizationManager.shared.t("impact.cta_note"))
                .font(.system(size: 12, weight: .regular))
                .foregroundColor(.white.opacity(0.58))
        }
        .padding(32)
        .background(Color.white.opacity(0.03))
        .cornerRadius(12)
    }
}

struct CTAOrgButton: View {
    let name: String
    let focus: String
    let color: Color
    let url: URL

    var body: some View {
        Button(action: { TerraLinks.open(url) }) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(color)
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(color.opacity(0.9))
                }
                Text(focus)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.white.opacity(0.72))
                    .lineSpacing(3)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(color.opacity(0.1))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(color.opacity(0.28), lineWidth: 1)
            )
            .cornerRadius(8)
        }
        .buttonStyle(TerraPressStyle())
    }
}
