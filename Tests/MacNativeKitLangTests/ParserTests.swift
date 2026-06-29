import XCTest
@testable import MacNativeKitLang

final class ParserTests: XCTestCase {
    func testParsesAssignment() throws {
        let document = try MNKParser.parse("root = TextRow(\"Version\", \"1.0\")")

        XCTAssertEqual(document.assignments.count, 1)
        XCTAssertEqual(document.assignments[0].name, "root")
    }

    func testParsesComponentCall() throws {
        let document = try MNKParser.parse("root = ToggleRow(\"Launch\", \"Open automatically\", true)")

        guard case let .componentCall(call) = document.root else {
            return XCTFail("Expected root component call")
        }

        XCTAssertEqual(call.name, "ToggleRow")
        XCTAssertEqual(call.arguments.count, 3)
    }

    func testParsesStringNumberBooleanAndArray() throws {
        let document = try MNKParser.parse("root = PickerRow(\"Limit\", null, [\"50\", \"100\"], \"100\")")

        guard case let .componentCall(call) = document.root else {
            return XCTFail("Expected PickerRow")
        }

        XCTAssertEqual(call.arguments[0], .string("Limit"))
        XCTAssertEqual(call.arguments[1], .null)
        XCTAssertEqual(call.arguments[3], .string("100"))

        guard case let .array(options) = call.arguments[2] else {
            return XCTFail("Expected options array")
        }

        XCTAssertEqual(options, [.string("50"), .string("100")])
    }

    func testParsesNumberAndObject() throws {
        let document = try MNKParser.parse("root = SliderRow(\"Opacity\", {unit: \"percent\"}, 12.5)")

        guard case let .componentCall(call) = document.root else {
            return XCTFail("Expected SliderRow")
        }

        XCTAssertEqual(call.arguments[2], .number(12.5))
        XCTAssertEqual(call.arguments[1], .object(["unit": .string("percent")]))
    }

    func testParsesForwardReference() throws {
        let source = """
        root = SettingsScene([general])
        general = SettingsSection("General", [])
        """

        let document = try MNKParser.parse(source)

        guard case let .componentCall(call) = document.root,
              case let .array(items) = call.arguments.first else {
            return XCTFail("Expected SettingsScene with reference array")
        }

        XCTAssertEqual(items, [.reference("general")])
        XCTAssertNotNil(document.assignment(named: "general"))
    }

    func testRequiresRootAssignment() {
        XCTAssertThrowsError(try MNKParser.parse("general = SettingsSection(\"General\", [])")) { error in
            XCTAssertTrue(String(describing: error).contains("root"))
        }
    }

    func testInvalidSyntaxReturnsStructuredError() {
        XCTAssertThrowsError(try MNKParser.parse("root SettingsScene([])")) { error in
            guard case MNKParseError.expectedToken = error else {
                return XCTFail("Expected structured parse error, got \(error)")
            }
        }
    }
}
