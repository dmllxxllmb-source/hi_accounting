import 'package:hi_accounting/application/usecases/settings/payment_method_setting_inputs.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';

class AddPaymentMethodSetting {
  final PaymentMethodSettingRepository _repository;

  AddPaymentMethodSetting(this._repository);

  Future<PaymentMethodSetting> execute(AddSettingInput input) {
    if (input.type != PaymentMethod.bankTransfer &&
        input.type != PaymentMethod.creditCard) {
      throw ArgumentError('支払手段マスタは銀行振込またはクレジットカードのみです');
    }
    if (input.type == PaymentMethod.creditCard && input.closingDay == null) {
      throw ArgumentError('クレジットカードの場合は締日が必要です');
    }
    if (input.type == PaymentMethod.bankTransfer && input.closingDay != null) {
      throw ArgumentError('銀行振込では締日を指定できません');
    }

    final setting = PaymentMethodSetting(
      name: input.name.trim(),
      type: input.type,
      closingDay: input.closingDay,
      paymentDueDay: input.paymentDueDay,
      paymentDueMonthOffset: input.paymentDueMonthOffset,
      bankAccountName: input.bankAccountName?.trim(),
      isActive: true,
    );
    return _repository.save(setting);
  }
}
