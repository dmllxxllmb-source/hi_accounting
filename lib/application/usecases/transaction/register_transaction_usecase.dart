import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/repositories/transaction_repository.dart';

/// 取引を永続化する（入金・経費など共通）。
class RegisterTransaction {
  final TransactionRepository _transactionRepository;

  RegisterTransaction(this._transactionRepository);

  Future<Transaction> execute(Transaction transaction) {
    return _transactionRepository.save(transaction);
  }
}
