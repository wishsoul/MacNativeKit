public struct MNKLibraryBuilder {
    private let rootComponentName: String
    private var components: [MNKComponentSpec] = []

    public init(rootComponentName: String) {
        self.rootComponentName = rootComponentName
    }

    public mutating func register(_ component: MNKComponentSpec) {
        components.removeAll { $0.name == component.name }
        components.append(component)
    }

    public func build() -> MNKLibrary {
        MNKLibrary(rootComponentName: rootComponentName, components: components)
    }
}
