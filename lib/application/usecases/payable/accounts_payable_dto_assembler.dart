import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';

class AccountsPayableDtoAssembler {
  static AccountsPayableDto toDto({
    required AccountsPayable accountsPayable,
    required Transaction expenseTransaction,
    required PaymentMethodSetting paymentMethodSetting,
  }) {
    return AccountsPayableDto(
      id: accountsPayable.id,
      expenseTransactionId: accountsPayable.expenseTransactionId,
      paymentMethodName: paymentMethodSetting.name,
      memo: expenseTransaction.memo,
      expenseDate: expenseTransaction.date,
      calculatedDueDate: accountsPayable.calculatedDueDate,
      amount: accountsPayable.amount,
      status: accountsPayable.status,
    );
  }
}
