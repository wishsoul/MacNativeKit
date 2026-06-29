import XCTest
@testable import MacNativeKitDesign

final class DesignTokenTests: XCTestCase {
    func testSettingsSidebarWidthToken() {
        XCTAssertEqual(MNKLayoutMetrics.settingsSidebarWidth, 200)
    }

    func testRowHeightToken() {
        XCTAssertEqual(MNKLayoutMetrics.rowHeight, 36)
    }

    func testSettingsSidebarMaxWidthToken() {
        XCTAssertEqual(MNKLayoutMetrics.settingsSidebarMaxWidth, 220)
    }
}
