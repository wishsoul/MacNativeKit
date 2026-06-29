# MacNativeKit v0.2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade MacNativeKit from a settings-only DSL renderer to a v0.2 multi-surface runtime with SettingsWindow, MenuBar, FloatingPanel, action routing, diagnostics, correction prompts, and PastePop reference DSL.

**Architecture:** Keep v0.1 parser/schema/prompt/renderer modules and add v0.2 capabilities incrementally. `MNKDSLValidator` reports semantic diagnostics; `MNKRenderer` returns `MNKRenderOutput`; MenuBar and FloatingPanel produce manifests plus previews instead of AppKit shell objects.

**Tech Stack:** Swift 6.3, SwiftPM, SwiftUI, AppKit boundary placeholders, XCTest, no third-party dependencies.

---

### Task 1: Branch, Local Inputs, And Tests

**Files:**
- Modify: `.gitignore`
- Create: `Tests/MacNativeKitLangTests/DSLValidatorTests.swift`
- Create: `Tests/MacNativeKitRendererTests/DiagnosticsTests.swift`
- Create: `Tests/MacNativeKitRendererTests/SurfaceManifestTests.swift`
- Create: `Tests/MacNativeKitPromptTests/CorrectionPromptGeneratorTests.swift`
- Modify: existing prompt/schema/renderer/design tests

- [ ] Add tests for v0.2 parser paths, component registration, diagnostics, manifest output, correction prompt output, and PastePop app surface rendering.
- [ ] Run targeted tests and confirm they fail for missing v0.2 APIs.

### Task 2: Schema And Library

**Files:**
- Create: `Sources/MacNativeKitSchema/MNKActionSpec.swift`
- Create: `Sources/MacNativeKitSchema/MNKSurfaceSpec.swift`
- Create: `Sources/MacNativeKitSchema/MNKComponentValidationError.swift`
- Modify: `Sources/MacNativeKitSchema/MNKValueType.swift`
- Modify: `Sources/MacNativeKitSchema/MNKLibrary.swift`
- Modify: `Sources/MacNativeKitSchema/MNKComponentSpec.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKSettingsWindowComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKMenuBarManifestComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKFloatingPanelManifestComponents.swift`
- Create: `Sources/MacNativeKitNativeLibrary/MNKHotKeyComponents.swift`
- Modify: `Sources/MacNativeKitNativeLibrary/MNKNativeMacLibrary.swift`
- Modify: `Sources/MacNativeKitNativeLibrary/MNKSettingsComponents.swift`

- [ ] Add component-family value types and optional action props.
- [ ] Register AppSurface, SettingsWindow, SettingsTab, SettingsPage, MenuBar, MenuItem, MenuSeparator, MenuVersion, MenuToggle, FloatingPanel, SearchField, HistoryList, HistoryItem, EmptyState, PanelFooter, and HotKeyRecorderRow.
- [ ] Keep v0.1 public API compatible.

### Task 3: Diagnostics And Validator

**Files:**
- Create: `Sources/MacNativeKitLang/MNKDSLValidator.swift`
- Create: `Sources/MacNativeKitRenderer/MNKDiagnostic.swift`
- Create: `Sources/MacNativeKitRenderer/MNKDiagnosticSeverity.swift`

- [ ] Add structured diagnostics for missing root, duplicate assignment, unknown component, arity mismatch, type mismatch, unresolved reference, invalid surface root, unsupported renderer, and invalid action id.
- [ ] Add action ID validation using letters, digits, dot, hyphen, and underscore.

### Task 4: Render Output, Manifests, And Actions

**Files:**
- Create: `Sources/MacNativeKitRenderer/MNKRenderOutput.swift`
- Create: `Sources/MacNativeKitRenderer/MNKSurfaceManifest.swift`
- Create: `Sources/MacNativeKitRenderer/MNKMenuBarManifest.swift`
- Create: `Sources/MacNativeKitRenderer/MNKFloatingPanelManifest.swift`
- Create: `Sources/MacNativeKitRenderer/MNKActionRegistry.swift`
- Modify: `Sources/MacNativeKitRenderer/MNKRenderContext.swift`
- Modify: `Sources/MacNativeKitRenderer/MNKRenderer.swift`

- [ ] Add `renderOutput(_:)` while preserving v0.1 `render(_:)`.
- [ ] Build settings, menu bar, and floating panel manifests.
- [ ] Render SettingsWindow with `NavigationSplitView` and sidebar `List(selection:)`.
- [ ] Render MenuBar and FloatingPanel previews only.
- [ ] Wire action IDs through `MNKActionRegistry`.

### Task 5: Prompt And Correction Prompt

**Files:**
- Create: `Sources/MacNativeKitPrompt/MNKCorrectionPromptGenerator.swift`
- Modify: `Sources/MacNativeKitPrompt/MNKPromptGenerator.swift`
- Modify: `Sources/MacNativeKitPrompt/MNKComponentSignature.swift`

- [ ] Include all v0.2 component signatures in prompts through library registration.
- [ ] Add v0.2 surface/action rules.
- [ ] Generate correction prompts from original DSL, diagnostics, and signatures.

### Task 6: PastePop v0.2 Examples And Docs

**Files:**
- Create: `Examples/PastePopReference/PastePopAppSurface.dsl`
- Create: `Examples/PastePopReference/PastePopSettingsWindow.dsl`
- Create: `Examples/PastePopReference/PastePopMenuBar.dsl`
- Create: `Examples/PastePopReference/PastePopHistoryPanel.dsl`
- Create: `Examples/PastePopReference/PastePopAppSurfaceExample.swift`
- Create: `Docs/DSL-v0.2.md`
- Create: `Docs/SurfaceManifest.md`
- Create: `Docs/Diagnostics.md`
- Create: `Docs/CorrectionPrompt.md`
- Create: `Docs/PastePopReference-v0.2.md`
- Modify: `README.md`
- Modify: `AGENTS.md`
- Modify: `Scripts/check-forbidden-patterns.sh`

- [ ] Add PastePop v0.2 DSL as source of truth.
- [ ] Add example that uses renderer output and does not create AppKit shell objects.
- [ ] Document DSL v0.2, manifests, diagnostics, correction prompts, and PastePop placeholders.
- [ ] Strengthen AGENTS and forbidden pattern checks.

### Task 7: Verification And Publish

**Files:**
- All modified files

- [ ] Run `swift build`.
- [ ] Run `swift test`.
- [ ] Run `bash Scripts/check-forbidden-patterns.sh`.
- [ ] Commit v0.2 work.
- [ ] Push branch or merge/push based on final repository state.
