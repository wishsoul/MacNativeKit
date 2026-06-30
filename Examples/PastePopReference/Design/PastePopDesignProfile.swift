import MacNativeKitDesign

public enum PastePopDesignProfile {
    public static let profile = MNKDesignProfile(
        id: "pastepop.reference",
        typography: MNKTypographyTokens(settingsLabel: "body", settingsTitle: "title2.semibold", settingsFootnote: "footnote"),
        spacing: MNKSpacingTokens(settingsContentPadding: 32, settingsSectionSpacing: 28, settingsRowSpacing: 8),
        layout: MNKLayoutTokens(settingsSidebarWidth: 200, settingsContentMinWidth: 520, floatingPanelWidth: 420),
        controls: MNKControlTokens(settingsRowHeight: 36, rowControlMinWidth: 160, buttonMinHeight: 28),
        surfaces: MNKSurfaceTokens(settingsWindow: "native", floatingPanel: "hud", menuBar: "statusItem"),
        icons: MNKIconTokens(settingsDefault: "gearshape", historyDefault: "clock", privacyDefault: "hand.raised"),
        motion: MNKMotionTokens(response: "native", reduceMotionFallback: true)
    )
}
