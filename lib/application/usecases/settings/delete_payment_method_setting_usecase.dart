import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';

/// 未払いの AccountsPayable が残っている場合は削除できない。
class DeletePaymentMethodSetting {
  final PaymentMethodSettingRepository _repository;
  final AccountsPayableRepository _accountsPayableRepository;

  DeletePaymentMethodSetting({
    required PaymentMethodSettingRepository repository,
    required AccountsPayableRepository accountsPayableRepository,
  })  : _repository = repository,
        _accountsPayableRepository = accountsPayableRepository;

  Future<void> execute(String id) async {
    final s = await _repository.findById(id);
    if (s == null) {
      throw StateError('支払手段設定が見つかりません: $id');
    }
    final hasUnpaid =
        await _accountsPayableRepository.existsUnpaidByPaymentMethodSettingId(
            id);
    if (hasUnpaid) {
      throw StateError('この支払手段に未払いの買掛が残っているため削除できません');
    }
    await _repository.delete(id);
  }
}
