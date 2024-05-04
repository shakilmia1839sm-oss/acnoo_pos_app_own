import 'products_model.dart' as pm;

class TransactionableProduct {
  String productId;
  String productName;
  int? warehouseId;
  String? warehouseName;
  pm.Brand? unit;
  num? discount;
  num? discountInPercent;
  bool? isPercentDiscount;
  double? tax;
  int? productQuantity;
  int? productFreeQuantity;
  num quantity;
  num freeQuantity;
  num purchasePrice;
  num salePrice;
  num? unitPrice;
  num wholesalePrice;
  num dealerPrice;
  TransactionableProductType? productType;
  String? stockCode;
  List<String>? serialNo;
  List<String>? selectedSerialNo;
  List<String>? freeSerialNo;
  List<String>? selectedfreeSerialNo;
  int? variationId;
  List<pm.CustomVariation>? variation;

  TransactionableProduct({
    required this.productId,
    required this.productName,
    this.warehouseId,
    this.warehouseName,
    this.unit,
    this.discount,
    this.discountInPercent,
    this.isPercentDiscount,
    this.tax,
    required this.quantity,
    required this.freeQuantity,
    this.productQuantity,
    this.productFreeQuantity,
    required this.purchasePrice,
    this.unitPrice,
    required this.salePrice,
    required this.wholesalePrice,
    required this.dealerPrice,
    this.productType,
    this.stockCode,
    required this.serialNo,
    this.selectedSerialNo,
    this.freeSerialNo,
    this.selectedfreeSerialNo,
    this.variationId,
    this.variation,
  });

  TransactionableProduct copyWith({
    String? productId,
    String? productName,
    int? warehouseId,
    String? warehouseName,
    pm.Brand? unit,
    num? discount,
    num? discountInPercent,
    bool? isPercentDiscount,
    double? tax,
    int? productQuantity,
    int? productFreeQuantity,
    num? quantity,
    num? freeQuantity,
    num? purchasePrice,
    num? salePrice,
    num? wholesalePrice,
    num? dealerPrice,
    TransactionableProductType? productType,
    String? stockCode,
    List<String>? serialNo,
    List<String>? selectedSerialNo,
    List<String>? freeSerialNo,
    List<String>? selectedfreeSerialNo,
    int? variationId,
    List<pm.CustomVariation>? variation,
  }) =>
      TransactionableProduct(
        productId: productId ?? this.productId,
        productName: productName ?? this.productName,
        warehouseId: warehouseId,
        warehouseName: warehouseName,
        unit: unit ?? this.unit,
        discount: discount ?? this.discount,
        discountInPercent: discountInPercent ?? this.discountInPercent,
        isPercentDiscount: isPercentDiscount ?? this.isPercentDiscount,
        tax: tax ?? this.tax,
        quantity: quantity ?? this.quantity,
        freeQuantity: freeQuantity ?? this.freeQuantity,
        productQuantity: productQuantity ?? this.productQuantity,
        productFreeQuantity: productFreeQuantity ?? this.productFreeQuantity,
        purchasePrice: purchasePrice ?? this.purchasePrice,
        salePrice: salePrice ?? this.salePrice,
        unitPrice: this.unitPrice,
        wholesalePrice: wholesalePrice ?? this.wholesalePrice,
        dealerPrice: dealerPrice ?? this.dealerPrice,
        productType: productType ?? this.productType,
        stockCode: stockCode ?? this.stockCode,
        serialNo: serialNo ?? this.serialNo,
        selectedSerialNo: selectedSerialNo ?? this.selectedSerialNo,
        freeSerialNo: freeSerialNo ?? this.freeSerialNo,
        selectedfreeSerialNo: selectedfreeSerialNo ?? this.freeSerialNo,
        variationId: variationId ?? this.variationId,
        variation: variation ?? this.variation,
      );

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'productName': productName,
        'warehouseId': warehouseId,
        'warehouseName': warehouseName,
        'unit': unit?.toJson(),
        'discount': discount,
        'discountInPercent': discountInPercent,
        'isPercentDiscount': isPercentDiscount,
        'tax': tax,
        'quantity': quantity,
        'freeQuantity': freeQuantity,
        'productQuantity': productQuantity,
        'productFreeQuantity': productFreeQuantity,
        'purchasePrice': purchasePrice,
        'salePrice': salePrice,
        'unitPrice': unitPrice,
        'wholesalePrice': wholesalePrice,
        'dealerPrice': dealerPrice,
        'productType': productType?.toString(),
        'stockCode': stockCode,
        'serialNo': serialNo,
        'selectedSerialNo': selectedSerialNo,
        'freeSerialNo': freeSerialNo,
        'selectedfreeSerialNo': selectedfreeSerialNo,
        'variationId': variationId,
        'variation': variation?.map((v) => v.toJson()).toList(),
      };
}

enum TransactionableProductType { STANDARD, VARIATION }
