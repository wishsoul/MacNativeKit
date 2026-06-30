# Architecture

MacNativeKit v0.3 is a native macOS UI contract system for AI agents.

Production flow:

```text
AI Agent
  -> MacNativeKit DSL / UI Spec
  -> Parser
  -> Component Contract Validator
  -> Design Profile Resolver
  -> Native SwiftUI / AppKit Code Generator
  -> Generated Swift source files
  -> Swift compiler
  -> Native macOS app UI
```

Module roles:

1. `MacNativeKitLang` parses constrained DSL into `MNKDocument`.
2. `MacNativeKitSchema` defines registered component specs.
3. `MacNativeKitContracts` maps every registered component to a native control contract.
4. `MacNativeKitDesign` owns fixed design profiles and token snapshots.
5. `MacNativeKitCodegen` emits deterministic generated Swift source.
6. `MacNativeKitRuntime` and `MacNativeKitRenderer` provide preview-only rendering for diagnostics, docs, fixtures, and tests.
7. `MacNativeKitShell` owns AppKit shell boundaries for status items, windows, and panels.

Runtime rendering is not the production source of truth. Generated SwiftUI/AppKit source under `Generated/` is the production output path.
