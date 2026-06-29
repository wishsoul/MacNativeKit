import XCTest
@testable import MacNativeKitRenderer
@testable import MacNativeKitNativeLibrary

@MainActor
final class SurfaceManifestTests: XCTestCase {
    func testRendersPastePopAppSurfaceDSL() throws {
        let source = try String(contentsOfFile: pastePopAppSurfacePath, encoding: .utf8)

        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput(source)

        XCTAssertNotNil(output.rootView)
        XCTAssertFalse(output.diagnostics.contains { $0.severity == .error })
        XCTAssertTrue(output.surfaces.contains { if case .settingsWindow = $0 { true } else { false } })
        XCTAssertTrue(output.surfaces.contains { if case .menuBar = $0 { true } else { false } })
        XCTAssertTrue(output.surfaces.contains { if case .floatingPanel = $0 { true } else { false } })
    }

    func testMenuBarRootProducesManifest() {
        let source = """
        root = MenuBar("PastePop", "doc.on.clipboard", [openItem])
        openItem = MenuItem("Open", "pastepop.open")
        """

        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput(source)

        guard case let .menuBar(manifest) = output.surfaces.first else {
            return XCTFail("Expected menu bar manifest")
        }

        XCTAssertEqual(manifest.title, "PastePop")
        XCTAssertEqual(manifest.items.count, 1)
    }

    func testRootReferenceProducesManifest() {
        let source = """
        root = menu
        menu = MenuBar("PastePop", "doc.on.clipboard", [openItem])
        openItem = MenuItem("Open", "pastepop.open")
        """

        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput(source)

        guard case let .menuBar(manifest) = output.surfaces.first else {
            return XCTFail("Expected menu bar manifest")
        }

        XCTAssertFalse(output.diagnostics.contains { $0.severity == .error })
        XCTAssertEqual(manifest.title, "PastePop")
    }

    func testFloatingPanelRootProducesManifest() {
        let source = """
        root = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [empty])
        empty = EmptyState("No Items", "Clipboard history is empty.")
        """

        let output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput(source)

        guard case let .floatingPanel(manifest) = output.surfaces.first else {
            return XCTFail("Expected floating panel manifest")
        }

        XCTAssertEqual(manifest.id, "pastepop.history")
        XCTAssertEqual(manifest.position, "nearCursor")
    }

    func testActionRegistryPerformsRegisteredAction() {
        let registry = MNKActionRegistry()
        var performed = false
        registry.register("pastepop.open") { performed = true }

        registry.perform("pastepop.open")

        XCTAssertTrue(performed)
        XCTAssertTrue(registry.contains("pastepop.open"))
    }

    private var pastePopAppSurfacePath: String {
        let testFile = URL(fileURLWithPath: #filePath)
        return testFile
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("Examples/PastePopReference/PastePopAppSurface.dsl")
            .path
    }
}
