import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/usecases/payable/bulk_settle_by_payment_method_usecase.dart';
import 'package:hi_accounting/application/usecases/payable/get_unpaid_by_payment_method_setting_usecase.dart';
import 'package:hi_accounting/application/usecases/payable/get_unpaid_list_usecase.dart';
import 'package:hi_accounting/application/usecases/payable/settle_accounts_payable_usecase.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_bulk_settlement_repository.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';

final driftBulkSettlementRepositoryProvider =
    Provider<DriftBulkSettlementRepository>((ref) {
  return DriftBulkSettlementRepository(ref.watch(appDatabaseProvider));
});

final getUnpaidListProvider = Provider<GetUnpaidList>((ref) {
  return GetUnpaidList(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final getUnpaidByPaymentMethodSettingProvider =
    Provider<GetUnpaidByPaymentMethodSetting>((ref) {
  return GetUnpaidByPaymentMethodSetting(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
  );
});

final bulkSettleByPaymentMethodProvider =
    Provider<BulkSettleByPaymentMethod>((ref) {
  return BulkSettleByPaymentMethod(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    categoryRepository: ref.watch(categoryRepositoryProvider),
    bulkSettlementRepository: ref.watch(driftBulkSettlementRepositoryProvider),
  );
});

final settleAccountsPayableProvider = Provider<SettleAccountsPayable>((ref) {
  return SettleAccountsPayable(
    accountsPayableRepository: ref.watch(accountsPayableRepositoryProvider),
    paymentMethodSettingRepository:
        ref.watch(paymentMethodSettingRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    bulkSettlementRepository: ref.watch(driftBulkSettlementRepositoryProvider),
  );
});

/// 決済処理画面の未払金一覧再取得トリガ。
final payableSettlementRefreshProvider = StateProvider<int>((ref) => 0);

final unpaidBySettingProvider = FutureProvider.autoDispose
    .family<List<AccountsPayableDto>, String>((ref, settingId) async {
  ref.watch(payableSettlementRefreshProvider);
  return ref
      .read(getUnpaidByPaymentMethodSettingProvider)
      .execute(settingId);
});
