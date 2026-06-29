public indirect enum MNKValueType: Equatable, Sendable, CustomStringConvertible {
    case string
    case number
    case boolean
    case null
    case any
    case component(String)
    case array(MNKValueType)
    case object

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .null: "null"
        case .any: "any"
        case let .component(name): name
        case let .array(element): "\(element.description)[]"
        case .object: "object"
        }
    }

    public func accepts(_ actual: MNKValueType) -> Bool {
        switch (self, actual) {
        case (.any, _):
            true
        case (_, .any):
            true
        case (_, .null):
            self == .null
        case let (.component(expected), .component(actual)):
            expected == actual || expected == "SettingsRow"
        case let (.array(expected), .array(actual)):
            expected.accepts(actual)
        default:
            self == actual
        }
    }
}
