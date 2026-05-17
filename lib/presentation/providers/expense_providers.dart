import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/usecases/category/get_categories_usecase.dart';
import 'package:hi_accounting/application/usecases/expense/delete_accounts_payable_usecase.dart';
import 'package:hi_accounting/application/usecases/expense/list_expense_transactions_usecase.dart';
import 'package:hi_accounting/application/usecases/expense/register_expense_usecase.dart';
import 'package:hi_accounting/application/usecases/expense/register_expense_with_accounts_payable_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/get_active_payment_method_settings_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/get_payment_method_settings_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/preview_payment_due_date_usecase.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_expense_registration_repository.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/providers/income_providers.dart';

final driftExpenseRegistrationRepositoryProvider =
    Provider<DriftExpenseRegistrationRepository>((ref) {
  return DriftExpenseRegistrationRepository(ref.watch(appDatabaseProvider));
});

final registerExpenseProvider = Provider<RegisterExpense>((ref) {
  return RegisterExpense(
    registerTransaction: ref.watch(registerTransactionProvider),
  );
});

final registerExpenseWithAccountsPayableProvider =
    Provider<RegisterExpenseWithAccountsPayable>((ref) {
  return RegisterExpenseWithAccountsPayable(
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
    expenseRegistrationRepository:
        ref.watch(driftExpenseRegistrationRepositoryProvider),
  );
});

final previewPaymentDueDateProvider = Provider<PreviewPaymentDueDate>((ref) {
  return PreviewPaymentDueDate();
});

final getCategoriesProvider = Provider<GetCategories>((ref) {
  return GetCategories(ref.watch(categoryRepositoryProvider));
});

final getActivePaymentMethodSettingsProvider =
    Provider<GetActivePaymentMethodSettings>((ref) {
  return GetActivePaymentMethodSettings(
    ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final getPaymentMethodSettingsProvider =
    Provider<GetPaymentMethodSettings>((ref) {
  return GetPaymentMethodSettings(
    ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final listExpenseTransactionsUseCaseProvider =
    Provider<ListExpenseTransactions>((ref) {
  return ListExpenseTransactions(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final deleteAccountsPayableProvider = Provider<DeleteAccountsPayable>((ref) {
  return DeleteAccountsPayable(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
    expenseRegistrationRepository:
        ref.watch(driftExpenseRegistrationRepositoryProvider),
  );
});

/// 支払一覧の再取得トリガ。
final expenseListRefreshProvider = StateProvider<int>((ref) => 0);

final expenseListProvider = FutureProvider.autoDispose
    .family<List<AccountsPayableDto>, ExpenseListParams>(
  (ref, params) async {
    ref.watch(expenseListRefreshProvider);
    return ref.read(listExpenseTransactionsUseCaseProvider).execute(
          yearMonth: params.yearMonth,
          settingId: params.settingId,
        );
  },
);

/// 支払入力: 経費カテゴリ。
final expenseFormCategoriesProvider =
    FutureProvider.autoDispose<List<Category>>((ref) {
  return ref.read(getCategoriesProvider).execute(type: TransactionType.expense);
});

/// 支払入力: 有効な口座・カード（振込・カードのみ）。
final expenseFormSettingsProvider =
    FutureProvider.autoDispose<List<PaymentMethodSetting>>((ref) async {
  final all =
      await ref.read(getActivePaymentMethodSettingsProvider).execute();
  return all
      .where(
        (s) =>
            s.type == PaymentMethod.bankTransfer ||
            s.type == PaymentMethod.creditCard,
      )
      .toList();
});

/// 支払一覧: フィルタ用の全支払手段設定。
final expenseListFilterSettingsProvider =
    FutureProvider.autoDispose((ref) {
  return ref.read(getPaymentMethodSettingsProvider).execute();
});
