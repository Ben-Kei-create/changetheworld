import Foundation
import SwiftUI

enum AppScreen: Equatable {
    case mainMenu
    case worldMap
    case characterSelect
    case storyChapter(Character)
    case impactReport
    case settings
    case reflection
    case credits

    static func == (lhs: AppScreen, rhs: AppScreen) -> Bool {
        switch (lhs, rhs) {
        case (.mainMenu, .mainMenu),
             (.worldMap, .worldMap),
             (.characterSelect, .characterSelect),
             (.impactReport, .impactReport),
             (.settings, .settings),
             (.reflection, .reflection),
             (.credits, .credits):
            return true
        case (.storyChapter(let a), .storyChapter(let b)):
            return a.id == b.id
        default:
            return false
        }
    }
}

private struct TerraSave: Codable {
    var worldData: WorldData
    var completedChapterIds: [String]
    var hasCompletedReflection: Bool
    var playerReflectionStance: ReflectionStance?
    var playerReflectionThought: String
    var musicEnabled: Bool
    var soundEnabled: Bool
}

@MainActor
final class GameState: ObservableObject {
    @Published var currentScreen: AppScreen = .mainMenu
    @Published var worldData = WorldData()
    @Published var characters: [Character] = Character.all
    @Published var selectedCharacter: Character?
    @Published var showAbout = false
    @Published var soundEnabled = true {
        didSet {
            SoundManager.shared.sfxEnabled = soundEnabled
            HapticsManager.shared.isEnabled = soundEnabled
            save()
        }
    }
    @Published var musicEnabled = true {
        didSet {
            SoundManager.shared.musicEnabled = musicEnabled
            save()
        }
    }

    @Published var completedChapterIds: Set<UUID> = []
    @Published var totalImpactScore: Int = 0

    @Published var playerReflectionStance: ReflectionStance?
    @Published var playerReflectionThought: String = ""
    @Published var hasCompletedReflection = false

    @Published var lastUnlockedCharacterName: String?
    @Published var statusMessage: String?

    var allStoriesComplete: Bool {
        completedChapterIds.count >= characters.count
    }

    private let saveKey = "terra_save_v2"
    private let legacySaveKey = "terra_save_v1"
    private var isLoading = false

    init() {
        load()
    }

    var unlockedCharacters: [Character] {
        characters.filter { $0.isUnlocked }
    }

    var progressPercent: Double {
        let total = Double(characters.count)
        guard total > 0 else { return 0 }
        return Double(completedChapterIds.count) / total
    }

    var nextPlayableCharacter: Character? {
        characters.first { $0.isUnlocked && !completedChapterIds.contains($0.id) }
            ?? characters.first { $0.isUnlocked }
    }

    func isCompleted(_ character: Character) -> Bool {
        completedChapterIds.contains(character.id)
    }

    func selectCharacter(_ character: Character) {
        guard character.isUnlocked else {
            statusMessage = LocalizationManager.shared.t("character.locked")
            GameFeel.locked()
            return
        }
        selectedCharacter = character
        currentScreen = .storyChapter(character)
        GameFeel.transition()
    }

    func completeChapter(characterId: UUID, score: Int) {
        let alreadyComplete = completedChapterIds.contains(characterId)
        if !alreadyComplete {
            completedChapterIds.insert(characterId)
            totalImpactScore += score
            worldData.totalImpactScore += score
            worldData.storiesCompleted += 1
            lastUnlockedCharacterName = unlockNextCharacter()
            if lastUnlockedCharacterName != nil {
                GameFeel.unlock()
            } else {
                GameFeel.success()
            }
        }

        save()

        if allStoriesComplete && !hasCompletedReflection {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                self.currentScreen = .reflection
            }
        }
    }

    func saveReflection(stance: ReflectionStance?, thought: String) {
        playerReflectionStance = stance
        playerReflectionThought = thought
        hasCompletedReflection = true
        save()
    }

    @discardableResult
    private func unlockNextCharacter() -> String? {
        for i in characters.indices {
            if !characters[i].isUnlocked {
                characters[i].isUnlocked = true
                return characters[i].name
            }
        }
        return nil
    }

    func save() {
        guard !isLoading else { return }
        let snapshot = TerraSave(
            worldData: worldData,
            completedChapterIds: completedChapterIds.map(\.uuidString),
            hasCompletedReflection: hasCompletedReflection,
            playerReflectionStance: playerReflectionStance,
            playerReflectionThought: playerReflectionThought,
            musicEnabled: musicEnabled,
            soundEnabled: soundEnabled
        )
        guard let data = try? JSONEncoder().encode(snapshot) else { return }
        UserDefaults.standard.set(data, forKey: saveKey)
    }

    func load() {
        isLoading = true
        defer {
            isLoading = false
            SoundManager.shared.musicEnabled = musicEnabled
            SoundManager.shared.sfxEnabled = soundEnabled
            HapticsManager.shared.isEnabled = soundEnabled
        }

        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode(TerraSave.self, from: data) {
            apply(decoded)
            restoreUnlocks()
            return
        }

        loadLegacy()
        restoreUnlocks()
    }

    private func apply(_ decoded: TerraSave) {
        worldData = decoded.worldData
        totalImpactScore = decoded.worldData.totalImpactScore
        completedChapterIds = Set(decoded.completedChapterIds.compactMap { UUID(uuidString: $0) })
        hasCompletedReflection = decoded.hasCompletedReflection
        playerReflectionStance = decoded.playerReflectionStance
        playerReflectionThought = decoded.playerReflectionThought
        musicEnabled = decoded.musicEnabled
        soundEnabled = decoded.soundEnabled
    }

    private func loadLegacy() {
        if let data = UserDefaults.standard.data(forKey: legacySaveKey),
           let decoded = try? JSONDecoder().decode(WorldData.self, from: data) {
            worldData = decoded
            totalImpactScore = decoded.totalImpactScore
        }
        if let chapterStrings = UserDefaults.standard.array(forKey: "\(legacySaveKey)_chapters") as? [String] {
            completedChapterIds = Set(chapterStrings.compactMap { UUID(uuidString: $0) })
        }
        hasCompletedReflection = UserDefaults.standard.bool(forKey: "\(legacySaveKey)_reflected")
    }

    private func restoreUnlocks() {
        characters = Character.all
        for _ in 0..<completedChapterIds.count {
            unlockNextCharacter()
        }
        worldData.storiesCompleted = completedChapterIds.count
        worldData.totalImpactScore = totalImpactScore
    }

    func resetGame() {
        isLoading = true
        worldData = WorldData()
        completedChapterIds = []
        totalImpactScore = 0
        hasCompletedReflection = false
        playerReflectionStance = nil
        playerReflectionThought = ""
        characters = Character.all
        lastUnlockedCharacterName = nil
        statusMessage = nil
        musicEnabled = true
        soundEnabled = true
        isLoading = false
        UserDefaults.standard.removeObject(forKey: saveKey)
        UserDefaults.standard.removeObject(forKey: legacySaveKey)
        UserDefaults.standard.removeObject(forKey: "\(legacySaveKey)_chapters")
        UserDefaults.standard.removeObject(forKey: "\(legacySaveKey)_reflected")
        currentScreen = .mainMenu
        save()
    }
}
