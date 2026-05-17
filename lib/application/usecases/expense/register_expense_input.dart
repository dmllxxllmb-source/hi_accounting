import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';

/// 現金・その他での支払登録入力。
class RegisterExpenseInput {
  final DateTime expenseDate;
  final int taxExclusiveAmountYen;
  final TaxRate taxRate;
  final String categoryId;
  final PaymentMethod paymentMethod;
  final String memo;
  final TransactionKind kind;

  const RegisterExpenseInput({
    required this.expenseDate,
    required this.taxExclusiveAmountYen,
    required this.taxRate,
    required this.categoryId,
    required this.paymentMethod,
    required this.memo,
    this.kind = TransactionKind.operating,
  });
}
