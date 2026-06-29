import MacNativeKitSchema

public enum MNKNativeMacLibrary {
    public static var settings: MNKLibrary {
        var builder = MNKLibraryBuilder(rootComponentName: "SettingsScene")
        MNKSettingsComponents.register(into: &builder)
        return builder.build()
    }
}
