import XCTest
@testable import TERRA

@MainActor
final class TERRATests: XCTestCase {

    func testCharacterDataIntegrity() {
        let characters = Character.all
        XCTAssertEqual(characters.count, 7, "Should have 7 playable characters")

        let ids = Set(characters.map { $0.id })
        XCTAssertEqual(ids.count, characters.count, "All character IDs should be unique")

        let unlocked = characters.filter { $0.isUnlocked }
        XCTAssertEqual(unlocked.count, 2, "Two characters should be unlocked at start")
    }

    func testAllChallengeTypesRepresented() {
        let characters = Character.all
        let challenges = Set(characters.map { $0.challenge })
        XCTAssertEqual(challenges.count, 7, "Each of the 7 challenge types should be represented")
    }

    func testStoryContentForAllCharacters() {
        for character in Character.all {
            let story = StoryContent.story(for: character)
            XCTAssertFalse(story.title.isEmpty, "Story for \(character.name) should have a title")
            XCTAssertFalse(story.scenes.isEmpty, "Story for \(character.name) should have at least one scene")

            for scene in story.scenes {
                XCTAssertFalse(scene.narrative.isEmpty, "Scene narrative should not be empty")
                XCTAssertGreaterThanOrEqual(scene.choices.count, 2, "Each scene should have at least 2 choices")

                for choice in scene.choices {
                    XCTAssertFalse(choice.text.isEmpty, "Choice text should not be empty")
                    XCTAssertFalse(choice.outcome.isEmpty, "Choice outcome should not be empty")
                    XCTAssertGreaterThan(choice.impactScore, 0, "Impact score should be positive")
                    XCTAssertLessThanOrEqual(choice.impactScore, 10, "Impact score max is 10")
                }
            }
        }
    }

    func testWorldDataDefaultValues() {
        let data = WorldData()
        XCTAssertEqual(data.storiesCompleted, 0)
        XCTAssertEqual(data.totalImpactScore, 0)
        XCTAssertGreaterThan(data.globalTemperatureOffset, 0)
    }

    func testGameStateUnlockProgression() {
        let state = GameState()
        state.resetGame()
        let initialUnlocked = state.unlockedCharacters.count

        state.completeChapter(characterId: state.characters[0].id, score: 25)
        XCTAssertGreaterThan(state.unlockedCharacters.count, initialUnlocked)
        XCTAssertEqual(state.totalImpactScore, 25)
    }

    func testReplayDoesNotDoubleScore() {
        let state = GameState()
        state.resetGame()
        let id = state.characters[0].id
        state.completeChapter(characterId: id, score: 25)
        state.completeChapter(characterId: id, score: 25)
        XCTAssertEqual(state.totalImpactScore, 25)
        XCTAssertEqual(state.completedChapterIds.count, 1)
    }

    func testGameStateReset() {
        let state = GameState()
        state.resetGame()
        state.completeChapter(characterId: state.characters[0].id, score: 30)
        XCTAssertEqual(state.totalImpactScore, 30)

        state.resetGame()
        XCTAssertEqual(state.totalImpactScore, 0)
        XCTAssertEqual(state.completedChapterIds.count, 0)
    }

    func testSaveAndLoadRoundTrip() {
        let state = GameState()
        state.resetGame()
        state.completeChapter(characterId: state.characters[0].id, score: 18)
        state.saveReflection(stance: .hopeful, thought: "keep going")
        state.musicEnabled = false
        state.save()

        let restored = GameState()
        XCTAssertEqual(restored.totalImpactScore, 18)
        XCTAssertEqual(restored.completedChapterIds.count, 1)
        XCTAssertTrue(restored.hasCompletedReflection)
        XCTAssertEqual(restored.playerReflectionThought, "keep going")
        XCTAssertEqual(restored.playerReflectionStance, .hopeful)
        XCTAssertFalse(restored.musicEnabled)
        restored.resetGame()
    }
}
