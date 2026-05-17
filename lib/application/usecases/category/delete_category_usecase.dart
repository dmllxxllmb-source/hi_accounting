import 'package:hi_accounting/domain/repositories/category_repository.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';

/// 取引が参照していない場合のみ削除できる。
class DeleteCategory {
  final CategoryRepository _categoryRepository;
  final TransactionRepository _transactionRepository;

  DeleteCategory({
    required CategoryRepository categoryRepository,
    required TransactionRepository transactionRepository,
  })  : _categoryRepository = categoryRepository,
        _transactionRepository = transactionRepository;

  Future<void> execute(String id) async {
    final exists = await _categoryRepository.findById(id);
    if (exists == null) {
      throw StateError('カテゴリが見つかりません: $id');
    }
    final inUse = await _transactionRepository.existsByCategoryId(id);
    if (inUse) {
      throw StateError('このカテゴリに紐づく取引があるため削除できません');
    }
    await _categoryRepository.delete(id);
  }
}
