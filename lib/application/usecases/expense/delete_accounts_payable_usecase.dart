import 'package:hi_accounting/application/exceptions/paid_accounts_payable_delete_acknowledgement_required.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_expense_registration_repository.dart';

/// 未払金と紐付く費用取引を削除する。
class DeleteAccountsPayable {
  final AccountsPayableRepository _accountsPayableRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;
  final DriftExpenseRegistrationRepository _expenseRegistrationRepository;

  DeleteAccountsPayable({
    required AccountsPayableRepository accountsPayableRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
    required DriftExpenseRegistrationRepository expenseRegistrationRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository,
        _expenseRegistrationRepository = expenseRegistrationRepository;

  Future<void> execute(
    String id, {
    bool acknowledgePaidDeletion = false,
  }) async {
    final ap = await _accountsPayableRepository.findById(id);
    if (ap == null) {
      throw StateError('未払金が見つかりません: $id');
    }
    final setting =
        await _paymentMethodSettingRepository.findById(ap.paymentMethodSettingId);
    final isBankOrCard = setting != null &&
        (setting.type == PaymentMethod.bankTransfer ||
            setting.type == PaymentMethod.creditCard);

    if (ap.status == AccountsPayableStatus.paid &&
        isBankOrCard &&
        !acknowledgePaidDeletion) {
      throw const PaidAccountsPayableDeleteAcknowledgementRequired();
    }

    await _expenseRegistrationRepository.deleteAccountsPayableAndLinkedExpense(
      accountsPayableId: ap.id,
      expenseTransactionId: ap.expenseTransactionId,
    );
  }
}
