enum AccountsPayableStatus {
  unpaid,
  paid;

  String get displayName {
    switch (this) {
      case AccountsPayableStatus.unpaid:
        return '未払い';
      case AccountsPayableStatus.paid:
        return '支払済み';
    }
  }
}
