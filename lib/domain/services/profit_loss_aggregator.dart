import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/date_range.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';

class ProfitLossSummary {
  final int incomeTotal;
  final int expenseTotal;
  final int profit;

  const ProfitLossSummary({
    required this.incomeTotal,
    required this.expenseTotal,
    required this.profit,
  });

  factory ProfitLossSummary.fromTransactions(List<Transaction> transactions) {
    final incomeTotal = transactions
        .where((t) =>
            t.type == TransactionType.income && t.kind.isIncludedInProfitLoss())
        .fold<int>(0, (sum, t) => sum + t.amount);

    final expenseTotal = transactions
        .where((t) =>
            t.type == TransactionType.expense &&
            t.kind.isIncludedInProfitLoss())
        .fold<int>(0, (sum, t) => sum + t.amount);

    final profit = incomeTotal - expenseTotal;

    return ProfitLossSummary(
      incomeTotal: incomeTotal,
      expenseTotal: expenseTotal,
      profit: profit,
    );
  }
}

class ProfitLossAggregator {
  ProfitLossSummary aggregate({
    required List<Transaction> transactions,
    required DateRange dateRange,
  }) {
    final filteredTransactions =
        transactions.where((t) => dateRange.contains(t.date)).toList();

    return ProfitLossSummary.fromTransactions(filteredTransactions);
  }

  ProfitLossSummary aggregateByKind({
    required List<Transaction> transactions,
    required DateRange dateRange,
    TransactionKind? kind,
  }) {
    final filteredTransactions = transactions
        .where((t) => dateRange.contains(t.date))
        .where((t) => kind == null || t.kind == kind)
        .toList();

    return ProfitLossSummary.fromTransactions(filteredTransactions);
  }
}
