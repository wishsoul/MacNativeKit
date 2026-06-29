import Foundation

public enum MNKLexer {
    public static func tokenize(_ source: String) throws -> [MNKToken] {
        var lexer = Lexer(source)
        return try lexer.tokenize()
    }
}

private struct Lexer {
    private let characters: [Character]
    private var index: Int = 0

    init(_ source: String) {
        characters = Array(source)
    }

    mutating func tokenize() throws -> [MNKToken] {
        var tokens: [MNKToken] = []

        while let character = current {
            if character.isWhitespace {
                advance()
                continue
            }

            switch character {
            case "=":
                tokens.append(.equals)
                advance()
            case ",":
                tokens.append(.comma)
                advance()
            case ":":
                tokens.append(.colon)
                advance()
            case "(":
                tokens.append(.leftParen)
                advance()
            case ")":
                tokens.append(.rightParen)
                advance()
            case "[":
                tokens.append(.leftBracket)
                advance()
            case "]":
                tokens.append(.rightBracket)
                advance()
            case "{":
                tokens.append(.leftBrace)
                advance()
            case "}":
                tokens.append(.rightBrace)
                advance()
            case "\"":
                tokens.append(.string(try readString()))
            case "-", "0"..."9":
                tokens.append(.number(try readNumber()))
            default:
                if character.isIdentifierStart {
                    tokens.append(readIdentifier())
                } else {
                    throw MNKParseError.unexpectedCharacter(character, offset: index)
                }
            }
        }

        tokens.append(.eof)
        return tokens
    }

    private var current: Character? {
        guard index < characters.count else { return nil }
        return characters[index]
    }

    private mutating func advance() {
        index += 1
    }

    private mutating func readString() throws -> String {
        let start = index
        advance()
        var value = ""

        while let character = current {
            if character == "\"" {
                advance()
                return value
            }

            if character == "\\" {
                advance()
                guard let escaped = current else {
                    throw MNKParseError.unterminatedString(offset: start)
                }

                switch escaped {
                case "\"": value.append("\"")
                case "\\": value.append("\\")
                case "n": value.append("\n")
                case "t": value.append("\t")
                default: value.append(escaped)
                }
                advance()
                continue
            }

            value.append(character)
            advance()
        }

        throw MNKParseError.unterminatedString(offset: start)
    }

    private mutating func readNumber() throws -> Double {
        let start = index
        var text = ""

        if current == "-" {
            text.append("-")
            advance()
        }

        var hasDecimal = false
        while let character = current {
            if character == "." {
                if hasDecimal { break }
                hasDecimal = true
                text.append(character)
                advance()
                continue
            }

            guard character.isNumber else { break }
            text.append(character)
            advance()
        }

        guard let value = Double(text) else {
            throw MNKParseError.invalidNumber(text, offset: start)
        }

        return value
    }

    private mutating func readIdentifier() -> MNKToken {
        var text = ""

        while let character = current, character.isIdentifierPart {
            text.append(character)
            advance()
        }

        switch text {
        case "true": return .boolean(true)
        case "false": return .boolean(false)
        case "null": return .null
        default: return .identifier(text)
        }
    }
}

private extension Character {
    var isWhitespace: Bool {
        unicodeScalars.allSatisfy { CharacterSet.whitespacesAndNewlines.contains($0) }
    }

    var isNumber: Bool {
        unicodeScalars.allSatisfy { CharacterSet.decimalDigits.contains($0) }
    }

    var isIdentifierStart: Bool {
        self == "_" || unicodeScalars.allSatisfy { CharacterSet.letters.contains($0) }
    }

    var isIdentifierPart: Bool {
        isIdentifierStart || isNumber
    }
}
