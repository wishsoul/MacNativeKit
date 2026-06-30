import Foundation

public struct PastePopHistoryEntry: Identifiable, Equatable, Sendable {
    public let id: String
    public let title: String
    public let subtitle: String
    public let source: String

    public init(id: String, title: String, subtitle: String, source: String) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.source = source
    }
}

@MainActor
public final class PastePopHistoryViewModel {
    public var query = ""
    public var items: [PastePopHistoryEntry] = [
        PastePopHistoryEntry(id: "mail", title: "hello@example.com", subtitle: "Copied from Mail", source: "Mail"),
        PastePopHistoryEntry(id: "safari", title: "https://example.com", subtitle: "Copied from Safari", source: "Safari")
    ]

    public init() {}

    public func perform(_ actionID: String) {
        _ = actionID
    }
}
