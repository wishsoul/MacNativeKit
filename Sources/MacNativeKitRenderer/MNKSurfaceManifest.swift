/// Structured description of a native macOS surface.
public enum MNKSurfaceManifest: Equatable, Sendable {
    case settingsWindow(MNKSettingsWindowManifest)
    case menuBar(MNKMenuBarManifest)
    case floatingPanel(MNKFloatingPanelManifest)
}

public struct MNKSettingsWindowManifest: Equatable, Sendable {
    public let title: String
    public let tabs: [MNKSettingsTabManifest]

    public init(title: String, tabs: [MNKSettingsTabManifest]) {
        self.title = title
        self.tabs = tabs
    }
}

public struct MNKSettingsTabManifest: Equatable, Sendable {
    public let id: String
    public let title: String
    public let systemImage: String

    public init(id: String, title: String, systemImage: String) {
        self.id = id
        self.title = title
        self.systemImage = systemImage
    }
}
