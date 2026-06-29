import MacNativeKitLang

/// A structured diagnostic emitted by the v0.2 renderer and validator.
public struct MNKDiagnostic: Equatable, Sendable {
    public let severity: MNKDiagnosticSeverity
    public let code: String
    public let message: String
    public let line: Int?
    public let column: Int?
    public let componentName: String?
    public let suggestion: String?

    public init(
        severity: MNKDiagnosticSeverity,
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

    public init(finding: MNKDSLValidationFinding) {
        self.init(
            severity: MNKDiagnosticSeverity(rawValue: finding.severity.rawValue) ?? .error,
            code: finding.code,
            message: finding.message,
            line: finding.line,
            column: finding.column,
            componentName: finding.componentName,
            suggestion: finding.suggestion
        )
    }
}
