import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';

/// `isActive == true` の支払手段。`type` 省略時は全種別。
class GetActivePaymentMethodSettings {
  final PaymentMethodSettingRepository _repository;

  GetActivePaymentMethodSettings(this._repository);

  Future<List<PaymentMethodSetting>> execute({PaymentMethod? type}) async {
    final all = await _repository.findActive();
    if (type == null) {
      final list = List<PaymentMethodSetting>.from(all);
      list.sort((a, b) => a.name.compareTo(b.name));
      return list;
    }
    final filtered = all.where((s) => s.type == type).toList();
    filtered.sort((a, b) => a.name.compareTo(b.name));
    return filtered;
  }
}
