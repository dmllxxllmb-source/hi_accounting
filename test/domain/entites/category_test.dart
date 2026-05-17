import 'package:flutter_test/flutter_test.dart';

import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

void main() {
  group('Category', () {
    test('控除対象カテゴリを生成できる', () {
      final category = Category(
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.8,
        sortOrder: 1,
      );

      expect(category.name, '通信費');
      expect(category.type, TransactionType.expense);
      expect(category.isDeductible, true);
      expect(category.deductibleRate, 0.8);
      expect(category.sortOrder, 1);
      expect(category.effectiveDeductibleRate, 0.8);
    });

    test('控除対象外カテゴリを生成できる', () {
      final category = Category(
        name: '生活費',
        type: TransactionType.expense,
        isDeductible: false,
        deductibleRate: 0.0,
        sortOrder: 2,
      );

      expect(category.isDeductible, false);
      expect(category.deductibleRate, 0.0);
      expect(category.effectiveDeductibleRate, 0.0);
    });

    test('id未指定時は自動生成される', () {
      final category = Category(
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.8,
        sortOrder: 1,
      );

      expect(category.id, isNotEmpty);
    });

    test('控除対象外なのにdeductibleRateが0以外だとassert', () {
      expect(
        () => Category(
          name: '生活費',
          type: TransactionType.expense,
          isDeductible: false,
          deductibleRate: 0.5,
          sortOrder: 1,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('deductibleRateが1.0超過だとassert', () {
      expect(
        () => Category(
          name: '通信費',
          type: TransactionType.expense,
          isDeductible: true,
          deductibleRate: 1.5,
          sortOrder: 1,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('deductibleRateがマイナスだとassert', () {
      expect(
        () => Category(
          name: '通信費',
          type: TransactionType.expense,
          isDeductible: true,
          deductibleRate: -0.1,
          sortOrder: 1,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('copyWithで値を更新できる', () {
      final original = Category(
        id: 'cat-1',
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.8,
        sortOrder: 1,
      );

      final copied = original.copyWith(
        name: '新聞図書費',
        deductibleRate: 1.0,
      );

      expect(copied.id, 'cat-1');
      expect(copied.name, '新聞図書費');
      expect(copied.deductibleRate, 1.0);

      // 元は変わらない
      expect(original.name, '通信費');
    });

    test('同じ値ならequalsがtrue', () {
      final category1 = Category(
        id: 'cat-1',
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.8,
        sortOrder: 1,
      );

      final category2 = Category(
        id: 'cat-1',
        name: '通信費',
        type: TransactionType.expense,
        isDeductible: true,
        deductibleRate: 0.8,
        sortOrder: 1,
      );

      expect(category1, category2);
      expect(category1.hashCode, category2.hashCode);
    });
  });
}