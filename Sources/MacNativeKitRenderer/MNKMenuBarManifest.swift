public struct MNKMenuBarManifest: Equatable, Sendable {
    public let title: String
    public let systemImage: String
    public let items: [MNKMenuBarItemManifest]

    public init(title: String, systemImage: String, items: [MNKMenuBarItemManifest]) {
        self.title = title
        self.systemImage = systemImage
        self.items = items
    }
}

public enum MNKMenuBarItemManifest: Equatable, Sendable {
    case item(title: String, action: String)
    case separator
    case version(text: String)
    case toggle(title: String, value: Bool, action: String)
}
