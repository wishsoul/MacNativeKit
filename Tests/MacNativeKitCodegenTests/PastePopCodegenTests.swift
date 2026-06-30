import XCTest
import MacNativeKitCodegen
import MacNativeKitContracts
import MacNativeKitDesign
import MacNativeKitNativeLibrary

final class PastePopCodegenTests: XCTestCase {
    func testPastePopReferenceDSLGeneratesExpectedFiles() throws {
        let outputDirectory = "Examples/PastePopReference/Generated"
        let generator = MNKSwiftUICodeGenerator(library: MNKNativeMacLibrary.v03, contracts: .v03)

        let first = try generator.generate(
            inputs: try referenceInputs(),
            designProfile: pastePopProfile,
            outputDirectory: outputDirectory
        )
        let second = try generator.generate(
            inputs: try referenceInputs(),
            designProfile: pastePopProfile,
            outputDirectory: outputDirectory
        )

        XCTAssertEqual(first.files, second.files)
        XCTAssertEqual(try first.manifest.deterministicJSON(), try second.manifest.deterministicJSON())
        XCTAssertNotNil(first.file(named: "PastePopSettingsView.generated.swift"))
        XCTAssertNotNil(first.file(named: "PastePopMenuBar.generated.swift"))
        XCTAssertNotNil(first.file(named: "PastePopHistoryPanel.generated.swift"))
        XCTAssertNotNil(first.file(named: "PastePopSurfaceManifest.generated.swift"))
        XCTAssertEqual(first.manifest.entries.map { $0.outputFilePath }, [
            "Examples/PastePopReference/Generated/PastePopSettingsView.generated.swift",
            "Examples/PastePopReference/Generated/PastePopMenuBar.generated.swift",
            "Examples/PastePopReference/Generated/PastePopHistoryPanel.generated.swift",
            "Examples/PastePopReference/Generated/PastePopSurfaceManifest.generated.swift"
        ])
        XCTAssertTrue(first.file(named: "PastePopSurfaceManifest.generated.swift")?.content.contains("MNKSurfaceManifest") == true)
        XCTAssertTrue(first.file(named: "PastePopHistoryPanel.generated.swift")?.content.contains("HistoryList") == true)

        for file in first.files {
            let checkedIn = try read(repositoryRoot.appendingPathComponent(file.path).path)
            XCTAssertEqual(file.content, checkedIn, "\(file.path) must be regenerated from DSL, not hand-edited.")
            XCTAssertGeneratedHeader(in: file.content)
            XCTAssertFalse(file.content.contains("Date()"))
            XCTAssertFalse(file.content.localizedCaseInsensitiveContains("timestamp"))
        }

        let checkedInManifest = try read(repositoryRoot.appendingPathComponent("\(outputDirectory)/GeneratedFileManifest.json").path)
        XCTAssertEqual(try first.manifest.deterministicJSON(), checkedInManifest)
        XCTAssertEqual(Set(first.manifest.entries.map(\.contentHash)).count, first.manifest.entries.count)
    }

    func testPastePopSettingsSmokeDSLIsLongTermContractRegressionFixture() throws {
        let sourcePath = "Examples/PastePopReference/DSL/PastePopSettingsSmoke.dsl"
        let input = MNKCodegenInput(
            sourcePath: sourcePath,
            source: try read(repositoryRoot.appendingPathComponent(sourcePath).path),
            outputFileName: "PastePopSettingsSmoke.generated.swift",
            surface: .settingsView
        )
        let generator = MNKSwiftUICodeGenerator(library: MNKNativeMacLibrary.v03, contracts: .v03)

        let first = try generator.generate(
            inputs: [input],
            designProfile: pastePopProfile,
            outputDirectory: "Examples/PastePopReference/Generated"
        )
        let second = try generator.generate(
            inputs: [input],
            designProfile: pastePopProfile,
            outputDirectory: "Examples/PastePopReference/Generated"
        )

        let file = try XCTUnwrap(first.file(named: "PastePopSettingsSmoke.generated.swift"))
        XCTAssertEqual(file.content, second.file(named: "PastePopSettingsSmoke.generated.swift")?.content)
        XCTAssertEqual(try first.manifest.deterministicJSON(), try second.manifest.deterministicJSON())
        XCTAssertTrue(file.content.contains("// Source DSL: \(sourcePath)"))
        XCTAssertTrue(file.content.contains("NavigationSplitView"))
        XCTAssertTrue(file.content.contains("Toggle("))
        XCTAssertTrue(file.content.contains("Picker("))
        XCTAssertTrue(file.content.contains("Slider("))
        XCTAssertTrue(file.content.contains("TextField("))
        XCTAssertTrue(file.content.contains("Button("))
        XCTAssertTrue(file.content.contains("profile.spacing.settingsContentPadding"))
        XCTAssertTrue(file.content.contains("profile.layout.settingsSidebarWidth"))
        XCTAssertGeneratedHeader(in: file.content)
        XCTAssertFalse(file.content.contains(".padding(17)"))
        XCTAssertFalse(file.content.contains(".font(.system(size:"))
    }

    private var pastePopProfile: MNKDesignProfile {
        MNKDesignProfile(
            id: "pastepop.reference",
            typography: MNKTypographyTokens(settingsLabel: "body", settingsTitle: "title2.semibold", settingsFootnote: "footnote"),
            spacing: MNKSpacingTokens(settingsContentPadding: 32, settingsSectionSpacing: 28, settingsRowSpacing: 8),
            layout: MNKLayoutTokens(settingsSidebarWidth: 200, settingsContentMinWidth: 520, floatingPanelWidth: 420),
            controls: MNKControlTokens(settingsRowHeight: 36, rowControlMinWidth: 160, buttonMinHeight: 28),
            surfaces: MNKSurfaceTokens(settingsWindow: "native", floatingPanel: "hud", menuBar: "statusItem"),
            icons: MNKIconTokens(settingsDefault: "gearshape", historyDefault: "clock", privacyDefault: "hand.raised"),
            motion: MNKMotionTokens(response: "native", reduceMotionFallback: true)
        )
    }

    private var repositoryRoot: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
    }

    private func referenceInputs() throws -> [MNKCodegenInput] {
        let settingsPath = "Examples/PastePopReference/DSL/PastePopSettings.dsl"
        let menuBarPath = "Examples/PastePopReference/DSL/PastePopMenuBar.dsl"
        let historyPath = "Examples/PastePopReference/DSL/PastePopHistoryPanel.dsl"

        return [
            MNKCodegenInput(
                sourcePath: settingsPath,
                source: try read(repositoryRoot.appendingPathComponent(settingsPath).path),
                outputFileName: "PastePopSettingsView.generated.swift",
                surface: .settingsView
            ),
            MNKCodegenInput(
                sourcePath: menuBarPath,
                source: try read(repositoryRoot.appendingPathComponent(menuBarPath).path),
                outputFileName: "PastePopMenuBar.generated.swift",
                surface: .menuBar
            ),
            MNKCodegenInput(
                sourcePath: historyPath,
                source: try read(repositoryRoot.appendingPathComponent(historyPath).path),
                outputFileName: "PastePopHistoryPanel.generated.swift",
                surface: .historyPanel
            ),
            MNKCodegenInput(
                sourcePath: historyPath,
                source: try read(repositoryRoot.appendingPathComponent(historyPath).path),
                outputFileName: "PastePopSurfaceManifest.generated.swift",
                surface: .surfaceManifest
            )
        ]
    }

    private func read(_ path: String) throws -> String {
        try String(contentsOfFile: path, encoding: .utf8)
    }

    private func XCTAssertGeneratedHeader(in content: String, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(content.contains("// Generated by MacNativeKit."), file: file, line: line)
        XCTAssertTrue(content.contains("// Do not edit manually."), file: file, line: line)
        XCTAssertTrue(content.contains("// Source DSL: Examples/PastePopReference/DSL/"), file: file, line: line)
        XCTAssertTrue(content.contains("// Design Profile: pastepop.reference"), file: file, line: line)
        XCTAssertTrue(content.contains("// Generator Version: v0.3-codegen-contract"), file: file, line: line)
    }
}
