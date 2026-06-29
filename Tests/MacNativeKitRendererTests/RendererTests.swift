import XCTest
import SwiftUI
@testable import MacNativeKitRenderer
@testable import MacNativeKitNativeLibrary

@MainActor
final class RendererTests: XCTestCase {
    func testRendersPastePopSettingsDSLWithoutCrash() throws {
        let source = try String(contentsOfFile: pastePopDSLPath, encoding: .utf8)

        let result = MNKRenderer(library: MNKNativeMacLibrary.settings).render(source)

        guard case .success = result else {
            return XCTFail("Expected successful render, got \(result)")
        }
    }

    func testUnknownComponentShowsErrorView() {
        let source = "root = WebCard(\"Wrong\")"

        let result = MNKRenderer(library: MNKNativeMacLibrary.settings).render(source)

        guard case let .success(renderedView) = result else {
            return XCTFail("Unknown component should render developer error view")
        }

        XCTAssertTrue(renderedView.isDeveloperError)
    }

    func testPropTypeErrorShowsErrorView() {
        let source = "root = ToggleRow(\"Launch\", \"Open automatically\", \"yes\")"

        let result = MNKRenderer(library: MNKNativeMacLibrary.settings).render(source)

        guard case let .success(renderedView) = result else {
            return XCTFail("Type errors should render developer error view")
        }

        XCTAssertTrue(renderedView.isDeveloperError)
    }

    func testMissingRootReturnsRenderError() {
        let source = "general = SettingsSection(\"General\", [])"

        let result = MNKRenderer(library: MNKNativeMacLibrary.settings).render(source)

        guard case .failure(.missingRoot) = result else {
            return XCTFail("Expected missing root render error")
        }
    }

    private var pastePopDSLPath: String {
        let testFile = URL(fileURLWithPath: #filePath)
        return testFile
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("Examples/PastePopReference/PastePopSettings.dsl")
            .path
    }
}
