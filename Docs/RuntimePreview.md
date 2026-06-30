# Runtime Preview

Runtime preview is allowed for SwiftUI previews, DSL fixture rendering, debugging, documentation examples, contract tests, and visual smoke tests.

Runtime preview is not the production source of truth.

Use `MacNativeKitRuntime.MNKPreviewRenderer` or existing `MNKRenderer` paths when a development preview is needed. Production UI must come from:

```text
DSL -> contract validation -> design profile -> codegen -> Swift compiler
```
