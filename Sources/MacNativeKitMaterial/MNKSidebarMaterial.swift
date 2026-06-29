import SwiftUI

public struct MNKSidebarMaterial: ViewModifier {
    public init() {}

    public func body(content: Content) -> some View {
        // TODO(macOS26): replace this fallback with the native sidebar material wrapper.
        content
    }
}

public extension View {
    func mnkSidebarMaterial() -> some View {
        modifier(MNKSidebarMaterial())
    }
}
