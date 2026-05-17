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
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';

// Mockの生成（DeductibleFilterなど外部依存サービス用）
@GenerateMocks([DeductibleFilter, Transaction, Category])
import 'tax_calculator_test.mocks.dart';

void main() {
  late TaxCalculator taxCalculator;
  late MockDeductibleFilter mockFilter;

  setUp(() {
    mockFilter = MockDeductibleFilter();
    taxCalculator = TaxCalculator(deductibleFilter: mockFilter);
  });

  group('TaxSummary.fromTransactions', () {
    test('売上消費税、仕入税額控除、差引納付額が正しく計算されること', () {
      // 1. 準備：売上データ（税額1,000円）
      final income = MockTransaction();
      when(income.taxAmount).thenReturn(1000);
      when(income.kind).thenReturn(TransactionKind.operating); // 集計対象

      // 2. 準備：経費データ（税額500円、按分率50%と想定）
      final expense = MockTransaction();
      when(expense.taxAmount).thenReturn(500);
      when(expense.kind).thenReturn(TransactionKind.operating); // 集計対象

      final category = MockCategory();
      final categories = [category];

      // Filterが按分後の税額（250円）を返すと定義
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

      // 4. 検証
      expect(summary.salesTaxAmount, 1000); // 1000
      expect(summary.deductibleTaxAmount, 250); // 500 * 0.5
      expect(summary.taxPayable, 750); // 1000 - 250
    });

    test('isIncludedInProfitLossがfalseのトランザクションは除外されること（二重計上防止）', () {
      final settlementTx = MockTransaction();
      when(settlementTx.taxAmount).thenReturn(1000);
      when(settlementTx.kind)
          .thenReturn(TransactionKind.settlement); // 決済用レコードは除外対象

      final summary = TaxSummary.fromTransactions(
        incomeTransactions: [settlementTx],
        expenseTransactions: [],
        categories: [],
        deductibleFilter: mockFilter,
      );

      expect(summary.salesTaxAmount, 0, reason: '決済用レコードは消費税集計に含まれてはならない');
    });
  });

  group('TaxCalculator.calculate', () {
    test('日付範囲外のデータが除外されること', () {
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

  group('ユーティリティメソッド', () {
    test('calculateTaxAmount が税率に基づいて計算されること', () {
      expect(
          taxCalculator.calculateTaxAmount(
              amount: 1000, taxRate: TaxRate.rate008),
          80);
      expect(
          taxCalculator.calculateTaxAmount(
              amount: 1000, taxRate: TaxRate.rate010),
          100);
    });

    test('calculateDeductibleTaxAmount が按分率を正しく適用すること', () {
      // 100円の税額に対して按分率30%
      expect(
          taxCalculator.calculateDeductibleTaxAmount(
              taxAmount: 100, deductibleRate: 0.3),
          30);
    });
  });
}
