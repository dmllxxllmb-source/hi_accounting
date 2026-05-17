import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/accounts_payable_dto.dart';
import 'package:hi_accounting/application/exceptions/paid_accounts_payable_delete_acknowledgement_required.dart';
import 'package:hi_accounting/application/usecases/expense/list_expense_transactions_usecase.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/expense_providers.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/widgets/month_selector.dart';
import 'package:intl/intl.dart';

class ExpenseListPage extends ConsumerStatefulWidget {
  const ExpenseListPage({super.key});

  @override
  ConsumerState<ExpenseListPage> createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends ConsumerState<ExpenseListPage> {
  DateTime _selectedMonth = DateTime.now();
  String? _settingFilterId;

  ExpenseListParams get _params => ExpenseListParams(
        yearMonth: YearMonth.fromDateTime(_selectedMonth),
        settingId: _settingFilterId,
      );

  Future<void> _onRowTap(AccountsPayableDto row) async {
    final first = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text(
          row.status.name == 'paid'
              ? 'この未払金は支払済みです。関連する費用取引とともに削除します。よろしいですか？'
              : 'この未払金と紐付く費用取引を削除しますか？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('削除'),
          ),
        ],
      ),
    );
    if (first != true || !mounted) return;

    var deleted = false;
    try {
      await ref.read(deleteAccountsPayableProvider).execute(row.id);
      deleted = true;
    } on PaidAccountsPayableDeleteAcknowledgementRequired {
      if (!mounted) return;
      final second = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('決済済みの注意'),
          content: const Text(
            '銀行振込またはクレジットカードの決済済み未払金です。本当に削除しますか？',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('キャンセル'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('削除する'),
            ),
          ],
        ),
      );
      if (second == true && mounted) {
        try {
          await ref.read(deleteAccountsPayableProvider).execute(
                row.id,
                acknowledgePaidDeletion: true,
              );
          deleted = true;
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('削除できませんでした: $e')),
            );
          }
          return;
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('削除できませんでした: $e')),
        );
      }
      return;
    }

    if (!deleted || !mounted) return;

    ref.read(expenseListRefreshProvider.notifier).state++;
    ref.invalidate(homeSummaryProvider(YearMonth.fromDateTime(row.expenseDate)));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('削除しました')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final listAsync = ref.watch(expenseListProvider(_params));
    final settingsAsync = ref.watch(expenseListFilterSettingsProvider);
    final currency = NumberFormat.currency(locale: 'ja_JP', symbol: '¥');

    return Scaffold(
      appBar: AppBar(
        title: const Text('支払一覧'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: MonthSelector(
              selectedMonth: _selectedMonth,
              onMonthChanged: (d) => setState(() => _selectedMonth = d),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: settingsAsync.when(
              data: (settings) {
                return InputDecorator(
                  decoration: const InputDecoration(
                    labelText: '支払手段フィルタ',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String?>(
                      isExpanded: true,
                      value: _settingFilterId,
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('すべて'),
                        ),
                        ...settings.map(
                          (s) => DropdownMenuItem(
                            value: s.id,
                            child: Text(s.name),
                          ),
                        ),
                      ],
                      onChanged: (v) => setState(() => _settingFilterId = v),
                    ),
                  ),
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('設定読込エラー: $e'),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: listAsync.when(
              data: (rows) {
                if (rows.isEmpty) {
                  return const Center(child: Text('該当する未払金がありません'));
                }
                return ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final row = rows[i];
                    return ListTile(
                      title: Text(
                        '${row.paymentMethodName}  '
                        '${currency.format(row.amount)}',
                      ),
                      subtitle: Text(
                        '利用日 ${DateFormat('yyyy/MM/dd').format(row.expenseDate)} / '
                        '支払予定 ${DateFormat('yyyy/MM/dd').format(row.calculatedDueDate)}\n'
                        '${row.memo}  [${row.status.displayName}]',
                      ),
                      isThreeLine: true,
                      onTap: () => _onRowTap(row),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('読み込み失敗: $e')),
            ),
          ),
        ],
      ),
    );
  }
}
