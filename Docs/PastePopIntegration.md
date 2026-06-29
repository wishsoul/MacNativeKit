# PastePop Integration

PastePop is a reference consumer, not business logic inside MacNativeKit. The v0.1 example lives in `Examples/PastePopReference`.

Rules:

- Put settings structure in DSL.
- Use `MNKNativeMacLibrary.settings`.
- Use `MNKRenderer`.
- Do not implement clipboard history, SwiftData, global hotkeys, menu bar behavior, or PastePop-specific AppKit shell behavior in MacNativeKit.
