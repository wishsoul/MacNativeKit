public struct MNKComponentSpec: Equatable, Sendable {
    public let name: String
    public let description: String
    public let props: [MNKPropSpec]
    public let rendererID: String

    public init(name: String, description: String, props: [MNKPropSpec], rendererID: String) {
        self.name = name
        self.description = description
        self.props = props
        self.rendererID = rendererID
    }
}

public enum MNKValidationError: Error, Equatable, CustomStringConvertible {
    case unknownComponent(String)
    case invalidArgumentCount(component: String, expected: ClosedRange<Int>, actual: Int)
    case invalidArgumentType(component: String, prop: String, expected: MNKValueType, actual: MNKValueType)

    public var description: String {
        switch self {
        case let .unknownComponent(name):
            "Unknown component '\(name)'."
        case let .invalidArgumentCount(component, expected, actual):
            "\(component) expects \(expected.lowerBound)...\(expected.upperBound) arguments, got \(actual)."
        case let .invalidArgumentType(component, prop, expected, actual):
            "\(component).\(prop) expects \(expected), got \(actual)."
        }
    }
}
