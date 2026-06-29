# PastePop Reference v0.2

The PastePop v0.2 reference uses DSL for all surfaces:

- `PastePopAppSurface.dsl`
- `PastePopSettingsWindow.dsl`
- `PastePopMenuBar.dsl`
- `PastePopHistoryPanel.dsl`

The reference models settings, menu bar items, and a static history floating panel. It intentionally does not implement clipboard monitoring, SwiftData, automatic paste, global hotkeys, real `NSStatusItem`, or real `NSPanel` behavior.

`PastePopAppSurfaceExample.swift` calls `MNKRenderer.renderOutput(_:)` and displays the returned root view and diagnostics.
