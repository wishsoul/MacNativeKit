import MacNativeKitSchema

public enum MNKHotKeyComponents {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "HotKeyRecorderRow",
                description: "Placeholder hotkey recorder row",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "description", type: .string, isOptional: true),
                    MNKPropSpec(name: "value", type: .string),
                    MNKPropSpec(name: "action", type: .string)
                ],
                rendererID: "hotKeyRecorderRow",
                families: ["SettingsRow"]
            )
        )
    }
}
