import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';

/// [RegisterIncome] の入力。
class RegisterIncomeInput {
  static const String defaultCategoryId = 'cat_income_sales';

  final DateTime incomeDate;
  final int amount;
  final int taxAmount;
  final PaymentMethod paymentMethod;
  final String memo;
  final String categoryId;
  final TransactionKind kind;

  const RegisterIncomeInput({
    required this.incomeDate,
    required this.amount,
    required this.taxAmount,
    required this.paymentMethod,
    required this.memo,
    this.categoryId = defaultCategoryId,
    this.kind = TransactionKind.operating,
  });
}
