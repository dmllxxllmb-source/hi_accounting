import 'package:drift/drift.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/value_objects/transaction_type.dart';
import '../datasources/app_database.dart';
import '../mappers/category_mapper.dart';

class DriftCategoryRepository implements CategoryRepository {
  final AppDatabase _database;

  DriftCategoryRepository(this._database);

  @override
  Future<Category> save(Category category) async {
    final data = CategoryMapper.toData(category);
    await _database.into(_database.categories).insertOnConflictUpdate(data);
    return category;
  }

  @override
  Future<Category?> findById(String id) async {
    final query = _database.select(_database.categories)
      ..where((c) => c.id.equals(id));
    final result = await query.getSingleOrNull();
    return result != null ? CategoryMapper.fromData(result) : null;
  }

  @override
  Future<Category?> findBySystemCode(String systemCode) async {
    final query = _database.select(_database.categories)
      ..where((c) => c.name.equals(systemCode));
    final result = await query.getSingleOrNull();
    return result != null ? CategoryMapper.fromData(result) : null;
  }

  @override
  Future<List<Category>> findByType(TransactionType type) async {
    final query = _database.select(_database.categories)
      ..where((c) => c.type.equals(type.name))
      ..orderBy([(c) => OrderingTerm(expression: c.sortOrder)]);
    final result = await query.get();
    return CategoryMapper.fromDataList(result);
  }

  @override
  Future<List<Category>> findAll() async {
    final query = _database.select(_database.categories)
      ..orderBy([(c) => OrderingTerm(expression: c.sortOrder)]);
    final result = await query.get();
    return CategoryMapper.fromDataList(result);
  }

  @override
  Future<void> delete(String id) async {
    final query = _database.delete(_database.categories)
      ..where((c) => c.id.equals(id));
    await query.go();
  }
}
