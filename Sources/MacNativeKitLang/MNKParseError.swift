public enum MNKParseError: Error, Equatable, CustomStringConvertible {
    case unexpectedCharacter(Character, offset: Int)
    case unterminatedString(offset: Int)
    case invalidNumber(String, offset: Int)
    case expectedToken(MNKTokenKind, found: MNKTokenKind)
    case expectedAssignmentName(found: MNKTokenKind)
    case duplicateAssignment(String)
    case missingRoot
    case trailingToken(MNKTokenKind)

    public var description: String {
        switch self {
        case let .unexpectedCharacter(character, offset):
            "Unexpected character '\(character)' at offset \(offset)."
        case let .unterminatedString(offset):
            "Unterminated string starting at offset \(offset)."
        case let .invalidNumber(number, offset):
            "Invalid number '\(number)' at offset \(offset)."
        case let .expectedToken(expected, found):
            "Expected token \(expected), found \(found)."
        case let .expectedAssignmentName(found):
            "Expected assignment name, found \(found)."
        case let .duplicateAssignment(name):
            "Duplicate assignment '\(name)'."
        case .missingRoot:
            "MacNativeKit DSL requires a root assignment."
        case let .trailingToken(found):
            "Unexpected trailing token \(found)."
        }
    }
}
