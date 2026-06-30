import Foundation

public struct MNKDesignProfile: Codable, Equatable, Sendable {
    public let id: String
    public let typography: MNKTypographyTokens
    public let spacing: MNKSpacingTokens
    public let layout: MNKLayoutTokens
    public let controls: MNKControlTokens
    public let surfaces: MNKSurfaceTokens
    public let icons: MNKIconTokens
    public let motion: MNKMotionTokens

    public init(
        id: String,
        typography: MNKTypographyTokens,
        spacing: MNKSpacingTokens,
        layout: MNKLayoutTokens,
        controls: MNKControlTokens,
        surfaces: MNKSurfaceTokens,
        icons: MNKIconTokens,
        motion: MNKMotionTokens
    ) {
        self.id = id
        self.typography = typography
        self.spacing = spacing
        self.layout = layout
        self.controls = controls
        self.surfaces = surfaces
        self.icons = icons
        self.motion = motion
    }
}

public struct MNKTypographyTokens: Codable, Equatable, Sendable {
    public let settingsLabel: String
    public let settingsTitle: String
    public let settingsFootnote: String

    public init(settingsLabel: String, settingsTitle: String, settingsFootnote: String) {
        self.settingsLabel = settingsLabel
        self.settingsTitle = settingsTitle
        self.settingsFootnote = settingsFootnote
    }
}

public struct MNKSpacingTokens: Codable, Equatable, Sendable {
    public let settingsContentPadding: CGFloat
    public let settingsSectionSpacing: CGFloat
    public let settingsRowSpacing: CGFloat

    public init(settingsContentPadding: CGFloat, settingsSectionSpacing: CGFloat, settingsRowSpacing: CGFloat) {
        self.settingsContentPadding = settingsContentPadding
        self.settingsSectionSpacing = settingsSectionSpacing
        self.settingsRowSpacing = settingsRowSpacing
    }
}

public struct MNKLayoutTokens: Codable, Equatable, Sendable {
    public let settingsSidebarWidth: CGFloat
    public let settingsContentMinWidth: CGFloat
    public let floatingPanelWidth: CGFloat

    public init(settingsSidebarWidth: CGFloat, settingsContentMinWidth: CGFloat, floatingPanelWidth: CGFloat) {
        self.settingsSidebarWidth = settingsSidebarWidth
        self.settingsContentMinWidth = settingsContentMinWidth
        self.floatingPanelWidth = floatingPanelWidth
    }
}

public struct MNKControlTokens: Codable, Equatable, Sendable {
    public let settingsRowHeight: CGFloat
    public let rowControlMinWidth: CGFloat
    public let buttonMinHeight: CGFloat
    public let sliderLowerBound: CGFloat
    public let sliderUpperBound: CGFloat

    public init(
        settingsRowHeight: CGFloat,
        rowControlMinWidth: CGFloat,
        buttonMinHeight: CGFloat,
        sliderLowerBound: CGFloat = 0,
        sliderUpperBound: CGFloat = 100
    ) {
        self.settingsRowHeight = settingsRowHeight
        self.rowControlMinWidth = rowControlMinWidth
        self.buttonMinHeight = buttonMinHeight
        self.sliderLowerBound = sliderLowerBound
        self.sliderUpperBound = sliderUpperBound
    }
}

public struct MNKSurfaceTokens: Codable, Equatable, Sendable {
    public let settingsWindow: String
    public let floatingPanel: String
    public let menuBar: String

    public init(settingsWindow: String, floatingPanel: String, menuBar: String) {
        self.settingsWindow = settingsWindow
        self.floatingPanel = floatingPanel
        self.menuBar = menuBar
    }
}

public struct MNKIconTokens: Codable, Equatable, Sendable {
    public let settingsDefault: String
    public let historyDefault: String
    public let privacyDefault: String

    public init(settingsDefault: String, historyDefault: String, privacyDefault: String) {
        self.settingsDefault = settingsDefault
        self.historyDefault = historyDefault
        self.privacyDefault = privacyDefault
    }
}

public struct MNKMotionTokens: Codable, Equatable, Sendable {
    public let response: String
    public let reduceMotionFallback: Bool

    public init(response: String, reduceMotionFallback: Bool) {
        self.response = response
        self.reduceMotionFallback = reduceMotionFallback
    }
}

public enum MNKDefaultMacDesignProfile {
    public static let profile = MNKDesignProfile(
        id: "mac.native.default",
        typography: MNKTypographyTokens(settingsLabel: "body", settingsTitle: "title2.semibold", settingsFootnote: "footnote"),
        spacing: MNKSpacingTokens(settingsContentPadding: 32, settingsSectionSpacing: 28, settingsRowSpacing: 8),
        layout: MNKLayoutTokens(settingsSidebarWidth: 200, settingsContentMinWidth: 520, floatingPanelWidth: 420),
        controls: MNKControlTokens(settingsRowHeight: 36, rowControlMinWidth: 160, buttonMinHeight: 28),
        surfaces: MNKSurfaceTokens(settingsWindow: "native", floatingPanel: "hud", menuBar: "statusItem"),
        icons: MNKIconTokens(settingsDefault: "gearshape", historyDefault: "clock", privacyDefault: "hand.raised"),
        motion: MNKMotionTokens(response: "native", reduceMotionFallback: true)
    )
}
