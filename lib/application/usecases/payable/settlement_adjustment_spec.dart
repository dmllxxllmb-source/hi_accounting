import 'package:hi_accounting/domain/value_objects/adjustment_reason.dart';
import 'package:hi_accounting/domain/value_objects/transaction_kind.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

/// 一括決済時の差額取引仕様（AdjustmentReason のドメイン既定値を上書き）。
class SettlementAdjustmentSpec {
  final TransactionType type;
  final String categorySystemCode;
  final TransactionKind kind;

  const SettlementAdjustmentSpec({
    required this.type,
    required this.categorySystemCode,
    required this.kind,
  });

  static SettlementAdjustmentSpec forReason(AdjustmentReason reason) {
    switch (reason) {
      case AdjustmentReason.pointUsage:
        return const SettlementAdjustmentSpec(
          type: TransactionType.income,
          categorySystemCode: 'income_misc',
          kind: TransactionKind.adjustmentNonOperating,
        );
      case AdjustmentReason.annualFee:
        return const SettlementAdjustmentSpec(
          type: TransactionType.expense,
          categorySystemCode: 'annual_fee',
          kind: TransactionKind.adjustmentOperating,
        );
      case AdjustmentReason.discount:
        return const SettlementAdjustmentSpec(
          type: TransactionType.income,
          categorySystemCode: 'income_misc',
          kind: TransactionKind.adjustmentOperating,
        );
      case AdjustmentReason.refund:
        return const SettlementAdjustmentSpec(
          type: TransactionType.income,
          categorySystemCode: 'income_misc',
          kind: TransactionKind.adjustmentOperating,
        );
      case AdjustmentReason.other:
        return const SettlementAdjustmentSpec(
          type: TransactionType.expense,
          categorySystemCode: 'other',
          kind: TransactionKind.adjustmentNonOperating,
        );
    }
  }
}
