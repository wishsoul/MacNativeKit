# Agent Policy

Agents building on MacNativeKit must output DSL, not SwiftUI or AppKit. Components must be registered before use. Examples must route through parser, schema, and renderer.

Forbidden agent output:

- SwiftUI source.
- AppKit source.
- HTML.
- JSON UI.
- CSS.
- Fake glass.
- Unregistered components.
- Named arguments.
- Web-style macOS settings cards.

Preferred output:

```text
root = SettingsScene([general])
general = SettingsSection("General", [launchAtLogin])
launchAtLogin = ToggleRow("Launch at Login", "Open automatically", true)
```
