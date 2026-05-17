import '../entities/payment_method_setting.dart';
import '../value_objects/payment_method.dart';

abstract class PaymentMethodSettingRepository {
  Future<PaymentMethodSetting> save(PaymentMethodSetting setting);
  Future<PaymentMethodSetting?> findById(String id);
  Future<List<PaymentMethodSetting>> findByType(PaymentMethod type);
  Future<List<PaymentMethodSetting>> findActive();
  Future<List<PaymentMethodSetting>> findActiveByType(PaymentMethod type);
  Future<List<PaymentMethodSetting>> findAll();
  Future<void> delete(String id);
}
