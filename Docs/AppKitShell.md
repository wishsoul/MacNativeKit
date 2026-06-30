# AppKit Shell

Agents do not directly touch AppKit in examples or generated SwiftUI views.

`MacNativeKitShell` owns AppKit shell boundaries for settings windows, menu bar status items, floating panels, and future shell consumers.

Allowed AppKit shell concepts:

- `MNKSurfaceManifest`
- `MNKSettingsWindowManifest`
- `MNKMenuBarManifest`
- `MNKFloatingPanelManifest`
- `MNKSurfaceManifestConsumer`
- `MNKSettingsWindowShell`
- `MNKMenuBarShell`
- `MNKFloatingPanelShell`

Generated shell manifests describe native shell intent. Shell adapters create native AppKit objects when needed.
