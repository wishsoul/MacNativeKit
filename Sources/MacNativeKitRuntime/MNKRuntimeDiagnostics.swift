public struct MNKRuntimeDiagnostics: Codable, Equatable, Sendable {
    public let messages: [String]

    public init(messages: [String]) {
        self.messages = messages
    }
}
