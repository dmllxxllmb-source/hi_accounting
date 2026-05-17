import 'package:drift/drift.dart';
import '../../domain/entities/payment_method_setting.dart';
import '../../domain/repositories/payment_method_setting_repository.dart';
import '../../domain/value_objects/payment_method.dart';
import '../datasources/app_database.dart';
import '../mappers/payment_method_setting_mapper.dart';

class DriftPaymentMethodSettingRepository
    implements PaymentMethodSettingRepository {
  final AppDatabase _database;

  DriftPaymentMethodSettingRepository(this._database);

  @override
  Future<PaymentMethodSetting> save(PaymentMethodSetting setting) async {
    final data = PaymentMethodSettingMapper.toData(setting);
    await _database
        .into(_database.paymentMethodSettings)
        .insertOnConflictUpdate(data);
    return setting;
  }

  @override
  Future<PaymentMethodSetting?> findById(String id) async {
    final query = _database.select(_database.paymentMethodSettings)
      ..where((pms) => pms.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null ? PaymentMethodSettingMapper.fromData(result) : null;
  }

  @override
  Future<List<PaymentMethodSetting>> findByType(PaymentMethod type) async {
    final query = _database.select(_database.paymentMethodSettings)
      ..where((pms) => pms.type.equals(type.name))
      ..orderBy([(pms) => OrderingTerm(expression: pms.name)]);
    final result = await query.get();
    return PaymentMethodSettingMapper.fromDataList(result);
  }

  @override
  Future<List<PaymentMethodSetting>> findActive() async {
    final query = _database.select(_database.paymentMethodSettings)
      ..where((pms) => pms.isActive.equals(true))
      ..orderBy([(pms) => OrderingTerm(expression: pms.name)]);
    final result = await query.get();
    return PaymentMethodSettingMapper.fromDataList(result);
  }

  @override
  Future<List<PaymentMethodSetting>> findActiveByType(
      PaymentMethod type) async {
    final query = _database.select(_database.paymentMethodSettings)
      ..where((pms) => pms.type.equals(type.name) & pms.isActive.equals(true))
      ..orderBy([(pms) => OrderingTerm(expression: pms.name)]);
    final result = await query.get();
    return PaymentMethodSettingMapper.fromDataList(result);
  }

  @override
  Future<List<PaymentMethodSetting>> findAll() async {
    final query = _database.select(_database.paymentMethodSettings)
      ..orderBy([(pms) => OrderingTerm(expression: pms.name)]);
    final result = await query.get();
    return PaymentMethodSettingMapper.fromDataList(result);
  }

  @override
  Future<void> delete(String id) async {
    final query = _database.delete(_database.paymentMethodSettings)
      ..where((pms) => pms.id.equals(id));
    await query.go();
  }
}
