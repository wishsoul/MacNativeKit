import MacNativeKitRenderer
import MacNativeKitSchema

@MainActor
public struct MNKPreviewRenderer {
    private let renderer: MNKRenderer

    public init(library: MNKLibrary) {
        renderer = MNKRenderer(library: library)
    }

    public func renderPreview(_ source: String) -> MNKRenderOutput {
        renderer.renderOutput(source)
    }
}
