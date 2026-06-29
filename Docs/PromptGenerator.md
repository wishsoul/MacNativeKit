# Prompt Generator

`MNKPromptGenerator` turns an `MNKLibrary` into a system prompt. The prompt tells agents to output only MacNativeKit DSL, start with `root = SettingsScene(...)`, use registered components, use positional arguments, and avoid SwiftUI, AppKit, HTML, JSON, fake glass, custom sidebar selection, and web-style settings cards.

Component signatures are derived from `MNKComponentSpec`:

```text
ToggleRow(title: string, description: string?, value: boolean)
```

The prompt generator is schema-driven so new components appear in the prompt only after registration.
