import SwiftUI

/// Renderer result for v0.2. It can carry a root view, surface manifests, diagnostics, or all three.
public struct MNKRenderOutput {
    public var rootView: AnyView?
    public var surfaces: [MNKSurfaceManifest]
    public var diagnostics: [MNKDiagnostic]

    public init(rootView: AnyView? = nil, surfaces: [MNKSurfaceManifest] = [], diagnostics: [MNKDiagnostic] = []) {
        self.rootView = rootView
        self.surfaces = surfaces
        self.diagnostics = diagnostics
    }
}
