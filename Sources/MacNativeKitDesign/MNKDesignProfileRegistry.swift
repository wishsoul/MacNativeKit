public struct MNKDesignProfileRegistry: Equatable, Sendable {
    public let profiles: [MNKDesignProfile]

    private let profilesByID: [String: MNKDesignProfile]

    public init(profiles: [MNKDesignProfile] = [MNKDefaultMacDesignProfile.profile]) {
        self.profiles = profiles
        profilesByID = Dictionary(uniqueKeysWithValues: profiles.map { ($0.id, $0) })
    }

    public func profile(id: String) -> MNKDesignProfile? {
        profilesByID[id]
    }
}
