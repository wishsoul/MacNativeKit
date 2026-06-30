import XCTest
import MacNativeKitContracts
import MacNativeKitNativeLibrary

final class ContractValidatorTests: XCTestCase {
    private let requiredComponents = [
        "SettingsWindow",
        "SettingsSidebar",
        "SettingsTab",
        "SettingsPage",
        "SettingsSection",
        "ToggleRow",
        "PickerRow",
        "SliderRow",
        "TextFieldRow",
        "ButtonRow",
        "MenuBar",
        "MenuItem",
        "FloatingPanel",
        "HistoryList",
        "HistoryItem",
        "EmptyState",
        "PermissionState"
    ]

    func testV03LibraryRegistersEveryContractedComponent() {
        let library = MNKNativeMacLibrary.v03
        let registry = MNKContractRegistry.v03

        for component in requiredComponents {
            XCTAssertNotNil(library.component(named: component), "\(component) must be registered before DSL/codegen can use it")

            let contract = registry.contract(named: component)
            XCTAssertNotNil(contract, "\(component) must have an explicit contract")
            XCTAssertEqual(contract?.componentName, component)
            XCTAssertFalse(contract?.componentFamily.isEmpty ?? true)
            XCTAssertFalse(contract?.nativeControlMapping.control.isEmpty ?? true)
            XCTAssertFalse(contract?.designTokenScope.isEmpty ?? true)
            XCTAssertFalse(contract?.codegenTemplate.name.isEmpty ?? true)
            XCTAssertFalse(contract?.runtimePreviewRenderer.isEmpty ?? true)
            XCTAssertFalse(contract?.diagnostics.isEmpty ?? true)
            XCTAssertFalse(contract?.fixturePath.isEmpty ?? true)
        }
    }

    func testContractValidatorAcceptsV03LibraryCoverage() {
        let findings = MNKContractValidator.validate(
            library: MNKNativeMacLibrary.v03,
            registry: .v03
        )

        XCTAssertEqual(findings, [])
    }

    func testShellSurfacesAreMappedThroughMacNativeKitShell() throws {
        let menuBar = try XCTUnwrap(MNKContractRegistry.v03.contract(named: "MenuBar"))
        let floatingPanel = try XCTUnwrap(MNKContractRegistry.v03.contract(named: "FloatingPanel"))

        XCTAssertEqual(menuBar.nativeControlMapping.framework, "AppKit")
        XCTAssertEqual(menuBar.nativeControlMapping.shellRole, "menuBar")
        XCTAssertEqual(floatingPanel.nativeControlMapping.framework, "AppKit")
        XCTAssertEqual(floatingPanel.nativeControlMapping.shellRole, "floatingPanel")
    }

    func testNativeRowsForbidFakeControlCustomizations() throws {
        let toggle = try XCTUnwrap(MNKContractRegistry.v03.contract(named: "ToggleRow"))
        let picker = try XCTUnwrap(MNKContractRegistry.v03.contract(named: "PickerRow"))
        let slider = try XCTUnwrap(MNKContractRegistry.v03.contract(named: "SliderRow"))

        XCTAssertTrue(toggle.forbiddenCustomizations.contains("custom switch"))
        XCTAssertTrue(toggle.forbiddenCustomizations.contains("custom knob"))
        XCTAssertTrue(picker.forbiddenCustomizations.contains("custom dropdown"))
        XCTAssertTrue(slider.forbiddenCustomizations.contains("custom thumb"))
    }

    func testEveryContractFixturePathExists() {
        for contract in MNKContractRegistry.v03.contracts {
            let fixtureURL = repositoryRoot.appendingPathComponent(contract.fixturePath)
            XCTAssertTrue(
                FileManager.default.fileExists(atPath: fixtureURL.path),
                "\(contract.componentName) fixture path is missing: \(contract.fixturePath)"
            )
        }
    }

    private var repositoryRoot: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
    }
}
