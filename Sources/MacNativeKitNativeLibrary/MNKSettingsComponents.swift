import MacNativeKitSchema

public enum MNKSettingsComponents {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "SettingsScene",
                description: "Native macOS settings scene",
                props: [
                    MNKPropSpec(name: "sections", type: .array(.component("SettingsSection")), description: "Settings sections")
                ],
                rendererID: "settingsScene"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "SettingsSection",
                description: "Native settings section",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Section title"),
                    MNKPropSpec(name: "rows", type: .array(.component("SettingsRow")), description: "Settings rows")
                ],
                rendererID: "settingsSection"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "ToggleRow",
                description: "Native settings toggle row",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Row title"),
                    MNKPropSpec(name: "description", type: .string, isOptional: true, description: "Optional helper text"),
                    MNKPropSpec(name: "value", type: .boolean, description: "Toggle state")
                ],
                rendererID: "toggleRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "ButtonRow",
                description: "Native settings button row",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Row title"),
                    MNKPropSpec(name: "description", type: .string, isOptional: true, description: "Optional helper text"),
                    MNKPropSpec(name: "buttonTitle", type: .string, description: "Button label"),
                    MNKPropSpec(name: "action", type: .string, isOptional: true, description: "Optional action id")
                ],
                rendererID: "buttonRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "PickerRow",
                description: "Native settings picker row",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Row title"),
                    MNKPropSpec(name: "description", type: .string, isOptional: true, description: "Optional helper text"),
                    MNKPropSpec(name: "options", type: .array(.string), description: "Picker options"),
                    MNKPropSpec(name: "selected", type: .string, description: "Selected option")
                ],
                rendererID: "pickerRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "SliderRow",
                description: "Native settings slider row",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Row title"),
                    MNKPropSpec(name: "description", type: .string, isOptional: true, description: "Optional helper text"),
                    MNKPropSpec(name: "value", type: .number, description: "Slider value")
                ],
                rendererID: "sliderRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "TextRow",
                description: "Native settings text row",
                props: [
                    MNKPropSpec(name: "title", type: .string, description: "Row title"),
                    MNKPropSpec(name: "description", type: .string, isOptional: true, description: "Optional helper text")
                ],
                rendererID: "textRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "FooterText",
                description: "Native settings footer text",
                props: [
                    MNKPropSpec(name: "text", type: .string, description: "Footer copy")
                ],
                rendererID: "footerText",
                families: ["SettingsRow"]
            )
        )
    }
}
