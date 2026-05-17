import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/services/payment_due_date_calculator.dart';

// PaymentMethodSettingをモック化
@GenerateMocks([PaymentMethodSetting])
import 'payment_due_date_calculator_test.mocks.dart';

void main() {
  late PaymentDueDateCalculator calculator;
  late MockPaymentMethodSetting mockSetting;

  setUp(() {
    calculator = PaymentDueDateCalculator();
    mockSetting = MockPaymentMethodSetting();
  });

  group('PaymentDueDateCalculator - クレジットカード (creditCard)', () {
    test('利用日が締日以前の場合、当月締めの支払予定日になること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.creditCard);
      when(mockSetting.closingDay).thenReturn(15);
      when(mockSetting.paymentDueDay).thenReturn(27);
      when(mockSetting.paymentDueMonthOffset).thenReturn(1); // 翌月払い

      // 2026年3月10日利用（15日締日以前） -> 3月15日締め -> 1ヶ月後の4月27日支払
      final useDate = DateTime(2026, 3, 10);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 4, 27));
    });

    test('利用日が締日より後の場合、翌月締めの支払予定日になること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.creditCard);
      when(mockSetting.closingDay).thenReturn(15);
      when(mockSetting.paymentDueDay).thenReturn(27);
      when(mockSetting.paymentDueMonthOffset).thenReturn(1); // 翌月払い

      // 2026年3月16日利用（15日締日超過） -> 4月15日締め -> 1ヶ月後の5月27日支払
      final useDate = DateTime(2026, 3, 16);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 5, 27));
    });

    test('12月利用かつ締日超過時に、年跨ぎの計算が正しく行われること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.creditCard);
      when(mockSetting.closingDay).thenReturn(20);
      when(mockSetting.paymentDueDay).thenReturn(10);
      when(mockSetting.paymentDueMonthOffset).thenReturn(2); // 翌々月払い

      // 2026年12月25日利用 -> 2027年1月20日締め -> 2ヶ月後の2027年3月10日支払
      final useDate = DateTime(2026, 12, 25);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2027, 3, 10));
    });
  });

  group('PaymentDueDateCalculator - 銀行振込 (bankTransfer)', () {
    test('利用日が当月の支払日以前の場合、当月の指定支払日になること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.bankTransfer);
      when(mockSetting.closingDay).thenReturn(null);
      when(mockSetting.paymentDueDay).thenReturn(25);
      when(mockSetting.paymentDueMonthOffset).thenReturn(0); // 当月払い

      // 2026年3月10日利用（25日以前） -> 2026年3月25日支払
      final useDate = DateTime(2026, 3, 10);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 3, 25));
    });

    test('利用日が当月の支払日を過ぎている場合、翌月の支払日にシフトすること（境界値ガード）', () {
      when(mockSetting.type).thenReturn(PaymentMethod.bankTransfer);
      when(mockSetting.closingDay).thenReturn(null);
      when(mockSetting.paymentDueDay).thenReturn(25);
      when(mockSetting.paymentDueMonthOffset).thenReturn(0); // 当月払い

      // 2026年3月26日利用（25日を超過） -> 2026年4月25日にシフト
      final useDate = DateTime(2026, 3, 26);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 4, 25));
    });

    test('2月などの短い月で存在しない日付（30日等）が指定された場合、月末日にクランプされること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.bankTransfer);
      when(mockSetting.closingDay).thenReturn(null);
      when(mockSetting.paymentDueDay).thenReturn(30);
      when(mockSetting.paymentDueMonthOffset).thenReturn(0);

      // 2026年2月10日利用 -> 2月30日は存在しないため、2月の月末日（2月28日）に補正
      final useDate = DateTime(2026, 2, 10);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 2, 28));
    });

    test('未来月指定（monthOffset > 0）かつ月末日の上限補正が正しく連動すること', () {
      when(mockSetting.type).thenReturn(PaymentMethod.bankTransfer);
      when(mockSetting.closingDay).thenReturn(null);
      when(mockSetting.paymentDueDay).thenReturn(31);
      when(mockSetting.paymentDueMonthOffset).thenReturn(1); // 翌月払い

      // 2026年3月15日利用 -> 1ヶ月後は4月 -> 4月31日は存在しないため4月30日に補正
      final useDate = DateTime(2026, 3, 15);
      final dueDate = calculator.calculate(useDate: useDate, setting: mockSetting);

      expect(dueDate, DateTime(2026, 4, 30));
    });
  });
}