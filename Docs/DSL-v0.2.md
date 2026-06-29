# DSL v0.2

MacNativeKit DSL v0.2 keeps the v0.1 line-oriented assignment syntax and adds native macOS surface components.

Supported syntax:

- `name = Component(arg1, arg2)`
- strings, numbers, booleans, `null`
- arrays and objects
- references and forward references
- required `root`

Allowed root components:

- `AppSurface(settings: SettingsWindow, menuBar: MenuBar, panels: FloatingPanel[])`
- `SettingsWindow(title: string, tabs: SettingsTab[])`
- `MenuBar(title: string, systemImage: string, items: MenuBarItem[])`
- `FloatingPanel(id: string, title: string, position: string, behavior: string, content: FloatingPanelContent[])`
- legacy `SettingsScene(sections: SettingsSection[])`

Settings use `SettingsWindow`, `SettingsTab`, `SettingsPage`, `SettingsSection`, and settings rows. Menu bar and floating panel DSL produce manifests first. Behavior is expressed with action IDs such as `pastepop.open`, not inline SwiftUI or AppKit code.

Forbidden syntax remains Swift, AppKit, HTML, CSS, JSON UI, named arguments, Query, Mutation, `@Run`, `@Set`, and `@Reset`.
