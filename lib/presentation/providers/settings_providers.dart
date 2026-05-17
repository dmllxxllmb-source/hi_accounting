import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/usecases/category/add_category_usecase.dart';
import 'package:hi_accounting/application/usecases/category/delete_category_usecase.dart';
import 'package:hi_accounting/application/usecases/category/edit_category_usecase.dart';
import 'package:hi_accounting/application/usecases/category/list_categories_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/add_payment_method_setting_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/delete_payment_method_setting_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/edit_payment_method_setting_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/list_payment_method_settings_usecase.dart';
import 'package:hi_accounting/application/usecases/settings/preview_payment_due_date_usecase.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
final listCategoriesMasterProvider = Provider<ListCategories>((ref) {
  return ListCategories(ref.watch(categoryRepositoryProvider));
});

final addCategoryProvider = Provider<AddCategory>((ref) {
  return AddCategory(ref.watch(categoryRepositoryProvider));
});

final editCategoryProvider = Provider<EditCategory>((ref) {
  return EditCategory(ref.watch(categoryRepositoryProvider));
});

final deleteCategoryProvider = Provider<DeleteCategory>((ref) {
  return DeleteCategory(
    categoryRepository: ref.watch(categoryRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
  );
});

final listPaymentMethodSettingsMasterProvider =
    Provider<ListPaymentMethodSettings>((ref) {
  return ListPaymentMethodSettings(
    ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final addPaymentMethodSettingMasterProvider =
    Provider<AddPaymentMethodSetting>((ref) {
  return AddPaymentMethodSetting(
    ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final editPaymentMethodSettingMasterProvider =
    Provider<EditPaymentMethodSetting>((ref) {
  return EditPaymentMethodSetting(
    ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final deletePaymentMethodSettingMasterProvider =
    Provider<DeletePaymentMethodSetting>((ref) {
  return DeletePaymentMethodSetting(
    repository: ref.watch(paymentMethodSettingRepositoryProvider),
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
  );
});

final settingsMasterPreviewDueDateProvider =
    Provider<PreviewPaymentDueDate>((ref) {
  return PreviewPaymentDueDate();
});

/// 設定マスタ画面の再読込トリガ。
final settingsMasterRefreshProvider = StateProvider<int>((ref) => 0);

final categoriesMasterListProvider =
    FutureProvider.autoDispose<List<Category>>((ref) async {
  ref.watch(settingsMasterRefreshProvider);
  return ref.read(listCategoriesMasterProvider).execute();
});

final paymentSettingsMasterListProvider =
    FutureProvider.autoDispose<List<PaymentMethodSetting>>((ref) async {
  ref.watch(settingsMasterRefreshProvider);
  return ref.read(listPaymentMethodSettingsMasterProvider).execute();
});
