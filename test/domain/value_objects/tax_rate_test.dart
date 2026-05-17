import 'package:flutter_test/flutter_test.dart';
import 'package:hi_accounting/domain/value_objects/tax_rate.dart';

void main() {
  group('TaxRate.inferFromAmountAndTax', () {
    test('0% / 8% / 10% に一致する税額を解決できる', () {
      expect(TaxRate.inferFromAmountAndTax(1000, 0), TaxRate.zero);
      expect(TaxRate.inferFromAmountAndTax(1000, 80), TaxRate.rate008);
      expect(TaxRate.inferFromAmountAndTax(1000, 100), TaxRate.rate010);
    });

    test('税抜0かつ税額0は0%', () {
      expect(TaxRate.inferFromAmountAndTax(0, 0), TaxRate.zero);
    });

    test('税抜0で税額が正なら例外', () {
      expect(
        () => TaxRate.inferFromAmountAndTax(0, 1),
        throwsArgumentError,
      );
    });

    test('いずれの税率とも一致しない場合は例外', () {
      expect(
        () => TaxRate.inferFromAmountAndTax(1000, 1),
        throwsArgumentError,
      );
    });
  });
}
