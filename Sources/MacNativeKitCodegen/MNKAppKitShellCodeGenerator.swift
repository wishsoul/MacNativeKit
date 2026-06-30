import MacNativeKitContracts
import MacNativeKitDesign
import MacNativeKitNativeLibrary
import MacNativeKitSchema

public struct MNKAppKitShellCodeGenerator: Sendable {
    private let swiftUIGenerator: MNKSwiftUICodeGenerator

    public init(library: MNKLibrary = MNKNativeMacLibrary.v03, contracts: MNKContractRegistry = .v03) {
        swiftUIGenerator = MNKSwiftUICodeGenerator(library: library, contracts: contracts)
    }

    public func generateSurfaceManifest(
        sourcePath: String,
        source: String,
        outputFileName: String,
        designProfile: MNKDesignProfile,
        outputDirectory: String
    ) throws -> MNKCodegenResult {
        try swiftUIGenerator.generate(
            inputs: [
                MNKCodegenInput(
                    sourcePath: sourcePath,
                    source: source,
                    outputFileName: outputFileName,
                    surface: .surfaceManifest
                )
            ],
            designProfile: designProfile,
            outputDirectory: outputDirectory
        )
    }
}
