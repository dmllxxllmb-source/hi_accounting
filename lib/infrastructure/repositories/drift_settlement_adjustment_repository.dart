import 'package:drift/drift.dart';
import '../../domain/entities/settlement_adjustment.dart';
import '../../domain/repositories/settlement_adjustment_repository.dart';
import '../datasources/app_database.dart';
import '../mappers/settlement_adjustment_mapper.dart';

class DriftSettlementAdjustmentRepository
    implements SettlementAdjustmentRepository {
  final AppDatabase _database;

  DriftSettlementAdjustmentRepository(this._database);

  @override
  Future<SettlementAdjustment> save(SettlementAdjustment adjustment) async {
    final data = SettlementAdjustmentMapper.toData(adjustment);
    await _database
        .into(_database.settlementAdjustments)
        .insertOnConflictUpdate(data);
    return adjustment;
  }

  @override
  Future<SettlementAdjustment?> findById(String id) async {
    final query = _database.select(_database.settlementAdjustments)
      ..where((sa) => sa.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null ? SettlementAdjustmentMapper.fromData(result) : null;
  }

  @override
  Future<List<SettlementAdjustment>> findBySettlementTransactionId(
      String settlementTransactionId) async {
    final query = _database.select(_database.settlementAdjustments)
      ..where(
          (sa) => sa.settlementTransactionId.equals(settlementTransactionId))
      ..orderBy([(sa) => OrderingTerm(expression: sa.createdAt)]);
    final result = await query.get();
    return SettlementAdjustmentMapper.fromDataList(result);
  }

  @override
  Future<List<SettlementAdjustment>> findByAdjustmentTransactionId(
      String adjustmentTransactionId) async {
    final query = _database.select(_database.settlementAdjustments)
      ..where(
          (sa) => sa.adjustmentTransactionId.equals(adjustmentTransactionId))
      ..orderBy([(sa) => OrderingTerm(expression: sa.createdAt)]);
    final result = await query.get();
    return SettlementAdjustmentMapper.fromDataList(result);
  }

  @override
  Future<void> delete(String id) async {
    final query = _database.delete(_database.settlementAdjustments)
      ..where((sa) => sa.id.equals(id));
    await query.go();
  }

  @override
  Future<List<SettlementAdjustment>> findAll() async {
    final query = _database.select(_database.settlementAdjustments)
      ..orderBy([(sa) => OrderingTerm(expression: sa.createdAt)]);
    final result = await query.get();
    return SettlementAdjustmentMapper.fromDataList(result);
  }
}
