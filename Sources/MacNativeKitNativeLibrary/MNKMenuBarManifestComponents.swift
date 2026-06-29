import MacNativeKitSchema

public enum MNKMenuBarManifestComponents {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "MenuBar",
                description: "Menu bar surface manifest",
                props: [
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "systemImage", type: .string),
                    MNKPropSpec(name: "items", type: .array(.component("MenuBarItem")))
                ],
                rendererID: "menuBar"
            )
        )

        builder.register(MNKComponentSpec(name: "MenuItem", description: "Menu item action", props: [
            MNKPropSpec(name: "title", type: .string),
            MNKPropSpec(name: "action", type: .string)
        ], rendererID: "menuItem", families: ["MenuBarItem"]))

        builder.register(MNKComponentSpec(name: "MenuSeparator", description: "Menu separator", props: [], rendererID: "menuSeparator", families: ["MenuBarItem"]))

        builder.register(MNKComponentSpec(name: "MenuVersion", description: "Menu version text", props: [
            MNKPropSpec(name: "text", type: .string)
        ], rendererID: "menuVersion", families: ["MenuBarItem"]))

        builder.register(MNKComponentSpec(name: "MenuToggle", description: "Menu toggle action", props: [
            MNKPropSpec(name: "title", type: .string),
            MNKPropSpec(name: "value", type: .boolean),
            MNKPropSpec(name: "action", type: .string)
        ], rendererID: "menuToggle", families: ["MenuBarItem"]))
    }
}
