# Architecture

MacNativeKit follows an OpenUI-style architecture implemented natively in Swift:

1. `MacNativeKitLang` parses constrained DSL into `MNKDocument`.
2. `MacNativeKitSchema` defines component specs and validates positional arguments.
3. `MacNativeKitPrompt` generates system prompt text from registered specs.
4. `MacNativeKitNativeLibrary` registers native macOS component families.
5. `MacNativeKitRenderer` resolves references and renders registered components as SwiftUI views.
6. `MacNativeKitDesign`, `MacNativeKitMaterial`, and `MacNativeKitShell` provide token and platform boundaries.

The runtime is a safety boundary. It renders registered native components and never evaluates arbitrary code, emits Swift code, or renders web UI.
