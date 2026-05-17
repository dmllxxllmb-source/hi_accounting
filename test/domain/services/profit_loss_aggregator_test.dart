import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/date_range.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/services/profit_loss_aggregator.dart';

// Transactionをモック化
@GenerateMocks([Transaction])
import 'profit_loss_aggregator_test.mocks.dart';

void main() {
  late ProfitLossAggregator aggregator;

  setUp(() {
    aggregator = ProfitLossAggregator();
  });

  group('ProfitLossSummary.fromTransactions (損益計算の基本ロジック)', () {
    test('収益、費用、純利益が正しく計算されること', () {
      // 1. 準備：売上データ（5,000円）
      final income = MockTransaction();
      when(income.type).thenReturn(TransactionType.income);
      when(income.amount).thenReturn(5000);
      when(income.kind).thenReturn(TransactionKind.operating); // 集計対象

      // 2. 準備：経費データ（2,000円）
      final expense = MockTransaction();
      when(expense.type).thenReturn(TransactionType.expense);
      when(expense.amount).thenReturn(2000);
      when(expense.kind).thenReturn(TransactionKind.operating); // 集計対象

      // 3. 実行
      final summary = ProfitLossSummary.fromTransactions([income, expense]);

      // 4. 検証：利益 = 5000 - 2000 = 3000
      expect(summary.incomeTotal, 5000);
      expect(summary.expenseTotal, 2000);
      expect(summary.profit, 3000);
    });

    test('isIncludedInProfitLossがfalseの決済用レコードは二重計上防止のため除外されること', () {
      // 準備：通常の売上（3,000円）
      final normalIncome = MockTransaction();
      when(normalIncome.type).thenReturn(TransactionType.income);
      when(normalIncome.amount).thenReturn(3000);
      when(normalIncome.kind).thenReturn(TransactionKind.operating);

      // 準備：決済用レコード（10,000円、集計から除外されるべきデータ）
      final settlementTx = MockTransaction();
      when(settlementTx.type).thenReturn(TransactionType.income);
      when(settlementTx.amount).thenReturn(10000);
      when(settlementTx.kind).thenReturn(TransactionKind.settlement); // isIncludedInProfitLoss() -> false

      // 実行
      final summary = ProfitLossSummary.fromTransactions([normalIncome, settlementTx]);

      // 検証：決済用レコードの10,000円は加算されず、3,000円のみとなること
      expect(summary.incomeTotal, 3000, reason: '決済用レコードは収益合計に含まれてはならない');
      expect(summary.profit, 3000);
    });
  });

  group('ProfitLossAggregator.aggregate (期間フィルタの検証)', () {
    test('指定された日付範囲外のトランザクションが正しく除外されること', () {
      final dateRange = DateRange(
        start: DateTime(2026, 5, 1),
        end: DateTime(2026, 5, 31),
      );

      // 期間内の売上（1,500円）
      final txIn = MockTransaction();
      when(txIn.date).thenReturn(DateTime(2026, 5, 15));
      when(txIn.type).thenReturn(TransactionType.income);
      when(txIn.amount).thenReturn(1500);
      when(txIn.kind).thenReturn(TransactionKind.operating);

      // 期間外（未来）の売上
      final txOutFuture = MockTransaction();
      when(txOutFuture.date).thenReturn(DateTime(2026, 6, 1));
      when(txOutFuture.type).thenReturn(TransactionType.income);
      when(txOutFuture.amount).thenReturn(5000);
      when(txOutFuture.kind).thenReturn(TransactionKind.operating);

      // 実行
      final summary = aggregator.aggregate(
        transactions: [txIn, txOutFuture],
        dateRange: dateRange,
      );

      // 検証：期間内の1,500円のみが集計されていること
      expect(summary.incomeTotal, 1500);
    });
  });

  group('ProfitLossAggregator.aggregateByKind (種類別集計の検証)', () {
    test('特定のTransactionKindのみを指定した場合、その種類だけが集計されること', () {
      final dateRange = DateRange(
        start: DateTime(2026, 5, 1),
        end: DateTime(2026, 5, 31),
      );

      // 営業収益のトランザクション（4,000円）
      final txOperating = MockTransaction();
      when(txOperating.date).thenReturn(DateTime(2026, 5, 10));
      when(txOperating.type).thenReturn(TransactionType.income);
      when(txOperating.amount).thenReturn(4000);
      when(txOperating.kind).thenReturn(TransactionKind.operating);

      // 営業外などの別種トランザクション（仮に別の種類がある想定、ここでは明示的にテスト）
      final txOther = MockTransaction();
      when(txOther.date).thenReturn(DateTime(2026, 5, 20));
      when(txOther.type).thenReturn(TransactionType.income);
      when(txOther.amount).thenReturn(2500);
      when(txOther.kind).thenReturn(TransactionKind.settlement); // テスト用に除外対象を混ぜる

      // 営業（operating）のみを指定して集計
      final summary = aggregator.aggregateByKind(
        transactions: [txOperating, txOther],
        dateRange: dateRange,
        kind: TransactionKind.operating,
      );

      // 検証：txOperatingの4,000円のみが集計されること
      expect(summary.incomeTotal, 4000);
    });

    test('kind引数にnullを指定した場合、期間内のすべての有効なレコードが集計されること', () {
      final dateRange = DateRange(
        start: DateTime(2026, 5, 1),
        end: DateTime(2026, 5, 31),
      );

      final tx1 = MockTransaction();
      when(tx1.date).thenReturn(DateTime(2026, 5, 10));
      when(tx1.type).thenReturn(TransactionType.income);
      when(tx1.amount).thenReturn(1000);
      when(tx1.kind).thenReturn(TransactionKind.operating);

      final tx2 = MockTransaction();
      when(tx2.date).thenReturn(DateTime(2026, 5, 15));
      when(tx2.type).thenReturn(TransactionType.income);
      when(tx2.amount).thenReturn(2000);
      when(tx2.kind).thenReturn(TransactionKind.operating);

      // kind: null で実行
      final summary = aggregator.aggregateByKind(
        transactions: [tx1, tx2],
        dateRange: dateRange,
        kind: null,
      );

      expect(summary.incomeTotal, 3000);
    });
  });
}