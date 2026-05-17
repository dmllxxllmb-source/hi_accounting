import '../value_objects/adjustment_reason.dart';

class SettlementAdjustment {
  final String id;
  final String settlementTransactionId;
  final String adjustmentTransactionId;
  final int amount;
  final AdjustmentReason reason;
  final String? memo;
  final DateTime createdAt;

  SettlementAdjustment({
    String? id,
    required this.settlementTransactionId,
    required this.adjustmentTransactionId,
    required this.amount,
    required this.reason,
    this.memo,
    DateTime? createdAt,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
       createdAt = createdAt ?? DateTime.now(),
       assert(amount > 0, 'Amount must be positive');

  SettlementAdjustment copyWith({
    String? id,
    String? settlementTransactionId,
    String? adjustmentTransactionId,
    int? amount,
    AdjustmentReason? reason,
    String? memo,
    DateTime? createdAt,
  }) {
    return SettlementAdjustment(
      id: id ?? this.id,
      settlementTransactionId: settlementTransactionId ?? this.settlementTransactionId,
      adjustmentTransactionId: adjustmentTransactionId ?? this.adjustmentTransactionId,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      memo: memo ?? this.memo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SettlementAdjustment &&
        other.id == id &&
        other.settlementTransactionId == settlementTransactionId &&
        other.adjustmentTransactionId == adjustmentTransactionId &&
        other.amount == amount &&
        other.reason == reason &&
        other.memo == memo &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      settlementTransactionId,
      adjustmentTransactionId,
      amount,
      reason,
      memo,
      createdAt,
    );
  }
}
