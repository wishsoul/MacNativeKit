# AGENTS.md

## Project

MacNativeKit is a native macOS 26 UI contract and code generation system for AI agents. Agents must develop the DSL, parser, component contracts, design profiles, code generators, runtime preview, shell boundaries, docs, examples, and tests.

## Required Flow

- Add a component to `MNKLibrary` before using it in DSL or examples.
- Add production UI through DSL, contract validation, design profile resolution, and generated Swift source under `Generated/`.
- Keep `MNKRenderer` / `MacNativeKitRuntime` as preview-only infrastructure for diagnostics, tests, docs, and fixtures.
- Modify examples by changing DSL first, then regenerating Swift source. Do not hand-write contracted SwiftUI surfaces.
- Model MenuBar and FloatingPanel as manifests consumed by `MacNativeKitShell`; do not create AppKit shell objects in examples.
- Keep public API names prefixed with `MNK`.
- Keep `openui-main/` as reference-only source. Do not copy React, TypeScript, Zod, or Node runtime code into MacNativeKit.
- Use SwiftPM commands for verification: `swift build`, `swift test`, `bash Scripts/check-forbidden-patterns.sh`, `bash Scripts/check-contract-integrity.sh`, `bash Scripts/check-generated-code.sh`, and `bash Scripts/check-design-token-snapshots.sh`.

## MacNativeKit Agent Policy v0.3

You may edit:

- DSL files.
- tests.
- documentation.
- codegen implementation.
- parser implementation.
- contract implementation.
- runtime preview implementation.

You may not manually create contracted UI in example apps.

You may not directly write SwiftUI views for surfaces that belong to MacNativeKit contracts.

You may not directly instantiate AppKit shell objects outside `MacNativeKitShell`.

You may not add arbitrary visual constants.

You may not add fake native controls.

You may not create custom switches, fake sidebars, fake glass, web-style cards, or hand-built settings rows.

If you need a UI capability, add or extend a component contract first.

If you need a visual change, add or update the design profile and snapshot first.

If you need a native behavior, add it through Shell or Codegen, not directly in the consumer app.

## Codex Must Not

- Directly write PastePop business UI.
- Directly create settings pages in SwiftUI examples.
- Bypass Parser, Contract Validator, Design Profile, or Codegen.
- Directly create AppKit shell objects in examples.
- Write fake glass.
- Write web-style cards.
- Write magic numbers instead of `MNKDesignProfile`, `MNKSpacing`, `MNKLayoutMetrics`, or `MNKControlMetrics`.
- Write `Color.gray.opacity` or `Color.black.opacity`.
- Copy OpenUI React code.
- Introduce React, Node, Zod, or third-party Swift package dependencies.
- Create `NSStatusItem`, `NSPanel`, or `NSWindow` in `Examples`.
- Register real global hotkeys or introduce a third-party hotkey package.
- Add PastePop clipboard monitoring, SwiftData, or paste automation to MacNativeKit.
- Bypass diagnostics and correction prompts when DSL validation fails.
- Treat direct SwiftUI page source as generated UI output.
- Manually edit files under `Examples/PastePopReference/Generated/`.

## Codex May

- Extend `MNKLibrary`.
- Extend `MNKComponentSpec`.
- Extend `MNKComponentContract`.
- Extend `MNKSwiftUICodeGenerator`.
- Extend `MNKDesignProfile`.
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

## v0.3 Component Checklist

When adding or changing a component, update all of:

- `MNKComponentSpec` registration.
- `MNKComponentContract` registration.
- Native control mapping.
- SwiftUI/AppKit codegen template.
- Runtime preview renderer.
- Prompt generator signature output when AI-facing.
- `Docs/DSL-v0.3.md`.
- Contract, codegen, renderer, diagnostics, fixture, and snapshot tests when applicable.
