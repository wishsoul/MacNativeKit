# MacNativeKit v0.3 Codegen Contract Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade MacNativeKit to a v0.3 contract-and-codegen architecture where DSL is validated against component contracts, design profiles provide fixed tokens, and generated Swift/AppKit source under `Generated/` is the production output path.

**Architecture:** Preserve the existing assignment-based DSL parser and v0.2 runtime preview renderer, then add `MacNativeKitContracts`, `MacNativeKitCodegen`, and `MacNativeKitRuntime` boundaries around it. `MNKNativeMacLibrary.v03` owns component registration, contracts describe native mappings and codegen/runtime coverage, `MNKSwiftUICodeGenerator` writes deterministic Swift source, and shell manifests keep AppKit usage behind `MacNativeKitShell`.

**Tech Stack:** Swift 6.3, SwiftPM, SwiftUI, AppKit inside shell only, XCTest, bash guardrail scripts, no third-party dependencies.

---

### Task 1: Red Tests For v0.3 Contracts And Codegen

**Files:**
- Create: `Tests/MacNativeKitContractsTests/ContractValidatorTests.swift`
- Create: `Tests/MacNativeKitCodegenTests/SwiftUICodeGeneratorTests.swift`
- Create: `Tests/MacNativeKitCodegenTests/PastePopCodegenTests.swift`
- Modify: `Tests/MacNativeKitDesignTests/DesignTokenTests.swift`
- Modify: `Package.swift`

- [ ] Add tests that require every v0.3 component to have a contract with native mapping, design token scope, codegen template, runtime preview renderer, diagnostics, and fixture path.
- [ ] Add tests that generate PastePop settings, menu bar, history panel, surface manifest, and `GeneratedFileManifest.json` deterministically.
- [ ] Add tests that verify generated Swift references design profile tokens and does not contain raw style constants.
- [ ] Run `swift test --filter MacNativeKitContractsTests` and confirm it fails because the target does not exist.
- [ ] Run `swift test --filter MacNativeKitCodegenTests` and confirm it fails because the target does not exist.

### Task 2: Contract Module

**Files:**
- Create: `Sources/MacNativeKitContracts/MNKComponentContract.swift`
- Create: `Sources/MacNativeKitContracts/MNKContractRegistry.swift`
- Create: `Sources/MacNativeKitContracts/MNKContractValidator.swift`
- Modify: `Sources/MacNativeKitSchema/MNKComponentSpec.swift`
- Modify: `Sources/MacNativeKitNativeLibrary/MNKNativeMacLibrary.swift`
- Modify: `Package.swift`

- [ ] Add `MNKComponentContract`, `MNKNativeControlMapping`, `MNKForbiddenCustomizationPolicy`, `MNKCodegenTemplate`, and `MNKContractDiagnosticSpec`.
- [ ] Add `MNKContractRegistry.v03` with contracts for SettingsWindow, SettingsSidebar, SettingsTab, SettingsPage, SettingsSection, ToggleRow, PickerRow, SliderRow, TextFieldRow, ButtonRow, MenuBar, MenuItem, FloatingPanel, HistoryList, HistoryItem, EmptyState, and PermissionState.
- [ ] Add `MNKContractValidator.validate(library:registry:)` and fixture coverage checks.
- [ ] Add `MNKNativeMacLibrary.v03` with all v0.3 DSL components registered before codegen uses them.

### Task 3: Design Profile Module

**Files:**
- Create: `Sources/MacNativeKitDesign/MNKDesignProfile.swift`
- Create: `Sources/MacNativeKitDesign/MNKDesignProfileRegistry.swift`
- Create: `Sources/MacNativeKitDesign/MNKTokenSnapshot.swift`
- Create: `Examples/PastePopReference/Design/PastePopDesignProfile.swift`
- Create: `Examples/PastePopReference/Design/PastePopDesignProfile.snapshot.json`
- Create: `Sources/MacNativeKitDesign/MNKDefaultMacDesignProfile.snapshot.json`

- [ ] Add serializable typography, spacing, layout, control, surface, icon, and motion token structs.
- [ ] Add `MNKDefaultMacDesignProfile.profile` and `MNKDesignProfileRegistry`.
- [ ] Add deterministic JSON snapshot generation with sorted keys and stable formatting.
- [ ] Add a PastePop design profile and snapshot.

### Task 4: Codegen Module

**Files:**
- Create: `Sources/MacNativeKitCodegen/MNKSwiftUICodeGenerator.swift`
- Create: `Sources/MacNativeKitCodegen/MNKAppKitShellCodeGenerator.swift`
- Create: `Sources/MacNativeKitCodegen/MNKGeneratedFileManifest.swift`
- Create: `Sources/MacNativeKitCodegen/MNKCodegenDiagnostics.swift`
- Modify: `Package.swift`

- [ ] Add deterministic codegen from DSL source path plus design profile into generated Swift file values.
- [ ] Generate headers containing source DSL path, profile id, and generator version `v0.3-codegen-contract`.
- [ ] Generate SwiftUI settings/menu/history source that uses `NavigationSplitView`, `List`, `Form`, `Section`, `Toggle`, `Picker`, `Slider`, `Button`, `TextField`, and `Label` only inside generated files.
- [ ] Generate surface manifest Swift routed through `MacNativeKitShell` manifest types.
- [ ] Generate `GeneratedFileManifest.json` with source path, profile id, output path, content hash, generator version, and deterministic build id.

### Task 5: Runtime Boundary And PastePop Reference

**Files:**
- Create: `Sources/MacNativeKitRuntime/MNKPreviewRenderer.swift`
- Create: `Sources/MacNativeKitRuntime/MNKRuntimeDiagnostics.swift`
- Create: `Examples/PastePopReference/DSL/PastePopSettings.dsl`
- Create: `Examples/PastePopReference/DSL/PastePopMenuBar.dsl`
- Create: `Examples/PastePopReference/DSL/PastePopHistoryPanel.dsl`
- Create: `Examples/PastePopReference/Generated/PastePopSettingsView.generated.swift`
- Create: `Examples/PastePopReference/Generated/PastePopMenuBar.generated.swift`
- Create: `Examples/PastePopReference/Generated/PastePopHistoryPanel.generated.swift`
- Create: `Examples/PastePopReference/Generated/PastePopSurfaceManifest.generated.swift`
- Create: `Examples/PastePopReference/Generated/GeneratedFileManifest.json`
- Create: `Examples/PastePopReference/ViewModels/PastePopSettingsViewModel.swift`
- Create: `Examples/PastePopReference/ViewModels/PastePopHistoryViewModel.swift`

- [ ] Keep runtime preview available through `MNKPreviewRenderer` while documenting it as non-production.
- [ ] Move PastePop UI intent into `Examples/PastePopReference/DSL/`.
- [ ] Keep manual PastePop code limited to placeholder state, bindings, and actions.
- [ ] Ensure generated Swift files compile as package sources or test fixtures without manual edits.

### Task 6: Scripts And Documentation

**Files:**
- Modify: `Scripts/check-forbidden-patterns.sh`
- Create: `Scripts/check-contract-integrity.sh`
- Create: `Scripts/check-generated-code.sh`
- Create: `Scripts/check-design-token-snapshots.sh`
- Modify: `AGENTS.md`
- Modify: `Docs/Architecture.md`
- Create: `Docs/DSL-v0.3.md`
- Create: `Docs/ComponentContracts.md`
- Create: `Docs/NativeControlMapping.md`
- Create: `Docs/DesignProfiles.md`
- Create: `Docs/Codegen.md`
- Create: `Docs/RuntimePreview.md`
- Create: `Docs/AppKitShell.md`
- Create: `Docs/PastePopReference.md`
- Modify: `Docs/AgentPolicy.md`
- Modify: `Docs/ForbiddenPatterns.md`

- [ ] Make scripts fail on manual contracted UI in examples while allowing generated, shell, codegen, tests, and runtime preview owner code.
- [ ] Document that DSL is the AI-facing input, generated Swift/AppKit source is production output, design profiles own visual constants, and runtime rendering is preview-only.
- [ ] Update AGENTS.md with MacNativeKit Agent Policy v0.3.

### Task 7: Acceptance Verification

**Files:**
- All modified files

- [ ] Run `swift build`.
- [ ] Run `swift test`.
- [ ] Run `bash Scripts/check-forbidden-patterns.sh`.
- [ ] Run `bash Scripts/check-contract-integrity.sh`.
- [ ] Run `bash Scripts/check-generated-code.sh`.
- [ ] Run `bash Scripts/check-design-token-snapshots.sh`.
- [ ] Inspect `git status --short` and report unrelated pre-existing changes separately.
