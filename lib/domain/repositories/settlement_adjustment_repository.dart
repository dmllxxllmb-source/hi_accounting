import '../entities/settlement_adjustment.dart';

abstract class SettlementAdjustmentRepository {
  Future<SettlementAdjustment> save(SettlementAdjustment adjustment);
  Future<SettlementAdjustment?> findById(String id);
  Future<List<SettlementAdjustment>> findBySettlementTransactionId(String settlementTransactionId);
  Future<List<SettlementAdjustment>> findByAdjustmentTransactionId(String adjustmentTransactionId);
  Future<void> delete(String id);
  Future<List<SettlementAdjustment>> findAll();
}
