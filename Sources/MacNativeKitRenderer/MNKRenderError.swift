import MacNativeKitLang
import MacNativeKitSchema

public enum MNKRenderError: Error, Equatable, CustomStringConvertible {
    case missingRoot
    case parse(String)
    case validation(String)
    case unresolvedReference(String)

    public var description: String {
        switch self {
        case .missingRoot:
            "Missing root assignment."
        case let .parse(message):
            "Parse error: \(message)"
        case let .validation(message):
            "Validation error: \(message)"
        case let .unresolvedReference(name):
            "Unresolved reference '\(name)'."
        }
    }
}
