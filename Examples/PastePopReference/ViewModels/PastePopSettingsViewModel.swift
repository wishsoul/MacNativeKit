import Foundation

@MainActor
public final class PastePopSettingsViewModel {
    public var launchAtLogin = true
    public var showInMenuBar = true
    public var displayName = "PastePop"
    public var historyLimit = "100"
    public var localOnly = true
    public var ignorePasswords = true

    public init() {}

    public func perform(_ actionID: String) {
        _ = actionID
    }
}
