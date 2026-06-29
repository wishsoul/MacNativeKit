import SwiftUI
import MacNativeKitDesign
import MacNativeKitLang
import MacNativeKitMaterial
import MacNativeKitNativeLibrary
import MacNativeKitSchema

@MainActor
public struct MNKRenderer {
    private let library: MNKLibrary

    public init(library: MNKLibrary = MNKNativeMacLibrary.settings) {
        self.library = library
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

    private func renderResolved(_ value: MNKValue, context: MNKRenderContext) throws -> MNKRenderedView {
        guard case let .componentCall(call) = value else {
            return developerError("Root must be a component call.")
        }

        guard let spec = library.component(named: call.name) else {
            return developerError("Unknown component: \(call.name)")
        }

        try validate(call: call, spec: spec)

        switch spec.rendererID {
        case "settingsScene":
            return MNKRenderedView(view: AnyView(renderSettingsScene(call)))
        case "settingsSection":
            return MNKRenderedView(view: AnyView(renderSettingsSection(call)))
        case "toggleRow":
            return MNKRenderedView(view: AnyView(renderToggleRow(call)))
        case "buttonRow":
            return MNKRenderedView(view: AnyView(renderButtonRow(call)))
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
            if ["ToggleRow", "ButtonRow", "PickerRow", "SliderRow", "TextRow", "FooterText"].contains(call.name) {
                return MNKValueType.component("SettingsRow")
            }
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
        HStack(alignment: .center, spacing: MNKSpacing.lg) {
            MNKRowLabel(title: call.arguments[0].stringValue, description: call.arguments[1].optionalStringValue)
            Spacer()
            Button(call.arguments[2].stringValue) {}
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
