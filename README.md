# MacNativeKit

A native macOS 26 implementation of OpenUI-style generative UI.

MacNativeKit is not a generic SwiftUI component library and is not a React OpenUI port. It is a Swift Package runtime that lets AI agents output a constrained OpenUI-style DSL, then parses, validates, prompts, and renders that DSL into native macOS UI.

## Status

MacNativeKit v0.2 is a multi-surface native runtime slice:

- SwiftPM package with no third-party dependencies.
- DSL lexer and parser for assignments, component calls, strings, numbers, booleans, null, arrays, objects, references, forward references, and `root`.
- Component schema and library registration.
- Prompt generator derived from registered components.
- Native settings renderer using SwiftUI controls.
- SettingsWindow, MenuBar, and FloatingPanel DSL surfaces.
- Surface manifests for menu bar and floating panel preview-first behavior.
- Renderer diagnostics and correction prompt generation.
- Action routing through `MNKActionRegistry`.
- Design tokens, material placeholders, shell placeholders, docs, tests, and PastePop reference DSL.

The package currently targets `.macOS(.v26)` because the local Swift 6.3 toolchain accepts the macOS 26 platform symbol. macOS 26-only native APIs should still be added behind availability guards in future work.

## Runtime Flow

```text
AI Agent output
  -> MacNativeKit DSL
  -> MNKParser
  -> MNKLibrary validation
  -> MNKRenderer
  -> Native SwiftUI/AppKit-backed macOS UI
```

Agents should not output SwiftUI, AppKit, HTML, JSON UI, fake glass, or unregistered components.

## DSL Example

```text
root = SettingsScene([general])
general = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically", true)
```

## Component Library v0.1

The native settings library registers:

- `SettingsScene(sections: SettingsSection[])`
- `SettingsSection(title: string, rows: SettingsRow[])`
- `ToggleRow(title: string, description: string?, value: boolean)`
- `ButtonRow(title: string, description: string?, buttonTitle: string)`
- `PickerRow(title: string, description: string?, options: string[], selected: string)`
- `SliderRow(title: string, description: string?, value: number)`
- `TextRow(title: string, description: string?)`
- `FooterText(text: string)`

## Usage

```swift
import MacNativeKit

let dsl = """
root = SettingsScene([general])
general = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically", true)
"""

let library = MNKNativeMacLibrary.settings
let prompt = MNKPromptGenerator(library: library).generate()
let result = MNKRenderer(library: library).render(dsl)
```

`MNKRenderer.render(_:)` returns a `Result<MNKRenderedView, MNKRenderError>` and does not generate Swift code or evaluate arbitrary code.

## Build And Test

```bash
swift build
swift test
bash Scripts/check-forbidden-patterns.sh
```

## Repository Notes

`openui-main/` is the full OpenUI reference source provided for architecture study. It is not part of the Swift package, and MacNativeKit does not copy React, TypeScript, Zod, Node, or OpenUI source into the runtime.

## v0.1 Placeholders

Material and shell APIs exist as boundary placeholders:

- `mnkWindowMaterial()`
- `mnkSidebarMaterial()`
- `mnkFloatingPanelMaterial()`
- `mnkGlassContainer()`
- `MNKSettingsWindowShell`
- `MNKFloatingPanelShell`
- `MNKMenuBarShell`
- `MNKWindowChromeController`

They intentionally do not implement production window management, status items, floating panel placement, global hotkeys, or macOS 26 glass behavior yet.

## v0.3 Roadmap

- Add production AppKit shell consumers for menu bar and floating panel manifests.
- Add real hotkey runtime integration behind the action registry.
- Add streaming-friendly partial DSL parsing.
- Add richer renderer extension points without exposing arbitrary SwiftUI generation to agents.
- Add real macOS 26 material implementations behind availability guards.
