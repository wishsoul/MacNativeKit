import XCTest
@testable import MacNativeKitPrompt
@testable import MacNativeKitNativeLibrary

final class PromptGeneratorTests: XCTestCase {
    func testGeneratedPromptContainsComponentSignatures() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.settings).generate()

        XCTAssertTrue(prompt.contains("SettingsScene(sections: SettingsSection[])"))
        XCTAssertTrue(prompt.contains("ToggleRow(title: string, description: string?, value: boolean)"))
    }

    func testGeneratedPromptForbidsSwiftUI() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.settings).generate()

        XCTAssertTrue(prompt.contains("Do not output SwiftUI"))
        XCTAssertTrue(prompt.contains("Do not output AppKit"))
        XCTAssertTrue(prompt.contains("Do not output HTML"))
        XCTAssertTrue(prompt.contains("Do not output JSON"))
    }

    func testGeneratedPromptRequiresRoot() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.settings).generate()

        XCTAssertTrue(prompt.contains("Start with root = SettingsScene(...)"))
    }

    func testGeneratedPromptRequiresPositionalArgumentsOnly() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.settings).generate()

        XCTAssertTrue(prompt.contains("Use positional arguments only"))
        XCTAssertTrue(prompt.contains("Use only registered components"))
    }
}
