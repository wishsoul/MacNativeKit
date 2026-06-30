// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "MacNativeKit",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .library(name: "MacNativeKit", targets: ["MacNativeKit"]),
        .library(name: "MacNativeKitLang", targets: ["MacNativeKitLang"]),
        .library(name: "MacNativeKitSchema", targets: ["MacNativeKitSchema"]),
        .library(name: "MacNativeKitContracts", targets: ["MacNativeKitContracts"]),
        .library(name: "MacNativeKitPrompt", targets: ["MacNativeKitPrompt"]),
        .library(name: "MacNativeKitCodegen", targets: ["MacNativeKitCodegen"]),
        .library(name: "MacNativeKitRuntime", targets: ["MacNativeKitRuntime"]),
        .library(name: "MacNativeKitRenderer", targets: ["MacNativeKitRenderer"]),
        .library(name: "MacNativeKitNativeLibrary", targets: ["MacNativeKitNativeLibrary"]),
        .library(name: "MacNativeKitDesign", targets: ["MacNativeKitDesign"]),
        .library(name: "MacNativeKitMaterial", targets: ["MacNativeKitMaterial"]),
        .library(name: "MacNativeKitShell", targets: ["MacNativeKitShell"]),
        .library(name: "PastePopReferenceExample", targets: ["PastePopReferenceExample"]),
        .executable(name: "MacNativeKitExamples", targets: ["MacNativeKitExamples"])
    ],
    targets: [
        .target(
            name: "MacNativeKit",
            dependencies: [
                "MacNativeKitLang",
                "MacNativeKitSchema",
                "MacNativeKitContracts",
                "MacNativeKitPrompt",
                "MacNativeKitCodegen",
                "MacNativeKitRuntime",
                "MacNativeKitRenderer",
                "MacNativeKitNativeLibrary",
                "MacNativeKitDesign",
                "MacNativeKitMaterial",
                "MacNativeKitShell"
            ]
        ),
        .target(name: "MacNativeKitLang", dependencies: ["MacNativeKitSchema"]),
        .target(name: "MacNativeKitSchema"),
        .target(name: "MacNativeKitContracts", dependencies: ["MacNativeKitSchema"]),
        .target(name: "MacNativeKitPrompt", dependencies: ["MacNativeKitSchema", "MacNativeKitRenderer"]),
        .target(
            name: "MacNativeKitCodegen",
            dependencies: [
                "MacNativeKitContracts",
                "MacNativeKitDesign",
                "MacNativeKitLang",
                "MacNativeKitNativeLibrary",
                "MacNativeKitSchema"
            ]
        ),
        .target(name: "MacNativeKitRuntime", dependencies: ["MacNativeKitRenderer"]),
        .target(name: "MacNativeKitDesign", exclude: ["MNKDefaultMacDesignProfile.snapshot.json"]),
        .target(name: "MacNativeKitMaterial", dependencies: ["MacNativeKitDesign"]),
        .target(name: "MacNativeKitShell", dependencies: ["MacNativeKitRenderer"]),
        .target(name: "MacNativeKitNativeLibrary", dependencies: ["MacNativeKitSchema"]),
        .target(
            name: "MacNativeKitRenderer",
            dependencies: [
                "MacNativeKitLang",
                "MacNativeKitSchema",
                "MacNativeKitNativeLibrary",
                "MacNativeKitDesign",
                "MacNativeKitMaterial"
            ]
        ),
        .target(
            name: "PastePopReferenceExample",
            dependencies: [
                "MacNativeKit",
                "MacNativeKitDesign",
                "MacNativeKitRenderer"
            ],
            path: "Examples/PastePopReference",
            exclude: [
                "DSL",
                "Design/PastePopDesignProfile.snapshot.json",
                "Generated/GeneratedFileManifest.json",
                "PastePopAppSurface.dsl",
                "PastePopHistoryPanel.dsl",
                "PastePopMenuBar.dsl",
                "PastePopSettings.dsl",
                "PastePopSettingsWindow.dsl",
                "README.md"
            ]
        ),
        .executableTarget(
            name: "MacNativeKitExamples",
            dependencies: [
                "PastePopReferenceExample"
            ],
            path: "Examples/MacNativeKitExamples"
        ),
        .testTarget(name: "MacNativeKitLangTests", dependencies: ["MacNativeKitLang", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitSchemaTests", dependencies: ["MacNativeKitSchema", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitContractsTests", dependencies: ["MacNativeKitContracts", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitPromptTests", dependencies: ["MacNativeKitPrompt", "MacNativeKitNativeLibrary", "MacNativeKitRenderer"]),
        .testTarget(name: "MacNativeKitCodegenTests", dependencies: ["MacNativeKitCodegen", "MacNativeKitContracts", "MacNativeKitDesign", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitRendererTests", dependencies: ["MacNativeKitRenderer", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitDesignTests", dependencies: ["MacNativeKitDesign"]),
        .testTarget(name: "MacNativeKitGuardrailTests")
    ]
)
