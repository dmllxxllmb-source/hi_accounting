import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'app_database.g.dart';

@DataClassName('TransactionData')
class Transactions extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get amount => integer()();
  TextColumn get taxRate => text()();
  IntColumn get taxAmount => integer()();
  TextColumn get type => text()();
  TextColumn get categoryId => text()();
  TextColumn get memo => text()();
  TextColumn get paymentMethod => text()();
  TextColumn get paymentMethodSettingId => text().nullable()();
  TextColumn get kind => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CategoryData')
class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  BoolColumn get isDeductible => boolean()();
  RealColumn get deductibleRate => real()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AccountsPayableData')
class AccountsPayables extends Table {
  TextColumn get id => text()();
  TextColumn get expenseTransactionId => text()();
  TextColumn get paymentMethodSettingId => text()();
  IntColumn get amount => integer()();
  DateTimeColumn get calculatedDueDate => dateTime()();
  DateTimeColumn get actualPaidDate => dateTime().nullable()();
  TextColumn get status => text()();
  TextColumn get settlementTransactionId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PaymentMethodSettingData')
class PaymentMethodSettings extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  IntColumn get closingDay => integer().nullable()();
  IntColumn get paymentDueDay => integer()();
  IntColumn get paymentDueMonthOffset => integer()();
  TextColumn get bankAccountName => text().nullable()();
  BoolColumn get isActive => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SettlementAdjustmentData')
class SettlementAdjustments extends Table {
  TextColumn get id => text()();
  TextColumn get settlementTransactionId => text()();
  TextColumn get adjustmentTransactionId => text()();
  IntColumn get amount => integer()();
  TextColumn get reason => text()();
  TextColumn get memo => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [
  Transactions,
  Categories,
  AccountsPayables,
  PaymentMethodSettings,
  SettlementAdjustments,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'hi_accounting.db'));
      return NativeDatabase(file);
    });
  }
}
