import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

/// 種別で絞り込んだカテゴリ一覧（ドロップダウン用）。
class GetCategories {
  final CategoryRepository _categoryRepository;

  GetCategories(this._categoryRepository);

  Future<List<Category>> execute({TransactionType? type}) async {
    if (type == null) {
      final list = await _categoryRepository.findAll();
      list.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return list;
    }
    return _categoryRepository.findByType(type);
  }
}
