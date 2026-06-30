# Agent Policy

MacNativeKit Agent Policy v0.3:

Agents edit DSL / UI Spec, not arbitrary SwiftUI. Generated SwiftUI/AppKit source is committed under `Generated/` and must not be manually edited.

Agents may edit DSL files, tests, documentation, parser code, contract code, design profile code, runtime preview code, and codegen implementation.

Agents may not manually create contracted UI in examples, directly instantiate AppKit shell objects outside `MacNativeKitShell`, add arbitrary visual constants, add fake native controls, or create custom switches, fake sidebars, fake glass, web-style cards, or hand-built settings rows.

If a UI capability is missing, add or extend a component contract first. If a visual change is needed, update the design profile and snapshot first. If a native behavior is needed, add it through Shell or Codegen.
