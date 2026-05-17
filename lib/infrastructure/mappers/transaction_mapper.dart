import '../../domain/entities/transaction.dart';
import '../../domain/value_objects/tax_rate.dart';
import '../../domain/value_objects/transaction_type.dart';
import '../../domain/value_objects/payment_method.dart';
import '../../domain/value_objects/transaction_kind.dart';
import '../datasources/app_database.dart';

class TransactionMapper {
  static Transaction fromData(TransactionData data) {
    return Transaction(
      id: data.id,
      date: data.date,
      amount: data.amount,
      taxRate: TaxRate.fromValue(double.parse(data.taxRate)),
      type: TransactionType.values.firstWhere(
        (e) => e.name == data.type,
        orElse: () => throw ArgumentError('Unknown transaction type: ${data.type}'),
      ),
      categoryId: data.categoryId,
      memo: data.memo,
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == data.paymentMethod,
        orElse: () => throw ArgumentError('Unknown payment method: ${data.paymentMethod}'),
      ),
      paymentMethodSettingId: data.paymentMethodSettingId,
      kind: TransactionKind.values.firstWhere(
        (e) => e.name == data.kind,
        orElse: () => throw ArgumentError('Unknown transaction kind: ${data.kind}'),
      ),
    );
  }

  static TransactionData toData(Transaction transaction) {
    return TransactionData(
      id: transaction.id,
      date: transaction.date,
      amount: transaction.amount,
      taxRate: transaction.taxRate.value.toString(),
      taxAmount: transaction.taxAmount,
      type: transaction.type.name,
      categoryId: transaction.categoryId,
      memo: transaction.memo,
      paymentMethod: transaction.paymentMethod.name,
      paymentMethodSettingId: transaction.paymentMethodSettingId,
      kind: transaction.kind.name,
    );
  }

  static List<Transaction> fromDataList(List<TransactionData> dataList) {
    return dataList.map(fromData).toList();
  }

  static List<TransactionData> toDataList(List<Transaction> transactions) {
    return transactions.map(toData).toList();
  }
}
