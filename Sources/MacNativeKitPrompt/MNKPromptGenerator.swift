import MacNativeKitSchema

public struct MNKPromptGenerator {
    private let library: MNKLibrary
    private let options: MNKPromptOptions

    public init(library: MNKLibrary, options: MNKPromptOptions = MNKPromptOptions()) {
        self.library = library
        self.options = options
    }

    public func generate() -> String {
        var lines: [String] = [
            "You output only MacNativeKit DSL.",
            "Do not output SwiftUI.",
            "Do not output AppKit.",
            "Do not output HTML.",
            "Do not output JSON.",
            "Do not output JSON UI.",
            "Do not create fake glass.",
            "Do not create custom sidebar selection.",
            "Do not use web-style cards for macOS settings.",
            "Keep UI native macOS.",
            "Start with root = \(library.rootComponentName)(...).",
            "Use only registered components.",
            "Use positional arguments only.",
            "One assignment per line.",
            "Forward references are allowed.",
            "Use simple components instead of deeply nested objects.",
            "Use SettingsSection / SettingsRow components for settings UI.",
            "",
            "## Component Signatures"
        ]

        for component in library.components {
            lines.append(MNKComponentSignature.describedSignature(for: component))
        }

        if !options.additionalRules.isEmpty {
            lines.append("")
            lines.append("## Additional Rules")
            lines.append(contentsOf: options.additionalRules.map { "- \($0)" })
        }

        return lines.joined(separator: "\n")
    }
}
