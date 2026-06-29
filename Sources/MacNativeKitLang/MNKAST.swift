public struct MNKDocument: Equatable, Sendable {
    public let assignments: [MNKAssignment]

    public init(assignments: [MNKAssignment]) {
        self.assignments = assignments
    }

    public var root: MNKValue {
        assignment(named: "root")?.value ?? .null
    }

    public func assignment(named name: String) -> MNKAssignment? {
        assignments.first { $0.name == name }
    }
}

public struct MNKAssignment: Equatable, Sendable {
    public let name: String
    public let value: MNKValue

    public init(name: String, value: MNKValue) {
        self.name = name
        self.value = value
    }
}

public struct MNKComponentCall: Equatable, Sendable {
    public let name: String
    public let arguments: [MNKValue]

    public init(name: String, arguments: [MNKValue]) {
        self.name = name
        self.arguments = arguments
    }
}

public indirect enum MNKValue: Equatable, Sendable {
    case string(String)
    case number(Double)
    case boolean(Bool)
    case null
    case array([MNKValue])
    case object([String: MNKValue])
    case reference(String)
    case componentCall(MNKComponentCall)
}
