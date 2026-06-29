# AGENTS.md

## Project

MacNativeKit is a native macOS 26 OpenUI-style generative UI runtime. Agents must develop the runtime, schema, prompt generator, parser, renderer, native component library, docs, examples, and tests.

## Required Flow

- Add a component to `MNKLibrary` before using it in DSL or examples.
- Add UI through `MNKRenderer` and registered native components.
- Modify examples by changing DSL first, not by writing direct SwiftUI settings pages.
- For v0.2 surfaces, model MenuBar and FloatingPanel as manifests before production AppKit shells.
- Keep public API names prefixed with `MNK`.
- Keep `openui-main/` as reference-only source. Do not copy React, TypeScript, Zod, or Node runtime code into MacNativeKit.
- Use SwiftPM commands for verification: `swift build`, `swift test`, and `bash Scripts/check-forbidden-patterns.sh`.

## Codex Must Not

- Directly write PastePop business UI.
- Directly create settings pages in SwiftUI examples.
- Bypass Parser or Renderer.
- Directly create AppKit shell objects in examples.
- Write fake glass.
- Write web-style cards.
- Write magic numbers instead of `MNKSpacing`, `MNKLayoutMetrics`, or `MNKControlMetrics`.
- Write `Color.gray.opacity` or `Color.black.opacity`.
- Copy OpenUI React code.
- Introduce React, Node, Zod, or third-party Swift package dependencies.
- Create `NSStatusItem`, `NSPanel`, or `NSWindow` in `Examples`.
- Register real global hotkeys or introduce a third-party hotkey package.
- Add PastePop clipboard monitoring, SwiftData, or paste automation to MacNativeKit.
- Bypass diagnostics and correction prompts when DSL validation fails.
- Treat direct SwiftUI page source as generated UI output.

## Codex May

- Extend `MNKLibrary`.
- Extend `MNKComponentSpec`.
- Extend `MNKRenderer`.
- Extend `MNKPromptGenerator`.
- Extend native macOS components.
- Extend `MNKDiagnostic` and `MNKCorrectionPromptGenerator`.
- Write tests.
- Write docs.
- Write example DSL.

## v0.2 Component Checklist

When adding or changing a component, update all of:

- `MNKComponentSpec` registration.
- Native renderer or manifest builder.
- Prompt generator signature output.
- `Docs/DSL-v0.2.md`.
- Tests for schema, prompt, renderer, and diagnostics when applicable.
