import 'transaction_type.dart';
import 'transaction_kind.dart';

enum AdjustmentReason {
  pointUsage,
  annualFee,
  discount,
  refund,
  other;

  String get displayName {
    switch (this) {
      case AdjustmentReason.pointUsage:
        return 'ポイント利用';
      case AdjustmentReason.annualFee:
        return '年会費';
      case AdjustmentReason.discount:
        return '値引き';
      case AdjustmentReason.refund:
        return '返金';
      case AdjustmentReason.other:
        return 'その他';
    }
  }

  TransactionType get transactionType {
    switch (this) {
      case AdjustmentReason.pointUsage:
      case AdjustmentReason.discount:
      case AdjustmentReason.refund:
        return TransactionType.income;
      case AdjustmentReason.annualFee:
      case AdjustmentReason.other:
        return TransactionType.expense;
    }
  }

  TransactionKind get transactionKind {
    switch (this) {
      case AdjustmentReason.discount:
      case AdjustmentReason.refund:
        return TransactionKind.adjustmentOperating;
      case AdjustmentReason.pointUsage:
      case AdjustmentReason.annualFee:
      case AdjustmentReason.other:
        return TransactionKind.adjustmentNonOperating;
    }
  }
}
