public struct MNKLibrary: Equatable, Sendable {
    public let rootComponentName: String
    public let components: [MNKComponentSpec]

    private let componentsByName: [String: MNKComponentSpec]

    public init(rootComponentName: String, components: [MNKComponentSpec]) {
        self.rootComponentName = rootComponentName
        self.components = components
        componentsByName = Dictionary(uniqueKeysWithValues: components.map { ($0.name, $0) })
    }

    public func component(named name: String) -> MNKComponentSpec? {
        componentsByName[name]
    }

    public func validateArguments(_ argumentTypes: [MNKValueType], for spec: MNKComponentSpec) throws {
        let minCount = spec.minimumArgumentCount
        let maxCount = spec.props.count

        guard (minCount...maxCount).contains(argumentTypes.count) else {
            throw MNKValidationError.invalidArgumentCount(
                component: spec.name,
                expected: minCount...maxCount,
                actual: argumentTypes.count
            )
        }

        for (index, actualType) in argumentTypes.enumerated() {
            let prop = spec.props[index]
            if actualType == .null, prop.isOptional {
                continue
            }

            guard accepts(expected: prop.type, actual: actualType) else {
                throw MNKValidationError.invalidArgumentType(
                    component: spec.name,
                    prop: prop.name,
                    expected: prop.type,
                    actual: actualType
                )
            }
        }
    }

    private func accepts(expected: MNKValueType, actual: MNKValueType) -> Bool {
        switch (expected, actual) {
        case (.any, _):
            return true
        case (_, .any):
            return true
        case (_, .null):
            return expected == .null
        case let (.component(expectedName), .component(actualName)):
            return expectedName == actualName || component(named: actualName)?.families.contains(expectedName) == true
        case let (.array(expectedElement), .array(actualElement)):
            return accepts(expected: expectedElement, actual: actualElement)
        default:
            return expected == actual
        }
    }
}

private extension MNKComponentSpec {
    var minimumArgumentCount: Int {
        guard let lastRequiredIndex = props.lastIndex(where: { !$0.isOptional }) else {
            return 0
        }

        return lastRequiredIndex + 1
    }
}
