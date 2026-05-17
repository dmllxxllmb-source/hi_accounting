import '../../domain/entities/category.dart';
import '../../domain/value_objects/transaction_type.dart';
import '../datasources/app_database.dart';

class CategoryMapper {
  static Category fromData(CategoryData data) {
    return Category(
      id: data.id,
      name: data.name,
      type: TransactionType.values.firstWhere(
        (e) => e.name == data.type,
        orElse: () => throw ArgumentError('Unknown transaction type: ${data.type}'),
      ),
      isDeductible: data.isDeductible,
      deductibleRate: data.deductibleRate,
      sortOrder: data.sortOrder,
    );
  }

  static CategoryData toData(Category category) {
    return CategoryData(
      id: category.id,
      name: category.name,
      type: category.type.name,
      isDeductible: category.isDeductible,
      deductibleRate: category.deductibleRate,
      sortOrder: category.sortOrder,
    );
  }

  static List<Category> fromDataList(List<CategoryData> dataList) {
    return dataList.map(fromData).toList();
  }

  static List<CategoryData> toDataList(List<Category> categories) {
    return categories.map(toData).toList();
  }
}
