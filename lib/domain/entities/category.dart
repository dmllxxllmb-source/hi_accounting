import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

class Category {
  final String id;
  final String name;
  final TransactionType type;
  final bool isDeductible;
  final double deductibleRate;
  final int sortOrder;

  Category({
    String? id,
    required this.name,
    required this.type,
    required this.isDeductible,
    required this.deductibleRate,
    required this.sortOrder,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        assert(
            (!isDeductible && deductibleRate == 0.0) ||
                (isDeductible && deductibleRate > 0.0 && deductibleRate <= 1.0),
            'Invalid deductible rate configuration');

  Category copyWith({
    String? id,
    String? name,
    TransactionType? type,
    bool? isDeductible,
    double? deductibleRate,
    int? sortOrder,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isDeductible: isDeductible ?? this.isDeductible,
      deductibleRate: deductibleRate ?? this.deductibleRate,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  double get effectiveDeductibleRate {
    return isDeductible ? deductibleRate : 0.0;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category &&
        other.id == id &&
        other.name == name &&
        other.type == type &&
        other.isDeductible == isDeductible &&
        other.deductibleRate == deductibleRate &&
        other.sortOrder == sortOrder;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      type,
      isDeductible,
      deductibleRate,
      sortOrder,
    );
  }
}
