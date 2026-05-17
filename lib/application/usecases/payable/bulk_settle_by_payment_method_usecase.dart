import 'package:hi_accounting/application/usecases/payable/bulk_settle_input.dart';
import 'package:hi_accounting/application/usecases/payable/settlement_adjustment_spec.dart';
import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/settlement_adjustment.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/repositories/accounts_payable_repository.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_bulk_settlement_repository.dart';

/// 選択した未払金を一括決済する。
class BulkSettleByPaymentMethod {
  final AccountsPayableRepository _accountsPayableRepository;
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;
  final TransactionRepository _transactionRepository;
  final CategoryRepository _categoryRepository;
  final DriftBulkSettlementRepository _bulkSettlementRepository;

  BulkSettleByPaymentMethod({
    required AccountsPayableRepository accountsPayableRepository,
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
    required TransactionRepository transactionRepository,
    required CategoryRepository categoryRepository,
    required DriftBulkSettlementRepository bulkSettlementRepository,
  })  : _accountsPayableRepository = accountsPayableRepository,
        _paymentMethodSettingRepository = paymentMethodSettingRepository,
        _transactionRepository = transactionRepository,
        _categoryRepository = categoryRepository,
        _bulkSettlementRepository = bulkSettlementRepository;

  Future<void> execute(BulkSettleInput input) async {
    if (input.selectedPayableIds.isEmpty) {
      throw ArgumentError('未払金を1件以上選択してください');
    }

    final setting = await _paymentMethodSettingRepository
        .findById(input.paymentMethodSettingId);
    if (setting == null) {
      throw StateError('支払手段設定が見つかりません: ${input.paymentMethodSettingId}');
    }

    final payables =
        await _accountsPayableRepository.findByIds(input.selectedPayableIds);
    if (payables.length != input.selectedPayableIds.length) {
      throw StateError('選択した未払金の一部が見つかりません');
    }

    for (final ap in payables) {
      if (ap.status != AccountsPayableStatus.unpaid) {
        throw StateError('未払い以外の未払金が含まれています: ${ap.id}');
      }
      if (ap.paymentMethodSettingId != input.paymentMethodSettingId) {
        throw StateError('支払手段が一致しない未払金が含まれています: ${ap.id}');
      }
    }

    final payablesTotal =
        payables.fold<int>(0, (sum, ap) => sum + ap.amount);
    final diff = input.paidAmount - payablesTotal;

    if (diff > 0 && input.adjustmentReason == null) {
      throw ArgumentError('支払金額が未払金合計を超える場合は差額理由が必要です');
    }
    if (diff < 0 && input.adjustmentReason == null) {
      throw ArgumentError('支払金額が未払金合計未満の場合は差額理由が必要です');
    }

    final firstExpense = await _transactionRepository
        .findById(payables.first.expenseTransactionId);
    if (firstExpense == null) {
      throw StateError('費用取引が見つかりません');
    }

    Transaction? adjustmentTransaction;
    SettlementAdjustment? settlementAdjustment;

    final settlementTransaction = Transaction(
      date: input.paidDate,
      amount: input.paidAmount,
      taxRate: TaxRate.zero,
      type: TransactionType.expense,
      categoryId: firstExpense.categoryId,
      memo: '${input.bankAccountName} 決済',
      paymentMethod: setting.type,
      paymentMethodSettingId: input.paymentMethodSettingId,
      kind: TransactionKind.settlement,
    );

    if (diff != 0) {
      final reason = input.adjustmentReason!;
      final spec = SettlementAdjustmentSpec.forReason(reason);
      final category = await _categoryRepository.findBySystemCode(
        spec.categorySystemCode,
      );
      if (category == null) {
        throw StateError('カテゴリが見つかりません: ${spec.categorySystemCode}');
      }

      final adjustmentAmount = diff.abs();
      adjustmentTransaction = Transaction(
        date: input.paidDate,
        amount: adjustmentAmount,
        taxRate: TaxRate.zero,
        type: spec.type,
        categoryId: category.id,
        memo: input.adjustmentMemo ?? '差額（自動）',
        paymentMethod: setting.type,
        paymentMethodSettingId: input.paymentMethodSettingId,
        kind: spec.kind,
      );

      settlementAdjustment = SettlementAdjustment(
        settlementTransactionId: settlementTransaction.id,
        adjustmentTransactionId: adjustmentTransaction.id,
        amount: adjustmentAmount,
        reason: reason,
        memo: input.adjustmentMemo,
      );
    }

    final updatedPayables = payables
        .map(
          (ap) => AccountsPayable(
            id: ap.id,
            expenseTransactionId: ap.expenseTransactionId,
            paymentMethodSettingId: ap.paymentMethodSettingId,
            amount: ap.amount,
            calculatedDueDate: ap.calculatedDueDate,
            actualPaidDate: input.paidDate,
            status: AccountsPayableStatus.paid,
            settlementTransactionId: settlementTransaction.id,
          ),
        )
        .toList();

    await _bulkSettlementRepository.saveSettlement(
      adjustmentTransaction: adjustmentTransaction,
      settlementTransaction: settlementTransaction,
      settlementAdjustment: settlementAdjustment,
      updatedPayables: updatedPayables,
    );
  }
}
