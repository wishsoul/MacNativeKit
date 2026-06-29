import XCTest
@testable import MacNativeKitLang
@testable import MacNativeKitNativeLibrary

final class DSLValidatorTests: XCTestCase {
    func testValidatesAppSurfaceDSL() {
        let source = """
        root = AppSurface(settings, menuBar, [historyPanel])
        settings = SettingsWindow("PastePop Settings", [])
        menuBar = MenuBar("PastePop", "doc.on.clipboard", [])
        historyPanel = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [])
        """

        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate(source)

        XCTAssertEqual(findings.filter { $0.severity == .error }, [])
    }

    func testValidatesRootReference() {
        let source = """
        root = settings
        settings = SettingsWindow("PastePop Settings", [])
        """

        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate(source)

        XCTAssertEqual(findings.filter { $0.severity == .error }, [])
    }

    func testDuplicateAssignmentReturnsFinding() {
        let source = """
        root = SettingsWindow("A", [])
        root = SettingsWindow("B", [])
        """

        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate(source)

        XCTAssertTrue(findings.contains { $0.code == "duplicate_assignment" })
    }

    func testUnknownComponentReturnsFinding() {
        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate("root = CardRow(\"Bad\")")

        XCTAssertTrue(findings.contains { $0.code == "unknown_component" && $0.componentName == "CardRow" })
    }

    func testUnresolvedReferenceReturnsFinding() {
        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate("root = SettingsWindow(\"A\", [missingTab])")

        XCTAssertTrue(findings.contains { $0.code == "unresolved_reference" && $0.message.contains("missingTab") })
    }

    func testCyclicReferenceReturnsFinding() {
        let source = """
        root = SettingsWindow("A", [tabs])
        tabs = pages
        pages = tabs
        """

        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate(source)

        XCTAssertTrue(findings.contains { $0.code == "cyclic_reference" && $0.message.contains("tabs -> pages -> tabs") })
    }

    func testInvalidActionIDReturnsFinding() {
        let findings = MNKDSLValidator(library: MNKNativeMacLibrary.v02).validate("root = MenuItem(\"Open\", \"bad action\")")

        XCTAssertTrue(findings.contains { $0.code == "invalid_action_id" })
    }
}
