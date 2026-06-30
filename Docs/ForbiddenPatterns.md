# Forbidden Patterns

`Scripts/check-forbidden-patterns.sh` prevents manual contracted UI and direct shell work from entering consumer examples.

Forbidden in manual source/examples:

- `NavigationSplitView`
- `List(selection:`
- `Toggle(`
- `Picker(`
- `Slider(`
- `Button(`
- `TextField(`
- `Form(`
- `Section(`
- `RoundedRectangle`
- `Capsule`
- `Color.gray.opacity`
- `Color.black.opacity`
- `Material.ultraThin`
- `NSWindow`
- `NSPanel`
- `NSStatusItem`

Allowed owner paths:

- `Sources/MacNativeKitShell/`
- `Sources/MacNativeKitCodegen/`
- `Sources/MacNativeKitContracts/`
- `Sources/MacNativeKitNativeLibrary/`
- `Sources/MacNativeKitRuntime/`
- `Sources/MacNativeKitRenderer/`
- `Tests/`
- `Generated/`

Generated code must still pass `Scripts/check-generated-code.sh`, which checks headers, stable manifest hashes, profile-token references, and forbidden fake style patterns.
