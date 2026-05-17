import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';
import 'package:hi_accounting/presentation/widgets/month_selector.dart';
import 'package:hi_accounting/presentation/widgets/summary_card.dart';
import 'package:hi_accounting/presentation/widgets/menu_button.dart';
import 'package:hi_accounting/presentation/pages/payment_input_page.dart';
import 'package:hi_accounting/presentation/pages/payment_list_page.dart';
import 'package:hi_accounting/presentation/pages/expense_input_page.dart';
import 'package:hi_accounting/presentation/pages/expense_list_page.dart';
import 'package:hi_accounting/presentation/pages/payment_processing_page.dart';
import 'package:hi_accounting/presentation/pages/settings_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  DateTime _selectedMonth = DateTime(2026, 3, 1);

  YearMonth get _selectedYearMonth => YearMonth.fromDateTime(_selectedMonth);

  @override
  Widget build(BuildContext context) {
    final summaryAsync = ref.watch(homeSummaryProvider(_selectedYearMonth));

    return Scaffold(
      appBar: AppBar(
        title: const Text('【ホーム】'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MonthSelector(
                        selectedMonth: _selectedMonth,
                        onMonthChanged: (DateTime newMonth) {
                          setState(() {
                            _selectedMonth = newMonth;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      summaryAsync.when(
                        data: (data) => SummaryCard(
                          profitLoss: data.profitLoss,
                          tax: data.tax,
                        ),
                        loading: () => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, stack) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'サマリーの取得に失敗しました: $error',
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                '■ メニュー',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.5,
                children: [
                  MenuButton(
                    title: '入金入力',
                    icon: Icons.add_circle,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaymentInputPage(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    title: '入金一覧',
                    icon: Icons.list,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaymentListPage(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    title: '支払入力',
                    icon: Icons.remove_circle,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExpenseInputPage(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    title: '支払一覧',
                    icon: Icons.list_alt,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExpenseListPage(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    title: '支払処理',
                    icon: Icons.payment,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaymentProcessingPage(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    title: '設定',
                    icon: Icons.settings,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
