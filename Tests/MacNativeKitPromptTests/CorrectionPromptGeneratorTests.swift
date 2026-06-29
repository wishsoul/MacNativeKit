import XCTest
@testable import MacNativeKitPrompt
@testable import MacNativeKitRenderer
@testable import MacNativeKitNativeLibrary

final class CorrectionPromptGeneratorTests: XCTestCase {
    func testCorrectionPromptIncludesDiagnosticsAndRules() {
        let diagnostics = [
            MNKDiagnostic(
                severity: .error,
                code: "unknown_component",
                message: "Unknown component CardRow.",
                line: 1,
                column: nil,
                componentName: "CardRow",
                suggestion: "Use ToggleRow, ButtonRow, or TextRow."
            )
        ]

        let prompt = MNKCorrectionPromptGenerator(
            originalDSL: "root = CardRow(\"Bad\")",
            diagnostics: diagnostics,
            library: MNKNativeMacLibrary.v02
        ).generate()

        XCTAssertTrue(prompt.contains("root = CardRow"))
        XCTAssertTrue(prompt.contains("[unknown_component]"))
        XCTAssertTrue(prompt.contains("Return only corrected MacNativeKit DSL"))
        XCTAssertTrue(prompt.contains("Do not return SwiftUI"))
        XCTAssertTrue(prompt.contains("SettingsWindow(title: string, tabs: SettingsTab[])"))
    }
}
