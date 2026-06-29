/// Describes an action identifier that a native control may emit.
public struct MNKActionSpec: Equatable, Sendable {
    public let id: String
    public let description: String?

    public init(id: String, description: String? = nil) {
        self.id = id
        self.description = description
    }
}
