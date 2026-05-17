import '../../domain/entities/accounts_payable.dart';
import '../../domain/value_objects/accounts_payable_status.dart';
import '../datasources/app_database.dart';

class AccountsPayableMapper {
  static AccountsPayable fromData(AccountsPayableData data) {
    return AccountsPayable(
      id: data.id,
      expenseTransactionId: data.expenseTransactionId,
      paymentMethodSettingId: data.paymentMethodSettingId,
      amount: data.amount,
      calculatedDueDate: data.calculatedDueDate,
      actualPaidDate: data.actualPaidDate,
      status: AccountsPayableStatus.values.firstWhere(
        (e) => e.name == data.status,
        orElse: () => throw ArgumentError('Unknown accounts payable status: ${data.status}'),
      ),
      settlementTransactionId: data.settlementTransactionId,
    );
  }

  static AccountsPayableData toData(AccountsPayable accountsPayable) {
    return AccountsPayableData(
      id: accountsPayable.id,
      expenseTransactionId: accountsPayable.expenseTransactionId,
      paymentMethodSettingId: accountsPayable.paymentMethodSettingId,
      amount: accountsPayable.amount,
      calculatedDueDate: accountsPayable.calculatedDueDate,
      actualPaidDate: accountsPayable.actualPaidDate,
      status: accountsPayable.status.name,
      settlementTransactionId: accountsPayable.settlementTransactionId,
    );
  }

  static List<AccountsPayable> fromDataList(List<AccountsPayableData> dataList) {
    return dataList.map(fromData).toList();
  }

  static List<AccountsPayableData> toDataList(List<AccountsPayable> accountsPayables) {
    return accountsPayables.map(toData).toList();
  }
}
