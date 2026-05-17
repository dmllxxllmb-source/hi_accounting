import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/application/usecases/income/register_income_input.dart';
import 'package:hi_accounting/domain/value_objects/payment_method.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/providers/income_providers.dart';

class PaymentInputPage extends ConsumerStatefulWidget {
  const PaymentInputPage({super.key});

  @override
  ConsumerState<PaymentInputPage> createState() => _PaymentInputPageState();
}

class _PaymentInputPageState extends ConsumerState<PaymentInputPage> {
  DateTime _incomeDate = DateTime.now();
  final _amountController = TextEditingController();
  final _taxController = TextEditingController();
  final _memoController = TextEditingController();
  PaymentMethod _paymentMethod = PaymentMethod.cash;

  static const _incomeMethods = [
    PaymentMethod.cash,
    PaymentMethod.bankTransfer,
    PaymentMethod.other,
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _taxController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _incomeDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _incomeDate = picked);
    }
  }

  Future<void> _save() async {
    final amount = int.tryParse(_amountController.text.replaceAll(',', ''));
    final tax = int.tryParse(_taxController.text.replaceAll(',', ''));
    if (amount == null || tax == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('金額・税額は整数で入力してください')),
      );
      return;
    }
    try {
      final tx = await ref.read(registerIncomeProvider).execute(
            RegisterIncomeInput(
              incomeDate: _incomeDate,
              amount: amount,
              taxAmount: tax,
              paymentMethod: _paymentMethod,
              memo: _memoController.text.trim(),
            ),
          );
      ref.read(incomeListRefreshProvider.notifier).state++;
      ref.invalidate(
        homeSummaryProvider(YearMonth.fromDateTime(tx.date)),
      );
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('入金入力'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _save,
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
          ListTile(
            title: const Text('入金日'),
            subtitle: Text(
              '${_incomeDate.year}年${_incomeDate.month}月${_incomeDate.day}日',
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
          TextField(
            controller: _taxController,
            decoration: const InputDecoration(
              labelText: '税額（0% / 8% / 10% のいずれかと整合する値）',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const SizedBox(height: 12),
          InputDecorator(
            decoration: const InputDecoration(
              labelText: '回収方法',
              border: OutlineInputBorder(),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<PaymentMethod>(
                isExpanded: true,
                value: _paymentMethod,
                items: _incomeMethods
                    .map(
                      (m) => DropdownMenuItem(
                        value: m,
                        child: Text(m.displayName),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _paymentMethod = v);
                },
              ),
            ),
          ),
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
