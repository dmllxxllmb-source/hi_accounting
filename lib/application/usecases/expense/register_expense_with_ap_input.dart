import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';

/// 銀行振込・クレジットカード（未払金あり）での支払登録入力。
class RegisterExpenseWithApInput {
  final DateTime expenseDate;
  final int taxExclusiveAmountYen;
  final TaxRate taxRate;
  final String categoryId;
  final PaymentMethod paymentMethod;
  final String paymentMethodSettingId;
  final String memo;
  final TransactionKind kind;

  const RegisterExpenseWithApInput({
    required this.expenseDate,
    required this.taxExclusiveAmountYen,
    required this.taxRate,
    required this.categoryId,
    required this.paymentMethod,
    required this.paymentMethodSettingId,
    required this.memo,
    this.kind = TransactionKind.operating,
  });
}
