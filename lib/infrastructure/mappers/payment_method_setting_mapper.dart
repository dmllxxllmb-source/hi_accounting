import '../../domain/entities/payment_method_setting.dart';
import '../../domain/value_objects/payment_method.dart';
import '../datasources/app_database.dart';

class PaymentMethodSettingMapper {
  static PaymentMethodSetting fromData(PaymentMethodSettingData data) {
    return PaymentMethodSetting(
      id: data.id,
      name: data.name,
      type: PaymentMethod.values.firstWhere(
        (e) => e.name == data.type,
        orElse: () => throw ArgumentError('Unknown payment method: ${data.type}'),
      ),
      closingDay: data.closingDay,
      paymentDueDay: data.paymentDueDay,
      paymentDueMonthOffset: data.paymentDueMonthOffset,
      bankAccountName: data.bankAccountName,
      isActive: data.isActive,
    );
  }

  static PaymentMethodSettingData toData(PaymentMethodSetting setting) {
    return PaymentMethodSettingData(
      id: setting.id,
      name: setting.name,
      type: setting.type.name,
      closingDay: setting.closingDay,
      paymentDueDay: setting.paymentDueDay,
      paymentDueMonthOffset: setting.paymentDueMonthOffset,
      bankAccountName: setting.bankAccountName,
      isActive: setting.isActive,
    );
  }

  static List<PaymentMethodSetting> fromDataList(List<PaymentMethodSettingData> dataList) {
    return dataList.map(fromData).toList();
  }

  static List<PaymentMethodSettingData> toDataList(List<PaymentMethodSetting> settings) {
    return settings.map(toData).toList();
  }
}
