import 'package:hi_accounting/application/dto/income_transaction_dto.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';

/// 一覧取得のフィルタ（Riverpod family キー用）。
class IncomeListParams {
  final YearMonth yearMonth;
  final PaymentMethod? paymentMethod;

  const IncomeListParams({
    required this.yearMonth,
    this.paymentMethod,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is IncomeListParams &&
        other.yearMonth == yearMonth &&
        other.paymentMethod == paymentMethod;
  }

  @override
  int get hashCode => Object.hash(yearMonth, paymentMethod);
}

/// 入金取引のみを月（と任意の回収方法）で列挙する。
class ListIncomeTransactions {
  final TransactionRepository _transactionRepository;

  ListIncomeTransactions(this._transactionRepository);

  Future<List<IncomeTransactionDto>> execute({
    required YearMonth yearMonth,
    PaymentMethod? paymentMethod,
  }) async {
    final dateRange = yearMonth.toDateRange();
    var list = await _transactionRepository.findByDateRangeAndType(
      dateRange,
      TransactionType.income,
    );
    if (paymentMethod != null) {
      list = list
          .where((t) => t.paymentMethod == paymentMethod)
          .toList(growable: false);
    }
    list.sort((a, b) => b.date.compareTo(a.date));
    return list.map(IncomeTransactionDto.fromTransaction).toList();
  }
}
