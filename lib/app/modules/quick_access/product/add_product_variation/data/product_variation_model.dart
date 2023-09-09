class ProductVariationModel {
  final String productName;
  final bool hasSize;
  final bool hasColor;
  final bool hasWeight;
  final bool hasCapacity;
  final bool hasType;
  final bool hasWarranty;
  final bool hasModel;
  final bool hasBrand;
  final bool hasLowStock;
  final bool hasExpireDate;

  ProductVariationModel({
    required this.productName,
    this.hasSize = false,
    this.hasColor = false,
    this.hasWeight = false,
    this.hasCapacity = false,
    this.hasType = false,
    this.hasWarranty = false,
    this.hasModel = false,
    this.hasBrand = false,
    this.hasLowStock = false,
    this.hasExpireDate = false,
  });

  factory ProductVariationModel.fromJson(Map<String, dynamic> json) {
    return ProductVariationModel(
      productName: json['productName'],
      hasSize: json['hasSize'] ?? false,
      hasColor: json['hasColor'] ?? false,
      hasWeight: json['hasWeight'] ?? false,
      hasCapacity: json['hasCapacity'] ?? false,
      hasType: json['hasType'] ?? false,
      hasWarranty: json['hasWarranty'] ?? false,
      hasModel: json['hasModel'] ?? false,
      hasBrand: json['hasBrand'] ?? false,
      hasLowStock: json['hasLowStock'] ?? false,
      hasExpireDate: json['hasExpireDate'] ?? false,
    );
  }
}
