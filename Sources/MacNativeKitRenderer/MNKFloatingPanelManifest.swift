public struct MNKFloatingPanelManifest: Equatable, Sendable {
    public let id: String
    public let title: String
    public let position: String
    public let behavior: String
    public let content: [MNKFloatingPanelContentManifest]

    public init(id: String, title: String, position: String, behavior: String, content: [MNKFloatingPanelContentManifest]) {
        self.id = id
        self.title = title
        self.position = position
        self.behavior = behavior
        self.content = content
    }
}

public enum MNKFloatingPanelContentManifest: Equatable, Sendable {
    case searchField(placeholder: String, action: String)
    case historyList(items: [MNKHistoryItemManifest])
    case emptyState(title: String, description: String?)
    case footer(text: String)
}

public struct MNKHistoryItemManifest: Equatable, Sendable {
    public let title: String
    public let subtitle: String?
    public let source: String?

    public init(title: String, subtitle: String?, source: String?) {
        self.title = title
        self.subtitle = subtitle
        self.source = source
    }
}
