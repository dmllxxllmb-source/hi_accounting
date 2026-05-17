class TaxSummaryDto {
  final int salesTaxAmount;
  final int deductibleTaxAmount;
  final int taxPayable;

  const TaxSummaryDto({
    required this.salesTaxAmount,
    required this.deductibleTaxAmount,
    required this.taxPayable,
  });

  String get formattedSalesTaxAmount => '¥${salesTaxAmount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
  String get formattedDeductibleTaxAmount => '¥${deductibleTaxAmount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
  String get formattedTaxPayable => '¥${taxPayable.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaxSummaryDto &&
        other.salesTaxAmount == salesTaxAmount &&
        other.deductibleTaxAmount == deductibleTaxAmount &&
        other.taxPayable == taxPayable;
  }

  @override
  int get hashCode {
    return Object.hash(salesTaxAmount, deductibleTaxAmount, taxPayable);
  }
}
