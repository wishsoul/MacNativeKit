root = MenuBar("PastePop", "doc.on.clipboard", [
  openPastePopItem,
  showHistoryItem,
  settingsItem,
  separator,
  quitItem
])

openPastePopItem = MenuItem("Open PastePop", "pastepop.open")
showHistoryItem = MenuItem("Show History", "pastepop.showHistory")
settingsItem = MenuItem("Settings", "pastepop.settings")
separator = MenuSeparator()
quitItem = MenuItem("Quit PastePop", "app.quit")
