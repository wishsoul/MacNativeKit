/// In-memory action router for v0.2 controls. It does not execute business logic by itself.
public final class MNKActionRegistry {
    private var handlers: [String: () -> Void] = [:]

    public init() {}

    public func register(_ id: String, handler: @escaping () -> Void) {
        handlers[id] = handler
    }

    public func perform(_ id: String) {
        handlers[id]?()
    }

    public func contains(_ id: String) -> Bool {
        handlers[id] != nil
    }
}
