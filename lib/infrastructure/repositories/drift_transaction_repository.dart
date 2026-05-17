import 'package:drift/drift.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/value_objects/date_range.dart';
import '../../domain/value_objects/payment_method.dart';
import '../../domain/value_objects/transaction_type.dart';
import '../../domain/value_objects/transaction_kind.dart';
import '../datasources/app_database.dart';
import '../mappers/transaction_mapper.dart';

class DriftTransactionRepository implements TransactionRepository {
  final AppDatabase _database;

  DriftTransactionRepository(this._database);

  @override
  Future<Transaction> save(Transaction transaction) async {
    final data = TransactionMapper.toData(transaction);
    await _database.into(_database.transactions).insertOnConflictUpdate(data);
    return transaction;
  }

  @override
  Future<Transaction?> findById(String id) async {
    final query = _database.select(_database.transactions)
      ..where((t) => t.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null ? TransactionMapper.fromData(result) : null;
  }

  @override
  Future<List<Transaction>> findByDateRange(DateRange dateRange) async {
    final query = _database.select(_database.transactions)
      ..where((t) =>
          t.date.isBiggerOrEqual(Variable(dateRange.start)) &
          t.date.isSmallerOrEqual(Variable(dateRange.end)))
      ..orderBy(
          [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);
    final result = await query.get();
    return TransactionMapper.fromDataList(result);
  }

  @override
  Future<List<Transaction>> findByDateRangeAndType(
    DateRange dateRange,
    TransactionType type,
  ) async {
    final query = _database.select(_database.transactions)
      ..where((t) =>
          t.date.isBiggerOrEqual(Variable(dateRange.start)) &
          t.date.isSmallerOrEqual(Variable(dateRange.end)) &
          t.type.equals(type.name))
      ..orderBy(
          [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);
    final result = await query.get();
    return TransactionMapper.fromDataList(result);
  }

  @override
  Future<List<Transaction>> findByDateRangeAndPaymentMethod(
    DateRange dateRange,
    PaymentMethod paymentMethod,
  ) async {
    final query = _database.select(_database.transactions)
      ..where((t) =>
          t.date.isBiggerOrEqual(Variable(dateRange.start)) &
          t.date.isSmallerOrEqual(Variable(dateRange.end)) &
          t.paymentMethod.equals(paymentMethod.name))
      ..orderBy(
          [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);
    final result = await query.get();
    return TransactionMapper.fromDataList(result);
  }

  @override
  Future<List<Transaction>> findByDateRangeAndKind(
    DateRange dateRange,
    TransactionKind kind,
  ) async {
    final query = _database.select(_database.transactions)
      ..where((t) =>
          t.date.isBiggerOrEqual(Variable(dateRange.start)) &
          t.date.isSmallerOrEqual(Variable(dateRange.end)) &
          t.kind.equals(kind.name))
      ..orderBy(
          [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);
    final result = await query.get();
    return TransactionMapper.fromDataList(result);
  }

  @override
  Future<void> delete(String id) async {
    final query = _database.delete(_database.transactions)
      ..where((t) => t.id.equals(id));
    await query.go();
  }

  @override
  Future<List<Transaction>> findAll() async {
    final query = _database.select(_database.transactions)
      ..orderBy(
          [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)]);
    final result = await query.get();
    return TransactionMapper.fromDataList(result);
  }

  @override
  Future<bool> existsByCategoryId(String categoryId) async {
    final query = _database.select(_database.transactions)
      ..where((t) => t.categoryId.equals(categoryId))
      ..limit(1);
    final row = await query.getSingleOrNull();
    return row != null;
  }
}
