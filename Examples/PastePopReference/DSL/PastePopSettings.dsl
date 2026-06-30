root = SettingsWindow("PastePop Settings", [generalTab, historyTab, privacyTab])

generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
historyTab = SettingsTab("history", "History", "clock", [historyPage])
privacyTab = SettingsTab("privacy", "Privacy", "hand.raised", [privacyPage])

generalPage = SettingsPage("General", [startupSection, appearanceSection])
historyPage = SettingsPage("History", [historySection])
privacyPage = SettingsPage("Privacy", [privacySection])

startupSection = SettingsSection("Startup", [
  launchAtLogin,
  showInMenuBar,
  displayName
])

appearanceSection = SettingsSection("Appearance", [
  previewScale
])

historySection = SettingsSection("Clipboard History", [
  historyLimit,
  clearHistory
])

privacySection = SettingsSection("Privacy", [
  localOnly,
  ignorePasswords
])

launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)
showInMenuBar = ToggleRow("Show in Menu Bar", "Keep PastePop available from the menu bar.", true)
displayName = TextFieldRow("Display Name", "Shown in local-only reference surfaces.", "PastePop")
previewScale = SliderRow("Preview Density", "Adjust the generated preview density token.", 60)
historyLimit = PickerRow("History Limit", "Choose how many clipboard items to keep.", ["50", "100", "200"], "100")
clearHistory = ButtonRow("Clear History", "Remove all saved clipboard items.", "Clear...", "pastepop.clearHistory")
localOnly = ToggleRow("Local Only", "Clipboard history stays on this Mac.", true)
ignorePasswords = ToggleRow("Ignore Password Managers", "Do not save transient or concealed clipboard content.", true)
