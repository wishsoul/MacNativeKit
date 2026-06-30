# Native Control Mapping

Contracts map semantic DSL components to native macOS controls.

Examples:

- `SettingsWindow` maps to SwiftUI `NavigationSplitView` and the settings window shell role.
- `SettingsSidebar` maps to SwiftUI `List(selection:)`.
- `SettingsSection` maps to SwiftUI `Section`.
- `ToggleRow` maps to SwiftUI `Toggle`.
- `PickerRow` maps to SwiftUI `Picker`.
- `SliderRow` maps to SwiftUI `Slider`.
- `TextFieldRow` maps to SwiftUI `TextField`.
- `MenuBar` maps to AppKit `NSStatusItem` through `MacNativeKitShell`.
- `FloatingPanel` maps to AppKit `NSPanel` through `MacNativeKitShell`.

Manual examples must not instantiate these contracted controls directly. Generated files may contain native SwiftUI because codegen is the production output path.
