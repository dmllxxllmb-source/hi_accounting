import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/profit_loss_summary_dto.dart';
import 'package:hi_accounting/application/dto/tax_summary_dto.dart';
import 'package:hi_accounting/application/usecases/home/get_profit_loss_summary.dart';
import 'package:hi_accounting/application/usecases/home/get_tax_summary.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/infrastructure/datasources/app_database.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_accounts_payable_repository.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_category_repository.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_payment_method_setting_repository.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_transaction_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return DriftTransactionRepository(ref.watch(appDatabaseProvider));
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return DriftCategoryRepository(ref.watch(appDatabaseProvider));
});

final accountsPayableRepositoryProvider =
    Provider<AccountsPayableRepository>((ref) {
  return DriftAccountsPayableRepository(ref.watch(appDatabaseProvider));
});

final paymentMethodSettingRepositoryProvider =
    Provider<PaymentMethodSettingRepository>((ref) {
  return DriftPaymentMethodSettingRepository(ref.watch(appDatabaseProvider));
});

final getProfitLossSummaryProvider = Provider<GetProfitLossSummary>((ref) {
  return GetProfitLossSummary(
    transactionRepository: ref.watch(transactionRepositoryProvider),
  );
});

final getTaxSummaryProvider = Provider<GetTaxSummary>((ref) {
  return GetTaxSummary(
    transactionRepository: ref.watch(transactionRepositoryProvider),
    categoryRepository: ref.watch(categoryRepositoryProvider),
  );
});

typedef HomeSummaryData = ({
  ProfitLossSummaryDto profitLoss,
  TaxSummaryDto tax,
});

final homeSummaryProvider =
    FutureProvider.autoDispose.family<HomeSummaryData, YearMonth>(
  (ref, yearMonth) async {
    final pl = await ref.read(getProfitLossSummaryProvider).execute(yearMonth);
    final tax = await ref.read(getTaxSummaryProvider).execute(yearMonth);
    return (profitLoss: pl, tax: tax);
  },
);
