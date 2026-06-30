# PastePop Reference

This example shows how PastePop settings can be expressed as MacNativeKit DSL and rendered through the runtime.

It intentionally does not implement PastePop clipboard behavior, persistence, hotkeys, menu bar state, or window management.

`DSL/PastePopSettingsSmoke.dsl` is a long-term v0.3 contract regression fixture. It is not a new product surface; tests generate it in memory to prove the DSL -> contract -> design profile -> codegen path remains stable.

## Run In Xcode

Open `MacNativeKit.xcodeproj` or `Package.swift` in Xcode and run the `MacNativeKitExamples` scheme.

The scheme builds:

- `PastePopReferenceExample`, which compiles the PastePop DSL reference, generated Swift files, design profile, and placeholder view models.
- `MacNativeKitExamples`, a small SwiftUI host app that displays the generated settings, history panel, menu preview, and runtime preview.

CLI equivalent:

```bash
swift build --product MacNativeKitExamples
swift build --build-system xcode --product MacNativeKitExamples
```
