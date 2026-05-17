// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, TransactionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _taxRateMeta =
      const VerificationMeta('taxRate');
  @override
  late final GeneratedColumn<String> taxRate = GeneratedColumn<String>(
      'tax_rate', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _taxAmountMeta =
      const VerificationMeta('taxAmount');
  @override
  late final GeneratedColumn<int> taxAmount = GeneratedColumn<int>(
      'tax_amount', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
      'memo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodMeta =
      const VerificationMeta('paymentMethod');
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
      'payment_method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodSettingIdMeta =
      const VerificationMeta('paymentMethodSettingId');
  @override
  late final GeneratedColumn<String> paymentMethodSettingId =
      GeneratedColumn<String>('payment_method_setting_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        date,
        amount,
        taxRate,
        taxAmount,
        type,
        categoryId,
        memo,
        paymentMethod,
        paymentMethodSettingId,
        kind
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<TransactionData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('tax_rate')) {
      context.handle(_taxRateMeta,
          taxRate.isAcceptableOrUnknown(data['tax_rate']!, _taxRateMeta));
    } else if (isInserting) {
      context.missing(_taxRateMeta);
    }
    if (data.containsKey('tax_amount')) {
      context.handle(_taxAmountMeta,
          taxAmount.isAcceptableOrUnknown(data['tax_amount']!, _taxAmountMeta));
    } else if (isInserting) {
      context.missing(_taxAmountMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('memo')) {
      context.handle(
          _memoMeta, memo.isAcceptableOrUnknown(data['memo']!, _memoMeta));
    } else if (isInserting) {
      context.missing(_memoMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
          _paymentMethodMeta,
          paymentMethod.isAcceptableOrUnknown(
              data['payment_method']!, _paymentMethodMeta));
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('payment_method_setting_id')) {
      context.handle(
          _paymentMethodSettingIdMeta,
          paymentMethodSettingId.isAcceptableOrUnknown(
              data['payment_method_setting_id']!, _paymentMethodSettingIdMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount'])!,
      taxRate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tax_rate'])!,
      taxAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tax_amount'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id'])!,
      memo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}memo'])!,
      paymentMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      paymentMethodSettingId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payment_method_setting_id']),
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class TransactionData extends DataClass implements Insertable<TransactionData> {
  final String id;
  final DateTime date;
  final int amount;
  final String taxRate;
  final int taxAmount;
  final String type;
  final String categoryId;
  final String memo;
  final String paymentMethod;
  final String? paymentMethodSettingId;
  final String kind;
  const TransactionData(
      {required this.id,
      required this.date,
      required this.amount,
      required this.taxRate,
      required this.taxAmount,
      required this.type,
      required this.categoryId,
      required this.memo,
      required this.paymentMethod,
      this.paymentMethodSettingId,
      required this.kind});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<int>(amount);
    map['tax_rate'] = Variable<String>(taxRate);
    map['tax_amount'] = Variable<int>(taxAmount);
    map['type'] = Variable<String>(type);
    map['category_id'] = Variable<String>(categoryId);
    map['memo'] = Variable<String>(memo);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || paymentMethodSettingId != null) {
      map['payment_method_setting_id'] =
          Variable<String>(paymentMethodSettingId);
    }
    map['kind'] = Variable<String>(kind);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      date: Value(date),
      amount: Value(amount),
      taxRate: Value(taxRate),
      taxAmount: Value(taxAmount),
      type: Value(type),
      categoryId: Value(categoryId),
      memo: Value(memo),
      paymentMethod: Value(paymentMethod),
      paymentMethodSettingId: paymentMethodSettingId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethodSettingId),
      kind: Value(kind),
    );
  }

  factory TransactionData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionData(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<int>(json['amount']),
      taxRate: serializer.fromJson<String>(json['taxRate']),
      taxAmount: serializer.fromJson<int>(json['taxAmount']),
      type: serializer.fromJson<String>(json['type']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      memo: serializer.fromJson<String>(json['memo']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      paymentMethodSettingId:
          serializer.fromJson<String?>(json['paymentMethodSettingId']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<int>(amount),
      'taxRate': serializer.toJson<String>(taxRate),
      'taxAmount': serializer.toJson<int>(taxAmount),
      'type': serializer.toJson<String>(type),
      'categoryId': serializer.toJson<String>(categoryId),
      'memo': serializer.toJson<String>(memo),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'paymentMethodSettingId':
          serializer.toJson<String?>(paymentMethodSettingId),
      'kind': serializer.toJson<String>(kind),
    };
  }

  TransactionData copyWith(
          {String? id,
          DateTime? date,
          int? amount,
          String? taxRate,
          int? taxAmount,
          String? type,
          String? categoryId,
          String? memo,
          String? paymentMethod,
          Value<String?> paymentMethodSettingId = const Value.absent(),
          String? kind}) =>
      TransactionData(
        id: id ?? this.id,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        taxRate: taxRate ?? this.taxRate,
        taxAmount: taxAmount ?? this.taxAmount,
        type: type ?? this.type,
        categoryId: categoryId ?? this.categoryId,
        memo: memo ?? this.memo,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        paymentMethodSettingId: paymentMethodSettingId.present
            ? paymentMethodSettingId.value
            : this.paymentMethodSettingId,
        kind: kind ?? this.kind,
      );
  TransactionData copyWithCompanion(TransactionsCompanion data) {
    return TransactionData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      taxRate: data.taxRate.present ? data.taxRate.value : this.taxRate,
      taxAmount: data.taxAmount.present ? data.taxAmount.value : this.taxAmount,
      type: data.type.present ? data.type.value : this.type,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      memo: data.memo.present ? data.memo.value : this.memo,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      paymentMethodSettingId: data.paymentMethodSettingId.present
          ? data.paymentMethodSettingId.value
          : this.paymentMethodSettingId,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('taxRate: $taxRate, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('memo: $memo, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('paymentMethodSettingId: $paymentMethodSettingId, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, amount, taxRate, taxAmount, type,
      categoryId, memo, paymentMethod, paymentMethodSettingId, kind);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionData &&
          other.id == this.id &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.taxRate == this.taxRate &&
          other.taxAmount == this.taxAmount &&
          other.type == this.type &&
          other.categoryId == this.categoryId &&
          other.memo == this.memo &&
          other.paymentMethod == this.paymentMethod &&
          other.paymentMethodSettingId == this.paymentMethodSettingId &&
          other.kind == this.kind);
}

class TransactionsCompanion extends UpdateCompanion<TransactionData> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<int> amount;
  final Value<String> taxRate;
  final Value<int> taxAmount;
  final Value<String> type;
  final Value<String> categoryId;
  final Value<String> memo;
  final Value<String> paymentMethod;
  final Value<String?> paymentMethodSettingId;
  final Value<String> kind;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.taxAmount = const Value.absent(),
    this.type = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.memo = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.paymentMethodSettingId = const Value.absent(),
    this.kind = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required DateTime date,
    required int amount,
    required String taxRate,
    required int taxAmount,
    required String type,
    required String categoryId,
    required String memo,
    required String paymentMethod,
    this.paymentMethodSettingId = const Value.absent(),
    required String kind,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        date = Value(date),
        amount = Value(amount),
        taxRate = Value(taxRate),
        taxAmount = Value(taxAmount),
        type = Value(type),
        categoryId = Value(categoryId),
        memo = Value(memo),
        paymentMethod = Value(paymentMethod),
        kind = Value(kind);
  static Insertable<TransactionData> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<int>? amount,
    Expression<String>? taxRate,
    Expression<int>? taxAmount,
    Expression<String>? type,
    Expression<String>? categoryId,
    Expression<String>? memo,
    Expression<String>? paymentMethod,
    Expression<String>? paymentMethodSettingId,
    Expression<String>? kind,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (taxRate != null) 'tax_rate': taxRate,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (type != null) 'type': type,
      if (categoryId != null) 'category_id': categoryId,
      if (memo != null) 'memo': memo,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (paymentMethodSettingId != null)
        'payment_method_setting_id': paymentMethodSettingId,
      if (kind != null) 'kind': kind,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? date,
      Value<int>? amount,
      Value<String>? taxRate,
      Value<int>? taxAmount,
      Value<String>? type,
      Value<String>? categoryId,
      Value<String>? memo,
      Value<String>? paymentMethod,
      Value<String?>? paymentMethodSettingId,
      Value<String>? kind,
      Value<int>? rowid}) {
    return TransactionsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      taxRate: taxRate ?? this.taxRate,
      taxAmount: taxAmount ?? this.taxAmount,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      memo: memo ?? this.memo,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentMethodSettingId:
          paymentMethodSettingId ?? this.paymentMethodSettingId,
      kind: kind ?? this.kind,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (taxRate.present) {
      map['tax_rate'] = Variable<String>(taxRate.value);
    }
    if (taxAmount.present) {
      map['tax_amount'] = Variable<int>(taxAmount.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (paymentMethodSettingId.present) {
      map['payment_method_setting_id'] =
          Variable<String>(paymentMethodSettingId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('taxRate: $taxRate, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('type: $type, ')
          ..write('categoryId: $categoryId, ')
          ..write('memo: $memo, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('paymentMethodSettingId: $paymentMethodSettingId, ')
          ..write('kind: $kind, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isDeductibleMeta =
      const VerificationMeta('isDeductible');
  @override
  late final GeneratedColumn<bool> isDeductible = GeneratedColumn<bool>(
      'is_deductible', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_deductible" IN (0, 1))'));
  static const VerificationMeta _deductibleRateMeta =
      const VerificationMeta('deductibleRate');
  @override
  late final GeneratedColumn<double> deductibleRate = GeneratedColumn<double>(
      'deductible_rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, type, isDeductible, deductibleRate, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<CategoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_deductible')) {
      context.handle(
          _isDeductibleMeta,
          isDeductible.isAcceptableOrUnknown(
              data['is_deductible']!, _isDeductibleMeta));
    } else if (isInserting) {
      context.missing(_isDeductibleMeta);
    }
    if (data.containsKey('deductible_rate')) {
      context.handle(
          _deductibleRateMeta,
          deductibleRate.isAcceptableOrUnknown(
              data['deductible_rate']!, _deductibleRateMeta));
    } else if (isInserting) {
      context.missing(_deductibleRateMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      isDeductible: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deductible'])!,
      deductibleRate: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}deductible_rate'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryData extends DataClass implements Insertable<CategoryData> {
  final String id;
  final String name;
  final String type;
  final bool isDeductible;
  final double deductibleRate;
  final int sortOrder;
  const CategoryData(
      {required this.id,
      required this.name,
      required this.type,
      required this.isDeductible,
      required this.deductibleRate,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['is_deductible'] = Variable<bool>(isDeductible);
    map['deductible_rate'] = Variable<double>(deductibleRate);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      isDeductible: Value(isDeductible),
      deductibleRate: Value(deductibleRate),
      sortOrder: Value(sortOrder),
    );
  }

  factory CategoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      isDeductible: serializer.fromJson<bool>(json['isDeductible']),
      deductibleRate: serializer.fromJson<double>(json['deductibleRate']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'isDeductible': serializer.toJson<bool>(isDeductible),
      'deductibleRate': serializer.toJson<double>(deductibleRate),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  CategoryData copyWith(
          {String? id,
          String? name,
          String? type,
          bool? isDeductible,
          double? deductibleRate,
          int? sortOrder}) =>
      CategoryData(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        isDeductible: isDeductible ?? this.isDeductible,
        deductibleRate: deductibleRate ?? this.deductibleRate,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  CategoryData copyWithCompanion(CategoriesCompanion data) {
    return CategoryData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      isDeductible: data.isDeductible.present
          ? data.isDeductible.value
          : this.isDeductible,
      deductibleRate: data.deductibleRate.present
          ? data.deductibleRate.value
          : this.deductibleRate,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDeductible: $isDeductible, ')
          ..write('deductibleRate: $deductibleRate, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, type, isDeductible, deductibleRate, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.isDeductible == this.isDeductible &&
          other.deductibleRate == this.deductibleRate &&
          other.sortOrder == this.sortOrder);
}

class CategoriesCompanion extends UpdateCompanion<CategoryData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<bool> isDeductible;
  final Value<double> deductibleRate;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.isDeductible = const Value.absent(),
    this.deductibleRate = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriesCompanion.insert({
    required String id,
    required String name,
    required String type,
    required bool isDeductible,
    required double deductibleRate,
    required int sortOrder,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        type = Value(type),
        isDeductible = Value(isDeductible),
        deductibleRate = Value(deductibleRate),
        sortOrder = Value(sortOrder);
  static Insertable<CategoryData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<bool>? isDeductible,
    Expression<double>? deductibleRate,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (isDeductible != null) 'is_deductible': isDeductible,
      if (deductibleRate != null) 'deductible_rate': deductibleRate,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? type,
      Value<bool>? isDeductible,
      Value<double>? deductibleRate,
      Value<int>? sortOrder,
      Value<int>? rowid}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isDeductible: isDeductible ?? this.isDeductible,
      deductibleRate: deductibleRate ?? this.deductibleRate,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isDeductible.present) {
      map['is_deductible'] = Variable<bool>(isDeductible.value);
    }
    if (deductibleRate.present) {
      map['deductible_rate'] = Variable<double>(deductibleRate.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDeductible: $isDeductible, ')
          ..write('deductibleRate: $deductibleRate, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountsPayablesTable extends AccountsPayables
    with TableInfo<$AccountsPayablesTable, AccountsPayableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsPayablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expenseTransactionIdMeta =
      const VerificationMeta('expenseTransactionId');
  @override
  late final GeneratedColumn<String> expenseTransactionId =
      GeneratedColumn<String>('expense_transaction_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMethodSettingIdMeta =
      const VerificationMeta('paymentMethodSettingId');
  @override
  late final GeneratedColumn<String> paymentMethodSettingId =
      GeneratedColumn<String>('payment_method_setting_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _calculatedDueDateMeta =
      const VerificationMeta('calculatedDueDate');
  @override
  late final GeneratedColumn<DateTime> calculatedDueDate =
      GeneratedColumn<DateTime>('calculated_due_date', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actualPaidDateMeta =
      const VerificationMeta('actualPaidDate');
  @override
  late final GeneratedColumn<DateTime> actualPaidDate =
      GeneratedColumn<DateTime>('actual_paid_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _settlementTransactionIdMeta =
      const VerificationMeta('settlementTransactionId');
  @override
  late final GeneratedColumn<String> settlementTransactionId =
      GeneratedColumn<String>('settlement_transaction_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        expenseTransactionId,
        paymentMethodSettingId,
        amount,
        calculatedDueDate,
        actualPaidDate,
        status,
        settlementTransactionId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts_payables';
  @override
  VerificationContext validateIntegrity(
      Insertable<AccountsPayableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('expense_transaction_id')) {
      context.handle(
          _expenseTransactionIdMeta,
          expenseTransactionId.isAcceptableOrUnknown(
              data['expense_transaction_id']!, _expenseTransactionIdMeta));
    } else if (isInserting) {
      context.missing(_expenseTransactionIdMeta);
    }
    if (data.containsKey('payment_method_setting_id')) {
      context.handle(
          _paymentMethodSettingIdMeta,
          paymentMethodSettingId.isAcceptableOrUnknown(
              data['payment_method_setting_id']!, _paymentMethodSettingIdMeta));
    } else if (isInserting) {
      context.missing(_paymentMethodSettingIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('calculated_due_date')) {
      context.handle(
          _calculatedDueDateMeta,
          calculatedDueDate.isAcceptableOrUnknown(
              data['calculated_due_date']!, _calculatedDueDateMeta));
    } else if (isInserting) {
      context.missing(_calculatedDueDateMeta);
    }
    if (data.containsKey('actual_paid_date')) {
      context.handle(
          _actualPaidDateMeta,
          actualPaidDate.isAcceptableOrUnknown(
              data['actual_paid_date']!, _actualPaidDateMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('settlement_transaction_id')) {
      context.handle(
          _settlementTransactionIdMeta,
          settlementTransactionId.isAcceptableOrUnknown(
              data['settlement_transaction_id']!,
              _settlementTransactionIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountsPayableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountsPayableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      expenseTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}expense_transaction_id'])!,
      paymentMethodSettingId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}payment_method_setting_id'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount'])!,
      calculatedDueDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}calculated_due_date'])!,
      actualPaidDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}actual_paid_date']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      settlementTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}settlement_transaction_id']),
    );
  }

  @override
  $AccountsPayablesTable createAlias(String alias) {
    return $AccountsPayablesTable(attachedDatabase, alias);
  }
}

class AccountsPayableData extends DataClass
    implements Insertable<AccountsPayableData> {
  final String id;
  final String expenseTransactionId;
  final String paymentMethodSettingId;
  final int amount;
  final DateTime calculatedDueDate;
  final DateTime? actualPaidDate;
  final String status;
  final String? settlementTransactionId;
  const AccountsPayableData(
      {required this.id,
      required this.expenseTransactionId,
      required this.paymentMethodSettingId,
      required this.amount,
      required this.calculatedDueDate,
      this.actualPaidDate,
      required this.status,
      this.settlementTransactionId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['expense_transaction_id'] = Variable<String>(expenseTransactionId);
    map['payment_method_setting_id'] = Variable<String>(paymentMethodSettingId);
    map['amount'] = Variable<int>(amount);
    map['calculated_due_date'] = Variable<DateTime>(calculatedDueDate);
    if (!nullToAbsent || actualPaidDate != null) {
      map['actual_paid_date'] = Variable<DateTime>(actualPaidDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || settlementTransactionId != null) {
      map['settlement_transaction_id'] =
          Variable<String>(settlementTransactionId);
    }
    return map;
  }

  AccountsPayablesCompanion toCompanion(bool nullToAbsent) {
    return AccountsPayablesCompanion(
      id: Value(id),
      expenseTransactionId: Value(expenseTransactionId),
      paymentMethodSettingId: Value(paymentMethodSettingId),
      amount: Value(amount),
      calculatedDueDate: Value(calculatedDueDate),
      actualPaidDate: actualPaidDate == null && nullToAbsent
          ? const Value.absent()
          : Value(actualPaidDate),
      status: Value(status),
      settlementTransactionId: settlementTransactionId == null && nullToAbsent
          ? const Value.absent()
          : Value(settlementTransactionId),
    );
  }

  factory AccountsPayableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountsPayableData(
      id: serializer.fromJson<String>(json['id']),
      expenseTransactionId:
          serializer.fromJson<String>(json['expenseTransactionId']),
      paymentMethodSettingId:
          serializer.fromJson<String>(json['paymentMethodSettingId']),
      amount: serializer.fromJson<int>(json['amount']),
      calculatedDueDate:
          serializer.fromJson<DateTime>(json['calculatedDueDate']),
      actualPaidDate: serializer.fromJson<DateTime?>(json['actualPaidDate']),
      status: serializer.fromJson<String>(json['status']),
      settlementTransactionId:
          serializer.fromJson<String?>(json['settlementTransactionId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'expenseTransactionId': serializer.toJson<String>(expenseTransactionId),
      'paymentMethodSettingId':
          serializer.toJson<String>(paymentMethodSettingId),
      'amount': serializer.toJson<int>(amount),
      'calculatedDueDate': serializer.toJson<DateTime>(calculatedDueDate),
      'actualPaidDate': serializer.toJson<DateTime?>(actualPaidDate),
      'status': serializer.toJson<String>(status),
      'settlementTransactionId':
          serializer.toJson<String?>(settlementTransactionId),
    };
  }

  AccountsPayableData copyWith(
          {String? id,
          String? expenseTransactionId,
          String? paymentMethodSettingId,
          int? amount,
          DateTime? calculatedDueDate,
          Value<DateTime?> actualPaidDate = const Value.absent(),
          String? status,
          Value<String?> settlementTransactionId = const Value.absent()}) =>
      AccountsPayableData(
        id: id ?? this.id,
        expenseTransactionId: expenseTransactionId ?? this.expenseTransactionId,
        paymentMethodSettingId:
            paymentMethodSettingId ?? this.paymentMethodSettingId,
        amount: amount ?? this.amount,
        calculatedDueDate: calculatedDueDate ?? this.calculatedDueDate,
        actualPaidDate:
            actualPaidDate.present ? actualPaidDate.value : this.actualPaidDate,
        status: status ?? this.status,
        settlementTransactionId: settlementTransactionId.present
            ? settlementTransactionId.value
            : this.settlementTransactionId,
      );
  AccountsPayableData copyWithCompanion(AccountsPayablesCompanion data) {
    return AccountsPayableData(
      id: data.id.present ? data.id.value : this.id,
      expenseTransactionId: data.expenseTransactionId.present
          ? data.expenseTransactionId.value
          : this.expenseTransactionId,
      paymentMethodSettingId: data.paymentMethodSettingId.present
          ? data.paymentMethodSettingId.value
          : this.paymentMethodSettingId,
      amount: data.amount.present ? data.amount.value : this.amount,
      calculatedDueDate: data.calculatedDueDate.present
          ? data.calculatedDueDate.value
          : this.calculatedDueDate,
      actualPaidDate: data.actualPaidDate.present
          ? data.actualPaidDate.value
          : this.actualPaidDate,
      status: data.status.present ? data.status.value : this.status,
      settlementTransactionId: data.settlementTransactionId.present
          ? data.settlementTransactionId.value
          : this.settlementTransactionId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountsPayableData(')
          ..write('id: $id, ')
          ..write('expenseTransactionId: $expenseTransactionId, ')
          ..write('paymentMethodSettingId: $paymentMethodSettingId, ')
          ..write('amount: $amount, ')
          ..write('calculatedDueDate: $calculatedDueDate, ')
          ..write('actualPaidDate: $actualPaidDate, ')
          ..write('status: $status, ')
          ..write('settlementTransactionId: $settlementTransactionId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      expenseTransactionId,
      paymentMethodSettingId,
      amount,
      calculatedDueDate,
      actualPaidDate,
      status,
      settlementTransactionId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountsPayableData &&
          other.id == this.id &&
          other.expenseTransactionId == this.expenseTransactionId &&
          other.paymentMethodSettingId == this.paymentMethodSettingId &&
          other.amount == this.amount &&
          other.calculatedDueDate == this.calculatedDueDate &&
          other.actualPaidDate == this.actualPaidDate &&
          other.status == this.status &&
          other.settlementTransactionId == this.settlementTransactionId);
}

class AccountsPayablesCompanion extends UpdateCompanion<AccountsPayableData> {
  final Value<String> id;
  final Value<String> expenseTransactionId;
  final Value<String> paymentMethodSettingId;
  final Value<int> amount;
  final Value<DateTime> calculatedDueDate;
  final Value<DateTime?> actualPaidDate;
  final Value<String> status;
  final Value<String?> settlementTransactionId;
  final Value<int> rowid;
  const AccountsPayablesCompanion({
    this.id = const Value.absent(),
    this.expenseTransactionId = const Value.absent(),
    this.paymentMethodSettingId = const Value.absent(),
    this.amount = const Value.absent(),
    this.calculatedDueDate = const Value.absent(),
    this.actualPaidDate = const Value.absent(),
    this.status = const Value.absent(),
    this.settlementTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountsPayablesCompanion.insert({
    required String id,
    required String expenseTransactionId,
    required String paymentMethodSettingId,
    required int amount,
    required DateTime calculatedDueDate,
    this.actualPaidDate = const Value.absent(),
    required String status,
    this.settlementTransactionId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        expenseTransactionId = Value(expenseTransactionId),
        paymentMethodSettingId = Value(paymentMethodSettingId),
        amount = Value(amount),
        calculatedDueDate = Value(calculatedDueDate),
        status = Value(status);
  static Insertable<AccountsPayableData> custom({
    Expression<String>? id,
    Expression<String>? expenseTransactionId,
    Expression<String>? paymentMethodSettingId,
    Expression<int>? amount,
    Expression<DateTime>? calculatedDueDate,
    Expression<DateTime>? actualPaidDate,
    Expression<String>? status,
    Expression<String>? settlementTransactionId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseTransactionId != null)
        'expense_transaction_id': expenseTransactionId,
      if (paymentMethodSettingId != null)
        'payment_method_setting_id': paymentMethodSettingId,
      if (amount != null) 'amount': amount,
      if (calculatedDueDate != null) 'calculated_due_date': calculatedDueDate,
      if (actualPaidDate != null) 'actual_paid_date': actualPaidDate,
      if (status != null) 'status': status,
      if (settlementTransactionId != null)
        'settlement_transaction_id': settlementTransactionId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountsPayablesCompanion copyWith(
      {Value<String>? id,
      Value<String>? expenseTransactionId,
      Value<String>? paymentMethodSettingId,
      Value<int>? amount,
      Value<DateTime>? calculatedDueDate,
      Value<DateTime?>? actualPaidDate,
      Value<String>? status,
      Value<String?>? settlementTransactionId,
      Value<int>? rowid}) {
    return AccountsPayablesCompanion(
      id: id ?? this.id,
      expenseTransactionId: expenseTransactionId ?? this.expenseTransactionId,
      paymentMethodSettingId:
          paymentMethodSettingId ?? this.paymentMethodSettingId,
      amount: amount ?? this.amount,
      calculatedDueDate: calculatedDueDate ?? this.calculatedDueDate,
      actualPaidDate: actualPaidDate ?? this.actualPaidDate,
      status: status ?? this.status,
      settlementTransactionId:
          settlementTransactionId ?? this.settlementTransactionId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (expenseTransactionId.present) {
      map['expense_transaction_id'] =
          Variable<String>(expenseTransactionId.value);
    }
    if (paymentMethodSettingId.present) {
      map['payment_method_setting_id'] =
          Variable<String>(paymentMethodSettingId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (calculatedDueDate.present) {
      map['calculated_due_date'] = Variable<DateTime>(calculatedDueDate.value);
    }
    if (actualPaidDate.present) {
      map['actual_paid_date'] = Variable<DateTime>(actualPaidDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (settlementTransactionId.present) {
      map['settlement_transaction_id'] =
          Variable<String>(settlementTransactionId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsPayablesCompanion(')
          ..write('id: $id, ')
          ..write('expenseTransactionId: $expenseTransactionId, ')
          ..write('paymentMethodSettingId: $paymentMethodSettingId, ')
          ..write('amount: $amount, ')
          ..write('calculatedDueDate: $calculatedDueDate, ')
          ..write('actualPaidDate: $actualPaidDate, ')
          ..write('status: $status, ')
          ..write('settlementTransactionId: $settlementTransactionId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentMethodSettingsTable extends PaymentMethodSettings
    with TableInfo<$PaymentMethodSettingsTable, PaymentMethodSettingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentMethodSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _closingDayMeta =
      const VerificationMeta('closingDay');
  @override
  late final GeneratedColumn<int> closingDay = GeneratedColumn<int>(
      'closing_day', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _paymentDueDayMeta =
      const VerificationMeta('paymentDueDay');
  @override
  late final GeneratedColumn<int> paymentDueDay = GeneratedColumn<int>(
      'payment_due_day', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _paymentDueMonthOffsetMeta =
      const VerificationMeta('paymentDueMonthOffset');
  @override
  late final GeneratedColumn<int> paymentDueMonthOffset = GeneratedColumn<int>(
      'payment_due_month_offset', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bankAccountNameMeta =
      const VerificationMeta('bankAccountName');
  @override
  late final GeneratedColumn<String> bankAccountName = GeneratedColumn<String>(
      'bank_account_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        closingDay,
        paymentDueDay,
        paymentDueMonthOffset,
        bankAccountName,
        isActive
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_method_settings';
  @override
  VerificationContext validateIntegrity(
      Insertable<PaymentMethodSettingData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('closing_day')) {
      context.handle(
          _closingDayMeta,
          closingDay.isAcceptableOrUnknown(
              data['closing_day']!, _closingDayMeta));
    }
    if (data.containsKey('payment_due_day')) {
      context.handle(
          _paymentDueDayMeta,
          paymentDueDay.isAcceptableOrUnknown(
              data['payment_due_day']!, _paymentDueDayMeta));
    } else if (isInserting) {
      context.missing(_paymentDueDayMeta);
    }
    if (data.containsKey('payment_due_month_offset')) {
      context.handle(
          _paymentDueMonthOffsetMeta,
          paymentDueMonthOffset.isAcceptableOrUnknown(
              data['payment_due_month_offset']!, _paymentDueMonthOffsetMeta));
    } else if (isInserting) {
      context.missing(_paymentDueMonthOffsetMeta);
    }
    if (data.containsKey('bank_account_name')) {
      context.handle(
          _bankAccountNameMeta,
          bankAccountName.isAcceptableOrUnknown(
              data['bank_account_name']!, _bankAccountNameMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentMethodSettingData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentMethodSettingData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      closingDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}closing_day']),
      paymentDueDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payment_due_day'])!,
      paymentDueMonthOffset: attachedDatabase.typeMapping.read(DriftSqlType.int,
          data['${effectivePrefix}payment_due_month_offset'])!,
      bankAccountName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}bank_account_name']),
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $PaymentMethodSettingsTable createAlias(String alias) {
    return $PaymentMethodSettingsTable(attachedDatabase, alias);
  }
}

class PaymentMethodSettingData extends DataClass
    implements Insertable<PaymentMethodSettingData> {
  final String id;
  final String name;
  final String type;
  final int? closingDay;
  final int paymentDueDay;
  final int paymentDueMonthOffset;
  final String? bankAccountName;
  final bool isActive;
  const PaymentMethodSettingData(
      {required this.id,
      required this.name,
      required this.type,
      this.closingDay,
      required this.paymentDueDay,
      required this.paymentDueMonthOffset,
      this.bankAccountName,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || closingDay != null) {
      map['closing_day'] = Variable<int>(closingDay);
    }
    map['payment_due_day'] = Variable<int>(paymentDueDay);
    map['payment_due_month_offset'] = Variable<int>(paymentDueMonthOffset);
    if (!nullToAbsent || bankAccountName != null) {
      map['bank_account_name'] = Variable<String>(bankAccountName);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  PaymentMethodSettingsCompanion toCompanion(bool nullToAbsent) {
    return PaymentMethodSettingsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      closingDay: closingDay == null && nullToAbsent
          ? const Value.absent()
          : Value(closingDay),
      paymentDueDay: Value(paymentDueDay),
      paymentDueMonthOffset: Value(paymentDueMonthOffset),
      bankAccountName: bankAccountName == null && nullToAbsent
          ? const Value.absent()
          : Value(bankAccountName),
      isActive: Value(isActive),
    );
  }

  factory PaymentMethodSettingData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentMethodSettingData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      closingDay: serializer.fromJson<int?>(json['closingDay']),
      paymentDueDay: serializer.fromJson<int>(json['paymentDueDay']),
      paymentDueMonthOffset:
          serializer.fromJson<int>(json['paymentDueMonthOffset']),
      bankAccountName: serializer.fromJson<String?>(json['bankAccountName']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'closingDay': serializer.toJson<int?>(closingDay),
      'paymentDueDay': serializer.toJson<int>(paymentDueDay),
      'paymentDueMonthOffset': serializer.toJson<int>(paymentDueMonthOffset),
      'bankAccountName': serializer.toJson<String?>(bankAccountName),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  PaymentMethodSettingData copyWith(
          {String? id,
          String? name,
          String? type,
          Value<int?> closingDay = const Value.absent(),
          int? paymentDueDay,
          int? paymentDueMonthOffset,
          Value<String?> bankAccountName = const Value.absent(),
          bool? isActive}) =>
      PaymentMethodSettingData(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        closingDay: closingDay.present ? closingDay.value : this.closingDay,
        paymentDueDay: paymentDueDay ?? this.paymentDueDay,
        paymentDueMonthOffset:
            paymentDueMonthOffset ?? this.paymentDueMonthOffset,
        bankAccountName: bankAccountName.present
            ? bankAccountName.value
            : this.bankAccountName,
        isActive: isActive ?? this.isActive,
      );
  PaymentMethodSettingData copyWithCompanion(
      PaymentMethodSettingsCompanion data) {
    return PaymentMethodSettingData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      closingDay:
          data.closingDay.present ? data.closingDay.value : this.closingDay,
      paymentDueDay: data.paymentDueDay.present
          ? data.paymentDueDay.value
          : this.paymentDueDay,
      paymentDueMonthOffset: data.paymentDueMonthOffset.present
          ? data.paymentDueMonthOffset.value
          : this.paymentDueMonthOffset,
      bankAccountName: data.bankAccountName.present
          ? data.bankAccountName.value
          : this.bankAccountName,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodSettingData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('closingDay: $closingDay, ')
          ..write('paymentDueDay: $paymentDueDay, ')
          ..write('paymentDueMonthOffset: $paymentDueMonthOffset, ')
          ..write('bankAccountName: $bankAccountName, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, closingDay, paymentDueDay,
      paymentDueMonthOffset, bankAccountName, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentMethodSettingData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.closingDay == this.closingDay &&
          other.paymentDueDay == this.paymentDueDay &&
          other.paymentDueMonthOffset == this.paymentDueMonthOffset &&
          other.bankAccountName == this.bankAccountName &&
          other.isActive == this.isActive);
}

class PaymentMethodSettingsCompanion
    extends UpdateCompanion<PaymentMethodSettingData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<int?> closingDay;
  final Value<int> paymentDueDay;
  final Value<int> paymentDueMonthOffset;
  final Value<String?> bankAccountName;
  final Value<bool> isActive;
  final Value<int> rowid;
  const PaymentMethodSettingsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.closingDay = const Value.absent(),
    this.paymentDueDay = const Value.absent(),
    this.paymentDueMonthOffset = const Value.absent(),
    this.bankAccountName = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentMethodSettingsCompanion.insert({
    required String id,
    required String name,
    required String type,
    this.closingDay = const Value.absent(),
    required int paymentDueDay,
    required int paymentDueMonthOffset,
    this.bankAccountName = const Value.absent(),
    required bool isActive,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        type = Value(type),
        paymentDueDay = Value(paymentDueDay),
        paymentDueMonthOffset = Value(paymentDueMonthOffset),
        isActive = Value(isActive);
  static Insertable<PaymentMethodSettingData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? closingDay,
    Expression<int>? paymentDueDay,
    Expression<int>? paymentDueMonthOffset,
    Expression<String>? bankAccountName,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (closingDay != null) 'closing_day': closingDay,
      if (paymentDueDay != null) 'payment_due_day': paymentDueDay,
      if (paymentDueMonthOffset != null)
        'payment_due_month_offset': paymentDueMonthOffset,
      if (bankAccountName != null) 'bank_account_name': bankAccountName,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentMethodSettingsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? type,
      Value<int?>? closingDay,
      Value<int>? paymentDueDay,
      Value<int>? paymentDueMonthOffset,
      Value<String?>? bankAccountName,
      Value<bool>? isActive,
      Value<int>? rowid}) {
    return PaymentMethodSettingsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      closingDay: closingDay ?? this.closingDay,
      paymentDueDay: paymentDueDay ?? this.paymentDueDay,
      paymentDueMonthOffset:
          paymentDueMonthOffset ?? this.paymentDueMonthOffset,
      bankAccountName: bankAccountName ?? this.bankAccountName,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (closingDay.present) {
      map['closing_day'] = Variable<int>(closingDay.value);
    }
    if (paymentDueDay.present) {
      map['payment_due_day'] = Variable<int>(paymentDueDay.value);
    }
    if (paymentDueMonthOffset.present) {
      map['payment_due_month_offset'] =
          Variable<int>(paymentDueMonthOffset.value);
    }
    if (bankAccountName.present) {
      map['bank_account_name'] = Variable<String>(bankAccountName.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodSettingsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('closingDay: $closingDay, ')
          ..write('paymentDueDay: $paymentDueDay, ')
          ..write('paymentDueMonthOffset: $paymentDueMonthOffset, ')
          ..write('bankAccountName: $bankAccountName, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettlementAdjustmentsTable extends SettlementAdjustments
    with TableInfo<$SettlementAdjustmentsTable, SettlementAdjustmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettlementAdjustmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _settlementTransactionIdMeta =
      const VerificationMeta('settlementTransactionId');
  @override
  late final GeneratedColumn<String> settlementTransactionId =
      GeneratedColumn<String>('settlement_transaction_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _adjustmentTransactionIdMeta =
      const VerificationMeta('adjustmentTransactionId');
  @override
  late final GeneratedColumn<String> adjustmentTransactionId =
      GeneratedColumn<String>('adjustment_transaction_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
      'amount', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
      'memo', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        settlementTransactionId,
        adjustmentTransactionId,
        amount,
        reason,
        memo,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settlement_adjustments';
  @override
  VerificationContext validateIntegrity(
      Insertable<SettlementAdjustmentData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('settlement_transaction_id')) {
      context.handle(
          _settlementTransactionIdMeta,
          settlementTransactionId.isAcceptableOrUnknown(
              data['settlement_transaction_id']!,
              _settlementTransactionIdMeta));
    } else if (isInserting) {
      context.missing(_settlementTransactionIdMeta);
    }
    if (data.containsKey('adjustment_transaction_id')) {
      context.handle(
          _adjustmentTransactionIdMeta,
          adjustmentTransactionId.isAcceptableOrUnknown(
              data['adjustment_transaction_id']!,
              _adjustmentTransactionIdMeta));
    } else if (isInserting) {
      context.missing(_adjustmentTransactionIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('memo')) {
      context.handle(
          _memoMeta, memo.isAcceptableOrUnknown(data['memo']!, _memoMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettlementAdjustmentData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettlementAdjustmentData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      settlementTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}settlement_transaction_id'])!,
      adjustmentTransactionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}adjustment_transaction_id'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason'])!,
      memo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}memo']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SettlementAdjustmentsTable createAlias(String alias) {
    return $SettlementAdjustmentsTable(attachedDatabase, alias);
  }
}

class SettlementAdjustmentData extends DataClass
    implements Insertable<SettlementAdjustmentData> {
  final String id;
  final String settlementTransactionId;
  final String adjustmentTransactionId;
  final int amount;
  final String reason;
  final String? memo;
  final DateTime createdAt;
  const SettlementAdjustmentData(
      {required this.id,
      required this.settlementTransactionId,
      required this.adjustmentTransactionId,
      required this.amount,
      required this.reason,
      this.memo,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['settlement_transaction_id'] =
        Variable<String>(settlementTransactionId);
    map['adjustment_transaction_id'] =
        Variable<String>(adjustmentTransactionId);
    map['amount'] = Variable<int>(amount);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SettlementAdjustmentsCompanion toCompanion(bool nullToAbsent) {
    return SettlementAdjustmentsCompanion(
      id: Value(id),
      settlementTransactionId: Value(settlementTransactionId),
      adjustmentTransactionId: Value(adjustmentTransactionId),
      amount: Value(amount),
      reason: Value(reason),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
      createdAt: Value(createdAt),
    );
  }

  factory SettlementAdjustmentData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettlementAdjustmentData(
      id: serializer.fromJson<String>(json['id']),
      settlementTransactionId:
          serializer.fromJson<String>(json['settlementTransactionId']),
      adjustmentTransactionId:
          serializer.fromJson<String>(json['adjustmentTransactionId']),
      amount: serializer.fromJson<int>(json['amount']),
      reason: serializer.fromJson<String>(json['reason']),
      memo: serializer.fromJson<String?>(json['memo']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'settlementTransactionId':
          serializer.toJson<String>(settlementTransactionId),
      'adjustmentTransactionId':
          serializer.toJson<String>(adjustmentTransactionId),
      'amount': serializer.toJson<int>(amount),
      'reason': serializer.toJson<String>(reason),
      'memo': serializer.toJson<String?>(memo),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SettlementAdjustmentData copyWith(
          {String? id,
          String? settlementTransactionId,
          String? adjustmentTransactionId,
          int? amount,
          String? reason,
          Value<String?> memo = const Value.absent(),
          DateTime? createdAt}) =>
      SettlementAdjustmentData(
        id: id ?? this.id,
        settlementTransactionId:
            settlementTransactionId ?? this.settlementTransactionId,
        adjustmentTransactionId:
            adjustmentTransactionId ?? this.adjustmentTransactionId,
        amount: amount ?? this.amount,
        reason: reason ?? this.reason,
        memo: memo.present ? memo.value : this.memo,
        createdAt: createdAt ?? this.createdAt,
      );
  SettlementAdjustmentData copyWithCompanion(
      SettlementAdjustmentsCompanion data) {
    return SettlementAdjustmentData(
      id: data.id.present ? data.id.value : this.id,
      settlementTransactionId: data.settlementTransactionId.present
          ? data.settlementTransactionId.value
          : this.settlementTransactionId,
      adjustmentTransactionId: data.adjustmentTransactionId.present
          ? data.adjustmentTransactionId.value
          : this.adjustmentTransactionId,
      amount: data.amount.present ? data.amount.value : this.amount,
      reason: data.reason.present ? data.reason.value : this.reason,
      memo: data.memo.present ? data.memo.value : this.memo,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettlementAdjustmentData(')
          ..write('id: $id, ')
          ..write('settlementTransactionId: $settlementTransactionId, ')
          ..write('adjustmentTransactionId: $adjustmentTransactionId, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, settlementTransactionId,
      adjustmentTransactionId, amount, reason, memo, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettlementAdjustmentData &&
          other.id == this.id &&
          other.settlementTransactionId == this.settlementTransactionId &&
          other.adjustmentTransactionId == this.adjustmentTransactionId &&
          other.amount == this.amount &&
          other.reason == this.reason &&
          other.memo == this.memo &&
          other.createdAt == this.createdAt);
}

class SettlementAdjustmentsCompanion
    extends UpdateCompanion<SettlementAdjustmentData> {
  final Value<String> id;
  final Value<String> settlementTransactionId;
  final Value<String> adjustmentTransactionId;
  final Value<int> amount;
  final Value<String> reason;
  final Value<String?> memo;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const SettlementAdjustmentsCompanion({
    this.id = const Value.absent(),
    this.settlementTransactionId = const Value.absent(),
    this.adjustmentTransactionId = const Value.absent(),
    this.amount = const Value.absent(),
    this.reason = const Value.absent(),
    this.memo = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettlementAdjustmentsCompanion.insert({
    required String id,
    required String settlementTransactionId,
    required String adjustmentTransactionId,
    required int amount,
    required String reason,
    this.memo = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        settlementTransactionId = Value(settlementTransactionId),
        adjustmentTransactionId = Value(adjustmentTransactionId),
        amount = Value(amount),
        reason = Value(reason),
        createdAt = Value(createdAt);
  static Insertable<SettlementAdjustmentData> custom({
    Expression<String>? id,
    Expression<String>? settlementTransactionId,
    Expression<String>? adjustmentTransactionId,
    Expression<int>? amount,
    Expression<String>? reason,
    Expression<String>? memo,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (settlementTransactionId != null)
        'settlement_transaction_id': settlementTransactionId,
      if (adjustmentTransactionId != null)
        'adjustment_transaction_id': adjustmentTransactionId,
      if (amount != null) 'amount': amount,
      if (reason != null) 'reason': reason,
      if (memo != null) 'memo': memo,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettlementAdjustmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? settlementTransactionId,
      Value<String>? adjustmentTransactionId,
      Value<int>? amount,
      Value<String>? reason,
      Value<String?>? memo,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return SettlementAdjustmentsCompanion(
      id: id ?? this.id,
      settlementTransactionId:
          settlementTransactionId ?? this.settlementTransactionId,
      adjustmentTransactionId:
          adjustmentTransactionId ?? this.adjustmentTransactionId,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      memo: memo ?? this.memo,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (settlementTransactionId.present) {
      map['settlement_transaction_id'] =
          Variable<String>(settlementTransactionId.value);
    }
    if (adjustmentTransactionId.present) {
      map['adjustment_transaction_id'] =
          Variable<String>(adjustmentTransactionId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettlementAdjustmentsCompanion(')
          ..write('id: $id, ')
          ..write('settlementTransactionId: $settlementTransactionId, ')
          ..write('adjustmentTransactionId: $adjustmentTransactionId, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('memo: $memo, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $AccountsPayablesTable accountsPayables =
      $AccountsPayablesTable(this);
  late final $PaymentMethodSettingsTable paymentMethodSettings =
      $PaymentMethodSettingsTable(this);
  late final $SettlementAdjustmentsTable settlementAdjustments =
      $SettlementAdjustmentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        transactions,
        categories,
        accountsPayables,
        paymentMethodSettings,
        settlementAdjustments
      ];
}

typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion
    Function({
  required String id,
  required DateTime date,
  required int amount,
  required String taxRate,
  required int taxAmount,
  required String type,
  required String categoryId,
  required String memo,
  required String paymentMethod,
  Value<String?> paymentMethodSettingId,
  required String kind,
  Value<int> rowid,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion
    Function({
  Value<String> id,
  Value<DateTime> date,
  Value<int> amount,
  Value<String> taxRate,
  Value<int> taxAmount,
  Value<String> type,
  Value<String> categoryId,
  Value<String> memo,
  Value<String> paymentMethod,
  Value<String?> paymentMethodSettingId,
  Value<String> kind,
  Value<int> rowid,
});

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taxRate => $composableBuilder(
      column: $table.taxRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taxRate => $composableBuilder(
      column: $table.taxRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get taxRate =>
      $composableBuilder(column: $table.taxRate, builder: (column) => column);

  GeneratedColumn<int> get taxAmount =>
      $composableBuilder(column: $table.taxAmount, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
      column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);
}

class $$TransactionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransactionsTable,
    TransactionData,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      TransactionData,
      BaseReferences<_$AppDatabase, $TransactionsTable, TransactionData>
    ),
    TransactionData,
    PrefetchHooks Function()> {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<int> amount = const Value.absent(),
            Value<String> taxRate = const Value.absent(),
            Value<int> taxAmount = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> categoryId = const Value.absent(),
            Value<String> memo = const Value.absent(),
            Value<String> paymentMethod = const Value.absent(),
            Value<String?> paymentMethodSettingId = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransactionsCompanion(
            id: id,
            date: date,
            amount: amount,
            taxRate: taxRate,
            taxAmount: taxAmount,
            type: type,
            categoryId: categoryId,
            memo: memo,
            paymentMethod: paymentMethod,
            paymentMethodSettingId: paymentMethodSettingId,
            kind: kind,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime date,
            required int amount,
            required String taxRate,
            required int taxAmount,
            required String type,
            required String categoryId,
            required String memo,
            required String paymentMethod,
            Value<String?> paymentMethodSettingId = const Value.absent(),
            required String kind,
            Value<int> rowid = const Value.absent(),
          }) =>
              TransactionsCompanion.insert(
            id: id,
            date: date,
            amount: amount,
            taxRate: taxRate,
            taxAmount: taxAmount,
            type: type,
            categoryId: categoryId,
            memo: memo,
            paymentMethod: paymentMethod,
            paymentMethodSettingId: paymentMethodSettingId,
            kind: kind,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransactionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransactionsTable,
    TransactionData,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      TransactionData,
      BaseReferences<_$AppDatabase, $TransactionsTable, TransactionData>
    ),
    TransactionData,
    PrefetchHooks Function()>;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  required String id,
  required String name,
  required String type,
  required bool isDeductible,
  required double deductibleRate,
  required int sortOrder,
  Value<int> rowid,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<bool> isDeductible,
  Value<double> deductibleRate,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDeductible => $composableBuilder(
      column: $table.isDeductible, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get deductibleRate => $composableBuilder(
      column: $table.deductibleRate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDeductible => $composableBuilder(
      column: $table.isDeductible,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get deductibleRate => $composableBuilder(
      column: $table.deductibleRate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isDeductible => $composableBuilder(
      column: $table.isDeductible, builder: (column) => column);

  GeneratedColumn<double> get deductibleRate => $composableBuilder(
      column: $table.deductibleRate, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    CategoryData,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (
      CategoryData,
      BaseReferences<_$AppDatabase, $CategoriesTable, CategoryData>
    ),
    CategoryData,
    PrefetchHooks Function()> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<bool> isDeductible = const Value.absent(),
            Value<double> deductibleRate = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            name: name,
            type: type,
            isDeductible: isDeductible,
            deductibleRate: deductibleRate,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String type,
            required bool isDeductible,
            required double deductibleRate,
            required int sortOrder,
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            name: name,
            type: type,
            isDeductible: isDeductible,
            deductibleRate: deductibleRate,
            sortOrder: sortOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTable,
    CategoryData,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (
      CategoryData,
      BaseReferences<_$AppDatabase, $CategoriesTable, CategoryData>
    ),
    CategoryData,
    PrefetchHooks Function()>;
typedef $$AccountsPayablesTableCreateCompanionBuilder
    = AccountsPayablesCompanion Function({
  required String id,
  required String expenseTransactionId,
  required String paymentMethodSettingId,
  required int amount,
  required DateTime calculatedDueDate,
  Value<DateTime?> actualPaidDate,
  required String status,
  Value<String?> settlementTransactionId,
  Value<int> rowid,
});
typedef $$AccountsPayablesTableUpdateCompanionBuilder
    = AccountsPayablesCompanion Function({
  Value<String> id,
  Value<String> expenseTransactionId,
  Value<String> paymentMethodSettingId,
  Value<int> amount,
  Value<DateTime> calculatedDueDate,
  Value<DateTime?> actualPaidDate,
  Value<String> status,
  Value<String?> settlementTransactionId,
  Value<int> rowid,
});

class $$AccountsPayablesTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsPayablesTable> {
  $$AccountsPayablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get expenseTransactionId => $composableBuilder(
      column: $table.expenseTransactionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get calculatedDueDate => $composableBuilder(
      column: $table.calculatedDueDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get actualPaidDate => $composableBuilder(
      column: $table.actualPaidDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId,
      builder: (column) => ColumnFilters(column));
}

class $$AccountsPayablesTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsPayablesTable> {
  $$AccountsPayablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get expenseTransactionId => $composableBuilder(
      column: $table.expenseTransactionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get calculatedDueDate => $composableBuilder(
      column: $table.calculatedDueDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get actualPaidDate => $composableBuilder(
      column: $table.actualPaidDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId,
      builder: (column) => ColumnOrderings(column));
}

class $$AccountsPayablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsPayablesTable> {
  $$AccountsPayablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get expenseTransactionId => $composableBuilder(
      column: $table.expenseTransactionId, builder: (column) => column);

  GeneratedColumn<String> get paymentMethodSettingId => $composableBuilder(
      column: $table.paymentMethodSettingId, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get calculatedDueDate => $composableBuilder(
      column: $table.calculatedDueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get actualPaidDate => $composableBuilder(
      column: $table.actualPaidDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId, builder: (column) => column);
}

class $$AccountsPayablesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AccountsPayablesTable,
    AccountsPayableData,
    $$AccountsPayablesTableFilterComposer,
    $$AccountsPayablesTableOrderingComposer,
    $$AccountsPayablesTableAnnotationComposer,
    $$AccountsPayablesTableCreateCompanionBuilder,
    $$AccountsPayablesTableUpdateCompanionBuilder,
    (
      AccountsPayableData,
      BaseReferences<_$AppDatabase, $AccountsPayablesTable, AccountsPayableData>
    ),
    AccountsPayableData,
    PrefetchHooks Function()> {
  $$AccountsPayablesTableTableManager(
      _$AppDatabase db, $AccountsPayablesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsPayablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsPayablesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsPayablesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> expenseTransactionId = const Value.absent(),
            Value<String> paymentMethodSettingId = const Value.absent(),
            Value<int> amount = const Value.absent(),
            Value<DateTime> calculatedDueDate = const Value.absent(),
            Value<DateTime?> actualPaidDate = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> settlementTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsPayablesCompanion(
            id: id,
            expenseTransactionId: expenseTransactionId,
            paymentMethodSettingId: paymentMethodSettingId,
            amount: amount,
            calculatedDueDate: calculatedDueDate,
            actualPaidDate: actualPaidDate,
            status: status,
            settlementTransactionId: settlementTransactionId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String expenseTransactionId,
            required String paymentMethodSettingId,
            required int amount,
            required DateTime calculatedDueDate,
            Value<DateTime?> actualPaidDate = const Value.absent(),
            required String status,
            Value<String?> settlementTransactionId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountsPayablesCompanion.insert(
            id: id,
            expenseTransactionId: expenseTransactionId,
            paymentMethodSettingId: paymentMethodSettingId,
            amount: amount,
            calculatedDueDate: calculatedDueDate,
            actualPaidDate: actualPaidDate,
            status: status,
            settlementTransactionId: settlementTransactionId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AccountsPayablesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AccountsPayablesTable,
    AccountsPayableData,
    $$AccountsPayablesTableFilterComposer,
    $$AccountsPayablesTableOrderingComposer,
    $$AccountsPayablesTableAnnotationComposer,
    $$AccountsPayablesTableCreateCompanionBuilder,
    $$AccountsPayablesTableUpdateCompanionBuilder,
    (
      AccountsPayableData,
      BaseReferences<_$AppDatabase, $AccountsPayablesTable, AccountsPayableData>
    ),
    AccountsPayableData,
    PrefetchHooks Function()>;
typedef $$PaymentMethodSettingsTableCreateCompanionBuilder
    = PaymentMethodSettingsCompanion Function({
  required String id,
  required String name,
  required String type,
  Value<int?> closingDay,
  required int paymentDueDay,
  required int paymentDueMonthOffset,
  Value<String?> bankAccountName,
  required bool isActive,
  Value<int> rowid,
});
typedef $$PaymentMethodSettingsTableUpdateCompanionBuilder
    = PaymentMethodSettingsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<int?> closingDay,
  Value<int> paymentDueDay,
  Value<int> paymentDueMonthOffset,
  Value<String?> bankAccountName,
  Value<bool> isActive,
  Value<int> rowid,
});

class $$PaymentMethodSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentMethodSettingsTable> {
  $$PaymentMethodSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get closingDay => $composableBuilder(
      column: $table.closingDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paymentDueDay => $composableBuilder(
      column: $table.paymentDueDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paymentDueMonthOffset => $composableBuilder(
      column: $table.paymentDueMonthOffset,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankAccountName => $composableBuilder(
      column: $table.bankAccountName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));
}

class $$PaymentMethodSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentMethodSettingsTable> {
  $$PaymentMethodSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get closingDay => $composableBuilder(
      column: $table.closingDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paymentDueDay => $composableBuilder(
      column: $table.paymentDueDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paymentDueMonthOffset => $composableBuilder(
      column: $table.paymentDueMonthOffset,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankAccountName => $composableBuilder(
      column: $table.bankAccountName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $$PaymentMethodSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentMethodSettingsTable> {
  $$PaymentMethodSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get closingDay => $composableBuilder(
      column: $table.closingDay, builder: (column) => column);

  GeneratedColumn<int> get paymentDueDay => $composableBuilder(
      column: $table.paymentDueDay, builder: (column) => column);

  GeneratedColumn<int> get paymentDueMonthOffset => $composableBuilder(
      column: $table.paymentDueMonthOffset, builder: (column) => column);

  GeneratedColumn<String> get bankAccountName => $composableBuilder(
      column: $table.bankAccountName, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$PaymentMethodSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PaymentMethodSettingsTable,
    PaymentMethodSettingData,
    $$PaymentMethodSettingsTableFilterComposer,
    $$PaymentMethodSettingsTableOrderingComposer,
    $$PaymentMethodSettingsTableAnnotationComposer,
    $$PaymentMethodSettingsTableCreateCompanionBuilder,
    $$PaymentMethodSettingsTableUpdateCompanionBuilder,
    (
      PaymentMethodSettingData,
      BaseReferences<_$AppDatabase, $PaymentMethodSettingsTable,
          PaymentMethodSettingData>
    ),
    PaymentMethodSettingData,
    PrefetchHooks Function()> {
  $$PaymentMethodSettingsTableTableManager(
      _$AppDatabase db, $PaymentMethodSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentMethodSettingsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentMethodSettingsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentMethodSettingsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int?> closingDay = const Value.absent(),
            Value<int> paymentDueDay = const Value.absent(),
            Value<int> paymentDueMonthOffset = const Value.absent(),
            Value<String?> bankAccountName = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PaymentMethodSettingsCompanion(
            id: id,
            name: name,
            type: type,
            closingDay: closingDay,
            paymentDueDay: paymentDueDay,
            paymentDueMonthOffset: paymentDueMonthOffset,
            bankAccountName: bankAccountName,
            isActive: isActive,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String type,
            Value<int?> closingDay = const Value.absent(),
            required int paymentDueDay,
            required int paymentDueMonthOffset,
            Value<String?> bankAccountName = const Value.absent(),
            required bool isActive,
            Value<int> rowid = const Value.absent(),
          }) =>
              PaymentMethodSettingsCompanion.insert(
            id: id,
            name: name,
            type: type,
            closingDay: closingDay,
            paymentDueDay: paymentDueDay,
            paymentDueMonthOffset: paymentDueMonthOffset,
            bankAccountName: bankAccountName,
            isActive: isActive,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PaymentMethodSettingsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $PaymentMethodSettingsTable,
        PaymentMethodSettingData,
        $$PaymentMethodSettingsTableFilterComposer,
        $$PaymentMethodSettingsTableOrderingComposer,
        $$PaymentMethodSettingsTableAnnotationComposer,
        $$PaymentMethodSettingsTableCreateCompanionBuilder,
        $$PaymentMethodSettingsTableUpdateCompanionBuilder,
        (
          PaymentMethodSettingData,
          BaseReferences<_$AppDatabase, $PaymentMethodSettingsTable,
              PaymentMethodSettingData>
        ),
        PaymentMethodSettingData,
        PrefetchHooks Function()>;
typedef $$SettlementAdjustmentsTableCreateCompanionBuilder
    = SettlementAdjustmentsCompanion Function({
  required String id,
  required String settlementTransactionId,
  required String adjustmentTransactionId,
  required int amount,
  required String reason,
  Value<String?> memo,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$SettlementAdjustmentsTableUpdateCompanionBuilder
    = SettlementAdjustmentsCompanion Function({
  Value<String> id,
  Value<String> settlementTransactionId,
  Value<String> adjustmentTransactionId,
  Value<int> amount,
  Value<String> reason,
  Value<String?> memo,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$SettlementAdjustmentsTableFilterComposer
    extends Composer<_$AppDatabase, $SettlementAdjustmentsTable> {
  $$SettlementAdjustmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get adjustmentTransactionId => $composableBuilder(
      column: $table.adjustmentTransactionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$SettlementAdjustmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettlementAdjustmentsTable> {
  $$SettlementAdjustmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get adjustmentTransactionId => $composableBuilder(
      column: $table.adjustmentTransactionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get memo => $composableBuilder(
      column: $table.memo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SettlementAdjustmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettlementAdjustmentsTable> {
  $$SettlementAdjustmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get settlementTransactionId => $composableBuilder(
      column: $table.settlementTransactionId, builder: (column) => column);

  GeneratedColumn<String> get adjustmentTransactionId => $composableBuilder(
      column: $table.adjustmentTransactionId, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SettlementAdjustmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SettlementAdjustmentsTable,
    SettlementAdjustmentData,
    $$SettlementAdjustmentsTableFilterComposer,
    $$SettlementAdjustmentsTableOrderingComposer,
    $$SettlementAdjustmentsTableAnnotationComposer,
    $$SettlementAdjustmentsTableCreateCompanionBuilder,
    $$SettlementAdjustmentsTableUpdateCompanionBuilder,
    (
      SettlementAdjustmentData,
      BaseReferences<_$AppDatabase, $SettlementAdjustmentsTable,
          SettlementAdjustmentData>
    ),
    SettlementAdjustmentData,
    PrefetchHooks Function()> {
  $$SettlementAdjustmentsTableTableManager(
      _$AppDatabase db, $SettlementAdjustmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettlementAdjustmentsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$SettlementAdjustmentsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettlementAdjustmentsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> settlementTransactionId = const Value.absent(),
            Value<String> adjustmentTransactionId = const Value.absent(),
            Value<int> amount = const Value.absent(),
            Value<String> reason = const Value.absent(),
            Value<String?> memo = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SettlementAdjustmentsCompanion(
            id: id,
            settlementTransactionId: settlementTransactionId,
            adjustmentTransactionId: adjustmentTransactionId,
            amount: amount,
            reason: reason,
            memo: memo,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String settlementTransactionId,
            required String adjustmentTransactionId,
            required int amount,
            required String reason,
            Value<String?> memo = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SettlementAdjustmentsCompanion.insert(
            id: id,
            settlementTransactionId: settlementTransactionId,
            adjustmentTransactionId: adjustmentTransactionId,
            amount: amount,
            reason: reason,
            memo: memo,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SettlementAdjustmentsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $SettlementAdjustmentsTable,
        SettlementAdjustmentData,
        $$SettlementAdjustmentsTableFilterComposer,
        $$SettlementAdjustmentsTableOrderingComposer,
        $$SettlementAdjustmentsTableAnnotationComposer,
        $$SettlementAdjustmentsTableCreateCompanionBuilder,
        $$SettlementAdjustmentsTableUpdateCompanionBuilder,
        (
          SettlementAdjustmentData,
          BaseReferences<_$AppDatabase, $SettlementAdjustmentsTable,
              SettlementAdjustmentData>
        ),
        SettlementAdjustmentData,
        PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$AccountsPayablesTableTableManager get accountsPayables =>
      $$AccountsPayablesTableTableManager(_db, _db.accountsPayables);
  $$PaymentMethodSettingsTableTableManager get paymentMethodSettings =>
      $$PaymentMethodSettingsTableTableManager(_db, _db.paymentMethodSettings);
  $$SettlementAdjustmentsTableTableManager get settlementAdjustments =>
      $$SettlementAdjustmentsTableTableManager(_db, _db.settlementAdjustments);
}
