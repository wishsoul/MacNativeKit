public struct MNKPropSpec: Equatable, Sendable {
    public let name: String
    public let type: MNKValueType
    public let isOptional: Bool
    public let description: String?

    public init(name: String, type: MNKValueType, isOptional: Bool = false, description: String? = nil) {
        self.name = name
        self.type = type
        self.isOptional = isOptional
        self.description = description
    }
}
