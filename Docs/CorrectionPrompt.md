# Correction Prompt

`MNKCorrectionPromptGenerator` converts diagnostics into an LLM repair prompt.

The prompt includes:

- original DSL
- diagnostic code and message
- diagnostic line and suggestion when available
- available component signatures
- strict instructions to return only corrected MacNativeKit DSL

It forbids SwiftUI, AppKit, HTML, JSON, and explanations.
