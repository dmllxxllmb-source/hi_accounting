import 'package:hi_accounting/application/usecases/settings/payment_method_setting_inputs.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';

/// 既存の未払金の `calculatedDueDate` は変更しない（マスタのみ更新）。
class EditPaymentMethodSetting {
  final PaymentMethodSettingRepository _repository;

  EditPaymentMethodSetting(this._repository);

  Future<PaymentMethodSetting> execute(
    String id,
    EditSettingInput changes,
  ) async {
    final existing = await _repository.findById(id);
    if (existing == null) {
      throw StateError('支払手段設定が見つかりません: $id');
    }

    final newName =
        changes.name != null ? changes.name!.trim() : existing.name;
    var closingDay = changes.closingDay ?? existing.closingDay;
    final newDueDay = changes.paymentDueDay ?? existing.paymentDueDay;
    final newOffset =
        changes.paymentDueMonthOffset ?? existing.paymentDueMonthOffset;
    final newBank =
        changes.bankAccountName != null
            ? (changes.bankAccountName!.trim().isEmpty
                ? null
                : changes.bankAccountName!.trim())
            : existing.bankAccountName;
    final newActive = changes.isActive ?? existing.isActive;

    if (existing.type == PaymentMethod.bankTransfer && closingDay != null) {
      closingDay = null;
    }
    if (existing.type == PaymentMethod.creditCard && closingDay == null) {
      throw ArgumentError('クレジットカードの場合は締日が必要です');
    }

    final updated = existing.copyWith(
      name: newName,
      closingDay: closingDay,
      paymentDueDay: newDueDay,
      paymentDueMonthOffset: newOffset,
      bankAccountName: newBank,
      isActive: newActive,
    );
    return _repository.save(updated);
  }
}
