# Forbidden Patterns

The script `Scripts/check-forbidden-patterns.sh` scans `Sources` and `Examples` for patterns that would bypass the runtime or fake native UI.

Forbidden examples include:

- `Color.gray.opacity`
- `Color.black.opacity`
- `.fill(.black.opacity`
- `.fill(.gray.opacity`
- `NSStatusBar.system.statusItem`
- `NSPanel(`
- `NSWindow(`
- Hard-coded `.frame(width: 180|220|240)`
- Direct SwiftUI settings pages in `Examples`
- Direct AppKit shell creation in `Examples`

Use design tokens, material boundaries, shell placeholders, and the renderer instead.
