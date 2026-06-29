root = SettingsWindow("PastePop Settings", [
  generalTab,
  hotkeysTab
])

generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
generalPage = SettingsPage("General", [
  generalSection
])
generalSection = SettingsSection("General", [
  launchAtLogin
])
launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)

hotkeysTab = SettingsTab("hotkeys", "Hotkeys", "keyboard", [hotkeysPage])
hotkeysPage = SettingsPage("Hotkeys", [
  hotkeysSection
])
hotkeysSection = SettingsSection("Hotkeys", [
  showHistoryHotkey
])
showHistoryHotkey = HotKeyRecorderRow("Show History", "Open PastePop from anywhere.", "⌘⇧V", "pastepop.setShowHistoryHotkey")
