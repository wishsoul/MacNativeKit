public enum MNKToken: Equatable, Sendable {
    case identifier(String)
    case string(String)
    case number(Double)
    case boolean(Bool)
    case null
    case equals
    case comma
    case colon
    case leftParen
    case rightParen
    case leftBracket
    case rightBracket
    case leftBrace
    case rightBrace
    case eof
}

public enum MNKTokenKind: Equatable, Sendable, CustomStringConvertible {
    case identifier
    case string
    case number
    case boolean
    case null
    case equals
    case comma
    case colon
    case leftParen
    case rightParen
    case leftBracket
    case rightBracket
    case leftBrace
    case rightBrace
    case eof

    public var description: String {
        switch self {
        case .identifier: "identifier"
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .null: "null"
        case .equals: "="
        case .comma: ","
        case .colon: ":"
        case .leftParen: "("
        case .rightParen: ")"
        case .leftBracket: "["
        case .rightBracket: "]"
        case .leftBrace: "{"
        case .rightBrace: "}"
        case .eof: "end of input"
        }
    }
}

public extension MNKToken {
    var kind: MNKTokenKind {
        switch self {
        case .identifier: .identifier
        case .string: .string
        case .number: .number
        case .boolean: .boolean
        case .null: .null
        case .equals: .equals
        case .comma: .comma
        case .colon: .colon
        case .leftParen: .leftParen
        case .rightParen: .rightParen
        case .leftBracket: .leftBracket
        case .rightBracket: .rightBracket
        case .leftBrace: .leftBrace
        case .rightBrace: .rightBrace
        case .eof: .eof
        }
    }
}
