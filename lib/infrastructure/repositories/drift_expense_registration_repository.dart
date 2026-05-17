import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/infrastructure/datasources/app_database.dart';
import 'package:hi_accounting/infrastructure/mappers/accounts_payable_mapper.dart';
import 'package:hi_accounting/infrastructure/mappers/transaction_mapper.dart';

/// 費用計上と未払金の整合性を保つための Drift トランザクション操作。
class DriftExpenseRegistrationRepository {
  final AppDatabase _database;

  DriftExpenseRegistrationRepository(this._database);

  Future<void> saveExpenseWithAccountsPayable({
    required Transaction expense,
    required AccountsPayable accountsPayable,
  }) {
    return _database.transaction(() async {
      await _database
          .into(_database.transactions)
          .insertOnConflictUpdate(TransactionMapper.toData(expense));
      await _database
          .into(_database.accountsPayables)
          .insertOnConflictUpdate(AccountsPayableMapper.toData(accountsPayable));
    });
  }

  /// 未払金と紐付く費用取引を同一DBトランザクションで削除する。
  Future<void> deleteAccountsPayableAndLinkedExpense({
    required String accountsPayableId,
    required String expenseTransactionId,
  }) {
    return _database.transaction(() async {
      await (_database.delete(_database.accountsPayables)
            ..where((ap) => ap.id.equals(accountsPayableId)))
          .go();
      await (_database.delete(_database.transactions)
            ..where((t) => t.id.equals(expenseTransactionId)))
          .go();
    });
  }
}
