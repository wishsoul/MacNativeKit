# Parser

`MNKParser` parses MacNativeKit DSL into `MNKDocument`.

Example:

```text
root = SettingsScene([general])
general = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically", true)
```

The parser supports one assignment after another, including multi-line arrays. It returns structured `MNKParseError` values and does not crash on invalid syntax.
