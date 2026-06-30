import MacNativeKitSchema

public enum MNKV03Components {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "SettingsSidebar",
                description: "Settings sidebar intent for generated NavigationSplitView sidebars",
                props: [
                    MNKPropSpec(name: "selection", type: .string),
                    MNKPropSpec(name: "tabs", type: .array(.component("SettingsTab")))
                ],
                rendererID: "settingsSidebar"
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "TextFieldRow",
                description: "Native settings text field row",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "description", type: .string, isOptional: true),
                    MNKPropSpec(name: "text", type: .string)
                ],
                rendererID: "textFieldRow",
                families: ["SettingsRow"]
            )
        )

        builder.register(
            MNKComponentSpec(
                name: "PermissionState",
                description: "Permission prompt state for panels and settings",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "description", type: .string),
                    MNKPropSpec(name: "action", type: .string)
                ],
                rendererID: "permissionState",
                families: ["FloatingPanelContent"]
            )
        )
    }
}
