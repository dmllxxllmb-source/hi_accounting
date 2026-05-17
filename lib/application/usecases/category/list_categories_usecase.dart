import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';

/// 勘定科目の一覧（マスタ画面用・全件）。
class ListCategories {
  final CategoryRepository _categoryRepository;

  ListCategories(this._categoryRepository);

  Future<List<Category>> execute() async {
    final list = await _categoryRepository.findAll();
    list.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return list;
  }
}
