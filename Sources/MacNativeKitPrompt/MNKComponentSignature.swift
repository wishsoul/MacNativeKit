import MacNativeKitSchema

public enum MNKComponentSignature {
    public static func signature(for component: MNKComponentSpec) -> String {
        let props = component.props
            .map { prop in
                let optionalMarker = prop.isOptional ? "?" : ""
                return "\(prop.name): \(prop.type.description)\(optionalMarker)"
            }
            .joined(separator: ", ")

        return "\(component.name)(\(props))"
    }

    public static func describedSignature(for component: MNKComponentSpec) -> String {
        "\(signature(for: component)) - \(component.description)"
    }
}
