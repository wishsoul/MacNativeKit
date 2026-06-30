import MacNativeKitSchema

public struct MNKContractValidationFinding: Codable, Equatable, Sendable {
    public let componentName: String
    public let code: String
    public let message: String

    public init(componentName: String, code: String, message: String) {
        self.componentName = componentName
        self.code = code
        self.message = message
    }
}

public enum MNKContractValidator {
    public static func validate(library: MNKLibrary, registry: MNKContractRegistry) -> [MNKContractValidationFinding] {
        var findings: [MNKContractValidationFinding] = []

        for component in library.components.sorted(by: { $0.name < $1.name }) {
            guard let contract = registry.contract(named: component.name) else {
                findings.append(
                    MNKContractValidationFinding(
                        componentName: component.name,
                        code: "missing_contract",
                        message: "\(component.name) is registered in MNKLibrary but has no component contract."
                    )
                )
                continue
            }

            findings.append(contentsOf: validate(contract: contract, component: component))
        }

        for contract in registry.contracts.sorted(by: { $0.componentName < $1.componentName }) {
            if library.component(named: contract.componentName) == nil {
                findings.append(
                    MNKContractValidationFinding(
                        componentName: contract.componentName,
                        code: "missing_component_registration",
                        message: "\(contract.componentName) has a contract but is not registered in MNKLibrary."
                    )
                )
            }
        }

        return findings
    }

    private static func validate(contract: MNKComponentContract, component: MNKComponentSpec) -> [MNKContractValidationFinding] {
        var findings: [MNKContractValidationFinding] = []

        if contract.nativeControlMapping.control.isEmpty {
            findings.append(finding(component.name, "missing_native_mapping", "Native control mapping is required."))
        }

        if contract.codegenTemplate.name.isEmpty {
            findings.append(finding(component.name, "missing_codegen_template", "Codegen template is required."))
        }

        if contract.runtimePreviewRenderer.isEmpty {
            findings.append(finding(component.name, "missing_runtime_preview", "Runtime preview renderer is required."))
        }

        if contract.diagnostics.isEmpty {
            findings.append(finding(component.name, "missing_diagnostics", "At least one diagnostic spec is required."))
        }

        if contract.fixturePath.isEmpty {
            findings.append(finding(component.name, "missing_fixture", "At least one fixture path is required."))
        }

        let propNames = Set(component.props.map(\.name))
        let contractProps = Set(contract.requiredProps + contract.optionalProps)
        let missingProps = propNames.subtracting(contractProps)
        if !missingProps.isEmpty {
            findings.append(
                finding(
                    component.name,
                    "missing_contract_props",
                    "Contract does not describe registered props: \(missingProps.sorted().joined(separator: ", "))."
                )
            )
        }

        return findings
    }

    private static func finding(_ componentName: String, _ code: String, _ message: String) -> MNKContractValidationFinding {
        MNKContractValidationFinding(componentName: componentName, code: code, message: message)
    }
}
