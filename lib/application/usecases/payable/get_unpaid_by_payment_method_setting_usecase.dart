import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/usecases/payable/accounts_payable_dto_assembler.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';

/// 支払手段設定に紐づく未払金一覧。
class GetUnpaidByPaymentMethodSetting {
  final AccountsPayableRepository _accountsPayableRepository;
  final TransactionRepository _transactionRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;

  GetUnpaidByPaymentMethodSetting({
    required AccountsPayableRepository accountsPayableRepository,
    required TransactionRepository transactionRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _transactionRepository = transactionRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository;

  Future<List<AccountsPayableDto>> execute(String settingId) async {
    final setting = await _paymentMethodSettingRepository.findById(settingId);
    if (setting == null) {
      throw StateError('支払手段設定が見つかりません: $settingId');
    }

    final list = await _accountsPayableRepository
        .findByPaymentMethodSettingIdAndStatus(
      settingId,
      AccountsPayableStatus.unpaid,
    );
    list.sort((a, b) => a.calculatedDueDate.compareTo(b.calculatedDueDate));

    final result = <AccountsPayableDto>[];
    for (final ap in list) {
      final tx = await _transactionRepository.findById(ap.expenseTransactionId);
      if (tx == null) continue;
      result.add(
        AccountsPayableDtoAssembler.toDto(
          accountsPayable: ap,
          expenseTransaction: tx,
          paymentMethodSetting: setting,
        ),
      );
    }
    return result;
  }
}
