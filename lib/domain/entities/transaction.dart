import '../value_objects/tax_rate.dart';
import '../value_objects/transaction_type.dart';
import '../value_objects/payment_method.dart';
import '../value_objects/transaction_kind.dart';

class Transaction {
  final String id;
  final DateTime date;
  final int amount;
  final TaxRate taxRate;
  final int taxAmount;
  final TransactionType type;
  final String categoryId;
  final String memo;
  final PaymentMethod paymentMethod;
  final String? paymentMethodSettingId;
  final TransactionKind kind;

  Transaction({
    String? id,
    required this.date,
    required this.amount,
    required this.taxRate,
    required this.type,
    required this.categoryId,
    required this.memo,
    required this.paymentMethod,
    this.paymentMethodSettingId,
    required this.kind,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
       taxAmount = (amount * taxRate.value).round();

  Transaction copyWith({
    String? id,
    DateTime? date,
    int? amount,
    TaxRate? taxRate,
    int? taxAmount,
    TransactionType? type,
    String? categoryId,
    String? memo,
    PaymentMethod? paymentMethod,
    String? paymentMethodSettingId,
    TransactionKind? kind,
  }) {
    return Transaction(
      id: id ?? this.id,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      taxRate: taxRate ?? this.taxRate,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      memo: memo ?? this.memo,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentMethodSettingId:
          paymentMethodSettingId ?? this.paymentMethodSettingId,
      kind: kind ?? this.kind,
    );
  }

  int get totalAmount => amount + taxAmount;

  bool get requiresPaymentMethodSetting =>
      paymentMethod.requiresAccountsPayable();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Transaction &&
        other.id == id &&
        other.date == date &&
        other.amount == amount &&
        other.taxRate == taxRate &&
        other.taxAmount == taxAmount &&
        other.type == type &&
        other.categoryId == categoryId &&
        other.memo == memo &&
        other.paymentMethod == paymentMethod &&
        other.paymentMethodSettingId == paymentMethodSettingId &&
        other.kind == kind;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      date,
      amount,
      taxRate,
      taxAmount,
      type,
      categoryId,
      memo,
      paymentMethod,
      paymentMethodSettingId,
      kind,
    );
  }
}
