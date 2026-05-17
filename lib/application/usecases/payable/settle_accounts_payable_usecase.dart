import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_bulk_settlement_repository.dart';

/// 未払金を1件だけ決済する（差額なし）。
class SettleAccountsPayable {
  final AccountsPayableRepository _accountsPayableRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;
  final TransactionRepository _transactionRepository;
  final DriftBulkSettlementRepository _bulkSettlementRepository;

  SettleAccountsPayable({
    required AccountsPayableRepository accountsPayableRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
    required TransactionRepository transactionRepository,
    required DriftBulkSettlementRepository bulkSettlementRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository,
        _transactionRepository = transactionRepository,
        _bulkSettlementRepository = bulkSettlementRepository;

  Future<void> execute({
    required String id,
    required DateTime paidDate,
    String? bankAccountName,
  }) async {
    final ap = await _accountsPayableRepository.findById(id);
    if (ap == null) {
      throw StateError('未払金が見つかりません: $id');
    }
    if (ap.status != AccountsPayableStatus.unpaid) {
      throw StateError('未払い以外は決済できません: $id');
    }

    final setting =
        await _paymentMethodSettingRepository.findById(ap.paymentMethodSettingId);
    if (setting == null) {
      throw StateError('支払手段設定が見つかりません');
    }

    final expense =
        await _transactionRepository.findById(ap.expenseTransactionId);
    if (expense == null) {
      throw StateError('費用取引が見つかりません');
    }

    final accountLabel = bankAccountName ?? setting.bankAccountName ?? setting.name;
    final settlementTransaction = Transaction(
      date: paidDate,
      amount: ap.amount,
      taxRate: TaxRate.zero,
      type: TransactionType.expense,
      categoryId: expense.categoryId,
      memo: '$accountLabel 決済',
      paymentMethod: setting.type,
      paymentMethodSettingId: ap.paymentMethodSettingId,
      kind: TransactionKind.settlement,
    );

    final updated = AccountsPayable(
      id: ap.id,
      expenseTransactionId: ap.expenseTransactionId,
      paymentMethodSettingId: ap.paymentMethodSettingId,
      amount: ap.amount,
      calculatedDueDate: ap.calculatedDueDate,
      actualPaidDate: paidDate,
      status: AccountsPayableStatus.paid,
      settlementTransactionId: settlementTransaction.id,
    );

    await _bulkSettlementRepository.saveSettlement(
      settlementTransaction: settlementTransaction,
      updatedPayables: [updated],
    );
  }
}
