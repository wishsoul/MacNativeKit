import XCTest
@testable import MacNativeKitPrompt
@testable import MacNativeKitNativeLibrary

final class PromptGeneratorTests: XCTestCase {
    func testGeneratedPromptContainsComponentSignatures() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.v02).generate()

        XCTAssertTrue(prompt.contains("SettingsScene(sections: SettingsSection[])"))
        XCTAssertTrue(prompt.contains("ToggleRow(title: string, description: string?, value: boolean)"))
        XCTAssertTrue(prompt.contains("AppSurface(settings: SettingsWindow, menuBar: MenuBar, panels: FloatingPanel[])"))
        XCTAssertTrue(prompt.contains("SettingsWindow(title: string, tabs: SettingsTab[])"))
        XCTAssertTrue(prompt.contains("MenuBar(title: string, systemImage: string, items: MenuBarItem[])"))
        XCTAssertTrue(prompt.contains("FloatingPanel(id: string, title: string, position: string, behavior: string, content: FloatingPanelContent[])"))
        XCTAssertTrue(prompt.contains("HotKeyRecorderRow(title: string, description: string?, value: string, action: string)"))
    }

    func testGeneratedPromptForbidsSwiftUI() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.v02).generate()

        XCTAssertTrue(prompt.contains("Do not output SwiftUI"))
        XCTAssertTrue(prompt.contains("Do not output AppKit"))
        XCTAssertTrue(prompt.contains("Do not output HTML"))
        XCTAssertTrue(prompt.contains("Do not output JSON"))
    }

    func testGeneratedPromptRequiresRoot() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.v02).generate()

        XCTAssertTrue(prompt.contains("Use root = ..."))
    }

    func testGeneratedPromptRequiresPositionalArgumentsOnly() {
        let prompt = MNKPromptGenerator(library: MNKNativeMacLibrary.v02).generate()

        XCTAssertTrue(prompt.contains("Use positional arguments only"))
        XCTAssertTrue(prompt.contains("Use only registered components"))
        XCTAssertTrue(prompt.contains("Use SettingsWindow + SettingsTab for settings UI"))
        XCTAssertTrue(prompt.contains("Use MenuBar for menu bar surfaces"))
        XCTAssertTrue(prompt.contains("Use FloatingPanel for transient panels"))
        XCTAssertTrue(prompt.contains("Use action ids for behavior"))
    }
}
