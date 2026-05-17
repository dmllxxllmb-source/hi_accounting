enum TransactionKind {
  operating,
  settlement,
  adjustmentOperating,
  adjustmentNonOperating;

  bool isIncludedInProfitLoss() {
    switch (this) {
      case TransactionKind.operating:
      case TransactionKind.adjustmentOperating:
        return true;
      case TransactionKind.settlement:
      case TransactionKind.adjustmentNonOperating:
        return false;
    }
  }

  String get displayName {
    switch (this) {
      case TransactionKind.operating:
        return '通常';
      case TransactionKind.settlement:
        return '決済';
      case TransactionKind.adjustmentOperating:
        return '調整（収支）';
      case TransactionKind.adjustmentNonOperating:
        return '調整（非収支）';
    }
  }
}
