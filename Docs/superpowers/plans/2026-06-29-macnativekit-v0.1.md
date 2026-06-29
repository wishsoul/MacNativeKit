# MacNativeKit v0.1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a SwiftPM macOS package that parses, validates, prompts, and renders MacNativeKit DSL into native settings UI.

**Architecture:** The package is split into small Swift targets: Lang, Schema, Prompt, Renderer, NativeLibrary, Design, Material, Shell, and an aggregate MacNativeKit target. Runtime flow is DSL source -> AST document -> schema validation -> native SwiftUI render tree. Reference OpenUI code remains outside the Swift package and is used only for architecture comparison.

**Tech Stack:** Swift 6.3, Swift Package Manager, SwiftUI, AppKit, XCTest, no third-party dependencies.

---

### Task 1: Package And Tests First

**Files:**
- Create: `Package.swift`
- Create: `Tests/MacNativeKitLangTests/ParserTests.swift`
- Create: `Tests/MacNativeKitSchemaTests/LibraryTests.swift`
- Create: `Tests/MacNativeKitPromptTests/PromptGeneratorTests.swift`
- Create: `Tests/MacNativeKitRendererTests/RendererTests.swift`
- Create: `Tests/MacNativeKitDesignTests/DesignTokenTests.swift`

- [ ] **Step 1: Write failing tests**

Create XCTest files that import the intended modules and assert parser, schema, prompt, renderer, and token behavior from the design spec.

- [ ] **Step 2: Run tests to verify red**

Run: `swift test`

Expected: FAIL because the package targets and source files are not implemented yet.

### Task 2: Lang Parser

**Files:**
- Create: `Sources/MacNativeKitLang/MNKToken.swift`
- Create: `Sources/MacNativeKitLang/MNKLexer.swift`
- Create: `Sources/MacNativeKitLang/MNKAST.swift`
- Create: `Sources/MacNativeKitLang/MNKParser.swift`
- Create: `Sources/MacNativeKitLang/MNKParseError.swift`

- [ ] **Step 1: Implement lexer and AST**

Define token kinds for identifiers, strings, numbers, booleans, null, punctuation, assignment, and EOF. Define AST nodes for assignments, component calls, strings, numbers, booleans, null, arrays, objects, and references.

- [ ] **Step 2: Implement parser**

Implement one assignment per statement, recursive value parsing, forward references as plain reference nodes, and structured thrown parse errors.

- [ ] **Step 3: Run parser tests**

Run: `swift test --filter MacNativeKitLangTests`

Expected: PASS.

### Task 3: Schema And Native Library

**Files:**
- Create: `Sources/MacNativeKitSchema/MNKValueType.swift`
- Create: `Sources/MacNativeKitSchema/MNKPropSpec.swift`
- Create: `Sources/MacNativeKitSchema/MNKComponentSpec.swift`
- Create: `Sources/MacNativeKitSchema/MNKLibrary.swift`
- Create: `Sources/MacNativeKitSchema/MNKLibraryBuilder.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKNativeMacLibrary.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKSettingsComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKFormComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKMenuBarComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKFloatingPanelComponents.swift`

- [ ] **Step 1: Implement schema structs**

Define public `MNKValueType`, `MNKPropSpec`, `MNKComponentSpec`, `MNKValidationError`, `MNKLibrary`, and `MNKLibraryBuilder`.

- [ ] **Step 2: Register settings components**

Build `MNKNativeMacLibrary.settings` with the eight required v0.1 settings components.

- [ ] **Step 3: Run schema tests**

Run: `swift test --filter MacNativeKitSchemaTests`

Expected: PASS.

### Task 4: Prompt Generator

**Files:**
- Create: `Sources/MacNativeKitPrompt/MNKPromptOptions.swift`
- Create: `Sources/MacNativeKitPrompt/MNKPromptGenerator.swift`
- Create: `Sources/MacNativeKitPrompt/MNKComponentSignature.swift`

- [ ] **Step 1: Implement signatures**

Generate positional signatures from `MNKComponentSpec` and `MNKPropSpec`, including optional marker `?` and array type rendering.

- [ ] **Step 2: Implement prompt text**

Generate a system prompt that includes the required output-only DSL rules, forbidden formats, root requirement, and registered component signatures.

- [ ] **Step 3: Run prompt tests**

Run: `swift test --filter MacNativeKitPromptTests`

Expected: PASS.

### Task 5: Design, Material, Shell

**Files:**
- Create: `Sources/MacNativeKitDesign/MNKSpacing.swift`
- Create: `Sources/MacNativeKitDesign/MNKTypography.swift`
- Create: `Sources/MacNativeKitDesign/MNKLayoutMetrics.swift`
- Create: `Sources/MacNativeKitDesign/MNKControlMetrics.swift`
- Create: `Sources/MacNativeKitMaterial/MNKWindowMaterial.swift`
- Create: `Sources/MacNativeKitMaterial/MNKSidebarMaterial.swift`
- Create: `Sources/MacNativeKitMaterial/MNKFloatingPanelMaterial.swift`
- Create: `Sources/MacNativeKitMaterial/MNKGlassContainer.swift`
- Create: `Sources/MacNativeKitShell/MNKSettingsWindowShell.swift`
- Create: `Sources/MacNativeKitShell/MNKFloatingPanelShell.swift`
- Create: `Sources/MacNativeKitShell/MNKMenuBarShell.swift`
- Create: `Sources/MacNativeKitShell/MNKWindowChromeController.swift`

- [ ] **Step 1: Implement tokens**

Add exact spacing, layout, control, and typography APIs required by the prompt.

- [ ] **Step 2: Implement placeholders**

Add compile-safe material and shell boundary placeholders with no production AppKit behavior.

- [ ] **Step 3: Run design tests**

Run: `swift test --filter MacNativeKitDesignTests`

Expected: PASS.

### Task 6: Renderer And Examples

**Files:**
- Create: `Sources/MacNativeKitRenderer/MNKRenderer.swift`
- Create: `Sources/MacNativeKitRenderer/MNKRenderContext.swift`
- Create: `Sources/MacNativeKitRenderer/MNKRenderNode.swift`
- Create: `Sources/MacNativeKitRenderer/MNKRenderError.swift`
- Create: `Sources/MacNativeKit/MacNativeKit.swift`
- Create: `Examples/PastePopReference/README.md`
- Create: `Examples/PastePopReference/PastePopSettings.dsl`
- Create: `Examples/PastePopReference/PastePopSettingsExample.swift`
- Create: `Examples/PastePopReference/PastePopRendererExample.swift`

- [ ] **Step 1: Implement render result and context**

Return structured success or failure instead of crashing. Resolve `root` and forward references from the parsed document.

- [ ] **Step 2: Render settings components**

Map each v0.1 component to native SwiftUI views using tokens and registered component specs.

- [ ] **Step 3: Add PastePop DSL example**

Add the required DSL exactly as runtime input and Swift examples that use `MNKNativeMacLibrary.settings` plus `MNKRenderer`.

- [ ] **Step 4: Run renderer tests**

Run: `swift test --filter MacNativeKitRendererTests`

Expected: PASS.

### Task 7: Docs, Guardrails, Full Verification

**Files:**
- Create: `README.md`
- Create: `LICENSE`
- Create: `AGENTS.md`
- Create: `Docs/Architecture.md`
- Create: `Docs/OpenUICompatibility.md`
- Create: `Docs/NativeMacLibrary.md`
- Create: `Docs/PromptGenerator.md`
- Create: `Docs/Parser.md`
- Create: `Docs/Renderer.md`
- Create: `Docs/AgentPolicy.md`
- Create: `Docs/ForbiddenPatterns.md`
- Create: `Docs/PastePopIntegration.md`
- Create: `Scripts/check-forbidden-patterns.sh`

- [ ] **Step 1: Write docs and policy**

Document the OpenUI-style runtime, native-only renderer, v0.1 DSL, forbidden patterns, and PastePop integration.

- [ ] **Step 2: Implement forbidden pattern script**

Scan `Sources` and `Examples` for prohibited fake glass, direct AppKit shell, hard-coded widths, direct SwiftUI settings examples, React, Node, Zod, and copied web stack patterns.

- [ ] **Step 3: Run full verification**

Run:

```bash
swift build
swift test
bash Scripts/check-forbidden-patterns.sh
```

Expected: all commands PASS.
