/// Describes a root-capable macOS surface.
public struct MNKSurfaceSpec: Equatable, Sendable {
    public let componentName: String
    public let description: String

    public init(componentName: String, description: String) {
        self.componentName = componentName
        self.description = description
    }
}
