# Design Profiles

Design profiles own visual decisions. DSL files do not contain token values or visual styling.

`MNKDesignProfile` includes typography, spacing, layout, control, surface, icon, and motion token groups. Generated Swift references semantic profile APIs such as:

```swift
profile.spacing.settingsContentPadding
profile.layout.settingsSidebarWidth
profile.controls.settingsRowHeight
profile.typography.settingsLabel
profile.surfaces.floatingPanel
```

Token snapshots are deterministic JSON files. `bash Scripts/check-design-token-snapshots.sh` fails when the current token values differ from committed snapshots.

The PastePop reference profile lives in `Examples/PastePopReference/Design/PastePopDesignProfile.swift`.
