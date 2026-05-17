import 'package:flutter_test/flutter_test.dart';

import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';

void main() {
  group('AccountsPayable', () {
    final dueDate = DateTime(2026, 5, 13);
    final paidDate = DateTime(2026, 5, 20);

    test('未払いのAccountsPayableを生成できる', () {
      final ap = AccountsPayable(
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        status: AccountsPayableStatus.unpaid,
      );

      expect(ap.expenseTransactionId, 'expense-1');
      expect(ap.paymentMethodSettingId, 'payment-1');
      expect(ap.amount, 1000);
      expect(ap.calculatedDueDate, dueDate);
      expect(ap.actualPaidDate, isNull);
      expect(ap.status, AccountsPayableStatus.unpaid);
      expect(ap.settlementTransactionId, isNull);
      expect(ap.isUnpaid, true);
      expect(ap.isPaid, false);
    });

    test('支払い済みAccountsPayableを生成できる', () {
      final ap = AccountsPayable(
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        actualPaidDate: paidDate,
        settlementTransactionId: 'settlement-1',
        status: AccountsPayableStatus.paid,
      );

      expect(ap.actualPaidDate, paidDate);
      expect(ap.settlementTransactionId, 'settlement-1');
      expect(ap.isPaid, true);
      expect(ap.isUnpaid, false);
    });

    test('id未指定時は自動生成される', () {
      final ap = AccountsPayable(
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        status: AccountsPayableStatus.unpaid,
      );

      expect(ap.id, isNotEmpty);
    });

    test('paidなのにactualPaidDateがnullだとassert', () {
      expect(
        () => AccountsPayable(
          expenseTransactionId: 'expense-1',
          paymentMethodSettingId: 'payment-1',
          amount: 1000,
          calculatedDueDate: dueDate,
          settlementTransactionId: 'settlement-1',
          status: AccountsPayableStatus.paid,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('unpaidなのにactualPaidDateが存在するとassert', () {
      expect(
        () => AccountsPayable(
          expenseTransactionId: 'expense-1',
          paymentMethodSettingId: 'payment-1',
          amount: 1000,
          calculatedDueDate: dueDate,
          actualPaidDate: paidDate,
          status: AccountsPayableStatus.unpaid,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('copyWithで値を更新できる', () {
      final original = AccountsPayable(
        id: 'id-1',
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        status: AccountsPayableStatus.unpaid,
      );

      final copied = original.copyWith(
        amount: 2000,
      );

      expect(copied.id, 'id-1');
      expect(copied.amount, 2000);
      expect(copied.expenseTransactionId, 'expense-1');
    });

    test('同じ値ならequalsがtrue', () {
      final ap1 = AccountsPayable(
        id: 'id-1',
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        status: AccountsPayableStatus.unpaid,
      );

      final ap2 = AccountsPayable(
        id: 'id-1',
        expenseTransactionId: 'expense-1',
        paymentMethodSettingId: 'payment-1',
        amount: 1000,
        calculatedDueDate: dueDate,
        status: AccountsPayableStatus.unpaid,
      );

      expect(ap1, ap2);
      expect(ap1.hashCode, ap2.hashCode);
    });
  });
}
