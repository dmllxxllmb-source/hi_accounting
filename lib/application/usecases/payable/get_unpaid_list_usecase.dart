import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/usecases/payable/accounts_payable_dto_assembler.dart';
import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';

/// 全未払金を DTO で返す。
class GetUnpaidList {
  final AccountsPayableRepository _accountsPayableRepository;
  final TransactionRepository _transactionRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;

  GetUnpaidList({
    required AccountsPayableRepository accountsPayableRepository,
    required TransactionRepository transactionRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _transactionRepository = transactionRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository;

  Future<List<AccountsPayableDto>> execute() async {
    final all = await _accountsPayableRepository.findAll();
    final unpaid = all
        .where((ap) => ap.status == AccountsPayableStatus.unpaid)
        .toList()
      ..sort((a, b) => a.calculatedDueDate.compareTo(b.calculatedDueDate));
    return _toDtos(unpaid);
  }

  Future<List<AccountsPayableDto>> _toDtos(
    List<AccountsPayable> payables,
  ) async {
    final result = <AccountsPayableDto>[];
    for (final ap in payables) {
      final tx = await _transactionRepository.findById(ap.expenseTransactionId);
      final setting = await _paymentMethodSettingRepository.findById(
        ap.paymentMethodSettingId,
      );
      if (tx == null || setting == null) continue;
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
