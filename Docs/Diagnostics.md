# Diagnostics

`MNKDiagnostic` is the structured error format returned by `MNKRenderer.renderOutput(_:)`.

Fields:

- severity
- code
- message
- line
- column
- componentName
- suggestion

Required codes include `missing_root`, `unknown_component`, `arity_mismatch`, `type_mismatch`, `unresolved_reference`, `cyclic_reference`, `invalid_surface_root`, `unsupported_component_for_renderer`, `duplicate_assignment`, and `invalid_action_id`.

Diagnostics are safer than crashes because they can be shown to developers, rendered as error UI, or sent to `MNKCorrectionPromptGenerator`.
