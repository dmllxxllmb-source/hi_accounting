import 'dart:math' as math;

import 'package:hi_accounting/application/usecases/category/category_inputs.dart';
import 'package:hi_accounting/domain/entities/category.dart';
import 'package:hi_accounting/domain/repositories/category_repository.dart';

class AddCategory {
  final CategoryRepository _categoryRepository;

  AddCategory(this._categoryRepository);

  Future<Category> execute(AddCategoryInput input) async {
    final all = await _categoryRepository.findAll();
    final nextOrder =
        all.isEmpty ? 0 : all.map((c) => c.sortOrder).reduce(math.max) + 1;

    final category = Category(
      name: input.name.trim(),
      type: input.type,
      isDeductible: input.isDeductible,
      deductibleRate: input.deductibleRate,
      sortOrder: nextOrder,
    );
    return _categoryRepository.save(category);
  }
}
