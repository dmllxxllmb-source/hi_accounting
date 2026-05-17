import 'package:hi_accounting/application/dto/profit_loss_summary_dto.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/services/profit_loss_aggregator.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';

/// 期間選択サマリー（売上・経費・収益）を取得する。
class GetProfitLossSummary {
  final TransactionRepository _transactionRepository;
  final ProfitLossAggregator _profitLossAggregator;

  GetProfitLossSummary({
    required TransactionRepository transactionRepository,
    ProfitLossAggregator? profitLossAggregator,
  })  : _transactionRepository = transactionRepository,
        _profitLossAggregator = profitLossAggregator ?? ProfitLossAggregator();

  Future<ProfitLossSummaryDto> execute(YearMonth yearMonth) async {
    final dateRange = yearMonth.toDateRange();
    final transactions =
        await _transactionRepository.findByDateRange(dateRange);
    final summary = _profitLossAggregator.aggregate(
      transactions: transactions,
      dateRange: dateRange,
    );
    return ProfitLossSummaryDto(
      incomeTotal: summary.incomeTotal,
      expenseTotal: summary.expenseTotal,
      profit: summary.profit,
    );
  }
}
