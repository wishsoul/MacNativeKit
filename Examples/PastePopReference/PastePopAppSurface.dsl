root = AppSurface(settings, menuBar, [historyPanel])

settings = SettingsWindow("PastePop Settings", [
  generalTab,
  hotkeysTab,
  historyTab,
  privacyTab,
  aboutTab
])

generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
generalPage = SettingsPage("General", [
  generalSection
])

generalSection = SettingsSection("General", [
  launchAtLogin,
  showInMenuBar
])

launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)
showInMenuBar = ToggleRow("Show in Menu Bar", "Keep PastePop available from the menu bar.", true)

hotkeysTab = SettingsTab("hotkeys", "Hotkeys", "keyboard", [hotkeysPage])
hotkeysPage = SettingsPage("Hotkeys", [
  hotkeysSection
])

hotkeysSection = SettingsSection("Hotkeys", [
  showHistoryHotkey
])

showHistoryHotkey = HotKeyRecorderRow("Show History", "Open PastePop from anywhere.", "⌘⇧V", "pastepop.setShowHistoryHotkey")

historyTab = SettingsTab("history", "History", "clock", [historyPage])
historyPage = SettingsPage("History", [
  historySection
])

historySection = SettingsSection("History", [
  historyLimit,
  clearHistory
])

historyLimit = PickerRow("History Limit", "Choose how many clipboard items to keep.", ["50", "100", "200"], "100")
clearHistory = ButtonRow("Clear History", "Remove all saved clipboard items.", "Clear...", "pastepop.clearHistory")

privacyTab = SettingsTab("privacy", "Privacy", "hand.raised", [privacyPage])
privacyPage = SettingsPage("Privacy", [
  privacySection
])

privacySection = SettingsSection("Privacy", [
  localOnly,
  ignorePasswords
])

localOnly = ToggleRow("Local Only", "Clipboard history stays on this Mac.", true)
ignorePasswords = ToggleRow("Ignore Password Managers", "Do not save transient or concealed clipboard content.", true)

aboutTab = SettingsTab("about", "About", "info.circle", [aboutPage])
aboutPage = SettingsPage("About", [
  aboutSection
])

aboutSection = SettingsSection("About", [
  version
])

version = TextRow("Version", "PastePop Reference powered by MacNativeKit v0.2.")

menuBar = MenuBar("PastePop", "doc.on.clipboard", [
  openPastePopItem,
  showHistoryItem,
  settingsItem,
  menuSeparatorOne,
  checkUpdatesItem,
  versionItem,
  menuSeparatorTwo,
  quitItem
])

openPastePopItem = MenuItem("Open PastePop", "pastepop.open")
showHistoryItem = MenuItem("Show History", "pastepop.showHistory")
settingsItem = MenuItem("Settings", "pastepop.settings")
menuSeparatorOne = MenuSeparator()
checkUpdatesItem = MenuItem("Check for Updates", "pastepop.checkUpdates")
versionItem = MenuVersion("Version 0.2 Reference")
menuSeparatorTwo = MenuSeparator()
quitItem = MenuItem("Quit PastePop", "app.quit")

historyPanel = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [
  historySearch,
  historyList,
  historyFooter
])

historySearch = SearchField("Search clipboard history", "pastepop.search")
historyList = HistoryList([
  historyItemOne,
  historyItemTwo,
  historyItemThree
])

historyItemOne = HistoryItem("hello@example.com", "Copied from Mail", "Mail")
historyItemTwo = HistoryItem("https://example.com", "Copied from Safari", "Safari")
historyItemThree = HistoryItem("Meeting notes draft", "Copied from Notes", "Notes")

historyFooter = PanelFooter("PastePop stores history locally on this Mac.")
