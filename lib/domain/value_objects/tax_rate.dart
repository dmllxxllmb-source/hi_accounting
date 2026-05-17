enum TaxRate {
  zero(0.0),
  rate008(0.08),
  rate010(0.10);

  const TaxRate(this.value);

  final double value;

  static TaxRate fromValue(double value) {
    switch (value) {
      case 0.0:
        return TaxRate.zero;
      case 0.08:
        return TaxRate.rate008;
      case 0.10:
        return TaxRate.rate010;
      default:
        throw ArgumentError('Invalid tax rate: $value');
    }
  }

  int calculateTax(int amount) {
    return (amount * value).round();
  }

  /// 税抜金額と消費税額から、0 / 8% / 10% のいずれかに一致する税率を返す。
  static TaxRate inferFromAmountAndTax(int amount, int taxAmount) {
    if (amount == 0) {
      if (taxAmount == 0) {
        return TaxRate.zero;
      }
      throw ArgumentError(
        '税抜金額が0のとき消費税額は0である必要があります (taxAmount=$taxAmount)',
      );
    }
    for (final rate in TaxRate.values) {
      if (rate.calculateTax(amount) == taxAmount) {
        return rate;
      }
    }
    throw ArgumentError(
      '消費税額 $taxAmount は税抜金額 $amount に対する標準税率（0%, 8%, 10%）と一致しません',
    );
  }
}
