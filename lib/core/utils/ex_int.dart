extension ExInt on int {
  DateTime toDateTime() {
    final str = toString();
    final year = int.parse(str.substring(0, 4));
    final month = int.parse(str.substring(4, 6));
    final day = int.parse(str.substring(6, 8));
    return DateTime(year, month, day);
  }

  DateTime toYearMonthDateTime() {
    final str = toString();
    final year = int.parse(str.substring(0, 4));
    final month = int.parse(str.substring(4, 6));
    return DateTime(year, month);
  }
}
