import MacNativeKitSchema

public enum MNKSettingsWindowComponents {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "AppSurface",
                description: "macOS app surface collection",
                props: [
                    MNKPropSpec(name: "settings", type: .component("SettingsWindow")),
                    MNKPropSpec(name: "menuBar", type: .component("MenuBar")),
                    MNKPropSpec(name: "panels", type: .array(.component("FloatingPanel")))
                ],
                rendererID: "appSurface"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "SettingsWindow",
                description: "Native macOS settings window with sidebar",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "tabs", type: .array(.component("SettingsTab")))
                ],
                rendererID: "settingsWindow"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "SettingsTab",
                description: "Settings sidebar tab",
                props: [
                    MNKPropSpec(name: "id", type: .string),
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "systemImage", type: .string),
                    MNKPropSpec(name: "pages", type: .array(.component("SettingsPage")))
                ],
                rendererID: "settingsTab"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "SettingsPage",
                description: "Settings detail page",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "sections", type: .array(.component("SettingsSection")))
                ],
                rendererID: "settingsPage"
            )
        )
    }
}
