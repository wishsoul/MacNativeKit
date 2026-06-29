import MacNativeKitRenderer

public struct MNKMenuBarShell {
    public init() {}

    public func consume(_ manifest: MNKMenuBarManifest) -> [String] {
        // TODO(v0.3): create a real status item menu from this manifest.
        manifest.items.map { item in
            switch item {
            case let .item(title, action):
                return "\(title):\(action)"
            case .separator:
                return "-"
            case let .version(text):
                return text
            case let .toggle(title, value, action):
                return "\(title):\(value):\(action)"
            }
        }
    }
}
