import SwiftUI

public struct MNKRenderedView: View {
    public let isDeveloperError: Bool
    private let wrapped: AnyView

    public init(isDeveloperError: Bool = false, view: AnyView) {
        self.isDeveloperError = isDeveloperError
        wrapped = view
    }

    public var body: some View {
        wrapped
    }
}
