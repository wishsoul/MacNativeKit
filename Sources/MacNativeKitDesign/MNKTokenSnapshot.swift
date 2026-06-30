import Foundation

public struct MNKTokenSnapshot: Codable, Equatable, Sendable {
    public let profile: MNKDesignProfile

    public init(profile: MNKDesignProfile) {
        self.profile = profile
    }

    public func deterministicJSON() throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        let data = try encoder.encode(self)
        return String(decoding: data, as: UTF8.self) + "\n"
    }
}
