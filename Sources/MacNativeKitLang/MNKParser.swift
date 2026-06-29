public enum MNKParser {
    public static func parse(_ source: String) throws -> MNKDocument {
        let tokens = try MNKLexer.tokenize(source)
        var parser = Parser(tokens)
        return try parser.parseDocument()
    }
}

private struct Parser {
    private let tokens: [MNKToken]
    private var index: Int = 0

    init(_ tokens: [MNKToken]) {
        self.tokens = tokens
    }

    mutating func parseDocument() throws -> MNKDocument {
        var assignments: [MNKAssignment] = []
        var names = Set<String>()

        while current != .eof {
            let assignment = try parseAssignment()
            guard names.insert(assignment.name).inserted else {
                throw MNKParseError.duplicateAssignment(assignment.name)
            }
            assignments.append(assignment)
        }

        guard assignments.contains(where: { $0.name == "root" }) else {
            throw MNKParseError.missingRoot
        }

        return MNKDocument(assignments: assignments)
    }

    private mutating func parseAssignment() throws -> MNKAssignment {
        guard case let .identifier(name) = current else {
            throw MNKParseError.expectedAssignmentName(found: current.kind)
        }

        advance()
        try expect(.equals)
        let value = try parseValue()
        return MNKAssignment(name: name, value: value)
    }

    private mutating func parseValue() throws -> MNKValue {
        switch current {
        case let .string(value):
            advance()
            return .string(value)
        case let .number(value):
            advance()
            return .number(value)
        case let .boolean(value):
            advance()
            return .boolean(value)
        case .null:
            advance()
            return .null
        case .leftBracket:
            return try parseArray()
        case .leftBrace:
            return try parseObject()
        case let .identifier(name):
            if peek.kind == .leftParen {
                return try parseComponentCall()
            }
            advance()
            return .reference(name)
        default:
            throw MNKParseError.expectedToken(.identifier, found: current.kind)
        }
    }

    private mutating func parseComponentCall() throws -> MNKValue {
        guard case let .identifier(name) = current else {
            throw MNKParseError.expectedToken(.identifier, found: current.kind)
        }

        advance()
        try expect(.leftParen)
        var arguments: [MNKValue] = []

        while current.kind != .rightParen {
            guard current != .eof else {
                throw MNKParseError.expectedToken(.rightParen, found: current.kind)
            }

            arguments.append(try parseValue())

            if current.kind == .comma {
                advance()
            } else if current.kind != .rightParen {
                throw MNKParseError.expectedToken(.rightParen, found: current.kind)
            }
        }

        try expect(.rightParen)
        return .componentCall(MNKComponentCall(name: name, arguments: arguments))
    }

    private mutating func parseArray() throws -> MNKValue {
        try expect(.leftBracket)
        var elements: [MNKValue] = []

        while current.kind != .rightBracket {
            guard current != .eof else {
                throw MNKParseError.expectedToken(.rightBracket, found: current.kind)
            }

            elements.append(try parseValue())

            if current.kind == .comma {
                advance()
            } else if current.kind != .rightBracket {
                throw MNKParseError.expectedToken(.rightBracket, found: current.kind)
            }
        }

        try expect(.rightBracket)
        return .array(elements)
    }

    private mutating func parseObject() throws -> MNKValue {
        try expect(.leftBrace)
        var entries: [String: MNKValue] = [:]

        while current.kind != .rightBrace {
            guard current != .eof else {
                throw MNKParseError.expectedToken(.rightBrace, found: current.kind)
            }

            let key: String
            switch current {
            case let .identifier(name), let .string(name):
                key = name
                advance()
            default:
                throw MNKParseError.expectedToken(.identifier, found: current.kind)
            }

            try expect(.colon)
            entries[key] = try parseValue()

            if current.kind == .comma {
                advance()
            } else if current.kind != .rightBrace {
                throw MNKParseError.expectedToken(.rightBrace, found: current.kind)
            }
        }

        try expect(.rightBrace)
        return .object(entries)
    }

    private var current: MNKToken {
        guard index < tokens.count else { return .eof }
        return tokens[index]
    }

    private var peek: MNKToken {
        let nextIndex = index + 1
        guard nextIndex < tokens.count else { return .eof }
        return tokens[nextIndex]
    }

    private mutating func advance() {
        index += 1
    }

    private mutating func expect(_ kind: MNKTokenKind) throws {
        guard current.kind == kind else {
            throw MNKParseError.expectedToken(kind, found: current.kind)
        }
        advance()
    }
}
