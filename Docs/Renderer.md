# Renderer

`MNKRenderer` is the native UI safety boundary. It accepts DSL source, parses it, resolves `root`, resolves forward references, validates component arguments, and renders native SwiftUI views.

Renderer rules:

- No Swift code generation.
- No arbitrary evaluation.
- No web UI.
- No unregistered component rendering.
- Unknown components produce a developer error view.
- Missing root returns `MNKRenderError.missingRoot`.
