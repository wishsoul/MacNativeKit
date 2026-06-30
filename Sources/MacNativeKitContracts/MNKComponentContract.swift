import MacNativeKitSchema

public struct MNKComponentContract: Codable, Equatable, Sendable {
    public let componentName: String
    public let componentFamily: String
    public let allowedChildren: [String]
    public let requiredProps: [String]
    public let optionalProps: [String]
    public let nativeControlMapping: MNKNativeControlMapping
    public let designTokenScope: String
    public let allowedVariants: [String]
    public let forbiddenCustomizations: [String]
    public let codegenTemplate: MNKCodegenTemplate
    public let runtimePreviewRenderer: String
    public let diagnostics: [MNKContractDiagnosticSpec]
    public let fixturePath: String

    public init(
        componentName: String,
        componentFamily: String,
        allowedChildren: [String],
        requiredProps: [String],
        optionalProps: [String] = [],
        nativeControlMapping: MNKNativeControlMapping,
        designTokenScope: String,
        allowedVariants: [String] = ["default"],
        forbiddenCustomizations: [String],
        codegenTemplate: MNKCodegenTemplate,
        runtimePreviewRenderer: String,
        diagnostics: [MNKContractDiagnosticSpec],
        fixturePath: String
    ) {
        self.componentName = componentName
        self.componentFamily = componentFamily
        self.allowedChildren = allowedChildren
        self.requiredProps = requiredProps
        self.optionalProps = optionalProps
        self.nativeControlMapping = nativeControlMapping
        self.designTokenScope = designTokenScope
        self.allowedVariants = allowedVariants
        self.forbiddenCustomizations = forbiddenCustomizations
        self.codegenTemplate = codegenTemplate
        self.runtimePreviewRenderer = runtimePreviewRenderer
        self.diagnostics = diagnostics
        self.fixturePath = fixturePath
    }
}

public struct MNKNativeControlMapping: Codable, Equatable, Sendable {
    public let framework: String
    public let control: String
    public let shellRole: String?

    public init(framework: String, control: String, shellRole: String? = nil) {
        self.framework = framework
        self.control = control
        self.shellRole = shellRole
    }
}

public struct MNKForbiddenCustomizationPolicy: Codable, Equatable, Sendable {
    public let patterns: [String]

    public init(patterns: [String]) {
        self.patterns = patterns
    }
}

public struct MNKCodegenTemplate: Codable, Equatable, Sendable {
    public let name: String
    public let outputRole: String

    public init(name: String, outputRole: String) {
        self.name = name
        self.outputRole = outputRole
    }
}

public struct MNKContractDiagnosticSpec: Codable, Equatable, Sendable {
    public let code: String
    public let message: String

    public init(code: String, message: String) {
        self.code = code
        self.message = message
    }
}
