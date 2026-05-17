import 'package:hi_accounting/application/usecases/category/category_inputs.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';

class EditCategory {
  final CategoryRepository _categoryRepository;

  EditCategory(this._categoryRepository);

  Future<Category> execute(String id, EditCategoryInput changes) async {
    final existing = await _categoryRepository.findById(id);
    if (existing == null) {
      throw StateError('カテゴリが見つかりません: $id');
    }

    final newName =
        changes.name != null ? changes.name!.trim() : existing.name;
    final newIsDeductible =
        changes.isDeductible ?? existing.isDeductible;
    var newRate = changes.deductibleRate ?? existing.deductibleRate;
    if (!newIsDeductible) {
      newRate = 0.0;
    }

    final updated = existing.copyWith(
      name: newName,
      isDeductible: newIsDeductible,
      deductibleRate: newRate,
    );
    return _categoryRepository.save(updated);
  }
}
