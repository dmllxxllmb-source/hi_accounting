import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';

class AccountsPayable {
  final String id;
  final String expenseTransactionId;
  final String paymentMethodSettingId;
  final int amount;
  final DateTime calculatedDueDate;
  final DateTime? actualPaidDate;
  final AccountsPayableStatus status;
  final String? settlementTransactionId;

  AccountsPayable({
    String? id,
    required this.expenseTransactionId,
    required this.paymentMethodSettingId,
    required this.amount,
    required this.calculatedDueDate,
    this.actualPaidDate,
    required this.status,
    this.settlementTransactionId,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        assert(
            (status == AccountsPayableStatus.paid &&
                    actualPaidDate != null &&
                    settlementTransactionId != null) ||
                (status == AccountsPayableStatus.unpaid &&
                    actualPaidDate == null &&
                    settlementTransactionId == null),
            'Invalid accounts payable state');

  AccountsPayable copyWith({
    String? id,
    String? expenseTransactionId,
    String? paymentMethodSettingId,
    int? amount,
    DateTime? calculatedDueDate,
    DateTime? actualPaidDate,
    AccountsPayableStatus? status,
    String? settlementTransactionId,
  }) {
    return AccountsPayable(
      id: id ?? this.id,
      expenseTransactionId: expenseTransactionId ?? this.expenseTransactionId,
      paymentMethodSettingId:
          paymentMethodSettingId ?? this.paymentMethodSettingId,
      amount: amount ?? this.amount,
      calculatedDueDate: calculatedDueDate ?? this.calculatedDueDate,
      actualPaidDate: actualPaidDate ?? this.actualPaidDate,
      status: status ?? this.status,
      settlementTransactionId:
          settlementTransactionId ?? this.settlementTransactionId,
    );
  }

  bool get isPaid => status == AccountsPayableStatus.paid;
  bool get isUnpaid => status == AccountsPayableStatus.unpaid;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AccountsPayable &&
        other.id == id &&
        other.expenseTransactionId == expenseTransactionId &&
        other.paymentMethodSettingId == paymentMethodSettingId &&
        other.amount == amount &&
        other.calculatedDueDate == calculatedDueDate &&
        other.actualPaidDate == actualPaidDate &&
        other.status == status &&
        other.settlementTransactionId == settlementTransactionId;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      expenseTransactionId,
      paymentMethodSettingId,
      amount,
      calculatedDueDate,
      actualPaidDate,
      status,
      settlementTransactionId,
    );
  }
}
