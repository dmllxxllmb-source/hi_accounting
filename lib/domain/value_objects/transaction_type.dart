enum TransactionType {
  income,
  expense;

  String get displayName {
    switch (this) {
      case TransactionType.income:
        return '収入';
      case TransactionType.expense:
        return '支出';
    }
  }
}
