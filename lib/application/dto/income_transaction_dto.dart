import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

class IncomeTransactionDto {
  final String id;
  final DateTime date;
  final int amount;
  final TaxRate taxRate;
  final int taxAmount;
  final PaymentMethod paymentMethod;
  final String memo;

  const IncomeTransactionDto({
    required this.id,
    required this.date,
    required this.amount,
    required this.taxRate,
    required this.taxAmount,
    required this.paymentMethod,
    required this.memo,
  });

  factory IncomeTransactionDto.fromTransaction(Transaction transaction) {
    if (transaction.type != TransactionType.income) {
      throw ArgumentError('入金以外の取引は IncomeTransactionDto にできません');
    }
    return IncomeTransactionDto(
      id: transaction.id,
      date: transaction.date,
      amount: transaction.amount,
      taxRate: transaction.taxRate,
      taxAmount: transaction.taxAmount,
      paymentMethod: transaction.paymentMethod,
      memo: transaction.memo,
    );
  }
}
