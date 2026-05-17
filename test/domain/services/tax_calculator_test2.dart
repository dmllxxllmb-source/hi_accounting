import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/services/tax_calculator.dart';
import 'package:hi_accounting/domain/services/deductible_filter.dart';
import 'package:hi_accounting/domain/value_objects/date_range.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

// Mockの生成（DeductibleFilterやTransactionの振る舞いを制御するため）
@GenerateMocks([DeductibleFilter, Transaction, Category])
import 'tax_calculator_test.mocks.dart';

void main() {
  late TaxCalculator taxCalculator;
  late MockDeductibleFilter mockFilter;

  setUp(() {
    mockFilter = MockDeductibleFilter();
    taxCalculator = TaxCalculator(deductibleFilter: mockFilter);
  });

  group('TaxSummary.fromTransactions (集計ロジックの検証)', () {
    test('売上消費税、仕入税額控除、差引納付額が正しく計算されること', () {
      // 1. 準備：売上データ（消費税額1,000円）
      final income = MockTransaction();
      when(income.taxAmount).thenReturn(1000);
      when(income.kind).thenReturn(TransactionKind.operating); // 通常の営業収益

      // 2. 準備：経費データ（税額500円、按分率50%を想定）
      final expense = MockTransaction();
      when(expense.taxAmount).thenReturn(500);
      when(expense.kind).thenReturn(TransactionKind.operating);

      final category = MockCategory();
      final categories = [category];

      // 按分後の税額（250円）を返すと定義
      when(mockFilter.calculateDeductibleTaxAmount(
        transaction: expense,
        categories: categories,
      )).thenReturn(250);

      // 3. 実行
      final summary = TaxSummary.fromTransactions(
        incomeTransactions: [income],
        expenseTransactions: [expense],
        categories: categories,
        deductibleFilter: mockFilter,
      );

      // 4. 検証：1000(売上) - 250(控除) = 750(納付額)
      expect(summary.salesTaxAmount, 1000);
      expect(summary.deductibleTaxAmount, 250);
      expect(summary.taxPayable, 750);
    });

    test('決済用レコード（TransactionKind.settlement）が集計から除外されること', () {
      // 二重計上防止：未払金の決済時に発生するレコードは対象外
      final settlementTx = MockTransaction();
      when(settlementTx.taxAmount).thenReturn(1000);
      when(settlementTx.kind).thenReturn(TransactionKind.settlement);

      final summary = TaxSummary.fromTransactions(
        incomeTransactions: [settlementTx],
        expenseTransactions: [],
        categories: [],
        deductibleFilter: mockFilter,
      );

      expect(summary.salesTaxAmount, 0, reason: '決済レコードは税集計に含めない');
    });
  });

  group('TaxCalculator.calculate (フィルタリングの検証)', () {
    test('日付範囲外のトランザクションが無視されること', () {
      final dateRange = DateRange(
        start: DateTime(2026, 3, 1),
        end: DateTime(2026, 3, 31),
      );

      final txIn = MockTransaction();
      when(txIn.date).thenReturn(DateTime(2026, 3, 15));
      when(txIn.type).thenReturn(TransactionType.income);
      when(txIn.taxAmount).thenReturn(100);
      when(txIn.kind).thenReturn(TransactionKind.operating);

      final txOut = MockTransaction();
      when(txOut.date).thenReturn(DateTime(2026, 4, 1)); // 範囲外
      when(txOut.type).thenReturn(TransactionType.income);
      when(txOut.kind).thenReturn(TransactionKind.operating);

      final result = taxCalculator.calculate(
        transactions: [txIn, txOut],
        categories: [],
        dateRange: dateRange,
      );

      expect(result.salesTaxAmount, 100);
    });
  });
}
