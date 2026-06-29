import SwiftUI

public struct MNKGlassContainer<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        // TODO(macOS26): replace this fallback with the native glass container wrapper.
        content
    }
}

public extension View {
    func mnkGlassContainer() -> some View {
        MNKGlassContainer {
            self
        }
    }
}
