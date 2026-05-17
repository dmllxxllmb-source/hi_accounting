import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';

/// 支払手段マスタ一覧（全件）。
class ListPaymentMethodSettings {
  final PaymentMethodSettingRepository _repository;

  ListPaymentMethodSettings(this._repository);

  Future<List<PaymentMethodSetting>> execute() async {
    final list = await _repository.findAll();
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }
}
