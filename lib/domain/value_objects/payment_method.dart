enum PaymentMethod {
  cash,
  bankTransfer,
  creditCard,
  other;

  bool isIncomeAllowed() {
    switch (this) {
      case PaymentMethod.cash:
      case PaymentMethod.bankTransfer:
      case PaymentMethod.other:
        return true;
      case PaymentMethod.creditCard:
        return false;
    }
  }

  bool isExpenseAllowed() {
    return true; // All methods allow expenses
  }

  bool requiresAccountsPayable() {
    switch (this) {
      case PaymentMethod.bankTransfer:
      case PaymentMethod.creditCard:
        return true;
      case PaymentMethod.cash:
      case PaymentMethod.other:
        return false;
    }
  }

  String get displayName {
    switch (this) {
      case PaymentMethod.cash:
        return '現金';
      case PaymentMethod.bankTransfer:
        return '銀行振込';
      case PaymentMethod.creditCard:
        return 'クレジットカード';
      case PaymentMethod.other:
        return 'その他';
    }
  }
}
