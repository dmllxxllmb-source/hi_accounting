import 'package:drift/drift.dart';
import '../../domain/entities/accounts_payable.dart';
import '../../domain/repositories/accounts_payable_repository.dart';
import '../../domain/value_objects/date_range.dart';
import '../../domain/value_objects/accounts_payable_status.dart';
import '../datasources/app_database.dart';
import '../mappers/accounts_payable_mapper.dart';

class DriftAccountsPayableRepository implements AccountsPayableRepository {
  final AppDatabase _database;

  DriftAccountsPayableRepository(this._database);

  @override
  Future<AccountsPayable> save(AccountsPayable accountsPayable) async {
    final data = AccountsPayableMapper.toData(accountsPayable);
    await _database
        .into(_database.accountsPayables)
        .insertOnConflictUpdate(data);
    return accountsPayable;
  }

  @override
  Future<AccountsPayable?> findById(String id) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) => ap.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null ? AccountsPayableMapper.fromData(result) : null;
  }

  @override
  Future<List<AccountsPayable>> findByDateRange(DateRange dateRange) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) =>
          ap.calculatedDueDate.isBiggerOrEqual(Variable(dateRange.start)) &
          ap.calculatedDueDate.isSmallerOrEqual(Variable(dateRange.end)))
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<List<AccountsPayable>> findByDateRangeAndStatus(
    DateRange dateRange,
    AccountsPayableStatus status,
  ) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) =>
          ap.calculatedDueDate.isBiggerOrEqual(Variable(dateRange.start)) &
          ap.calculatedDueDate.isSmallerOrEqual(Variable(dateRange.end)) &
          ap.status.equals(status.name))
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<List<AccountsPayable>> findByPaymentMethodSettingId(
      String paymentMethodSettingId) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) => ap.paymentMethodSettingId.equals(paymentMethodSettingId))
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<List<AccountsPayable>> findByPaymentMethodSettingIdAndStatus(
    String paymentMethodSettingId,
    AccountsPayableStatus status,
  ) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) =>
          ap.paymentMethodSettingId.equals(paymentMethodSettingId) &
          ap.status.equals(status.name))
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<List<AccountsPayable>> findByIds(List<String> ids) async {
    if (ids.isEmpty) return [];

    final query = _database.select(_database.accountsPayables)
      ..where((ap) => ap.id.isIn(ids))
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<void> delete(String id) async {
    final query = _database.delete(_database.accountsPayables)
      ..where((ap) => ap.id.equals(id));
    await query.go();
  }

  @override
  Future<List<AccountsPayable>> findAll() async {
    final query = _database.select(_database.accountsPayables)
      ..orderBy([(ap) => OrderingTerm(expression: ap.calculatedDueDate)]);
    final result = await query.get();
    return AccountsPayableMapper.fromDataList(result);
  }

  @override
  Future<bool> existsUnpaidByPaymentMethodSettingId(String settingId) async {
    final query = _database.select(_database.accountsPayables)
      ..where((ap) =>
          ap.paymentMethodSettingId.equals(settingId) &
          ap.status.equals(AccountsPayableStatus.unpaid.name))
      ..limit(1);
    final row = await query.getSingleOrNull();
    return row != null;
  }
}
