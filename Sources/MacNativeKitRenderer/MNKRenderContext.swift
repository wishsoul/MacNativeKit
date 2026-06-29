import MacNativeKitLang
import MacNativeKitSchema

public struct MNKRenderContext {
    public let library: MNKLibrary
    public let document: MNKDocument
    public let actionRegistry: MNKActionRegistry

    public init(library: MNKLibrary, document: MNKDocument, actionRegistry: MNKActionRegistry = MNKActionRegistry()) {
        self.library = library
        self.document = document
        self.actionRegistry = actionRegistry
    }

    public func resolve(_ value: MNKValue, stack: [String] = []) throws -> MNKValue {
        switch value {
        case let .reference(name):
            guard !stack.contains(name) else {
                throw MNKRenderError.unresolvedReference(name)
            }
            guard let assignment = document.assignment(named: name) else {
                throw MNKRenderError.unresolvedReference(name)
            }
            return try resolve(assignment.value, stack: stack + [name])
        case let .array(values):
            return .array(try values.map { try resolve($0, stack: stack) })
        case let .object(entries):
            var resolved: [String: MNKValue] = [:]
            for (key, entryValue) in entries {
                resolved[key] = try resolve(entryValue, stack: stack)
            }
            return .object(resolved)
        case let .componentCall(call):
            return .componentCall(
                MNKComponentCall(
                    name: call.name,
                    arguments: try call.arguments.map { try resolve($0, stack: stack) }
                )
            )
        default:
            return value
        }
    }
}
