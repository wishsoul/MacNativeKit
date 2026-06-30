# DSL v0.3

The v0.3 DSL expresses UI intent only. It does not express padding numbers, frame numbers, font sizes, corner radius, opacity, raw colors, raw materials, custom gradients, fake glass, manual stacks, manual lists, manual `NavigationSplitView`, or AppKit object creation.

The current parser remains assignment-based:

```text
root = SettingsWindow("PastePop Settings", [generalTab])
generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
generalPage = SettingsPage("General", [startupSection])
startupSection = SettingsSection("Startup", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically.", true)
```

Allowed v0.3 concepts include `SettingsWindow`, `SettingsSidebar`, `SettingsTab`, `SettingsPage`, `SettingsSection`, `ToggleRow`, `PickerRow`, `SliderRow`, `TextFieldRow`, `ButtonRow`, `MenuBar`, `MenuItem`, `FloatingPanel`, `HistoryList`, `HistoryItem`, `EmptyState`, and `PermissionState`.

Production flow is `DSL -> contract validation -> design profile resolution -> codegen -> Swift compiler`.
