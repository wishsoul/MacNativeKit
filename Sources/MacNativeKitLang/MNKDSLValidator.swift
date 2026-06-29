import Foundation
import MacNativeKitSchema

public enum MNKDSLFindingSeverity: String, Equatable, Sendable {
    case error
    case warning
    case info
}

public struct MNKDSLValidationFinding: Equatable, Sendable {
    public let severity: MNKDSLFindingSeverity
    public let code: String
    public let message: String
    public let line: Int?
    public let column: Int?
    public let componentName: String?
    public let suggestion: String?

    public init(
        severity: MNKDSLFindingSeverity,
        code: String,
        message: String,
        line: Int? = nil,
        column: Int? = nil,
        componentName: String? = nil,
        suggestion: String? = nil
    ) {
        self.severity = severity
        self.code = code
        self.message = message
        self.line = line
        self.column = column
        self.componentName = componentName
        self.suggestion = suggestion
    }
}

public struct MNKDSLValidator {
    private let library: MNKLibrary
    private let allowedRoots: Set<String>

    public init(library: MNKLibrary, allowedRoots: Set<String> = ["AppSurface", "SettingsWindow", "MenuBar", "FloatingPanel", "SettingsScene"]) {
        self.library = library
        self.allowedRoots = allowedRoots
    }

    public func validate(_ source: String) -> [MNKDSLValidationFinding] {
        do {
            let document = try MNKParser.parse(source)
            return validate(document)
        } catch let error as MNKParseError {
            return [finding(for: error)]
        } catch {
            return [
                MNKDSLValidationFinding(
                    severity: .error,
                    code: "parse_error",
                    message: String(describing: error),
                    suggestion: "Return valid MacNativeKit DSL with one assignment per line."
                )
            ]
        }
    }

    public func validate(_ document: MNKDocument) -> [MNKDSLValidationFinding] {
        var findings: [MNKDSLValidationFinding] = []

        let rootValue = resolved(document.root, document: document, referenceStack: ["root"]) ?? document.root
        guard case let .componentCall(rootCall) = rootValue else {
            if case .reference = document.root {
                return validate(value: document.root, document: document, referenceStack: ["root"])
            }
            return [
                MNKDSLValidationFinding(
                    severity: .error,
                    code: "invalid_surface_root",
                    message: "Root must be a component call.",
                    suggestion: "Use root = AppSurface(...), SettingsWindow(...), MenuBar(...), or FloatingPanel(...)."
                )
            ]
        }

        if !allowedRoots.contains(rootCall.name) {
            findings.append(
                MNKDSLValidationFinding(
                    severity: .error,
                    code: "invalid_surface_root",
                    message: "Root component \(rootCall.name) is not an allowed surface root.",
                    componentName: rootCall.name,
                    suggestion: "Use AppSurface, SettingsWindow, MenuBar, FloatingPanel, or SettingsScene as root."
                )
            )
        }

        for assignment in document.assignments {
            findings.append(contentsOf: validate(value: assignment.value, document: document, referenceStack: [assignment.name]))
        }

        return findings
    }

    private func validate(value: MNKValue, document: MNKDocument, referenceStack: [String] = []) -> [MNKDSLValidationFinding] {
        switch value {
        case let .componentCall(call):
            return validate(call: call, document: document, referenceStack: referenceStack)
        case let .array(values):
            return values.flatMap { validate(value: $0, document: document, referenceStack: referenceStack) }
        case let .object(entries):
            return entries.values.flatMap { validate(value: $0, document: document, referenceStack: referenceStack) }
        case let .reference(name):
            if referenceStack.contains(name) {
                return [
                    MNKDSLValidationFinding(
                        severity: .error,
                        code: "cyclic_reference",
                        message: "Cyclic reference detected: \((referenceStack + [name]).joined(separator: " -> ")).",
                        suggestion: "Break the assignment cycle by replacing one reference with a concrete component call."
                    )
                ]
            }
            guard let assignment = document.assignment(named: name) else {
                return [
                    MNKDSLValidationFinding(
                        severity: .error,
                        code: "unresolved_reference",
                        message: "Unresolved reference \(name).",
                        suggestion: "Add an assignment named \(name) before or after the reference."
                    )
                ]
            }
            return validate(value: assignment.value, document: document, referenceStack: referenceStack + [name])
        default:
            return []
        }
    }

    private func validate(call: MNKComponentCall, document: MNKDocument, referenceStack: [String] = []) -> [MNKDSLValidationFinding] {
        guard let spec = library.component(named: call.name) else {
            return [
                MNKDSLValidationFinding(
                    severity: .error,
                    code: "unknown_component",
                    message: "Unknown component \(call.name).",
                    componentName: call.name,
                    suggestion: "Use only components registered in MNKLibrary."
                )
            ] + call.arguments.flatMap { validate(value: $0, document: document, referenceStack: referenceStack) }
        }

        var findings: [MNKDSLValidationFinding] = []
        let argumentTypes = call.arguments.map {
            inferredType(for: $0, document: document, referenceStack: referenceStack)
        }

        do {
            try library.validateArguments(argumentTypes, for: spec)
        } catch let error as MNKValidationError {
            findings.append(finding(for: error, componentName: call.name))
        } catch {
            findings.append(
                MNKDSLValidationFinding(
                    severity: .error,
                    code: "validation_error",
                    message: String(describing: error),
                    componentName: call.name
                )
            )
        }

        for (index, argument) in call.arguments.enumerated() {
            findings.append(contentsOf: validate(value: argument, document: document, referenceStack: referenceStack))
            if index < spec.props.count, spec.props[index].name == "action" {
                guard let resolvedValue = resolved(argument, document: document, referenceStack: referenceStack) else {
                    continue
                }
                if case let .string(actionID) = resolvedValue, !MNKDSLValidator.isValidActionID(actionID) {
                    findings.append(
                        MNKDSLValidationFinding(
                            severity: .error,
                            code: "invalid_action_id",
                            message: "Invalid action id \(actionID).",
                            componentName: call.name,
                            suggestion: "Use letters, digits, dot, hyphen, or underscore."
                        )
                    )
                }
            }
        }

        return findings
    }

    private func resolved(_ value: MNKValue, document: MNKDocument, referenceStack: [String] = []) -> MNKValue? {
        if case let .reference(name) = value {
            guard !referenceStack.contains(name), let assignment = document.assignment(named: name) else {
                return nil
            }
            return resolved(assignment.value, document: document, referenceStack: referenceStack + [name])
        }
        return value
    }

    private func inferredType(for value: MNKValue, document: MNKDocument, referenceStack: [String] = []) -> MNKValueType {
        switch value {
        case .string:
            return .string
        case .number:
            return .number
        case .boolean:
            return .boolean
        case .null:
            return .null
        case .object:
            return .object
        case let .array(values):
            guard let first = values.first else { return .array(.any) }
            return .array(inferredType(for: first, document: document, referenceStack: referenceStack))
        case let .reference(name):
            guard !referenceStack.contains(name), let assignment = document.assignment(named: name) else {
                return .any
            }
            return inferredType(for: assignment.value, document: document, referenceStack: referenceStack + [name])
        case let .componentCall(call):
            return .component(call.name)
        }
    }

    private func finding(for error: MNKParseError) -> MNKDSLValidationFinding {
        switch error {
        case .missingRoot:
            return MNKDSLValidationFinding(severity: .error, code: "missing_root", message: error.description, suggestion: "Add root = AppSurface(...) or another allowed surface root.")
        case let .duplicateAssignment(name):
            return MNKDSLValidationFinding(severity: .error, code: "duplicate_assignment", message: error.description, suggestion: "Rename or remove duplicate assignment \(name).")
        default:
            return MNKDSLValidationFinding(severity: .error, code: "parse_error", message: error.description, suggestion: "Return valid MacNativeKit DSL.")
        }
    }

    private func finding(for error: MNKValidationError, componentName: String) -> MNKDSLValidationFinding {
        switch error {
        case .unknownComponent:
            return MNKDSLValidationFinding(severity: .error, code: "unknown_component", message: error.description, componentName: componentName)
        case .invalidArgumentCount:
            return MNKDSLValidationFinding(severity: .error, code: "arity_mismatch", message: error.description, componentName: componentName, suggestion: "Use the component signature from MNKPromptGenerator.")
        case .invalidArgumentType:
            return MNKDSLValidationFinding(severity: .error, code: "type_mismatch", message: error.description, componentName: componentName, suggestion: "Pass a value matching the registered prop type.")
        }
    }

    public static func isValidActionID(_ id: String) -> Bool {
        guard !id.isEmpty else { return false }
        return id.unicodeScalars.allSatisfy { scalar in
            CharacterSet.alphanumerics.contains(scalar) || scalar == "." || scalar == "-" || scalar == "_"
        }
    }
}
