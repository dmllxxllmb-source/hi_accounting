import 'package:flutter_test/flutter_test.dart';

import 'package:hi_accounting/domain/services/deductible_filter.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';

void main() {
  group('DeductibleFilter', () {
    late DeductibleFilter service;

    late Category deductibleCategory;
    late Category nonDeductibleCategory;

    late Transaction deductibleExpense;
    late Transaction nonDeductibleExpense;
    late Transaction incomeTransaction;

    setUp(() {
      service = const DeductibleFilter();

      deductibleCategory = Category(
        id: 'cat-1',
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.10,
        sortOrder: 1,
      );

      nonDeductibleCategory = Category(
        id: 'cat-2',
        name: '生活費',
        type: TransactionType.expense,
        isDeductible: false,
        deductibleRate: 0.0,
        sortOrder: 2,
      );

      deductibleExpense = Transaction(
          id: 'tx-1',
          date: DateTime(2026, 5, 1),
          amount: 10000,
          taxRate: TaxRate.rate010,
          type: TransactionType.expense,
          categoryId: 'cat-1',
          memo: '通信費',
          paymentMethod: PaymentMethod.creditCard,
          paymentMethodSettingId: 'pm-1',
          kind: TransactionKind.operating);

      nonDeductibleExpense = Transaction(
          id: 'tx-2',
          date: DateTime(2026, 5, 2),
          amount: 5000,
          taxRate: TaxRate.rate008,
          type: TransactionType.expense,
          categoryId: 'cat-2',
          memo: '生活費',
          paymentMethod: PaymentMethod.cash,
          paymentMethodSettingId: 'pm-1',
          kind: TransactionKind.operating);

      incomeTransaction = Transaction(
          id: 'tx-3',
          date: DateTime(2026, 5, 3),
          amount: 30000,
          taxRate: TaxRate.rate010,
          type: TransactionType.income,
          categoryId: 'cat-1',
          memo: '売上',
          paymentMethod: PaymentMethod.bankTransfer,
          paymentMethodSettingId: 'pm-1',
          kind: TransactionKind.operating);
    });

    // =========================
    // filterDeductibleTransactions
    // =========================

    group('filterDeductibleTransactions', () {
      test('控除対象取引のみ返す', () {
        final result = service.filterDeductibleTransactions(
          transactions: [
            deductibleExpense,
            nonDeductibleExpense,
            incomeTransaction,
          ],
          categories: [
            deductibleCategory,
            nonDeductibleCategory,
          ],
        );

        expect(result.length, 1);
        expect(result.first.id, 'tx-1');
      });

      test('カテゴリ未存在の場合は除外される', () {
        final unknownTransaction = deductibleExpense.copyWith(
          categoryId: 'unknown',
        );

        final result = service.filterDeductibleTransactions(
          transactions: [unknownTransaction],
          categories: [deductibleCategory],
        );

        expect(result, isEmpty);
      });
    });

    // =========================
    // filterByDeductibleRate
    // =========================

    group('filterByDeductibleRate', () {
      test('指定控除率範囲で絞り込める', () {
        final result = service.filterByDeductibleRate(
          transactions: [
            deductibleExpense,
            nonDeductibleExpense,
          ],
          categories: [
            deductibleCategory,
            nonDeductibleCategory,
          ],
          minRate: 0.5,
          maxRate: 1.0,
        );

        expect(result.length, 1);
        expect(result.first.id, 'tx-1');
      });

      test('収入取引は除外される', () {
        final result = service.filterByDeductibleRate(
          transactions: [incomeTransaction],
          categories: [deductibleCategory],
          minRate: 0.0,
          maxRate: 1.0,
        );

        expect(result, isEmpty);
      });
    });

    // =========================
    // calculateEffectiveDeductibleRate
    // =========================

    group('calculateEffectiveDeductibleRate', () {
      test('正しい控除率を返す', () {
        final rate = service.calculateEffectiveDeductibleRate(
          transaction: deductibleExpense,
          categories: [deductibleCategory],
        );

        expect(rate, 0.8);
      });

      test('収入取引は0を返す', () {
        final rate = service.calculateEffectiveDeductibleRate(
          transaction: incomeTransaction,
          categories: [deductibleCategory],
        );

        expect(rate, 0.0);
      });

      test('カテゴリ未存在時は0を返す', () {
        final unknownTransaction = deductibleExpense.copyWith(
          categoryId: 'unknown',
        );

        final rate = service.calculateEffectiveDeductibleRate(
          transaction: unknownTransaction,
          categories: [deductibleCategory],
        );

        expect(rate, 0.0);
      });
    });

    // =========================
    // calculateDeductibleAmount
    // =========================

    group('calculateDeductibleAmount', () {
      test('控除額を計算できる', () {
        final amount = service.calculateDeductibleAmount(
          transaction: deductibleExpense,
          categories: [deductibleCategory],
        );

        expect(amount, 8000);
      });

      test('控除対象外は0になる', () {
        final amount = service.calculateDeductibleAmount(
          transaction: nonDeductibleExpense,
          categories: [nonDeductibleCategory],
        );

        expect(amount, 0);
      });
    });

    // =========================
    // calculateDeductibleTaxAmount
    // =========================

    group('calculateDeductibleTaxAmount', () {
      test('控除税額を計算できる', () {
        final taxAmount = service.calculateDeductibleTaxAmount(
          transaction: deductibleExpense,
          categories: [deductibleCategory],
        );

        expect(taxAmount, 800);
      });

      test('控除対象外は0になる', () {
        final taxAmount = service.calculateDeductibleTaxAmount(
          transaction: nonDeductibleExpense,
          categories: [nonDeductibleCategory],
        );

        expect(taxAmount, 0);
      });
    });
  });
}
