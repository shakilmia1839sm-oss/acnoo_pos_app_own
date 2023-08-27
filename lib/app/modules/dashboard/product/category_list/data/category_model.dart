class AcnooCategoryModel {
  final String categoryName;
  final bool hasSize;
  final bool hasColor;
  final bool hasWeight;
  final bool hasCapacity;
  final bool hasType;
  final bool hasWarranty;
  final bool hasModel;
  final bool hasLowStock;
  final bool hasExpireDate;

  AcnooCategoryModel({
    required this.categoryName,
    this.hasSize = false,
    this.hasColor = false,
    this.hasWeight = false,
    this.hasCapacity = false,
    this.hasType = false,
    this.hasWarranty = false,
    this.hasModel = false,
    this.hasLowStock = false,
    this.hasExpireDate = false,
  });
}
