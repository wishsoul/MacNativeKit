import SwiftUI
import MacNativeKitDesign
import MacNativeKitLang
import MacNativeKitMaterial
import MacNativeKitNativeLibrary
import MacNativeKitSchema

@MainActor
public struct MNKRenderer {
    private let library: MNKLibrary
    private let actionRegistry: MNKActionRegistry

    public init(library: MNKLibrary = MNKNativeMacLibrary.settings, actionRegistry: MNKActionRegistry = MNKActionRegistry()) {
        self.library = library
        self.actionRegistry = actionRegistry
    }

    public func render(_ source: String) -> Result<MNKRenderedView, MNKRenderError> {
        do {
            let document = try MNKParser.parse(source)
            let context = MNKRenderContext(library: library, document: document)
            let root = try context.resolve(document.root)
            return .success(try renderResolved(root, context: context))
        } catch MNKParseError.missingRoot {
            return .failure(.missingRoot)
        } catch let error as MNKRenderError {
            if case .validation = error {
                return .success(developerError(error.description))
            }
            return .failure(error)
        } catch let error as MNKParseError {
            return .failure(.parse(error.description))
        } catch {
            return .failure(.validation(String(describing: error)))
        }
    }

    public func renderOutput(_ source: String) -> MNKRenderOutput {
        let diagnostics = MNKDSLValidator(library: library)
            .validate(source)
            .map(MNKDiagnostic.init(finding:))

        do {
            let document = try MNKParser.parse(source)
            let context = MNKRenderContext(library: library, document: document, actionRegistry: actionRegistry)
            let root = try context.resolve(document.root)

            guard case let .componentCall(rootCall) = root else {
                return MNKRenderOutput(
                    rootView: developerErrorView("Root must be a component call."),
                    diagnostics: diagnostics
                )
            }

            if let firstError = diagnostics.first(where: { $0.severity == .error }) {
                return MNKRenderOutput(
                    rootView: developerErrorView(firstError.message),
                    diagnostics: diagnostics
                )
            }

            var output = MNKRenderOutput(diagnostics: diagnostics)
            switch rootCall.name {
            case "AppSurface":
                output = renderAppSurfaceOutput(rootCall, context: context, diagnostics: diagnostics)
            case "SettingsWindow":
                output.rootView = AnyView(renderSettingsWindow(rootCall))
                output.surfaces = [settingsWindowSurface(rootCall)]
            case "MenuBar":
                output.rootView = AnyView(renderMenuBarPreview(rootCall))
                output.surfaces = [menuBarSurface(rootCall)]
            case "FloatingPanel":
                output.rootView = AnyView(renderFloatingPanelPreview(rootCall))
                output.surfaces = [floatingPanelSurface(rootCall)]
            case "SettingsScene":
                output.rootView = AnyView(renderSettingsScene(rootCall))
            default:
                output.rootView = developerErrorView("Unsupported root component: \(rootCall.name)")
            }
            return output
        } catch {
            let fallbackDiagnostics = diagnostics.isEmpty ? [
                MNKDiagnostic(severity: .error, code: "parse_error", message: String(describing: error), suggestion: "Return valid MacNativeKit DSL.")
            ] : diagnostics
            return MNKRenderOutput(rootView: developerErrorView(String(describing: error)), diagnostics: fallbackDiagnostics)
        }
    }

    private func renderResolved(_ value: MNKValue, context: MNKRenderContext) throws -> MNKRenderedView {
        guard case let .componentCall(call) = value else {
            return developerError("Root must be a component call.")
        }

        guard let spec = library.component(named: call.name) else {
            return developerError("Unknown component: \(call.name)")
        }

        try validate(call: call, spec: spec)

        switch spec.rendererID {
        case "settingsWindow":
            return MNKRenderedView(view: AnyView(renderSettingsWindow(call)))
        case "settingsScene":
            return MNKRenderedView(view: AnyView(renderSettingsScene(call)))
        case "settingsSection":
            return MNKRenderedView(view: AnyView(renderSettingsSection(call)))
        case "toggleRow":
            return MNKRenderedView(view: AnyView(renderToggleRow(call)))
        case "buttonRow":
            return MNKRenderedView(view: AnyView(renderButtonRow(call)))
        case "hotKeyRecorderRow":
            return MNKRenderedView(view: AnyView(renderHotKeyRecorderRow(call)))
        case "menuBar":
            return MNKRenderedView(view: AnyView(renderMenuBarPreview(call)))
        case "floatingPanel":
            return MNKRenderedView(view: AnyView(renderFloatingPanelPreview(call)))
        case "pickerRow":
            return MNKRenderedView(view: AnyView(renderPickerRow(call)))
        case "sliderRow":
            return MNKRenderedView(view: AnyView(renderSliderRow(call)))
        case "textRow":
            return MNKRenderedView(view: AnyView(renderTextRow(call)))
        case "footerText":
            return MNKRenderedView(view: AnyView(renderFooterText(call)))
        default:
            return developerError("No renderer registered for \(call.name).")
        }
    }

    private func renderNested(_ value: MNKValue) -> AnyView {
        do {
            let context = MNKRenderContext(library: library, document: MNKDocument(assignments: [MNKAssignment(name: "root", value: value)]))
            return try renderResolved(value, context: context).erased
        } catch {
            return developerErrorView(String(describing: error))
        }
    }

    private func validate(call: MNKComponentCall, spec: MNKComponentSpec) throws {
        let actualTypes = call.arguments.map { inferredType(for: $0) }
        do {
            try library.validateArguments(actualTypes, for: spec)
        } catch let error as MNKValidationError {
            throw MNKRenderError.validation(error.description)
        }
    }

    private func inferredType(for value: MNKValue) -> MNKValueType {
        switch value {
        case .string:
            return MNKValueType.string
        case .number:
            return MNKValueType.number
        case .boolean:
            return MNKValueType.boolean
        case .null:
            return MNKValueType.null
        case .object:
            return MNKValueType.object
        case let .array(values):
            guard let first = values.first else { return MNKValueType.array(.any) }
            return MNKValueType.array(inferredType(for: first))
        case .reference:
            return MNKValueType.any
        case let .componentCall(call):
            return MNKValueType.component(call.name)
        }
    }

    private func developerError(_ message: String) -> MNKRenderedView {
        MNKRenderedView(isDeveloperError: true, view: developerErrorView(message))
    }

    private func developerErrorView(_ message: String) -> AnyView {
        AnyView(
            Text(message)
                .font(.footnote)
                .foregroundStyle(.red)
                .padding(MNKSpacing.md)
        )
    }
}

private extension MNKRenderedView {
    var erased: AnyView {
        AnyView(self)
    }
}

private extension MNKRenderer {
    func settingsWindowSurface(_ call: MNKComponentCall) -> MNKSurfaceManifest {
        .settingsWindow(
            MNKSettingsWindowManifest(
                title: call.arguments[0].stringValue,
                tabs: settingsTabCalls(from: call).map {
                    MNKSettingsTabManifest(
                        id: $0.arguments[0].stringValue,
                        title: $0.arguments[1].stringValue,
                        systemImage: $0.arguments[2].stringValue
                    )
                }
            )
        )
    }

    func menuBarSurface(_ call: MNKComponentCall) -> MNKSurfaceManifest {
        .menuBar(
            MNKMenuBarManifest(
                title: call.arguments[0].stringValue,
                systemImage: call.arguments[1].stringValue,
                items: menuBarItems(from: call)
            )
        )
    }

    func floatingPanelSurface(_ call: MNKComponentCall) -> MNKSurfaceManifest {
        .floatingPanel(
            MNKFloatingPanelManifest(
                id: call.arguments[0].stringValue,
                title: call.arguments[1].stringValue,
                position: call.arguments[2].stringValue,
                behavior: call.arguments[3].stringValue,
                content: floatingPanelContent(from: call)
            )
        )
    }

    func settingsWindowModel(_ call: MNKComponentCall) -> MNKSettingsWindowModel {
        MNKSettingsWindowModel(
            title: call.arguments[0].stringValue,
            tabs: settingsTabCalls(from: call).map(settingsTabModel)
        )
    }

    func settingsTabModel(_ call: MNKComponentCall) -> MNKSettingsTabModel {
        let pages: [MNKSettingsPageModel]
        if case let .array(pageValues) = call.arguments[3] {
            pages = pageValues.compactMap {
                guard case let .componentCall(pageCall) = $0 else { return nil }
                return settingsPageModel(pageCall)
            }
        } else {
            pages = []
        }

        return MNKSettingsTabModel(
            id: call.arguments[0].stringValue,
            title: call.arguments[1].stringValue,
            systemImage: call.arguments[2].stringValue,
            pages: pages
        )
    }

    func settingsPageModel(_ call: MNKComponentCall) -> MNKSettingsPageModel {
        let sectionViews: [AnyView]
        if case let .array(sectionValues) = call.arguments[1] {
            sectionViews = sectionValues.compactMap {
                guard case let .componentCall(sectionCall) = $0 else { return nil }
                return AnyView(renderSettingsSection(sectionCall))
            }
        } else {
            sectionViews = []
        }

        return MNKSettingsPageModel(title: call.arguments[0].stringValue, sectionViews: sectionViews)
    }

    func settingsTabCalls(from call: MNKComponentCall) -> [MNKComponentCall] {
        guard call.arguments.count > 1, case let .array(tabValues) = call.arguments[1] else { return [] }
        return tabValues.compactMap {
            guard case let .componentCall(tabCall) = $0 else { return nil }
            return tabCall
        }
    }

    func menuBarItems(from call: MNKComponentCall) -> [MNKMenuBarItemManifest] {
        guard call.arguments.count > 2, case let .array(items) = call.arguments[2] else { return [] }
        return items.compactMap { itemValue in
            guard case let .componentCall(itemCall) = itemValue else { return nil }
            switch itemCall.name {
            case "MenuItem":
                return .item(title: itemCall.arguments[0].stringValue, action: itemCall.arguments[1].stringValue)
            case "MenuSeparator":
                return .separator
            case "MenuVersion":
                return .version(text: itemCall.arguments[0].stringValue)
            case "MenuToggle":
                return .toggle(title: itemCall.arguments[0].stringValue, value: itemCall.arguments[1].boolValue, action: itemCall.arguments[2].stringValue)
            default:
                return nil
            }
        }
    }

    func floatingPanelContent(from call: MNKComponentCall) -> [MNKFloatingPanelContentManifest] {
        guard call.arguments.count > 4, case let .array(content) = call.arguments[4] else { return [] }
        return content.compactMap { contentValue in
            guard case let .componentCall(contentCall) = contentValue else { return nil }
            switch contentCall.name {
            case "SearchField":
                return .searchField(placeholder: contentCall.arguments[0].stringValue, action: contentCall.arguments[1].stringValue)
            case "HistoryList":
                return .historyList(items: historyItems(from: contentCall))
            case "EmptyState":
                return .emptyState(title: contentCall.arguments[0].stringValue, description: contentCall.arguments.count > 1 ? contentCall.arguments[1].optionalStringValue : nil)
            case "PanelFooter":
                return .footer(text: contentCall.arguments[0].stringValue)
            default:
                return nil
            }
        }
    }

    func historyItems(from call: MNKComponentCall) -> [MNKHistoryItemManifest] {
        guard case let .array(items) = call.arguments[0] else { return [] }
        return items.compactMap { itemValue in
            guard case let .componentCall(itemCall) = itemValue else { return nil }
            return MNKHistoryItemManifest(
                title: itemCall.arguments[0].stringValue,
                subtitle: itemCall.arguments.count > 1 ? itemCall.arguments[1].optionalStringValue : nil,
                source: itemCall.arguments.count > 2 ? itemCall.arguments[2].optionalStringValue : nil
            )
        }
    }

    func renderAppSurfaceOutput(_ call: MNKComponentCall, context: MNKRenderContext, diagnostics: [MNKDiagnostic]) -> MNKRenderOutput {
        guard call.arguments.count >= 3 else {
            return MNKRenderOutput(rootView: developerErrorView("AppSurface requires settings, menuBar, and panels."), diagnostics: diagnostics)
        }

        var surfaces: [MNKSurfaceManifest] = []
        var rootView: AnyView?

        if case let .componentCall(settingsCall) = call.arguments[0] {
            surfaces.append(settingsWindowSurface(settingsCall))
            rootView = AnyView(renderSettingsWindow(settingsCall))
        }

        if case let .componentCall(menuCall) = call.arguments[1] {
            surfaces.append(menuBarSurface(menuCall))
        }

        if case let .array(panelValues) = call.arguments[2] {
            for panelValue in panelValues {
                if case let .componentCall(panelCall) = panelValue {
                    surfaces.append(floatingPanelSurface(panelCall))
                }
            }
        }

        if rootView == nil {
            rootView = AnyView(renderAppSurfacePreview(surfaces: surfaces))
        }

        return MNKRenderOutput(rootView: rootView, surfaces: surfaces, diagnostics: diagnostics)
    }

    func renderAppSurfacePreview(surfaces: [MNKSurfaceManifest]) -> some View {
        VStack(alignment: .leading, spacing: MNKSpacing.md) {
            Text("MacNativeKit Surface Preview")
                .font(MNKTypography.settingsTitle)
            ForEach(Array(surfaces.enumerated()), id: \.offset) { _, surface in
                Text(surface.previewTitle)
                    .font(MNKTypography.settingsRowLabel)
            }
        }
        .padding(MNKSpacing.page)
    }

    func renderSettingsWindow(_ call: MNKComponentCall) -> some View {
        MNKSettingsWindowPreview(model: settingsWindowModel(call))
            .mnkWindowMaterial()
    }

    func renderSettingsScene(_ call: MNKComponentCall) -> some View {
        VStack(alignment: .leading, spacing: MNKSpacing.section) {
            if case let .array(sections) = call.arguments[0] {
                ForEach(Array(sections.enumerated()), id: \.offset) { _, section in
                    renderNested(section)
                }
            }
        }
        .frame(minWidth: MNKLayoutMetrics.settingsContentMinWidth, idealWidth: MNKLayoutMetrics.settingsContentIdealWidth, alignment: .topLeading)
        .padding(MNKSpacing.page)
        .mnkWindowMaterial()
    }

    func renderSettingsSection(_ call: MNKComponentCall) -> some View {
        VStack(alignment: .leading, spacing: MNKSpacing.sm) {
            Text(call.arguments[0].stringValue)
                .font(MNKTypography.settingsSectionTitle)

            if case let .array(rows) = call.arguments[1] {
                VStack(alignment: .leading, spacing: MNKSpacing.xs) {
                    ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                        renderNested(row)
                    }
                }
            }
        }
    }

    func renderToggleRow(_ call: MNKComponentCall) -> some View {
        HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Toggle("", isOn: .constant(call.arguments[2].boolValue))
                .labelsHidden()
                .frame(minWidth: MNKControlMetrics.rowControlMinWidth, alignment: .trailing)
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderButtonRow(_ call: MNKComponentCall) -> some View {
        let action = call.arguments.count > 3 ? call.arguments[3].optionalStringValue : nil
        return HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Button(call.arguments[2].stringValue) {
                if let action {
                    actionRegistry.perform(action)
                }
            }
                .frame(minHeight: MNKControlMetrics.buttonMinHeight)
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderPickerRow(_ call: MNKComponentCall) -> some View {
        let options = call.arguments[2].stringArrayValue
        let selected = call.arguments[3].stringValue

        return HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Picker("", selection: .constant(selected)) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            .labelsHidden()
            .frame(minWidth: MNKControlMetrics.rowControlMinWidth, alignment: .trailing)
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderSliderRow(_ call: MNKComponentCall) -> some View {
        HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Slider(value: .constant(call.arguments[2].numberValue), in: 0...100)
                .frame(minWidth: MNKControlMetrics.rowControlMinWidth)
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderTextRow(_ call: MNKComponentCall) -> some View {
        HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments.count > 1 ? call.arguments[1].optionalStringValue : nil)
            Spacer()
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderFooterText(_ call: MNKComponentCall) -> some View {
        Text(call.arguments[0].stringValue)
            .font(MNKTypography.footnote)
            .foregroundStyle(.secondary)
    }

    func renderHotKeyRecorderRow(_ call: MNKComponentCall) -> some View {
        HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Button(call.arguments[2].stringValue) {
                actionRegistry.perform(call.arguments[3].stringValue)
            }
            .frame(minHeight: MNKControlMetrics.buttonMinHeight)
            .help("Placeholder hotkey recorder. TODO: connect a real HotKey runtime in v0.3/v0.4.")
        }
        .frame(minHeight: MNKLayoutMetrics.rowHeight)
    }

    func renderMenuBarPreview(_ call: MNKComponentCall) -> some View {
        VStack(alignment: .leading, spacing: MNKSpacing.sm) {
            Label(call.arguments[0].stringValue, systemImage: call.arguments[1].stringValue)
                .font(MNKTypography.settingsSectionTitle)
            Text("MenuBar manifest preview")
                .font(MNKTypography.footnote)
                .foregroundStyle(.secondary)
            ForEach(Array(menuBarItems(from: call).enumerated()), id: \.offset) { _, item in
                Text(item.previewTitle)
                    .font(MNKTypography.settingsRowLabel)
            }
        }
        .padding(MNKSpacing.lg)
    }

    func renderFloatingPanelPreview(_ call: MNKComponentCall) -> some View {
        VStack(alignment: .leading, spacing: MNKSpacing.md) {
            Text(call.arguments[1].stringValue)
                .font(MNKTypography.settingsTitle)
            Text("FloatingPanel manifest preview")
                .font(MNKTypography.footnote)
                .foregroundStyle(.secondary)
            ForEach(Array(floatingPanelContent(from: call).enumerated()), id: \.offset) { _, item in
                Text(item.previewTitle)
                    .font(MNKTypography.settingsRowLabel)
            }
        }
        .padding(MNKSpacing.lg)
        .mnkFloatingPanelMaterial()
    }
}

private struct MNKSettingsWindowModel {
    let title: String
    let tabs: [MNKSettingsTabModel]
}

private struct MNKSettingsTabModel: Identifiable {
    let id: String
    let title: String
    let systemImage: String
    let pages: [MNKSettingsPageModel]
}

private struct MNKSettingsPageModel {
    let title: String
    let sectionViews: [AnyView]
}

private struct MNKSettingsWindowPreview: View {
    let model: MNKSettingsWindowModel
    @State private var selection: String

    init(model: MNKSettingsWindowModel) {
        self.model = model
        _selection = State(initialValue: model.tabs.first?.id ?? "")
    }

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                ForEach(model.tabs) { tab in
                    Label(tab.title, systemImage: tab.systemImage)
                        .tag(tab.id)
                }
            }
            .listStyle(.sidebar)
            .frame(
                minWidth: MNKLayoutMetrics.settingsSidebarMinWidth,
                idealWidth: MNKLayoutMetrics.settingsSidebarIdealWidth,
                maxWidth: MNKLayoutMetrics.settingsSidebarMaxWidth
            )
        } detail: {
            if let selected = model.tabs.first(where: { $0.id == selection }) ?? model.tabs.first {
                ScrollView {
                    VStack(alignment: .leading, spacing: MNKSpacing.section) {
                        ForEach(Array(selected.pages.enumerated()), id: \.offset) { _, page in
                            VStack(alignment: .leading, spacing: MNKSpacing.lg) {
                                Text(page.title)
                                    .font(MNKTypography.settingsTitle)
                                ForEach(Array(page.sectionViews.enumerated()), id: \.offset) { _, section in
                                    section
                                }
                            }
                        }
                    }
                    .padding(MNKSpacing.page)
                    .frame(minWidth: MNKLayoutMetrics.settingsContentMinWidth, alignment: .topLeading)
                }
            } else {
                Text(model.title)
                    .font(MNKTypography.settingsTitle)
                    .padding(MNKSpacing.page)
            }
        }
    }
}

private struct MNKRowLabel: View {
    let title: String
    let description: String?

    var body: some View {
        VStack(alignment: .leading, spacing: MNKSpacing.xxs) {
            Text(title)
                .font(MNKTypography.settingsRowLabel)

            if let description, !description.isEmpty {
                Text(description)
                    .font(MNKTypography.settingsRowDescription)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private extension MNKSurfaceManifest {
    var previewTitle: String {
        switch self {
        case let .settingsWindow(manifest):
            return "SettingsWindow: \(manifest.title)"
        case let .menuBar(manifest):
            return "MenuBar: \(manifest.title)"
        case let .floatingPanel(manifest):
            return "FloatingPanel: \(manifest.title)"
        }
    }
}

private extension MNKMenuBarItemManifest {
    var previewTitle: String {
        switch self {
        case let .item(title, action):
            return "\(title) -> \(action)"
        case .separator:
            return "Separator"
        case let .version(text):
            return text
        case let .toggle(title, value, action):
            return "\(title): \(value) -> \(action)"
        }
    }
}

private extension MNKFloatingPanelContentManifest {
    var previewTitle: String {
        switch self {
        case let .searchField(placeholder, action):
            return "SearchField: \(placeholder) -> \(action)"
        case let .historyList(items):
            return "HistoryList: \(items.count) items"
        case let .emptyState(title, _):
            return "EmptyState: \(title)"
        case let .footer(text):
            return "Footer: \(text)"
        }
    }
}

private extension MNKValue {
    var stringValue: String {
        guard case let .string(value) = self else { return "" }
        return value
    }

    var optionalStringValue: String? {
        switch self {
        case .null:
            nil
        case let .string(value):
            value
        default:
            nil
        }
    }

    var boolValue: Bool {
        guard case let .boolean(value) = self else { return false }
        return value
    }

    var numberValue: Double {
        guard case let .number(value) = self else { return 0 }
        return value
    }

    var stringArrayValue: [String] {
        guard case let .array(values) = self else { return [] }
        return values.compactMap {
            guard case let .string(value) = $0 else { return nil }
            return value
        }
    }
}
