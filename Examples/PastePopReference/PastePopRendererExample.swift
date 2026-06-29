import SwiftUI
import MacNativeKit

public struct PastePopRendererExample: View {
    public init() {}

    public var body: some View {
        switch MNKRenderer(library: PastePopSettingsExample.library).render(PastePopSettingsExample.dsl) {
        case let .success(view):
            view
        case let .failure(error):
            Text(error.description)
                .font(.footnote)
                .foregroundStyle(.red)
        }
    }
}
