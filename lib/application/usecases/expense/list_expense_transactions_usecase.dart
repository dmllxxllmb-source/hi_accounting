import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';

/// 一覧取得のフィルタ（Riverpod family キー用）。
class ExpenseListParams {
  final YearMonth yearMonth;
  final String? settingId;

  const ExpenseListParams({
    required this.yearMonth,
    this.settingId,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ExpenseListParams &&
        other.yearMonth == yearMonth &&
        other.settingId == settingId;
  }

  @override
  int get hashCode => Object.hash(yearMonth, settingId);
}

/// [calculatedDueDate] が表示月に入る未払金を列挙する。
class ListExpenseTransactions {
  final AccountsPayableRepository _accountsPayableRepository;
  final TransactionRepository _transactionRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;

  ListExpenseTransactions({
    required AccountsPayableRepository accountsPayableRepository,
    required TransactionRepository transactionRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _transactionRepository = transactionRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository;

  Future<List<AccountsPayableDto>> execute({
    required YearMonth yearMonth,
    String? settingId,
  }) async {
    final dateRange = yearMonth.toDateRange();
    var list = await _accountsPayableRepository.findByDateRange(dateRange);
    if (settingId != null) {
      list = list
          .where((ap) => ap.paymentMethodSettingId == settingId)
          .toList(growable: false);
    }
    list.sort((a, b) => b.calculatedDueDate.compareTo(a.calculatedDueDate));

    final result = <AccountsPayableDto>[];
    for (final ap in list) {
      final tx = await _transactionRepository.findById(ap.expenseTransactionId);
      final setting =
          await _paymentMethodSettingRepository.findById(ap.paymentMethodSettingId);
      if (tx == null || setting == null) {
        continue;
      }
      result.add(
        AccountsPayableDto(
          id: ap.id,
          expenseTransactionId: ap.expenseTransactionId,
          paymentMethodName: setting.name,
          memo: tx.memo,
          expenseDate: tx.date,
          calculatedDueDate: ap.calculatedDueDate,
          amount: ap.amount,
          status: ap.status,
        ),
      );
    }
    return result;
  }
}
