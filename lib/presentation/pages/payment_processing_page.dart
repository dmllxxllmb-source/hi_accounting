import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/usecases/payable/bulk_settle_input.dart';
import 'package:hi_accounting/domain/entities/payment_method_setting.dart';
import 'package:hi_accounting/domain/value_objects/adjustment_reason.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/expense_providers.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/providers/payable_providers.dart';
import 'package:intl/intl.dart';

class PaymentProcessingPage extends ConsumerStatefulWidget {
  const PaymentProcessingPage({super.key});

  @override
  ConsumerState<PaymentProcessingPage> createState() =>
      _PaymentProcessingPageState();
}

class _PaymentProcessingPageState extends ConsumerState<PaymentProcessingPage> {
  String? _settingId;
  final Set<String> _selectedIds = {};
  DateTime _paidDate = DateTime.now();
  final _paidAmountController = TextEditingController();
  final _bankAccountController = TextEditingController();
  final _adjustmentMemoController = TextEditingController();
  AdjustmentReason? _adjustmentReason;

  @override
  void dispose() {
    _paidAmountController.dispose();
    _bankAccountController.dispose();
    _adjustmentMemoController.dispose();
    super.dispose();
  }

  int _payablesTotal(List<AccountsPayableDto> rows) {
    return rows
        .where((r) => _selectedIds.contains(r.id))
        .fold<int>(0, (sum, r) => sum + r.amount);
  }

  int? get _paidAmount =>
      int.tryParse(_paidAmountController.text.replaceAll(',', ''));

  int? get _diff {
    final paid = _paidAmount;
    if (paid == null || _settingId == null) return null;
    final list = ref.read(unpaidBySettingProvider(_settingId!)).valueOrNull;
    if (list == null) return null;
    return paid - _payablesTotal(list);
  }

  List<AdjustmentReason> _reasonChoicesForDiff(int diff) {
    if (diff > 0) {
      return [
        AdjustmentReason.pointUsage,
        AdjustmentReason.annualFee,
        AdjustmentReason.other,
      ];
    }
    if (diff < 0) {
      return [
        AdjustmentReason.discount,
        AdjustmentReason.refund,
        AdjustmentReason.other,
      ];
    }
    return [];
  }

  void _syncPaidAmountToSelection(List<AccountsPayableDto> rows) {
    final total = _payablesTotal(rows);
    _paidAmountController.text = total.toString();
  }

  Future<void> _save(List<AccountsPayableDto> rows) async {
    if (_settingId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('支払手段を選択してください')),
      );
      return;
    }
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('未払金を1件以上選択してください')),
      );
      return;
    }
    final paid = _paidAmount;
    if (paid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('支払金額は整数で入力してください')),
      );
      return;
    }
    final bank = _bankAccountController.text.trim();
    if (bank.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('支払元口座を入力してください')),
      );
      return;
    }

    final diff = paid - _payablesTotal(rows);
    if (diff != 0 && _adjustmentReason == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('差額がある場合は差額理由を選択してください')),
      );
      return;
    }

    try {
      await ref.read(bulkSettleByPaymentMethodProvider).execute(
            BulkSettleInput(
              paymentMethodSettingId: _settingId!,
              selectedPayableIds: _selectedIds.toList(),
              paidDate: _paidDate,
              paidAmount: paid,
              bankAccountName: bank,
              adjustmentReason: diff != 0 ? _adjustmentReason : null,
              adjustmentMemo: _adjustmentMemoController.text.trim().isEmpty
                  ? null
                  : _adjustmentMemoController.text.trim(),
            ),
          );
      ref.read(payableSettlementRefreshProvider.notifier).state++;
      ref.read(expenseListRefreshProvider.notifier).state++;
      ref.invalidate(homeSummaryProvider(YearMonth.fromDateTime(_paidDate)));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('決済を保存しました')),
        );
        setState(() {
          _selectedIds.clear();
          _adjustmentReason = null;
          _adjustmentMemoController.clear();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('保存できませんでした: $e')),
        );
      }
    }
  }

  Future<void> _pickPaidDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _paidDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _paidDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(expenseListFilterSettingsProvider);
    final unpaidAsync = _settingId == null
        ? const AsyncValue<List<AccountsPayableDto>>.data([])
        : ref.watch(unpaidBySettingProvider(_settingId!));
    final currency = NumberFormat.currency(locale: 'ja_JP', symbol: '¥');
    final diff = _diff;

    return Scaffold(
      appBar: AppBar(
        title: const Text('支払処理'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: unpaidAsync.maybeWhen(
              data: (rows) => () => _save(rows),
              orElse: () => null,
            ),
            child: const Text(
              '保存',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          settingsAsync.when(
            data: (settings) => _buildSettingDropdown(settings),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('設定読込エラー: $e'),
          ),
          const SizedBox(height: 16),
          unpaidAsync.when(
            data: (rows) {
              if (_settingId == null) {
                return const Text('支払手段を選択してください');
              }
              if (rows.isEmpty) {
                return const Text('未払金がありません');
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CheckboxListTile(
                    title: const Text('すべて選択'),
                    value: _selectedIds.length == rows.length && rows.isNotEmpty,
                    tristate: true,
                    onChanged: (v) {
                      setState(() {
                        if (v == true) {
                          _selectedIds.addAll(rows.map((r) => r.id));
                        } else {
                          _selectedIds.clear();
                        }
                        _syncPaidAmountToSelection(rows);
                      });
                    },
                  ),
                  ...rows.map((row) {
                    final selected = _selectedIds.contains(row.id);
                    return CheckboxListTile(
                      value: selected,
                      onChanged: (v) {
                        setState(() {
                          if (v == true) {
                            _selectedIds.add(row.id);
                          } else {
                            _selectedIds.remove(row.id);
                          }
                          _syncPaidAmountToSelection(rows);
                        });
                      },
                      title: Text(
                        '${DateFormat('yyyy/MM/dd').format(row.expenseDate)}  '
                        '${currency.format(row.amount)}',
                      ),
                      subtitle: Text(
                        '予定 ${DateFormat('yyyy/MM/dd').format(row.calculatedDueDate)}  ${row.memo}',
                      ),
                    );
                  }),
                  const Divider(),
                  Text(
                    '選択合計: ${currency.format(_payablesTotal(rows))}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('読み込み失敗: $e'),
          ),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('支払日'),
            subtitle: Text(DateFormat('yyyy/MM/dd').format(_paidDate)),
            trailing: const Icon(Icons.calendar_today),
            onTap: _pickPaidDate,
          ),
          TextField(
            controller: _paidAmountController,
            decoration: const InputDecoration(
              labelText: '支払金額',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (_) => setState(() {
              if (diff != null && diff != 0) {
                final choices = _reasonChoicesForDiff(diff);
                if (_adjustmentReason != null &&
                    !choices.contains(_adjustmentReason)) {
                  _adjustmentReason = null;
                }
              }
            }),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _bankAccountController,
            decoration: const InputDecoration(
              labelText: '支払元口座',
              border: OutlineInputBorder(),
            ),
          ),
          if (diff != null && diff != 0) ...[
            const SizedBox(height: 16),
            Text(
              '差額: ${currency.format(diff.abs())} '
              '（${diff > 0 ? '支払超過' : '支払不足'}）',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: '差額理由',
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<AdjustmentReason>(
                  isExpanded: true,
                  value: _adjustmentReason,
                  hint: const Text('選択してください'),
                  items: _reasonChoicesForDiff(diff)
                      .map(
                        (r) => DropdownMenuItem(
                          value: r,
                          child: Text(r.displayName),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _adjustmentReason = v),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _adjustmentMemoController,
              decoration: const InputDecoration(
                labelText: '差額メモ（任意）',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingDropdown(List<PaymentMethodSetting> settings) {
    final apSettings = settings
        .where(
          (s) =>
              s.isActive &&
              (s.type == PaymentMethod.bankTransfer ||
                  s.type == PaymentMethod.creditCard),
        )
        .toList();
    return InputDecorator(
      decoration: const InputDecoration(
        labelText: '支払手段',
        border: OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _settingId != null && apSettings.any((s) => s.id == _settingId)
              ? _settingId
              : null,
          hint: const Text('選択してください'),
          items: apSettings
              .map(
                (s) => DropdownMenuItem(
                  value: s.id,
                  child: Text(s.name),
                ),
              )
              .toList(),
          onChanged: (v) {
            setState(() {
              _settingId = v;
              _selectedIds.clear();
              _adjustmentReason = null;
              if (v != null) {
                final setting = apSettings.firstWhere((s) => s.id == v);
                _bankAccountController.text =
                    setting.bankAccountName ?? setting.name;
              }
            });
          },
        ),
      ),
    );
  }
}
