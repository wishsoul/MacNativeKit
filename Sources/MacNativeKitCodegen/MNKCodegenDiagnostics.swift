public struct MNKCodegenDiagnostic: Codable, Equatable, Sendable {
    public let code: String
    public let message: String

    public init(code: String, message: String) {
        self.code = code
        self.message = message
    }
}

public enum MNKCodegenError: Error, Equatable, CustomStringConvertible {
    case contractViolations([String])
    case invalidRoot(String)
    case unsupportedSurface(String)
    case unresolvedReference(String)

    public var description: String {
        switch self {
        case let .contractViolations(messages):
            return messages.joined(separator: "\n")
        case let .invalidRoot(message):
            return message
        case let .unsupportedSurface(message):
            return message
        case let .unresolvedReference(name):
            return "Unresolved reference \(name)."
        }
    }
}
