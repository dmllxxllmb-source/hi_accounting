import 'package:hi_accounting/application/dto/tax_summary_dto.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/services/tax_calculator.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';

/// 消費税サマリー（売上消費税・仕入税額控除・差引納付額）を取得する。
class GetTaxSummary {
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;
  final TaxCalculator _taxCalculator;

  GetTaxSummary({
    required TransactionRepository transactionRepository,
    required CategoryRepository categoryRepository,
    TaxCalculator? taxCalculator,
  })  : _transactionRepository = transactionRepository,
        _categoryRepository = categoryRepository,
        _taxCalculator = taxCalculator ?? TaxCalculator();

  Future<TaxSummaryDto> execute(YearMonth yearMonth) async {
    final dateRange = yearMonth.toDateRange();
    final transactions =
        await _transactionRepository.findByDateRange(dateRange);
    final categories = await _categoryRepository.findAll();
    final summary = _taxCalculator.calculate(
      transactions: transactions,
      categories: categories,
      dateRange: dateRange,
    );
    return TaxSummaryDto(
      salesTaxAmount: summary.salesTaxAmount,
      deductibleTaxAmount: summary.deductibleTaxAmount,
      taxPayable: summary.taxPayable,
    );
  }
}
