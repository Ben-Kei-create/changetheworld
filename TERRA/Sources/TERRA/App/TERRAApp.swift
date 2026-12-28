import SwiftUI

@main
struct TERRAApp: App {
    @StateObject private var gameState = GameState()
    @ObservedObject private var localization = LocalizationManager.shared
    @State private var splashDone    = false
    @State private var onboardingDone = UserDefaults.standard.bool(forKey: "terra_onboarding_done")
    @State private var originAsked    = UserDefaults.standard.bool(forKey: "terra_origin_asked")

    var body: some Scene {
        WindowGroup {
            ZStack {
                if !splashDone {
                    SplashView(isFinished: $splashDone)
                        .transition(.opacity)
                } else if !onboardingDone {
                    OnboardingView(isComplete: $onboardingDone)
                        .environmentObject(gameState)
                        .transition(.opacity)
                } else if !originAsked {
                    // 「君たちは、いったいどこからきた。」
                    OriginQuestionView(isComplete: $originAsked)
                        .transition(.opacity)
                } else {
                    ContentView()
                        .environmentObject(gameState)
                        .transition(.opacity)
                        .onAppear {
                            SoundManager.shared.play(.mainMenu)
                        }
                }
            }
            .animation(TerraAnimation.resolved(TerraAnimation.slow), value: splashDone)
            .animation(TerraAnimation.resolved(TerraAnimation.slow), value: onboardingDone)
            .animation(TerraAnimation.resolved(TerraAnimation.slow), value: originAsked)
            .frame(minWidth: 1100, minHeight: 740)
            .background(TerraColor.spaceDeep)
            .environmentObject(localization)
            .preferredColorScheme(.dark)
        }
        .windowStyle(.hiddenTitleBar)
        .commands {
            CommandGroup(replacing: .newItem) {}
            CommandGroup(after: .help) {
                Button(localization.t("about.menu")) {
                    gameState.showAbout = true
                }
                Button(localization.t("settings.support")) {
                    TerraLinks.open(TerraLinks.support)
                }
                Button(localization.t("settings.privacy")) {
                    TerraLinks.open(TerraLinks.privacy)
                }
            }
        }
    }
}
