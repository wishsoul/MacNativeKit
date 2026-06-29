# Native Mac Library

`MNKNativeMacLibrary.settings` registers the v0.1 settings components:

- `SettingsScene`
- `SettingsSection`
- `ToggleRow`
- `ButtonRow`
- `PickerRow`
- `SliderRow`
- `TextRow`
- `FooterText`

Each component has a schema in `MNKComponentSpec`. The renderer maps each registered component to native SwiftUI controls. Future component families should follow the same rule: register schema first, then render through `MNKRenderer`.
