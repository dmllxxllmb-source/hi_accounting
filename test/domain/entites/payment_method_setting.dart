import 'package:flutter_test/flutter_test.dart';

import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';

void main() {
  group('PaymentMethodSetting', () {
    test('クレジットカード設定を生成できる', () {
      final setting = PaymentMethodSetting(
        name: '楽天カード',
        type: PaymentMethod.creditCard,
        closingDay: 31,
        paymentDueDay: 27,
        paymentDueMonthOffset: 1,
        bankAccountName: '楽天銀行',
        isActive: true,
      );

      expect(setting.name, '楽天カード');
      expect(setting.type, PaymentMethod.creditCard);
      expect(setting.closingDay, 31);
      expect(setting.paymentDueDay, 27);
      expect(setting.paymentDueMonthOffset, 1);
      expect(setting.bankAccountName, '楽天銀行');
      expect(setting.isActive, true);
    });

    test('銀行振込設定を生成できる', () {
      final setting = PaymentMethodSetting(
        name: '住信SBI',
        type: PaymentMethod.bankTransfer,
        closingDay: null,
        paymentDueDay: 15,
        paymentDueMonthOffset: 0,
        bankAccountName: '住信SBIネット銀行',
        isActive: true,
      );

      expect(setting.type, PaymentMethod.bankTransfer);
      expect(setting.closingDay, isNull);
    });

    test('id未指定時は自動生成される', () {
      final setting = PaymentMethodSetting(
        name: '楽天カード',
        type: PaymentMethod.creditCard,
        closingDay: 31,
        paymentDueDay: 27,
        paymentDueMonthOffset: 1,
        bankAccountName: '楽天銀行',
        isActive: true,
      );

      expect(setting.id, isNotEmpty);
    });

    test('creditCardなのにclosingDayがnullだとassert', () {
      expect(
        () => PaymentMethodSetting(
          name: '楽天カード',
          type: PaymentMethod.creditCard,
          closingDay: null,
          paymentDueDay: 27,
          paymentDueMonthOffset: 1,
          bankAccountName: '楽天銀行',
          isActive: true,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('bankTransferなのにclosingDayが存在するとassert', () {
      expect(
        () => PaymentMethodSetting(
          name: '銀行振込',
          type: PaymentMethod.bankTransfer,
          closingDay: 31,
          paymentDueDay: 15,
          paymentDueMonthOffset: 0,
          bankAccountName: '住信SBIネット銀行',
          isActive: true,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('paymentDueDayが0だとassert', () {
      expect(
        () => PaymentMethodSetting(
          name: '楽天カード',
          type: PaymentMethod.creditCard,
          closingDay: 31,
          paymentDueDay: 0,
          paymentDueMonthOffset: 1,
          bankAccountName: '楽天銀行',
          isActive: true,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('paymentDueDayが32だとassert', () {
      expect(
        () => PaymentMethodSetting(
          name: '楽天カード',
          type: PaymentMethod.creditCard,
          closingDay: 31,
          paymentDueDay: 32,
          paymentDueMonthOffset: 1,
          bankAccountName: '楽天銀行',
          isActive: true,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('paymentDueMonthOffsetが範囲外だとassert', () {
      expect(
        () => PaymentMethodSetting(
          name: '楽天カード',
          type: PaymentMethod.creditCard,
          closingDay: 31,
          paymentDueDay: 27,
          paymentDueMonthOffset: 3,
          bankAccountName: '楽天銀行',
          isActive: true,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('copyWithで値を更新できる', () {
      final original = PaymentMethodSetting(
        id: 'pm-1',
        name: '楽天カード',
        type: PaymentMethod.creditCard,
        closingDay: 31,
        paymentDueDay: 27,
        paymentDueMonthOffset: 1,
        bankAccountName: '楽天銀行',
        isActive: true,
      );

      final copied = original.copyWith(
        name: '三井住友カード',
        paymentDueDay: 10,
      );

      expect(copied.id, 'pm-1');
      expect(copied.name, '三井住友カード');
      expect(copied.paymentDueDay, 10);

      // 元オブジェクトは変わらない
      expect(original.name, '楽天カード');
    });

    test('同じ値ならequalsがtrue', () {
      final setting1 = PaymentMethodSetting(
        id: 'pm-1',
        name: '楽天カード',
        type: PaymentMethod.creditCard,
        closingDay: 31,
        paymentDueDay: 27,
        paymentDueMonthOffset: 1,
        bankAccountName: '楽天銀行',
        isActive: true,
      );

      final setting2 = PaymentMethodSetting(
        id: 'pm-1',
        name: '楽天カード',
        type: PaymentMethod.creditCard,
        closingDay: 31,
        paymentDueDay: 27,
        paymentDueMonthOffset: 1,
        bankAccountName: '楽天銀行',
        isActive: true,
      );

      expect(setting1, setting2);
      expect(setting1.hashCode, setting2.hashCode);
    });
  });
}