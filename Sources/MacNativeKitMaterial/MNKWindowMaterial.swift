import SwiftUI

public struct MNKWindowMaterial: ViewModifier {
    public init() {}

    public func body(content: Content) -> some View {
        // TODO(macOS26): replace this fallback with the native window material wrapper.
        content
    }
}

public extension View {
    func mnkWindowMaterial() -> some View {
        modifier(MNKWindowMaterial())
    }
}
