import 'package:hi_accounting/application/usecases/expense/register_expense_input.dart';
import 'package:hi_accounting/application/usecases/transaction/register_transaction_usecase.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

/// 現金・その他で費用取引を登録する。
class RegisterExpense {
  final RegisterTransaction _registerTransaction;

  RegisterExpense({required RegisterTransaction registerTransaction})
      : _registerTransaction = registerTransaction;

  Future<Transaction> execute(RegisterExpenseInput input) {
    if (input.paymentMethod != PaymentMethod.cash &&
        input.paymentMethod != PaymentMethod.other) {
      throw ArgumentError(
        '現金またはその他のみ登録できます: ${input.paymentMethod.displayName}',
      );
    }
    if (input.paymentMethod.requiresAccountsPayable()) {
      throw ArgumentError('この支払方法は未払金が伴うため RegisterExpense では登録できません');
    }
    if (input.taxExclusiveAmountYen < 0) {
      throw ArgumentError('税抜金額は0以上である必要があります');
    }
    final transaction = Transaction(
      date: input.expenseDate,
      amount: input.taxExclusiveAmountYen,
      taxRate: input.taxRate,
      type: TransactionType.expense,
      categoryId: input.categoryId,
      memo: input.memo,
      paymentMethod: input.paymentMethod,
      paymentMethodSettingId: null,
      kind: input.kind,
    );
    return _registerTransaction.execute(transaction);
  }
}
