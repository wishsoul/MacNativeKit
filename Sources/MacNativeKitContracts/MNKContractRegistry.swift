public struct MNKContractRegistry: Equatable, Sendable {
    public let contracts: [MNKComponentContract]

    private let contractsByName: [String: MNKComponentContract]

    public init(contracts: [MNKComponentContract]) {
        self.contracts = contracts
        contractsByName = Dictionary(uniqueKeysWithValues: contracts.map { ($0.componentName, $0) })
    }

    public func contract(named name: String) -> MNKComponentContract? {
        contractsByName[name]
    }

    public static let v03 = MNKContractRegistry(contracts: MNKV03Contracts.all)
}

private enum MNKV03Contracts {
    static let all: [MNKComponentContract] = [
        contract(
            "SettingsWindow",
            family: "SettingsSurface",
            children: ["SettingsTab"],
            required: ["title", "tabs"],
            mapping: .init(framework: "SwiftUI", control: "NavigationSplitView", shellRole: "settingsWindow"),
            scope: "profile.surfaces.settingsWindow",
            forbidden: ["manual HStack/VStack-based sidebar shell", "manual NavigationSplitView layout outside generated output"],
            template: "settingsWindow"
        ),
        contract(
            "SettingsSidebar",
            family: "SettingsSurface",
            children: ["SettingsTab"],
            required: ["selection", "tabs"],
            mapping: .init(framework: "SwiftUI", control: "List(selection:)"),
            scope: "profile.layout.settingsSidebarWidth",
            forbidden: ["manual sidebar rows with custom backgrounds", "custom selection chrome"],
            template: "settingsSidebar"
        ),
        contract(
            "SettingsTab",
            family: "SettingsNavigation",
            children: ["SettingsPage"],
            required: ["id", "title", "systemImage", "pages"],
            mapping: .init(framework: "SwiftUI", control: "Label"),
            scope: "profile.icons.settingsDefault",
            forbidden: ["custom sidebar glyph layout"],
            template: "settingsTab"
        ),
        contract(
            "SettingsPage",
            family: "SettingsContent",
            children: ["SettingsSection"],
            required: ["title", "sections"],
            mapping: .init(framework: "SwiftUI", control: "Form"),
            scope: "profile.spacing.settingsContentPadding",
            forbidden: ["manual VStack page layout", "manual List layout"],
            template: "settingsPage"
        ),
        contract(
            "SettingsScene",
            family: "SettingsContent",
            children: ["SettingsSection"],
            required: ["sections"],
            mapping: .init(framework: "SwiftUI", control: "Form"),
            scope: "profile.spacing.settingsContentPadding",
            forbidden: ["direct settings page implementation"],
            template: "settingsScene"
        ),
        contract(
            "SettingsSection",
            family: "SettingsContent",
            children: ["SettingsRow"],
            required: ["title", "rows"],
            mapping: .init(framework: "SwiftUI", control: "Section"),
            scope: "profile.spacing.settingsSectionSpacing",
            forbidden: ["web-style cards", "RoundedRectangle section background"],
            template: "settingsSection"
        ),
        contract(
            "ToggleRow",
            family: "SettingsRow",
            required: ["title", "description", "value"],
            mapping: .init(framework: "SwiftUI", control: "Toggle"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom switch", "scaleEffect", "custom capsule", "custom knob"],
            template: "toggleRow"
        ),
        contract(
            "PickerRow",
            family: "SettingsRow",
            required: ["title", "description", "options", "selected"],
            mapping: .init(framework: "SwiftUI", control: "Picker"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom dropdown", "custom segmented clone"],
            template: "pickerRow"
        ),
        contract(
            "SliderRow",
            family: "SettingsRow",
            required: ["title", "description", "value"],
            mapping: .init(framework: "SwiftUI", control: "Slider"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom track", "custom thumb"],
            template: "sliderRow"
        ),
        contract(
            "TextFieldRow",
            family: "SettingsRow",
            required: ["title", "description", "text"],
            mapping: .init(framework: "SwiftUI", control: "TextField"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom input chrome", "manual focus ring"],
            template: "textFieldRow"
        ),
        contract(
            "TextRow",
            family: "SettingsRow",
            required: ["title"],
            optional: ["description"],
            mapping: .init(framework: "SwiftUI", control: "Text"),
            scope: "profile.typography.settingsLabel",
            forbidden: ["raw font sizes", "raw colors"],
            template: "textRow"
        ),
        contract(
            "ButtonRow",
            family: "SettingsRow",
            required: ["title", "description", "buttonTitle"],
            optional: ["action"],
            mapping: .init(framework: "SwiftUI", control: "Button"),
            scope: "profile.controls.buttonMinHeight",
            forbidden: ["custom button capsule", "fake native button"],
            template: "buttonRow"
        ),
        contract(
            "FooterText",
            family: "SettingsRow",
            required: ["text"],
            mapping: .init(framework: "SwiftUI", control: "Text"),
            scope: "profile.typography.settingsFootnote",
            forbidden: ["raw opacity", "raw colors"],
            template: "footerText"
        ),
        contract(
            "MenuBar",
            family: "MenuSurface",
            children: ["MenuBarItem"],
            required: ["title", "systemImage", "items"],
            mapping: .init(framework: "AppKit", control: "NSStatusItem", shellRole: "menuBar"),
            scope: "profile.surfaces.menuBar",
            forbidden: ["direct NSStatusItem usage outside shell"],
            template: "menuBar"
        ),
        contract(
            "MenuItem",
            family: "MenuBarItem",
            required: ["title", "action"],
            mapping: .init(framework: "SwiftUI", control: "Button"),
            scope: "profile.typography.settingsLabel",
            forbidden: ["direct menu content state mutation"],
            template: "menuItem"
        ),
        contract(
            "MenuSeparator",
            family: "MenuBarItem",
            mapping: .init(framework: "SwiftUI", control: "Divider"),
            scope: "profile.surfaces.menuBar",
            forbidden: ["custom separator drawing"],
            template: "menuSeparator"
        ),
        contract(
            "MenuVersion",
            family: "MenuBarItem",
            required: ["text"],
            mapping: .init(framework: "SwiftUI", control: "Text"),
            scope: "profile.typography.settingsFootnote",
            forbidden: ["raw opacity", "raw colors"],
            template: "menuVersion"
        ),
        contract(
            "MenuToggle",
            family: "MenuBarItem",
            required: ["title", "value", "action"],
            mapping: .init(framework: "SwiftUI", control: "Toggle"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom switch", "custom knob"],
            template: "menuToggle"
        ),
        contract(
            "FloatingPanel",
            family: "PanelSurface",
            children: ["FloatingPanelContent"],
            required: ["id", "title", "position", "behavior", "content"],
            mapping: .init(framework: "AppKit", control: "NSPanel", shellRole: "floatingPanel"),
            scope: "profile.surfaces.floatingPanel",
            forbidden: ["direct NSPanel usage outside shell", "custom glass"],
            template: "floatingPanel"
        ),
        contract(
            "SearchField",
            family: "FloatingPanelContent",
            required: ["placeholder", "action"],
            mapping: .init(framework: "SwiftUI", control: "TextField"),
            scope: "profile.controls.settingsRowHeight",
            forbidden: ["custom search field chrome"],
            template: "searchField"
        ),
        contract(
            "HistoryList",
            family: "FloatingPanelContent",
            children: ["HistoryItem"],
            required: ["items"],
            mapping: .init(framework: "SwiftUI", control: "List"),
            scope: "profile.layout.floatingPanelWidth",
            forbidden: ["manual List layout", "web-style cards"],
            template: "historyList"
        ),
        contract(
            "HistoryItem",
            family: "HistoryItem",
            required: ["title"],
            optional: ["subtitle", "source"],
            mapping: .init(framework: "SwiftUI", control: "Label"),
            scope: "profile.typography.settingsLabel",
            forbidden: ["clipboard content exposure in menu bar", "custom row cards"],
            template: "historyItem"
        ),
        contract(
            "EmptyState",
            family: "FloatingPanelContent",
            required: ["title"],
            optional: ["description"],
            mapping: .init(framework: "SwiftUI", control: "ContentUnavailableView"),
            scope: "profile.typography.settingsLabel",
            forbidden: ["decorative illustrations as state"],
            template: "emptyState"
        ),
        contract(
            "PermissionState",
            family: "FloatingPanelContent",
            required: ["title", "description", "action"],
            mapping: .init(framework: "SwiftUI", control: "ContentUnavailableView"),
            scope: "profile.typography.settingsLabel",
            forbidden: ["direct system permission mutation"],
            template: "permissionState"
        ),
        contract(
            "PanelFooter",
            family: "FloatingPanelContent",
            required: ["text"],
            mapping: .init(framework: "SwiftUI", control: "Text"),
            scope: "profile.typography.settingsFootnote",
            forbidden: ["raw opacity", "raw colors"],
            template: "panelFooter"
        ),
        contract(
            "HotKeyRecorderRow",
            family: "SettingsRow",
            required: ["title", "description", "value", "action"],
            mapping: .init(framework: "SwiftUI", control: "Button"),
            scope: "profile.controls.buttonMinHeight",
            forbidden: ["real global hotkey registration in examples", "third-party hotkey package"],
            template: "hotKeyRecorderRow"
        ),
        contract(
            "AppSurface",
            family: "AppSurface",
            children: ["SettingsWindow", "MenuBar", "FloatingPanel"],
            required: ["settings", "menuBar", "panels"],
            mapping: .init(framework: "MacNativeKit", control: "MNKSurfaceManifest"),
            scope: "profile.surfaces.settingsWindow",
            forbidden: ["direct AppKit shell object creation"],
            template: "appSurface"
        )
    ]

    private static func contract(
        _ name: String,
        family: String,
        children: [String] = [],
        required: [String] = [],
        optional: [String] = [],
        mapping: MNKNativeControlMapping,
        scope: String,
        forbidden: [String],
        template: String
    ) -> MNKComponentContract {
        MNKComponentContract(
            componentName: name,
            componentFamily: family,
            allowedChildren: children,
            requiredProps: required,
            optionalProps: optional,
            nativeControlMapping: mapping,
            designTokenScope: scope,
            forbiddenCustomizations: forbidden,
            codegenTemplate: MNKCodegenTemplate(name: template, outputRole: "source"),
            runtimePreviewRenderer: "MNKPreviewRenderer.\(template)",
            diagnostics: [
                MNKContractDiagnosticSpec(code: "\(name).contract", message: "\(name) must follow its native control contract.")
            ],
            fixturePath: fixturePath(for: name)
        )
    }

    private static func fixturePath(for componentName: String) -> String {
        switch componentName {
        case "MenuBar", "MenuItem", "MenuSeparator", "MenuVersion", "MenuToggle":
            return "Examples/PastePopReference/DSL/PastePopMenuBar.dsl"
        case "FloatingPanel", "SearchField", "HistoryList", "HistoryItem", "EmptyState", "PermissionState", "PanelFooter":
            return "Examples/PastePopReference/DSL/PastePopHistoryPanel.dsl"
        default:
            return "Examples/PastePopReference/DSL/PastePopSettings.dsl"
        }
    }
}
