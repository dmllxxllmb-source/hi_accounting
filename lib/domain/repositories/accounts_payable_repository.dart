import '../entities/accounts_payable.dart';
import '../value_objects/date_range.dart';
import '../value_objects/accounts_payable_status.dart';

abstract class AccountsPayableRepository {
  Future<AccountsPayable> save(AccountsPayable accountsPayable);
  Future<AccountsPayable?> findById(String id);
  Future<List<AccountsPayable>> findByDateRange(DateRange dateRange);
  Future<List<AccountsPayable>> findByDateRangeAndStatus(
    DateRange dateRange,
    AccountsPayableStatus status,
  );
  Future<List<AccountsPayable>> findByPaymentMethodSettingId(String paymentMethodSettingId);
  Future<List<AccountsPayable>> findByPaymentMethodSettingIdAndStatus(
    String paymentMethodSettingId,
    AccountsPayableStatus status,
  );
  Future<List<AccountsPayable>> findByIds(List<String> ids);
  Future<void> delete(String id);
  Future<List<AccountsPayable>> findAll();

  /// 支払手段に紐づく未払いが残っているか（マスタ削除可否）。
  Future<bool> existsUnpaidByPaymentMethodSettingId(String settingId);
}
