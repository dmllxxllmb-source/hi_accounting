import 'package:hi_accounting/domain/repositories/transaction_repository.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

/// 入金取引を id で削除する（入金以外は拒否）。
class DeleteIncomeTransaction {
  final TransactionRepository _transactionRepository;

  DeleteIncomeTransaction(this._transactionRepository);

  Future<void> execute(String id) async {
    final transaction = await _transactionRepository.findById(id);
    if (transaction == null) {
      throw StateError('取引が見つかりません: $id');
    }
    if (transaction.type != TransactionType.income) {
      throw StateError('入金以外の取引はこのユースケースで削除できません');
    }
    await _transactionRepository.delete(id);
  }
}
