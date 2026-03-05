enum HistoryAction {
  increment,
  decrement,
  reset;

  static HistoryAction fromString(String value) =>
      HistoryAction.values.firstWhere(
        (e) => e.name == value,
        orElse: () => HistoryAction.increment,
      );
}
