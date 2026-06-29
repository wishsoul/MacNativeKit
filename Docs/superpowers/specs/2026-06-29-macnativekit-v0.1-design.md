# MacNativeKit v0.1 Design

## Goal

MacNativeKit v0.1 is a Swift Package that implements a native macOS OpenUI-style generative UI runtime. AI agents output a constrained MacNativeKit DSL, and MacNativeKit parses, validates, prompts, and renders that DSL into native SwiftUI/AppKit-backed macOS UI.

## Scope

The first version builds one complete vertical runtime path:

- A small OpenUI-style DSL parser for assignment statements, component calls, scalar values, arrays, objects, references, forward references, and the required `root` entry point.
- A lightweight component schema and library system using `MNK`-prefixed public API.
- A prompt generator that lists registered component signatures and forbids SwiftUI, AppKit, HTML, JSON UI, fake glass, and unregistered components.
- A native settings renderer that maps registered settings components to SwiftUI views without generating Swift code or evaluating arbitrary code.
- Design token modules, material placeholders, shell placeholders, docs, AGENTS guardrails, forbidden-pattern checks, and a PastePop settings DSL reference.

The version intentionally excludes Query, Mutation, state bindings, MCP, tool providers, LLM API calls, PastePop clipboard business logic, React, TypeScript, Zod, Node, third-party Swift packages, menu bar app behavior, floating panel positioning, global hotkeys, and full OpenUI compatibility.

## Architecture

The runtime follows the OpenUI reference architecture at the concept level:

1. `MacNativeKitLang` turns source text into an AST and structured parse errors.
2. `MacNativeKitSchema` registers allowed components and validates arity and basic value types.
3. `MacNativeKitPrompt` derives system prompt text from the registered schema.
4. `MacNativeKitNativeLibrary` registers the v0.1 settings components.
5. `MacNativeKitRenderer` resolves references from parsed assignments and renders only registered native components.
6. `MacNativeKitDesign`, `MacNativeKitMaterial`, and `MacNativeKitShell` provide shared tokens and boundary APIs so examples do not hard-code native chrome or fake glass.

`openui-main/` remains a local reference only. No React, TypeScript, Zod, or OpenUI source code is copied into the Swift package.

## Public API

All public API uses the `MNK` prefix. The aggregate `MacNativeKit` target re-exports the implementation modules so consumers can import one package, while individual module targets remain testable.

The parser API is:

```swift
let document = try MNKParser.parse(source)
let root = document.root
```

The library and prompt API is:

```swift
let library = MNKNativeMacLibrary.settings
let prompt = MNKPromptGenerator(library: library).generate()
```

The renderer API is:

```swift
let view = MNKRenderer(library: MNKNativeMacLibrary.settings).render(source)
```

`render(_:)` returns a result enum so missing root, parse errors, unknown components, and schema failures do not crash callers.

## DSL v0.1

Supported syntax:

```text
root = SettingsScene([general])
general = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically", true)
```

Supported values are strings, numbers, booleans, `null`, arrays, objects, references, and component calls. Assignment names can be referenced before they are defined. Named arguments, Swift syntax, JSON UI, HTML, CSS, Query, Mutation, state bindings, and built-in functions are rejected or treated as parse errors.

## Component Library v0.1

The native macOS library registers:

- `SettingsScene(sections: SettingsSection[])`
- `SettingsSection(title: string, rows: SettingsRow[])`
- `ToggleRow(title: string, description: string?, value: boolean)`
- `ButtonRow(title: string, description: string?, buttonTitle: string)`
- `PickerRow(title: string, description: string?, options: string[], selected: string)`
- `SliderRow(title: string, description: string?, value: number)`
- `TextRow(title: string, description: string?)`
- `FooterText(text: string)`

The schema validates positional argument count and basic value types. Arrays validate their element type when the expected value type includes an element type. Optional props can be omitted or passed as `null`.

## Native Rendering

The renderer maps AST component calls to native SwiftUI views through registered component names. It does not generate Swift code, call `eval`, or render web UI. Unknown components, missing references, missing root, and schema errors produce developer-friendly error views or render errors instead of crashes.

Settings views use native SwiftUI controls such as `Toggle`, `Button`, `Picker`, `Slider`, and text styles. Row height, spacing, control width, and corner radii come from `MNKSpacing`, `MNKLayoutMetrics`, `MNKControlMetrics`, and `MNKTypography`.

## Material And Shell Boundaries

Material and shell APIs are placeholders in v0.1. They centralize usage of window/sidebar/floating panel material and AppKit shell boundaries but do not implement a production settings window, status item, NSPanel positioning, or window chrome controller. Examples must not directly create `NSWindow`, `NSPanel`, or `NSStatusItem`.

## Testing

Tests define the v0.1 behavior:

- Parser tests for assignments, component calls, scalar values, arrays, forward references, root handling, and invalid syntax.
- Schema tests for registration, lookup, unknown components, and prop count/type validation.
- Prompt tests for signatures, root requirement, positional arguments, and forbidden output formats.
- Renderer tests for PastePop settings DSL rendering, unknown components, and missing root errors.
- Design token tests for required token values.

## Risks And Limits

SwiftUI type erasure with `AnyView` is acceptable for v0.1. Renderer extensibility is intentionally simple and component-name based. The package targets macOS 26 when the current SwiftPM toolchain accepts `.macOS(.v26)`; otherwise it uses the highest compile-compatible fallback and documents the fallback in `README.md`.
