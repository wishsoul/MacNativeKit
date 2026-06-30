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

    func testDefaultDesignProfileSnapshotIsStable() throws {
        let snapshot = try MNKTokenSnapshot(profile: MNKDefaultMacDesignProfile.profile).deterministicJSON()
        let expected = try String(contentsOfFile: repositoryRoot.appendingPathComponent("Sources/MacNativeKitDesign/MNKDefaultMacDesignProfile.snapshot.json").path, encoding: .utf8)

        XCTAssertEqual(snapshot, expected)
    }

    func testPastePopDesignProfileSnapshotIsStable() throws {
        let profile = MNKDesignProfile(
            id: "pastepop.reference",
            typography: MNKTypographyTokens(settingsLabel: "body", settingsTitle: "title2.semibold", settingsFootnote: "footnote"),
            spacing: MNKSpacingTokens(settingsContentPadding: 32, settingsSectionSpacing: 28, settingsRowSpacing: 8),
            layout: MNKLayoutTokens(settingsSidebarWidth: 200, settingsContentMinWidth: 520, floatingPanelWidth: 420),
            controls: MNKControlTokens(settingsRowHeight: 36, rowControlMinWidth: 160, buttonMinHeight: 28),
            surfaces: MNKSurfaceTokens(settingsWindow: "native", floatingPanel: "hud", menuBar: "statusItem"),
            icons: MNKIconTokens(settingsDefault: "gearshape", historyDefault: "clock", privacyDefault: "hand.raised"),
            motion: MNKMotionTokens(response: "native", reduceMotionFallback: true)
        )
        let snapshot = try MNKTokenSnapshot(profile: profile).deterministicJSON()
        let expected = try String(contentsOfFile: repositoryRoot.appendingPathComponent("Examples/PastePopReference/Design/PastePopDesignProfile.snapshot.json").path, encoding: .utf8)

        XCTAssertEqual(snapshot, expected)
    }

    func testPastePopDesignProfileSnapshotDetectsTokenChanges() throws {
        let changedProfile = MNKDesignProfile(
            id: "pastepop.reference",
            typography: MNKTypographyTokens(settingsLabel: "body", settingsTitle: "title2.semibold", settingsFootnote: "footnote"),
            spacing: MNKSpacingTokens(settingsContentPadding: 33, settingsSectionSpacing: 28, settingsRowSpacing: 8),
            layout: MNKLayoutTokens(settingsSidebarWidth: 200, settingsContentMinWidth: 520, floatingPanelWidth: 420),
            controls: MNKControlTokens(settingsRowHeight: 36, rowControlMinWidth: 160, buttonMinHeight: 28),
            surfaces: MNKSurfaceTokens(settingsWindow: "native", floatingPanel: "hud", menuBar: "statusItem"),
            icons: MNKIconTokens(settingsDefault: "gearshape", historyDefault: "clock", privacyDefault: "hand.raised"),
            motion: MNKMotionTokens(response: "native", reduceMotionFallback: true)
        )
        let changedSnapshot = try MNKTokenSnapshot(profile: changedProfile).deterministicJSON()
        let checkedInSnapshot = try String(contentsOfFile: repositoryRoot.appendingPathComponent("Examples/PastePopReference/Design/PastePopDesignProfile.snapshot.json").path, encoding: .utf8)

        XCTAssertNotEqual(changedSnapshot, checkedInSnapshot)
    }

    private var repositoryRoot: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
    }
}
