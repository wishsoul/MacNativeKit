import XCTest
@testable import MacNativeKitSchema
@testable import MacNativeKitNativeLibrary

final class LibraryTests: XCTestCase {
    func testRegistersComponents() {
        var builder = MNKLibraryBuilder(rootComponentName: "Root")
        builder.register(
            MNKComponentSpec(
                name: "Root",
                description: "Root component",
                props: [],
                rendererID: "root"
            )
        )

        let library = builder.build()

        XCTAssertEqual(library.rootComponentName, "Root")
        XCTAssertNotNil(library.component(named: "Root"))
    }

    func testLooksUpSettingsScene() {
        let library = MNKNativeMacLibrary.settings

        XCTAssertNotNil(library.component(named: "SettingsScene"))
        XCTAssertEqual(library.component(named: "SettingsScene")?.props.first?.name, "sections")
    }

    func testUnknownComponentReturnsNil() {
        XCTAssertNil(MNKNativeMacLibrary.settings.component(named: "WebCard"))
    }

    func testPropCountValidation() throws {
        let library = MNKNativeMacLibrary.settings
        let spec = try XCTUnwrap(library.component(named: "ToggleRow"))

        XCTAssertNoThrow(try library.validateArguments([.string, .string, .boolean], for: spec))
        XCTAssertThrowsError(try library.validateArguments([.string], for: spec))
    }

    func testOptionalNullPropValidation() throws {
        let library = MNKNativeMacLibrary.settings
        let spec = try XCTUnwrap(library.component(named: "TextRow"))

        XCTAssertNoThrow(try library.validateArguments([.string, .null], for: spec))
    }

    func testEmptyArrayMatchesTypedArrayProp() throws {
        let library = MNKNativeMacLibrary.settings
        let spec = try XCTUnwrap(library.component(named: "SettingsSection"))

        XCTAssertNoThrow(try library.validateArguments([.string, .array(.any)], for: spec))
    }
}
