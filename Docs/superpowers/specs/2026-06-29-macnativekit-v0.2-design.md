# MacNativeKit v0.2 Design

## Goal

MacNativeKit v0.2 upgrades the v0.1 settings-only runtime into a multi-surface native macOS generative UI runtime. The runtime must express SettingsWindow, MenuBar, and FloatingPanel surfaces in DSL, validate them through schema, render or preview them through the renderer, and expose structured manifests and diagnostics without implementing PastePop business behavior or production AppKit shell objects.

## Scope

v0.2 implements:

- SettingsWindow DSL with SettingsTab and SettingsPage.
- MenuBar DSL that returns `MNKMenuBarManifest` and preview UI, not `NSStatusItem`.
- FloatingPanel DSL that returns `MNKFloatingPanelManifest` and preview UI, not `NSPanel`.
- `HotKeyRecorderRow` placeholder UI.
- Action IDs and `MNKActionRegistry`.
- `MNKRenderOutput` with `rootView`, `surfaces`, and `diagnostics`.
- `MNKDiagnostic` and correction prompt generation.
- `MNKDSLValidator` for library-aware validation without crashing.
- PastePop v0.2 reference DSL for settings, menu bar, and history panel.

v0.2 does not implement clipboard monitoring, SwiftData, real global hotkeys, real NSStatusItem creation, real NSPanel positioning, LLM API calls, MCP, Query, Mutation, reactive state, or third-party dependencies.

## Architecture

`MacNativeKitLang` remains responsible for syntax only. `MNKDSLValidator` adds library-aware semantic validation and returns diagnostics instead of throwing for user-facing DSL errors.

`MacNativeKitSchema` owns component specs, value type validation, action specs, surface specs, and validation errors. Component families keep v0.2 validation native: Settings rows can only appear where settings rows are expected, menu items where menu items are expected, and floating panel content where panel content is expected.

`MacNativeKitRenderer` produces `MNKRenderOutput`. It may return a root SwiftUI view, surface manifests, diagnostics, or all three. The renderer never executes business actions directly; controls call `MNKActionRegistry.perform(_:)`.

`MacNativeKitNativeLibrary` registers v0.2 components through additive files. Existing v0.1 public APIs remain available, including `SettingsScene`, `SettingsSection`, and the 3-argument `ButtonRow` path. `ButtonRow` gains an optional fourth `action` argument.

## DSL

The DSL remains line-oriented and OpenUI-style:

```text
root = AppSurface(settings, menuBar, [historyPanel])
settings = SettingsWindow("PastePop Settings", [generalTab])
generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
generalPage = SettingsPage("General", [generalSection])
generalSection = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically.", true)
menuBar = MenuBar("PastePop", "doc.on.clipboard", [openItem])
openItem = MenuItem("Open PastePop", "pastepop.open")
historyPanel = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [])
```

Allowed roots are `AppSurface`, `SettingsWindow`, `MenuBar`, `FloatingPanel`, and legacy `SettingsScene`.

## Diagnostics

`MNKDiagnostic` includes severity, code, message, line, column, componentName, and suggestion. Required diagnostic codes are:

- `missing_root`
- `unknown_component`
- `arity_mismatch`
- `type_mismatch`
- `unresolved_reference`
- `invalid_surface_root`
- `unsupported_component_for_renderer`
- `duplicate_assignment`
- `invalid_action_id`

Renderer-facing validation must report diagnostics and avoid crashes. Serious errors may also render developer error UI.

## Surface Manifests

`MNKSurfaceManifest` is the structured intermediate product:

- `settingsWindow(MNKSettingsWindowManifest)`
- `menuBar(MNKMenuBarManifest)`
- `floatingPanel(MNKFloatingPanelManifest)`

MenuBar and FloatingPanel are manifest-first in v0.2. Shell types may accept manifests, but examples must not create `NSStatusItem`, `NSPanel`, `NSWindow`, or global hotkeys.

## PastePop Reference

The v0.2 PastePop reference adds:

- `PastePopAppSurface.dsl`
- `PastePopSettingsWindow.dsl`
- `PastePopMenuBar.dsl`
- `PastePopHistoryPanel.dsl`
- `PastePopAppSurfaceExample.swift`

The DSL expresses settings, menu bar, and a static history panel. It does not implement clipboard storage, monitoring, paste behavior, or real app shell logic.

## Verification

Done means:

- `swift build` passes.
- `swift test` passes.
- `bash Scripts/check-forbidden-patterns.sh` passes.
- v0.2 tests cover parser/validator, diagnostics, surface manifests, correction prompt, prompt signatures, and PastePop app surface rendering.
- `Prompt-docs/` remains local input and is not committed.
