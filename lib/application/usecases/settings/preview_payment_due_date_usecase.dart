import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/services/payment_due_date_calculator.dart';

/// DB アクセスなし。`PaymentDueDateCalculator` のラッパー。
class PreviewPaymentDueDate {
  final PaymentDueDateCalculator _calculator;

  PreviewPaymentDueDate({PaymentDueDateCalculator? calculator})
      : _calculator = calculator ?? PaymentDueDateCalculator();

  DateTime execute({
    required DateTime useDate,
    required PaymentMethodSetting setting,
  }) {
    return _calculator.calculate(useDate: useDate, setting: setting);
  }
}
