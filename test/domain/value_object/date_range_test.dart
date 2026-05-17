import 'package:flutter_test/flutter_test.dart';

import 'package:hi_accounting/domain/value_objects/date_range.dart';

void main() {
  group('DateRange', () {

    // =========================
    // Constructor
    // =========================

    group('constructor', () {

      test('正常に生成できる', () {
        final range = DateRange(
          start: DateTime(2026, 5, 1),
          end: DateTime(2026, 5, 31),
        );

        expect(range.start, DateTime(2026, 5, 1));
        expect(range.end, DateTime(2026, 5, 31));
      });

      test('start=endでも生成できる', () {
        final date = DateTime(2026, 5, 1);

        final range = DateRange(
          start: date,
          end: date,
        );

        expect(range.start, range.end);
      });

      test('start > end の場合はassert', () {
        expect(
          () => DateRange(
            start: DateTime(2026, 5, 31),
            end: DateTime(2026, 5, 1),
          ),
          throwsA(isA<AssertionError>()),
        );
      });
    });

    // =========================
    // fromYearMonth
    // =========================

    group('fromYearMonth', () {

      test('指定年月の範囲を生成できる', () {
        final range = DateRange.fromYearMonth(2026, 5);

        expect(range.start, DateTime(2026, 5, 1));

        expect(
          range.end,
          DateTime(2026, 5, 31, 23, 59, 59, 999),
        );
      });

      test('2月も正しく生成できる', () {
        final range = DateRange.fromYearMonth(2026, 2);

        expect(range.start, DateTime(2026, 2, 1));

        expect(
          range.end,
          DateTime(2026, 2, 28, 23, 59, 59, 999),
        );
      });
    });

    // =========================
    // contains
    // =========================

    group('contains', () {

      late DateRange range;

      setUp(() {
        range = DateRange.fromYearMonth(2026, 5);
      });

      test('範囲内の日付を含む', () {
        expect(
          range.contains(DateTime(2026, 5, 15)),
          true,
        );
      });

      test('開始日を含む', () {
        expect(
          range.contains(DateTime(2026, 5, 1)),
          true,
        );
      });

      test('終了日を含む', () {
        expect(
          range.contains(
            DateTime(2026, 5, 31, 23, 59, 59, 999),
          ),
          true,
        );
      });

      test('範囲外の日付は含まない', () {
        expect(
          range.contains(DateTime(2026, 6, 1)),
          false,
        );
      });
    });

    // =========================
    // nextMonth
    // =========================

    group('nextMonth', () {

      test('翌月を取得できる', () {
        final range = DateRange.fromYearMonth(2026, 5);

        final next = range.nextMonth();

        expect(next.start, DateTime(2026, 6, 1));
      });

      test('12月→翌年1月になる', () {
        final range = DateRange.fromYearMonth(2026, 12);

        final next = range.nextMonth();

        expect(next.start, DateTime(2027, 1, 1));
      });
    });

    // =========================
    // previousMonth
    // =========================

    group('previousMonth', () {

      test('前月を取得できる', () {
        final range = DateRange.fromYearMonth(2026, 5);

        final previous = range.previousMonth();

        expect(previous.start, DateTime(2026, 4, 1));
      });

      test('1月→前年12月になる', () {
        final range = DateRange.fromYearMonth(2026, 1);

        final previous = range.previousMonth();

        expect(previous.start, DateTime(2025, 12, 1));
      });
    });

    // =========================
    // displayName
    // =========================

    group('displayName', () {

      test('年月表示を返す', () {
        final range = DateRange.fromYearMonth(2026, 5);

        expect(range.displayName, '2026年5月');
      });
    });
  });
}