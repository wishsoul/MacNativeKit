# Surface Manifest

MenuBar and FloatingPanel are manifest-first in v0.2. The renderer returns structured values instead of creating production AppKit objects.

`MNKSurfaceManifest` cases:

- `settingsWindow(MNKSettingsWindowManifest)`
- `menuBar(MNKMenuBarManifest)`
- `floatingPanel(MNKFloatingPanelManifest)`

This keeps examples and AI-generated UI inside the DSL/runtime boundary. `MNKMenuBarShell` and `MNKFloatingPanelShell` expose placeholder consume APIs so v0.3 can create real AppKit surfaces from manifests without changing the DSL.
