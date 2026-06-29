/// Component-level validation error used by v0.2 diagnostics.
public struct MNKComponentValidationError: Error, Equatable, Sendable, CustomStringConvertible {
    public let code: String
    public let message: String
    public let componentName: String?
    public let suggestion: String?

    public init(code: String, message: String, componentName: String? = nil, suggestion: String? = nil) {
        self.code = code
        self.message = message
        self.componentName = componentName
        self.suggestion = suggestion
    }

    public var description: String {
        message
    }
}
