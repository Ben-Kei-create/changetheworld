import SwiftUI

struct ContentView: View {
    @EnvironmentObject var gameState: GameState
    @ObservedObject private var loc = LocalizationManager.shared
    @ObservedObject private var a11y = AccessibilitySettings.shared

    var body: some View {
        ZStack {
            TerraColor.spaceDeep.ignoresSafeArea()

            switch gameState.currentScreen {
            case .mainMenu:
                MainMenuView()
                    .transition(.opacity)
            case .worldMap:
                WorldMapView()
                    .transition(.opacity)
            case .characterSelect:
                CharacterSelectView()
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            case .storyChapter(let character):
                StoryView(character: character)
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            case .impactReport:
                ImpactReportView()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            case .settings:
                SettingsView()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            case .reflection:
                PlayerReflectionView()
                    .transition(.opacity)
            case .credits:
                CreditsView()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }

            if let message = gameState.statusMessage {
                VStack {
                    Spacer()
                    FeedbackBanner(text: message, tone: .warning)
                        .padding(.bottom, 28)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
                        if gameState.statusMessage == message {
                            gameState.statusMessage = nil
                        }
                    }
                }
            }
        }
        .animation(TerraAnimation.resolved(TerraAnimation.standard), value: gameState.currentScreen)
        .animation(TerraAnimation.resolved(TerraAnimation.fast), value: gameState.statusMessage)
        .onChange(of: gameState.currentScreen) { _, newScreen in
            handleBGMTransition(for: newScreen)
        }
        .sheet(isPresented: $gameState.showAbout) {
            AboutView()
        }
        .environment(\.locale, Locale(identifier: loc.resolvedCode))
        .contrast(a11y.highContrastMode ? 1.12 : 1.0)
    }

    private func handleBGMTransition(for screen: AppScreen) {
        switch screen {
        case .mainMenu:
            SoundManager.shared.play(.mainMenu)
        case .worldMap, .characterSelect:
            SoundManager.shared.play(.worldMap)
        case .storyChapter(let character):
            SoundManager.shared.play(SoundManager.track(for: character))
        case .impactReport, .settings, .reflection, .credits:
            break
        }
    }
}
