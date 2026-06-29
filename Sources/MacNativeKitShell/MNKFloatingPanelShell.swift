import SwiftUI
import MacNativeKitRenderer

public struct MNKFloatingPanelShell<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content
    }

    public static func consume(_ manifest: MNKFloatingPanelManifest) -> MNKFloatingPanelShell<Text> {
        // TODO(v0.3): create and position a real NSPanel from this manifest.
        MNKFloatingPanelShell<Text> {
            Text(manifest.title)
        }
    }
}
