import 'date_range.dart';

/// 画面・ユースケースで扱う暦月（日付は持たない）。
class YearMonth {
  final int year;
  final int month;

  const YearMonth({
    required this.year,
    required this.month,
  }) : assert(month >= 1 && month <= 12, 'month must be 1..12');

  factory YearMonth.fromDateTime(DateTime date) {
    return YearMonth(year: date.year, month: date.month);
  }

  DateRange toDateRange() => DateRange.fromYearMonth(year, month);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is YearMonth && other.year == year && other.month == month;
  }

  @override
  int get hashCode => Object.hash(year, month);
}
