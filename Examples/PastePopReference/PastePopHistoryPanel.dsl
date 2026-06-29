root = FloatingPanel("pastepop.history", "PastePop History", "nearCursor", "transient", [
  historySearch,
  historyList,
  historyFooter
])

historySearch = SearchField("Search clipboard history", "pastepop.search")
historyList = HistoryList([
  historyItemOne,
  historyItemTwo
])

historyItemOne = HistoryItem("hello@example.com", "Copied from Mail", "Mail")
historyItemTwo = HistoryItem("https://example.com", "Copied from Safari", "Safari")

historyFooter = PanelFooter("PastePop stores history locally on this Mac.")
