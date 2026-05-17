import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';

class AccountsPayableDto {
  final String id;
  final String expenseTransactionId;
  final String paymentMethodName;
  final String memo;
  final DateTime expenseDate;
  final DateTime calculatedDueDate;
  final int amount;
  final AccountsPayableStatus status;

  const AccountsPayableDto({
    required this.id,
    required this.expenseTransactionId,
    required this.paymentMethodName,
    required this.memo,
    required this.expenseDate,
    required this.calculatedDueDate,
    required this.amount,
    required this.status,
  });
}
