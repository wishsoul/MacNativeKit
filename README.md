# MacNativeKit

A native macOS 26 UI contract and code generation system for AI agents.

MacNativeKit is not a generic SwiftUI component library and is not a React OpenUI port. It is a Swift Package that lets AI agents output constrained DSL, validates that DSL against native component contracts, resolves fixed design profiles, and generates native SwiftUI/AppKit source code.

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

MacNativeKit v0.3 adds the production contract-and-codegen path:

- `MacNativeKitContracts` for explicit native control contracts.
- `MacNativeKitDesign` profiles and deterministic token snapshots.
- `MacNativeKitCodegen` for generated SwiftUI/AppKit source under `Generated/`.
- `MacNativeKitRuntime` as preview-only rendering infrastructure.
- PastePop reference DSL, generated Swift files, design profile, and generated manifest.

The package currently targets `.macOS(.v26)` because the local Swift 6.3 toolchain accepts the macOS 26 platform symbol. macOS 26-only native APIs should still be added behind availability guards in future work.

## Installation

MacNativeKit is distributed as a Swift Package. It is library-only; there is no executable product to run directly.

### Xcode

1. Open your macOS app project in Xcode.
2. Choose **File > Add Package Dependencies...**.
3. Enter:

```text
https://github.com/wishsoul/MacNativeKit.git
```

4. Until a release tag is published, use the `main` branch dependency rule.
5. Add the `MacNativeKit` product to your app target.

### Package.swift

Add MacNativeKit to your package dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/wishsoul/MacNativeKit.git", branch: "main")
]
```

Then depend on the aggregate library product from your target:

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "MacNativeKit", package: "MacNativeKit")
    ]
)
```

For local development before pushing or tagging a release, use a path dependency:

```swift
dependencies: [
    .package(path: "../MacNativeKit")
]
```

MacNativeKit currently requires a Swift toolchain that supports `swift-tools-version: 6.2` and the `.macOS(.v26)` platform symbol.

### Package Products

Use `MacNativeKit` for the full runtime. Advanced consumers can depend on individual products:

- `MacNativeKitLang`
- `MacNativeKitSchema`
- `MacNativeKitContracts`
- `MacNativeKitPrompt`
- `MacNativeKitCodegen`
- `MacNativeKitRuntime`
- `MacNativeKitRenderer`
- `MacNativeKitNativeLibrary`
- `MacNativeKitDesign`
- `MacNativeKitMaterial`
- `MacNativeKitShell`

## Production Flow

```text
AI Agent output
  -> MacNativeKit DSL
  -> MNKParser
  -> MNKContractValidator
  -> MNKDesignProfile
  -> MNKSwiftUICodeGenerator
  -> Generated Swift source
  -> Swift compiler
  -> Native macOS UI
```

Runtime rendering remains available for previews, diagnostics, docs, fixtures, and tests. It is not the production source of truth.

Agents should not output arbitrary SwiftUI, AppKit, HTML, JSON UI, fake glass, or unregistered components.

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

`MNKRenderer.render(_:)` returns a `Result<MNKRenderedView, MNKRenderError>` for runtime preview. Use `MNKSwiftUICodeGenerator` for production generated Swift source.

## Build And Test

```bash
swift build
swift test
bash Scripts/check-forbidden-patterns.sh
bash Scripts/check-contract-integrity.sh
bash Scripts/check-generated-code.sh
bash Scripts/check-design-token-snapshots.sh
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
