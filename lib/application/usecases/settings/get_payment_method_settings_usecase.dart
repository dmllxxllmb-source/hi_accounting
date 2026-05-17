import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';

/// [ListPaymentMethodSettings] と同様に全件取得（横断ユースケース名用）。
class GetPaymentMethodSettings {
  final PaymentMethodSettingRepository _repository;

  GetPaymentMethodSettings(this._repository);

  Future<List<PaymentMethodSetting>> execute() {
    return _repository.findAll();
  }
}
