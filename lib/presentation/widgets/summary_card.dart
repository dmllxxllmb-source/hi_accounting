import 'package:flutter/material.dart';
import 'package:hi_accounting/application/dto/profit_loss_summary_dto.dart';
import 'package:hi_accounting/application/dto/tax_summary_dto.dart';

class SummaryCard extends StatelessWidget {
  final ProfitLossSummaryDto profitLoss;
  final TaxSummaryDto tax;

  const SummaryCard({
    super.key,
    required this.profitLoss,
    required this.tax,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        _buildSummaryRow('売上', profitLoss.formattedIncomeTotal, Colors.black),
        _buildSummaryRow('経費', profitLoss.formattedExpenseTotal, Colors.black),
        _buildSummaryRow(
          '収益',
          profitLoss.formattedProfit,
          Colors.black,
          isBold: true,
        ),
        const Divider(),
        _buildSummaryRow(
          '売上消費税',
          tax.formattedSalesTaxAmount,
          Colors.black,
        ),
        _buildSummaryRow(
          '仕入税額控除',
          '${tax.formattedDeductibleTaxAmount}（按分後）',
          Colors.black,
        ),
        _buildSummaryRow(
          '差引納付額',
          tax.formattedTaxPayable,
          Colors.red,
          isBold: true,
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value,
    Color color, {
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
