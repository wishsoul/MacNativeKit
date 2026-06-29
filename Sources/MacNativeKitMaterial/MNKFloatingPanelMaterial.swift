import SwiftUI

public struct MNKFloatingPanelMaterial: ViewModifier {
    public init() {}

    public func body(content: Content) -> some View {
        // TODO(macOS26): replace this fallback with the native floating panel material wrapper.
        content
    }
}

public extension View {
    func mnkFloatingPanelMaterial() -> some View {
        modifier(MNKFloatingPanelMaterial())
    }
}
