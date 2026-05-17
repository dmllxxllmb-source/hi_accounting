import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/income_transaction_dto.dart';
import 'package:hi_accounting/application/usecases/income/delete_income_transaction_usecase.dart';
import 'package:hi_accounting/application/usecases/income/list_income_transactions_usecase.dart';
import 'package:hi_accounting/application/usecases/income/register_income_usecase.dart';
import 'package:hi_accounting/application/usecases/transaction/register_transaction_usecase.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';

final registerTransactionProvider = Provider<RegisterTransaction>((ref) {
  return RegisterTransaction(ref.watch(transactionRepositoryProvider));
});

final registerIncomeProvider = Provider<RegisterIncome>((ref) {
  return RegisterIncome(
    registerTransaction: ref.watch(registerTransactionProvider),
  );
});

final listIncomeTransactionsUseCaseProvider =
    Provider<ListIncomeTransactions>((ref) {
  return ListIncomeTransactions(ref.watch(transactionRepositoryProvider));
});

final deleteIncomeTransactionProvider =
    Provider<DeleteIncomeTransaction>((ref) {
  return DeleteIncomeTransaction(ref.watch(transactionRepositoryProvider));
});

/// 入金一覧の再取得トリガ（保存・削除後にインクリメントする）。
final incomeListRefreshProvider = StateProvider<int>((ref) => 0);

final incomeListProvider = FutureProvider.autoDispose
    .family<List<IncomeTransactionDto>, IncomeListParams>(
  (ref, params) async {
    ref.watch(incomeListRefreshProvider);
    return ref.read(listIncomeTransactionsUseCaseProvider).execute(
          yearMonth: params.yearMonth,
          paymentMethod: params.paymentMethod,
        );
  },
);
