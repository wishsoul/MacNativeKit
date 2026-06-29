import MacNativeKit

public enum PastePopSettingsExample {
    public static let dsl = """
    root = SettingsScene([general, hotkeys, history, privacy, about])

    general = SettingsSection("General", [
      launchAtLogin,
      showInMenuBar
    ])

    launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)
    showInMenuBar = ToggleRow("Show in Menu Bar", "Keep PastePop available from the menu bar.", true)

    hotkeys = SettingsSection("Hotkeys", [
      showHistoryHotkey
    ])

    showHistoryHotkey = ButtonRow("Show History", "Open PastePop from anywhere.", "⌘⇧V")

    history = SettingsSection("History", [
      historyLimit,
      clearHistory
    ])

    historyLimit = PickerRow("History Limit", "Choose how many clipboard items to keep.", ["50", "100", "200"], "100")
    clearHistory = ButtonRow("Clear History", "Remove all saved clipboard items.", "Clear...")

    privacy = SettingsSection("Privacy", [
      localOnly,
      ignorePasswords
    ])

    localOnly = ToggleRow("Local Only", "Clipboard history stays on this Mac.", true)
    ignorePasswords = ToggleRow("Ignore Password Managers", "Do not save transient or concealed clipboard content.", true)

    about = SettingsSection("About", [
      version
    ])

    version = TextRow("Version", "PastePop Reference powered by MacNativeKit.")
    """

    public static let library = MNKNativeMacLibrary.settings
    public static let prompt = MNKPromptGenerator(library: library).generate()
}
