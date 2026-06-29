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
        .library(name: "MacNativeKitPrompt", targets: ["MacNativeKitPrompt"]),
        .library(name: "MacNativeKitRenderer", targets: ["MacNativeKitRenderer"]),
        .library(name: "MacNativeKitNativeLibrary", targets: ["MacNativeKitNativeLibrary"]),
        .library(name: "MacNativeKitDesign", targets: ["MacNativeKitDesign"]),
        .library(name: "MacNativeKitMaterial", targets: ["MacNativeKitMaterial"]),
        .library(name: "MacNativeKitShell", targets: ["MacNativeKitShell"])
    ],
    targets: [
        .target(
            name: "MacNativeKit",
            dependencies: [
                "MacNativeKitLang",
                "MacNativeKitSchema",
                "MacNativeKitPrompt",
                "MacNativeKitRenderer",
                "MacNativeKitNativeLibrary",
                "MacNativeKitDesign",
                "MacNativeKitMaterial",
                "MacNativeKitShell"
            ]
        ),
        .target(name: "MacNativeKitLang", dependencies: ["MacNativeKitSchema"]),
        .target(name: "MacNativeKitSchema"),
        .target(name: "MacNativeKitPrompt", dependencies: ["MacNativeKitSchema", "MacNativeKitRenderer"]),
        .target(name: "MacNativeKitDesign"),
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
        .testTarget(name: "MacNativeKitLangTests", dependencies: ["MacNativeKitLang", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitSchemaTests", dependencies: ["MacNativeKitSchema", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitPromptTests", dependencies: ["MacNativeKitPrompt", "MacNativeKitNativeLibrary", "MacNativeKitRenderer"]),
        .testTarget(name: "MacNativeKitRendererTests", dependencies: ["MacNativeKitRenderer", "MacNativeKitNativeLibrary"]),
        .testTarget(name: "MacNativeKitDesignTests", dependencies: ["MacNativeKitDesign"])
    ]
)
