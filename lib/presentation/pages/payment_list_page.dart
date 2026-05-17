import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/dto/income_transaction_dto.dart';
import 'package:hi_accounting/application/usecases/income/list_income_transactions_usecase.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/providers/income_providers.dart';
import 'package:hi_accounting/presentation/widgets/month_selector.dart';
import 'package:intl/intl.dart';

class PaymentListPage extends ConsumerStatefulWidget {
  const PaymentListPage({super.key});

  @override
  ConsumerState<PaymentListPage> createState() => _PaymentListPageState();
}

class _PaymentListPageState extends ConsumerState<PaymentListPage> {
  DateTime _selectedMonth = DateTime.now();
  PaymentMethod? _methodFilter;

  IncomeListParams get _listParams => IncomeListParams(
        yearMonth: YearMonth.fromDateTime(_selectedMonth),
        paymentMethod: _methodFilter,
      );

  Future<void> _confirmAndDelete(IncomeTransactionDto row) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('削除の確認'),
        content: const Text('この入金を削除しますか？'),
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
    if (ok != true || !mounted) return;
    try {
      await ref.read(deleteIncomeTransactionProvider).execute(row.id);
      ref.read(incomeListRefreshProvider.notifier).state++;
      ref.invalidate(
        homeSummaryProvider(YearMonth.fromDateTime(row.date)),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('削除しました')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('削除できませんでした: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final listAsync = ref.watch(incomeListProvider(_listParams));
    final currency = NumberFormat.currency(locale: 'ja_JP', symbol: '¥');

    return Scaffold(
      appBar: AppBar(
        title: const Text('入金一覧'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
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
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: '回収方法',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<PaymentMethod?>(
                  isExpanded: true,
                  value: _methodFilter,
                  items: [
                    const DropdownMenuItem<PaymentMethod?>(
                      value: null,
                      child: Text('すべて'),
                    ),
                    ...[
                      PaymentMethod.cash,
                      PaymentMethod.bankTransfer,
                      PaymentMethod.other,
                    ].map(
                      (m) => DropdownMenuItem(
                        value: m,
                        child: Text(m.displayName),
                      ),
                    ),
                  ],
                  onChanged: (v) => setState(() => _methodFilter = v),
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: listAsync.when(
              data: (rows) {
                if (rows.isEmpty) {
                  return const Center(child: Text('該当する入金がありません'));
                }
                return ListView.separated(
                  itemCount: rows.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final row = rows[i];
                    return ListTile(
                      title: Text(
                        '${DateFormat('yyyy/MM/dd').format(row.date)}  '
                        '${currency.format(row.amount)}',
                      ),
                      subtitle: Text(
                        '${row.paymentMethod.displayName}  ${row.memo}',
                      ),
                      onTap: () => _confirmAndDelete(row),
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
