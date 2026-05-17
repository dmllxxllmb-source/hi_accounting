import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/services/deductible_filter.dart';
import 'package:hi_accounting/domain/value_objects/date_range.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

class TaxSummary {
  final int salesTaxAmount;
  final int deductibleTaxAmount;
  final int taxPayable;

  const TaxSummary({
    required this.salesTaxAmount,
    required this.deductibleTaxAmount,
    required this.taxPayable,
  });

  factory TaxSummary.fromTransactions({
    required List<Transaction> incomeTransactions,
    required List<Transaction> expenseTransactions,
    required List<Category> categories,
    required DeductibleFilter deductibleFilter,
  }) {
    final salesTaxAmount = incomeTransactions
        .where((t) => t.kind.isIncludedInProfitLoss())
        .fold<int>(0, (sum, t) => sum + t.taxAmount);

    final deductibleTaxAmount = expenseTransactions
        .where((t) => t.kind.isIncludedInProfitLoss())
        .fold<int>(0, (sum, expense) {
      return sum +
          deductibleFilter.calculateDeductibleTaxAmount(
            transaction: expense,
            categories: categories,
          );
    });

    final taxPayable = salesTaxAmount - deductibleTaxAmount;

    return TaxSummary(
      salesTaxAmount: salesTaxAmount,
      deductibleTaxAmount: deductibleTaxAmount,
      taxPayable: taxPayable,
    );
  }
}

class TaxCalculator {
  final DeductibleFilter _deductibleFilter;

  TaxCalculator({DeductibleFilter deductibleFilter = const DeductibleFilter()})
      : _deductibleFilter = deductibleFilter;

  TaxSummary calculate({
    required List<Transaction> transactions,
    required List<Category> categories,
    required DateRange dateRange,
  }) {
    final filteredTransactions =
        transactions.where((t) => dateRange.contains(t.date)).toList();

    final incomeTransactions = filteredTransactions
        .where((t) => t.type == TransactionType.income)
        .toList();

    final expenseTransactions = filteredTransactions
        .where((t) => t.type == TransactionType.expense)
        .toList();

    return TaxSummary.fromTransactions(
      incomeTransactions: incomeTransactions,
      expenseTransactions: expenseTransactions,
      categories: categories,
      deductibleFilter: _deductibleFilter,
    );
  }

  int calculateTaxAmount({required int amount, required TaxRate taxRate}) {
    return taxRate.calculateTax(amount);
  }

  int calculateDeductibleTaxAmount({
    required int taxAmount,
    required double deductibleRate,
  }) {
    return (taxAmount * deductibleRate).round();
  }
}
