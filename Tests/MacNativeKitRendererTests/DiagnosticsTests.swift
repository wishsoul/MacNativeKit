import XCTest
@testable import MacNativeKitRenderer
@testable import MacNativeKitNativeLibrary

@MainActor
final class DiagnosticsTests: XCTestCase {
    func testMissingRootProducesDiagnostic() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("settings = SettingsWindow(\"A\", [])")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "missing_root" && $0.severity == .error })
    }

    func testUnknownComponentProducesDiagnostic() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = WebCard(\"Bad\")")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "unknown_component" && $0.componentName == "WebCard" })
    }

    func testArityMismatchProducesDiagnostic() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = SettingsWindow(\"Only title\")")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "arity_mismatch" })
    }

    func testMenuBarArityMismatchProducesDiagnosticWithoutCrashing() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = MenuBar(\"Only title\")")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "arity_mismatch" })
        XCTAssertNil(output.surfaces.first)
    }

    func testFloatingPanelArityMismatchProducesDiagnosticWithoutCrashing() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = FloatingPanel(\"panel\")")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "arity_mismatch" })
        XCTAssertNil(output.surfaces.first)
    }

    func testTypeMismatchProducesDiagnostic() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = SettingsWindow(\"Bad\", \"tabs\")")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "type_mismatch" })
    }

    func testInvalidSurfaceRootProducesDiagnostic() {
        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput("root = ToggleRow(\"A\", null, true)")

        XCTAssertTrue(output.diagnostics.contains { $0.code == "invalid_surface_root" })
    }
}
