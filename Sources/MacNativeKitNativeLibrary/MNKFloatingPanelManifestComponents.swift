import MacNativeKitSchema

public enum MNKFloatingPanelManifestComponents {
    public static func register(into builder: inout MNKLibraryBuilder) {
        builder.register(
            MNKComponentSpec(
                name: "FloatingPanel",
                description: "Floating panel surface manifest",
                props: [
                    MNKPropSpec(name: "id", type: .string),
                    MNKPropSpec(name: "title", type: .string),
                    MNKPropSpec(name: "position", type: .string),
                    MNKPropSpec(name: "behavior", type: .string),
                    MNKPropSpec(name: "content", type: .array(.component("FloatingPanelContent")))
                ],
                rendererID: "floatingPanel"
            )
        )

        builder.register(MNKComponentSpec(name: "SearchField", description: "Panel search field", props: [
            MNKPropSpec(name: "placeholder", type: .string),
            MNKPropSpec(name: "action", type: .string)
        ], rendererID: "searchField", families: ["FloatingPanelContent"]))

        builder.register(MNKComponentSpec(name: "HistoryList", description: "Static history list", props: [
            MNKPropSpec(name: "items", type: .array(.component("HistoryItem")))
        ], rendererID: "historyList", families: ["FloatingPanelContent"]))

        builder.register(MNKComponentSpec(name: "HistoryItem", description: "Static history item", props: [
            MNKPropSpec(name: "title", type: .string),
            MNKPropSpec(name: "subtitle", type: .string, isOptional: true),
            MNKPropSpec(name: "source", type: .string, isOptional: true)
        ], rendererID: "historyItem"))

        builder.register(MNKComponentSpec(name: "EmptyState", description: "Panel empty state", props: [
            MNKPropSpec(name: "title", type: .string),
            MNKPropSpec(name: "description", type: .string, isOptional: true)
        ], rendererID: "emptyState", families: ["FloatingPanelContent"]))

        builder.register(MNKComponentSpec(name: "PanelFooter", description: "Panel footer text", props: [
            MNKPropSpec(name: "text", type: .string)
        ], rendererID: "panelFooter", families: ["FloatingPanelContent"]))
    }
}
