class DateRange {
  final DateTime start;
  final DateTime end;

  DateRange({
    required this.start,
    required this.end,
  }) : assert(start.isBefore(end) || start.isAtSameMomentAs(end), 
              'Start date must be before or equal to end date');

  factory DateRange.fromYearMonth(int year, int month) {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 0, 23, 59, 59, 999);
    return DateRange(start: start, end: end);
  }

  factory DateRange.today() {
    final now = DateTime.now();
    return DateRange.fromYearMonth(now.year, now.month);
  }

  bool contains(DateTime date) {
    return (date.isAfter(start) || date.isAtSameMomentAs(start)) &&
           (date.isBefore(end) || date.isAtSameMomentAs(end));
  }

  DateRange nextMonth() {
    return DateRange.fromYearMonth(
      start.year + (start.month == 12 ? 1 : 0),
      start.month == 12 ? 1 : start.month + 1,
    );
  }

  DateRange previousMonth() {
    return DateRange.fromYearMonth(
      start.year - (start.month == 1 ? 1 : 0),
      start.month == 1 ? 12 : start.month - 1,
    );
  }

  String get displayName {
    return '${start.year}年${start.month}月';
  }
}
