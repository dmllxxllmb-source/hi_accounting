import 'package:hi_accounting/domain/value_objects/transaction_type.dart';

class AddCategoryInput {
  final String name;
  final TransactionType type;
  final bool isDeductible;
  final double deductibleRate;

  const AddCategoryInput({
    required this.name,
    required this.type,
    required this.isDeductible,
    required this.deductibleRate,
  });
}

class EditCategoryInput {
  final String? name;
  final bool? isDeductible;
  final double? deductibleRate;

  const EditCategoryInput({
    this.name,
    this.isDeductible,
    this.deductibleRate,
  });
}
