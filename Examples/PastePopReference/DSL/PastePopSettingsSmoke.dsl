root = SettingsWindow("PastePop Settings Smoke", [generalTab])

generalTab = SettingsTab("general", "General", "gearshape", [generalPage])
generalPage = SettingsPage("General", [startupSection, appearanceSection])

startupSection = SettingsSection("Startup", [
  launchAtLogin,
  showInMenuBar,
  displayName,
  historyLimit,
  clearHistory
])

appearanceSection = SettingsSection("Appearance", [
  previewScale
])

launchAtLogin = ToggleRow("Launch at Login", "Open PastePop automatically when you sign in.", true)
showInMenuBar = ToggleRow("Show in Menu Bar", "Keep PastePop available from the menu bar.", true)
displayName = TextFieldRow("Display Name", "Shown in local-only reference surfaces.", "PastePop")
historyLimit = PickerRow("History Limit", "Choose how many clipboard items to keep.", ["50", "100", "200"], "100")
clearHistory = ButtonRow("Clear History", "Remove all saved clipboard items.", "Clear...", "pastepop.clearHistory")
previewScale = SliderRow("Preview Density", "Adjust the generated preview density token.", 60)
