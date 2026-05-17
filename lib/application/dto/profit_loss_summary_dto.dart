class ProfitLossSummaryDto {
  final int incomeTotal;
  final int expenseTotal;
  final int profit;

  const ProfitLossSummaryDto({
    required this.incomeTotal,
    required this.expenseTotal,
    required this.profit,
  });

  String get formattedIncomeTotal =>
      '¥${incomeTotal.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
  String get formattedExpenseTotal =>
      '¥${expenseTotal.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
  String get formattedProfit =>
      '¥${profit.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProfitLossSummaryDto &&
        other.incomeTotal == incomeTotal &&
        other.expenseTotal == expenseTotal &&
        other.profit == profit;
  }

  @override
  int get hashCode {
    return Object.hash(incomeTotal, expenseTotal, profit);
  }
}
