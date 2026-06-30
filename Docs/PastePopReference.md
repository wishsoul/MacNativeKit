# PastePop Reference

`Examples/PastePopReference` is the v0.3 validation consumer.

Source of truth:

- DSL: `Examples/PastePopReference/DSL/`
- Design profile: `Examples/PastePopReference/Design/`
- Generated Swift: `Examples/PastePopReference/Generated/`
- Placeholder state/actions: `Examples/PastePopReference/ViewModels/`

Rules:

- PastePop UI intent lives in DSL.
- PastePop visual identity lives in `PastePopDesignProfile`.
- PastePop generated SwiftUI lives in `Generated/`.
- Manual code owns placeholder state, bindings, and actions only.
- Manual code must not recreate contracted UI by hand.

Non-goals: clipboard monitoring, persistence, paste automation, login item behavior, update checking, global hotkeys, iCloud sync, and AI features.
