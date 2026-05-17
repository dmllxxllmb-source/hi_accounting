import 'package:hi_accounting/application/usecases/expense/register_expense_with_ap_input.dart';
import 'package:hi_accounting/domain/entities/accounts_payable.dart';
import 'package:hi_accounting/domain/entities/transaction.dart';
import 'package:hi_accounting/domain/repositories/payment_method_setting_repository.dart';
import 'package:hi_accounting/domain/services/payment_due_date_calculator.dart';
import 'package:hi_accounting/domain/value_objects/accounts_payable_status.dart';
import 'package:hi_accounting/domain/value_objects/transaction_type.dart';
import 'package:hi_accounting/infrastructure/repositories/drift_expense_registration_repository.dart';

/// 銀行振込・クレジットで費用計上と未払金を原子的に登録する。
class RegisterExpenseWithAccountsPayable {
  final PaymentMethodSettingRepository _paymentMethodSettingRepository;
  final DriftExpenseRegistrationRepository _expenseRegistrationRepository;
  final PaymentDueDateCalculator _dueDateCalculator;

  RegisterExpenseWithAccountsPayable({
    required PaymentMethodSettingRepository paymentMethodSettingRepository,
    required DriftExpenseRegistrationRepository expenseRegistrationRepository,
    PaymentDueDateCalculator? dueDateCalculator,
  })  : _paymentMethodSettingRepository = paymentMethodSettingRepository,
        _expenseRegistrationRepository = expenseRegistrationRepository,
        _dueDateCalculator = dueDateCalculator ?? PaymentDueDateCalculator();

  Future<(Transaction, AccountsPayable)> execute(
    RegisterExpenseWithApInput input,
  ) async {
    if (!input.paymentMethod.requiresAccountsPayable()) {
      throw ArgumentError(
        '銀行振込またはクレジットカードのみ登録できます: ${input.paymentMethod.displayName}',
      );
    }
    if (input.taxExclusiveAmountYen < 0) {
      throw ArgumentError('税抜金額は0以上である必要があります');
    }
    final setting =
        await _paymentMethodSettingRepository.findById(input.paymentMethodSettingId);
    if (setting == null) {
      throw StateError('支払手段設定が見つかりません: ${input.paymentMethodSettingId}');
    }
    if (setting.type != input.paymentMethod) {
      throw ArgumentError(
        '選択した支払手段と設定の種類が一致しません（設定: ${setting.type.displayName}）',
      );
    }

    final transaction = Transaction(
      date: input.expenseDate,
      amount: input.taxExclusiveAmountYen,
      taxRate: input.taxRate,
      type: TransactionType.expense,
      categoryId: input.categoryId,
      memo: input.memo,
      paymentMethod: input.paymentMethod,
      paymentMethodSettingId: input.paymentMethodSettingId,
      kind: input.kind,
    );

    final calculatedDueDate = _dueDateCalculator.calculate(
      useDate: input.expenseDate,
      setting: setting,
    );

    final accountsPayable = AccountsPayable(
      expenseTransactionId: transaction.id,
      paymentMethodSettingId: input.paymentMethodSettingId,
      amount: transaction.totalAmount,
      calculatedDueDate: calculatedDueDate,
      status: AccountsPayableStatus.unpaid,
    );

    await _expenseRegistrationRepository.saveExpenseWithAccountsPayable(
      expense: transaction,
      accountsPayable: accountsPayable,
    );
    return (transaction, accountsPayable);
  }
}
