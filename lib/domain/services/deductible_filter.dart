import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

class DeductibleFilter {
  const DeductibleFilter();
  List<Transaction> filterDeductibleTransactions({
    required List<Transaction> transactions,
    required List<Category> categories,
  }) {
    return transactions.where((transaction) {
      if (transaction.type != TransactionType.expense) {
        return false;
      }

      final category = categories.firstWhere(
        (c) => c.id == transaction.categoryId,
        orElse: () => Category(
          name: 'Unknown',
          type: TransactionType.expense,
          isDeductible: false,
          deductibleRate: 0.0,
          sortOrder: 999,
        ),
      );

      return category.isDeductible;
    }).toList();
  }

  List<Transaction> filterByDeductibleRate({
    required List<Transaction> transactions,
    required List<Category> categories,
    required double minRate,
    required double maxRate,
  }) {
    return transactions.where((transaction) {
      if (transaction.type != TransactionType.expense) {
        return false;
      }

      final category = categories.firstWhere(
        (c) => c.id == transaction.categoryId,
        orElse: () => Category(
          name: 'Unknown',
          type: TransactionType.expense,
          isDeductible: false,
          deductibleRate: 0.0,
          sortOrder: 999,
        ),
      );

      final effectiveRate = category.effectiveDeductibleRate;
      return effectiveRate >= minRate && effectiveRate <= maxRate;
    }).toList();
  }

  double calculateEffectiveDeductibleRate({
    required Transaction transaction,
    required List<Category> categories,
  }) {
    if (transaction.type != TransactionType.expense) {
      return 0.0;
    }

    final category = categories.firstWhere(
      (c) => c.id == transaction.categoryId,
      orElse: () => Category(
        name: 'Unknown',
        type: TransactionType.expense,
        isDeductible: false,
        deductibleRate: 0.0,
        sortOrder: 999,
      ),
    );

    return category.effectiveDeductibleRate;
  }

  int calculateDeductibleAmount({
    required Transaction transaction,
    required List<Category> categories,
  }) {
    final effectiveRate = calculateEffectiveDeductibleRate(
      transaction: transaction,
      categories: categories,
    );

    return (transaction.amount * effectiveRate).round();
  }

  /// 仕入税額控除（消費税額 × 按分後の控除率）。
  int calculateDeductibleTaxAmount({
    required Transaction transaction,
    required List<Category> categories,
  }) {
    final effectiveRate = calculateEffectiveDeductibleRate(
      transaction: transaction,
      categories: categories,
    );
    return (transaction.taxAmount * effectiveRate).round();
  }
}
