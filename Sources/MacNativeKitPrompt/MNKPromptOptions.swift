public struct MNKPromptOptions: Equatable, Sendable {
    public let additionalRules: [String]

    public init(additionalRules: [String] = []) {
        self.additionalRules = additionalRules
    }
}
