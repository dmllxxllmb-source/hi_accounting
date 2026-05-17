import '../entities/category.dart';
import '../value_objects/transaction_type.dart';

abstract class CategoryRepository {
  Future<Category> save(Category category);
  Future<Category?> findById(String id);
  Future<Category?> findBySystemCode(String systemCode);
  Future<List<Category>> findByType(TransactionType type);
  Future<List<Category>> findAll();
  Future<void> delete(String id);
}
