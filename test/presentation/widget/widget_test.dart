import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hi_accounting/application/dto/profit_loss_summary_dto.dart';
import 'package:hi_accounting/application/dto/tax_summary_dto.dart';
import 'package:hi_accounting/domain/value_objects/year_month.dart';
import 'package:hi_accounting/main.dart';
import 'package:hi_accounting/presentation/providers/home_summary_providers.dart';

void main() {
  testWidgets('Home screen smoke test', (WidgetTester tester) async {
    const ym = YearMonth(year: 2026, month: 3);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeSummaryProvider(ym).overrideWith((ref) async {
            return (
              profitLoss: const ProfitLossSummaryDto(
                incomeTotal: 120000,
                expenseTotal: 45000,
                profit: 75000,
              ),
              tax: const TaxSummaryDto(
                salesTaxAmount: 12000,
                deductibleTaxAmount: 2560,
                taxPayable: 9440,
              ),
            );
          }),
        ],
        child: const HiAccountingApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('【ホーム】'), findsOneWidget);
    expect(find.text('■ メニュー'), findsOneWidget);
    expect(find.text('入金入力'), findsOneWidget);
  });
}
