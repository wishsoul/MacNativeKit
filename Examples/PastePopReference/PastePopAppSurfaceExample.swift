import SwiftUI
import MacNativeKit

public struct PastePopAppSurfaceExample: View {
    private let output: MNKRenderOutput

    public init() {
        output = MNKRenderer(library: MNKNativeMacLibrary.v02).renderOutput(Self.dsl)
    }

    public var body: some View {
        VStack(alignment: .leading) {
            if let rootView = output.rootView {
                rootView
            }

            if !output.diagnostics.isEmpty {
                VStack(alignment: .leading) {
                    ForEach(Array(output.diagnostics.enumerated()), id: \.offset) { _, diagnostic in
                        Text("[\(diagnostic.code)] \(diagnostic.message)")
                            .font(.footnote)
                    }
                }
            }
        }
    }

    public static let dsl = """
    root = AppSurface(settings, menuBar, [historyPanel])
    settings = SettingsWindow("PastePop Settings", [generalTab])
    generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
    generalPage = SettingsPage("General", [generalSection])
    generalSection = SettingsSection("General", [launchAtLogin])
    launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)
    menuBar = MenuBar("PastePop", "doc.on.clipboard", [openPastePopItem])
    openPastePopItem = MenuItem("Open PastePop", "pastepop.open")
    historyPanel = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [historyFooter])
    historyFooter = PanelFooter("PastePop stores history locally on this Mac.")
    """
}
