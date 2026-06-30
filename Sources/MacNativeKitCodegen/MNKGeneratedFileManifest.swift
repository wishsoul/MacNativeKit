import Foundation

public enum MNKGeneratedSurfaceKind: String, Codable, Equatable, Sendable {
    case settingsView
    case menuBar
    case historyPanel
    case surfaceManifest
}

public struct MNKCodegenInput: Equatable, Sendable {
    public let sourcePath: String
    public let source: String
    public let outputFileName: String
    public let surface: MNKGeneratedSurfaceKind

    public init(sourcePath: String, source: String, outputFileName: String, surface: MNKGeneratedSurfaceKind) {
        self.sourcePath = sourcePath
        self.source = source
        self.outputFileName = outputFileName
        self.surface = surface
    }
}

public struct MNKGeneratedFile: Codable, Equatable, Sendable {
    public let path: String
    public let content: String

    public init(path: String, content: String) {
        self.path = path
        self.content = content
    }
}

public struct MNKCodegenResult: Equatable, Sendable {
    public let files: [MNKGeneratedFile]
    public let manifest: MNKGeneratedFileManifest

    public init(files: [MNKGeneratedFile], manifest: MNKGeneratedFileManifest) {
        self.files = files
        self.manifest = manifest
    }

    public func file(named name: String) -> MNKGeneratedFile? {
        files.first { ($0.path as NSString).lastPathComponent == name }
    }
}

public struct MNKGeneratedFileManifest: Codable, Equatable, Sendable {
    public let generatorVersion: String
    public let buildID: String
    public let entries: [MNKGeneratedFileManifestEntry]

    public init(
        generatorVersion: String = MNKGeneratorVersion.current,
        buildID: String = "deterministic",
        entries: [MNKGeneratedFileManifestEntry]
    ) {
        self.generatorVersion = generatorVersion
        self.buildID = buildID
        self.entries = entries
    }

    public func deterministicJSON() throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        let data = try encoder.encode(self)
        return String(decoding: data, as: UTF8.self) + "\n"
    }
}

public struct MNKGeneratedFileManifestEntry: Codable, Equatable, Sendable {
    public let sourceDSLPath: String
    public let designProfileID: String
    public let outputFilePath: String
    public let contentHash: String
    public let generatorVersion: String
    public let buildID: String

    public init(
        sourceDSLPath: String,
        designProfileID: String,
        outputFilePath: String,
        contentHash: String,
        generatorVersion: String = MNKGeneratorVersion.current,
        buildID: String = "deterministic"
    ) {
        self.sourceDSLPath = sourceDSLPath
        self.designProfileID = designProfileID
        self.outputFilePath = outputFilePath
        self.contentHash = contentHash
        self.generatorVersion = generatorVersion
        self.buildID = buildID
    }
}

public enum MNKGeneratorVersion {
    public static let current = "v0.3-codegen-contract"
}

enum MNKStableHash {
    static func hex(_ string: String) -> String {
        var hash: UInt64 = 0xcbf29ce484222325
        for byte in string.utf8 {
            hash ^= UInt64(byte)
            hash &*= 0x100000001b3
        }
        return String(format: "%016llx", hash)
    }
}
