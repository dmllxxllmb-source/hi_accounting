import '../entities/transaction.dart';
import '../value_objects/date_range.dart';
import '../value_objects/payment_method.dart';
import '../value_objects/transaction_type.dart';
import '../value_objects/transaction_kind.dart';

abstract class TransactionRepository {
  Future<Transaction> save(Transaction transaction);
  Future<Transaction?> findById(String id);
  Future<List<Transaction>> findByDateRange(DateRange dateRange);
  Future<List<Transaction>> findByDateRangeAndType(
    DateRange dateRange,
    TransactionType type,
  );
  Future<List<Transaction>> findByDateRangeAndPaymentMethod(
    DateRange dateRange,
    PaymentMethod paymentMethod,
  );
  Future<List<Transaction>> findByDateRangeAndKind(
    DateRange dateRange,
    TransactionKind kind,
  );
  Future<void> delete(String id);
  Future<List<Transaction>> findAll();

  /// 指定カテゴリを参照する取引があるか（削除可否判定用）。
  Future<bool> existsByCategoryId(String categoryId);
}
