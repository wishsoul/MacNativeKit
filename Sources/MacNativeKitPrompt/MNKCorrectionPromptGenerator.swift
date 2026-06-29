import MacNativeKitRenderer
import MacNativeKitSchema

public struct MNKCorrectionPromptGenerator {
    private let originalDSL: String
    private let diagnostics: [MNKDiagnostic]
    private let library: MNKLibrary

    public init(originalDSL: String, diagnostics: [MNKDiagnostic], library: MNKLibrary) {
        self.originalDSL = originalDSL
        self.diagnostics = diagnostics
        self.library = library
    }

    public func generate() -> String {
        var lines: [String] = [
            "The previous MacNativeKit DSL failed validation.",
            "",
            "Original DSL:",
            "```",
            originalDSL,
            "```",
            "",
            "Errors:"
        ]

        for diagnostic in diagnostics {
            var line = "- [\(diagnostic.code)] \(diagnostic.message)"
            if let lineNumber = diagnostic.line {
                line += " line \(lineNumber)"
            }
            if let suggestion = diagnostic.suggestion {
                line += " Suggestion: \(suggestion)"
            }
            lines.append(line)
        }

        lines.append("")
        lines.append("Available component signatures:")
        for component in library.components {
            lines.append("- \(MNKComponentSignature.signature(for: component))")
        }

        lines.append("")
        lines.append("Return only corrected MacNativeKit DSL.")
        lines.append("Do not return SwiftUI, AppKit, HTML, JSON, or explanations.")
        lines.append("The corrected DSL must keep a root assignment.")

        return lines.joined(separator: "\n")
    }
}
