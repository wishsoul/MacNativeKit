import MacNativeKitSchema

public enum MNKNativeMacLibrary {
    public static var settings: MNKLibrary {
        var builder = MNKLibraryBuilder(rootComponentName: "SettingsScene")
        MNKSettingsComponents.register(into: &builder)
        return builder.build()
    }

    public static var v02: MNKLibrary {
        var builder = MNKLibraryBuilder(rootComponentName: "AppSurface")
        MNKSettingsComponents.register(into: &builder)
        MNKSettingsWindowComponents.register(into: &builder)
        MNKHotKeyComponents.register(into: &builder)
        MNKMenuBarManifestComponents.register(into: &builder)
        MNKFloatingPanelManifestComponents.register(into: &builder)
        return builder.build()
    }

    public static var v03: MNKLibrary {
        var builder = MNKLibraryBuilder(rootComponentName: "AppSurface")
        MNKSettingsComponents.register(into: &builder)
        MNKSettingsWindowComponents.register(into: &builder)
        MNKHotKeyComponents.register(into: &builder)
        MNKMenuBarManifestComponents.register(into: &builder)
        MNKFloatingPanelManifestComponents.register(into: &builder)
        MNKV03Components.register(into: &builder)
        return builder.build()
    }
}
