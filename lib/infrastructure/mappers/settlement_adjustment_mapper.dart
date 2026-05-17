import '../../domain/entities/settlement_adjustment.dart';
import '../../domain/value_objects/adjustment_reason.dart';
import '../datasources/app_database.dart';

class SettlementAdjustmentMapper {
  static SettlementAdjustment fromData(SettlementAdjustmentData data) {
    return SettlementAdjustment(
      id: data.id,
      settlementTransactionId: data.settlementTransactionId,
      adjustmentTransactionId: data.adjustmentTransactionId,
      amount: data.amount,
      reason: AdjustmentReason.values.firstWhere(
        (e) => e.name == data.reason,
        orElse: () => throw ArgumentError('Unknown adjustment reason: ${data.reason}'),
      ),
      memo: data.memo,
      createdAt: data.createdAt,
    );
  }

  static SettlementAdjustmentData toData(SettlementAdjustment adjustment) {
    return SettlementAdjustmentData(
      id: adjustment.id,
      settlementTransactionId: adjustment.settlementTransactionId,
      adjustmentTransactionId: adjustment.adjustmentTransactionId,
      amount: adjustment.amount,
      reason: adjustment.reason.name,
      memo: adjustment.memo,
      createdAt: adjustment.createdAt,
    );
  }

  static List<SettlementAdjustment> fromDataList(List<SettlementAdjustmentData> dataList) {
    return dataList.map(fromData).toList();
  }

  static List<SettlementAdjustmentData> toDataList(List<SettlementAdjustment> adjustments) {
    return adjustments.map(toData).toList();
  }
}
