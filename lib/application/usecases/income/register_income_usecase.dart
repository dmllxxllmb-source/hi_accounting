import 'package:hi_accounting/application/usecases/income/register_income_input.dart';
import 'package:hi_accounting/application/usecases/transaction/register_transaction_usecase.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

/// 入金を登録する。内部で [RegisterTransaction] を利用する。
class RegisterIncome {
  final RegisterTransaction _registerTransaction;

  RegisterIncome({required RegisterTransaction registerTransaction})
      : _registerTransaction = registerTransaction;

  Future<Transaction> execute(RegisterIncomeInput input) {
    if (!input.paymentMethod.isIncomeAllowed()) {
      throw ArgumentError(
        '入金で利用できない回収方法です: ${input.paymentMethod.displayName}',
      );
    }
    if (input.amount < 0) {
      throw ArgumentError('税抜金額は0以上である必要があります');
    }
    final taxRate = TaxRate.inferFromAmountAndTax(input.amount, input.taxAmount);
    final transaction = Transaction(
      date: input.incomeDate,
      amount: input.amount,
      taxRate: taxRate,
      type: TransactionType.income,
      categoryId: input.categoryId,
      memo: input.memo,
      paymentMethod: input.paymentMethod,
      paymentMethodSettingId: null,
      kind: input.kind,
    );
    return _registerTransaction.execute(transaction);
  }
}
