# AGENTS.md

## Project

MacNativeKit is a native macOS 26 OpenUI-style generative UI runtime. Agents must develop the runtime, schema, prompt generator, parser, renderer, native component library, docs, examples, and tests.

## Required Flow

- Add a component to `MNKLibrary` before using it in DSL or examples.
- Add UI through `MNKRenderer` and registered native components.
- Modify examples by changing DSL first, not by writing direct SwiftUI settings pages.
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

## Codex May

- Extend `MNKLibrary`.
- Extend `MNKComponentSpec`.
- Extend `MNKRenderer`.
- Extend `MNKPromptGenerator`.
- Extend native macOS components.
- Write tests.
- Write docs.
- Write example DSL.
