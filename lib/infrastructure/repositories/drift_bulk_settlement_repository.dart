import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/settlement_adjustment.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/infrastructure/datasources/app_database.dart';
import 'package:hi_accounting/infrastructure/mappers/accounts_payable_mapper.dart';
import 'package:hi_accounting/infrastructure/mappers/settlement_adjustment_mapper.dart';
import 'package:hi_accounting/infrastructure/mappers/transaction_mapper.dart';

/// 一括決済・個別決済の原子的保存。
class DriftBulkSettlementRepository {
  final AppDatabase _database;

  DriftBulkSettlementRepository(this._database);

  Future<void> saveSettlement({
    Transaction? adjustmentTransaction,
    required Transaction settlementTransaction,
    SettlementAdjustment? settlementAdjustment,
    required List<AccountsPayable> updatedPayables,
  }) {
    return _database.transaction(() async {
      if (adjustmentTransaction != null) {
        await _database.into(_database.transactions).insertOnConflictUpdate(
              TransactionMapper.toData(adjustmentTransaction),
            );
      }
      await _database.into(_database.transactions).insertOnConflictUpdate(
            TransactionMapper.toData(settlementTransaction),
          );
      if (settlementAdjustment != null) {
        await _database.into(_database.settlementAdjustments).insertOnConflictUpdate(
              SettlementAdjustmentMapper.toData(settlementAdjustment),
            );
      }
      for (final ap in updatedPayables) {
        await _database.into(_database.accountsPayables).insertOnConflictUpdate(
              AccountsPayableMapper.toData(ap),
            );
      }
    });
  }
}
