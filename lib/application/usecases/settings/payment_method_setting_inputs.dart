import 'package:hi_accounting/domain/value_objects/payment_method.dart';

class AddSettingInput {
  final String name;
  final PaymentMethod type;
  final int? closingDay;
  final int paymentDueDay;
  final int paymentDueMonthOffset;
  final String? bankAccountName;

  const AddSettingInput({
    required this.name,
    required this.type,
    this.closingDay,
    required this.paymentDueDay,
    required this.paymentDueMonthOffset,
    this.bankAccountName,
  });
}

class EditSettingInput {
  final String? name;
  final int? closingDay;
  final int? paymentDueDay;
  final int? paymentDueMonthOffset;
  final String? bankAccountName;
  final bool? isActive;

  const EditSettingInput({
    this.name,
    this.closingDay,
    this.paymentDueDay,
    this.paymentDueMonthOffset,
    this.bankAccountName,
    this.isActive,
  });
}
