import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/usecases/expense/register_expense_input.dart';
import 'package:hi_accounting/application/usecases/expense/register_expense_with_ap_input.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/expense_providers.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:intl/intl.dart';

class ExpenseInputPage extends ConsumerStatefulWidget {
  const ExpenseInputPage({super.key});

  @override
  ConsumerState<ExpenseInputPage> createState() => _ExpenseInputPageState();
}

class _ExpenseInputPageState extends ConsumerState<ExpenseInputPage> {
  DateTime _expenseDate = DateTime.now();
  final _amountController = TextEditingController();
  final _memoController = TextEditingController();
  TaxRate _taxRate = TaxRate.rate008;
  PaymentMethod _paymentMethod = PaymentMethod.cash;
  String? _categoryId;
  String? _settingId;
  DateTime? _previewDueDate;

  static const _taxChoices = [TaxRate.zero, TaxRate.rate008, TaxRate.rate010];

  String _taxLabel(TaxRate r) {
    switch (r) {
      case TaxRate.zero:
        return '0%';
      case TaxRate.rate008:
        return '8%';
      case TaxRate.rate010:
        return '10%';
    }
  }

  bool get _needsAccountsPayable => _paymentMethod.requiresAccountsPayable();

  List<PaymentMethodSetting> _settingsForPaymentMethod(
    List<PaymentMethodSetting> all,
  ) {
    return all.where((s) => s.type == _paymentMethod).toList();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _expenseDate = picked);
      await _refreshPreviewDueDate();
    }
  }

  Future<void> _refreshPreviewDueDate() async {
    if (!_needsAccountsPayable || _settingId == null) {
      setState(() => _previewDueDate = null);
      return;
    }
    try {
      final settings = await ref.read(expenseFormSettingsProvider.future);
      PaymentMethodSetting? setting;
      for (final s in settings) {
        if (s.id == _settingId) {
          setting = s;
          break;
        }
      }
      if (setting == null) {
        if (mounted) setState(() => _previewDueDate = null);
        return;
      }
      final d = ref.read(previewPaymentDueDateProvider).execute(
            useDate: _expenseDate,
            setting: setting,
          );
      if (mounted) setState(() => _previewDueDate = d);
    } catch (_) {
      if (mounted) setState(() => _previewDueDate = null);
    }
  }

  Future<void> _save() async {
    final amount = int.tryParse(_amountController.text.replaceAll(',', ''));
    if (amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('税抜金額は整数で入力してください')),
      );
      return;
    }
    final categories = await ref.read(expenseFormCategoriesProvider.future);
    if (categories.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('経費カテゴリがありません')),
        );
      }
      return;
    }
    final categoryId = _categoryId ?? categories.first.id;

    if (!mounted) return;

    if (_needsAccountsPayable && _settingId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('口座またはカードを選択してください')),
      );
      return;
    }

    try {
      if (_needsAccountsPayable) {
        final result =
            await ref.read(registerExpenseWithAccountsPayableProvider).execute(
                  RegisterExpenseWithApInput(
                    expenseDate: _expenseDate,
                    taxExclusiveAmountYen: amount,
                    taxRate: _taxRate,
                    categoryId: categoryId,
                    paymentMethod: _paymentMethod,
                    paymentMethodSettingId: _settingId!,
                    memo: _memoController.text.trim(),
                  ),
                );
        final tx = result.$1;
        ref.read(expenseListRefreshProvider.notifier).state++;
        ref.invalidate(homeSummaryProvider(YearMonth.fromDateTime(tx.date)));
      } else {
        final tx = await ref.read(registerExpenseProvider).execute(
              RegisterExpenseInput(
                expenseDate: _expenseDate,
                taxExclusiveAmountYen: amount,
                taxRate: _taxRate,
                categoryId: categoryId,
                paymentMethod: _paymentMethod,
                memo: _memoController.text.trim(),
              ),
            );
        ref.read(expenseListRefreshProvider.notifier).state++;
        ref.invalidate(homeSummaryProvider(YearMonth.fromDateTime(tx.date)));
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('保存しました')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('保存できませんでした: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(expenseFormCategoriesProvider);
    final settingsAsync = ref.watch(expenseFormSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('支払入力'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              '保存',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('日付'),
            subtitle: Text(
              '${_expenseDate.year}年${_expenseDate.month}月${_expenseDate.day}日',
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: _pickDate,
          ),
          TextField(
            controller: _amountController,
            decoration: const InputDecoration(
              labelText: '税抜金額',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const SizedBox(height: 12),
          InputDecorator(
            decoration: const InputDecoration(
              labelText: '税率',
              border: OutlineInputBorder(),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<TaxRate>(
                isExpanded: true,
                value: _taxRate,
                items: _taxChoices
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(_taxLabel(r)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _taxRate = v);
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          categoriesAsync.when(
            data: (categories) {
              if (categories.isEmpty) {
                return const Text('経費カテゴリがありません。設定で登録してください。');
              }
              final effectiveCategoryId = (_categoryId != null &&
                      categories.any((c) => c.id == _categoryId))
                  ? _categoryId!
                  : categories.first.id;
              return InputDecorator(
                decoration: const InputDecoration(
                  labelText: '経費の種類',
                  border: OutlineInputBorder(),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: effectiveCategoryId,
                    items: categories
                        .map(
                          (c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _categoryId = v);
                    },
                  ),
                ),
              );
            },
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('カテゴリ取得エラー: $e'),
          ),
          const SizedBox(height: 12),
          InputDecorator(
            decoration: const InputDecoration(
              labelText: '支払方法',
              border: OutlineInputBorder(),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<PaymentMethod>(
                isExpanded: true,
                value: _paymentMethod,
                items: const [
                  PaymentMethod.cash,
                  PaymentMethod.bankTransfer,
                  PaymentMethod.creditCard,
                  PaymentMethod.other,
                ]
                    .map(
                      (m) => DropdownMenuItem(
                        value: m,
                        child: Text(m.displayName),
                      ),
                    )
                    .toList(),
                onChanged: (v) async {
                  if (v == null) return;
                  setState(() {
                    _paymentMethod = v;
                    _settingId = null;
                    _previewDueDate = null;
                  });
                  await _refreshPreviewDueDate();
                },
              ),
            ),
          ),
          if (_needsAccountsPayable) ...[
            const SizedBox(height: 12),
            settingsAsync.when(
              data: (settings) {
                final filtered = _settingsForPaymentMethod(settings);
                if (filtered.isEmpty) {
                  return Text(
                    '${_paymentMethod.displayName}の有効な設定がありません。設定画面で登録してください。',
                  );
                }
                if (_settingId != null &&
                    !filtered.any((s) => s.id == _settingId)) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) {
                      setState(() {
                        _settingId = null;
                        _previewDueDate = null;
                      });
                    }
                  });
                }
                return InputDecorator(
                  decoration: InputDecoration(
                    labelText: _paymentMethod == PaymentMethod.bankTransfer
                        ? '振込口座'
                        : 'カード',
                    border: const OutlineInputBorder(),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: _settingId != null &&
                              filtered.any((s) => s.id == _settingId)
                          ? _settingId
                          : null,
                      hint: const Text('選択してください'),
                      items: filtered
                          .map(
                            (s) => DropdownMenuItem(
                              value: s.id,
                              child: Text(s.name),
                            ),
                          )
                          .toList(),
                      onChanged: (v) async {
                        setState(() => _settingId = v);
                        await _refreshPreviewDueDate();
                      },
                    ),
                  ),
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('設定取得エラー: $e'),
            ),
            if (_previewDueDate != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  '支払予定日: ${DateFormat('yyyy/MM/dd').format(_previewDueDate!)}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _memoController,
            decoration: const InputDecoration(
              labelText: 'メモ',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
