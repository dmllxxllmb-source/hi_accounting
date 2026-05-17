import 'package:hi_accounting/domain/value_objects/payment_method.dart';

class PaymentMethodSetting {
  final String id;
  final String name;
  final PaymentMethod type;
  final int? closingDay;
  final int paymentDueDay;
  final int paymentDueMonthOffset;
  final String? bankAccountName;
  final bool isActive;

  PaymentMethodSetting({
    String? id,
    required this.name,
    required this.type,
    this.closingDay,
    required this.paymentDueDay,
    required this.paymentDueMonthOffset,
    this.bankAccountName,
    required this.isActive,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        assert(
            (type == PaymentMethod.creditCard && closingDay != null) ||
                (type == PaymentMethod.bankTransfer && closingDay == null),
            'Invalid closing day configuration for payment method type'),
        assert(paymentDueDay >= 1 && paymentDueDay <= 31,
            'Payment due day must be between 1 and 31'),
        assert(paymentDueMonthOffset >= 0 && paymentDueMonthOffset <= 2,
            'Payment due month offset must be between 0 and 2');

  PaymentMethodSetting copyWith({
    String? id,
    String? name,
    PaymentMethod? type,
    int? closingDay,
    int? paymentDueDay,
    int? paymentDueMonthOffset,
    String? bankAccountName,
    bool? isActive,
  }) {
    return PaymentMethodSetting(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      closingDay: closingDay ?? this.closingDay,
      paymentDueDay: paymentDueDay ?? this.paymentDueDay,
      paymentDueMonthOffset:
          paymentDueMonthOffset ?? this.paymentDueMonthOffset,
      bankAccountName: bankAccountName ?? this.bankAccountName,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentMethodSetting &&
        other.id == id &&
        other.name == name &&
        other.type == type &&
        other.closingDay == closingDay &&
        other.paymentDueDay == paymentDueDay &&
        other.paymentDueMonthOffset == paymentDueMonthOffset &&
        other.bankAccountName == bankAccountName &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      type,
      closingDay,
      paymentDueDay,
      paymentDueMonthOffset,
      bankAccountName,
      isActive,
    );
  }
}
