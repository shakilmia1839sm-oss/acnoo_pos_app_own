import 'products_model.dart';

class TransactionableProduct {
  String productId;
  String productName;
  Unit? unit;
  num? discount;
  num? discountInPercent;
  bool? isPercentDiscount;
  double? tax;
  num quantity;
  num freeQuantity;
  num purchasePrice;
  num salePrice;
  num wholesalePrice;
  num dealerPrice;
  List<String>? serialNo;
  List<String>? selectedSerialNo;

  List<Variation>? variation;

  TransactionableProduct({
    required this.productId,
    required this.productName,
    this.unit,
    this.discount,
    this.discountInPercent,
    this.isPercentDiscount,
    this.tax,
    required this.quantity,
    required this.freeQuantity,
    required this.purchasePrice,
    required this.salePrice,
    required this.wholesalePrice,
    required this.dealerPrice,
    required this.serialNo,
    this.selectedSerialNo,
    this.variation,
  });

  TransactionableProduct copyWith({
    String? productId,
    String? productName,
    Unit? unit,
    num? discount,
    num? discountInPercent,
    bool? isPercentDiscount,
    double? tax,
    num? quantity,
    num? freeQuantity,
    num? purchasePrice,
    num? salePrice,
    num? wholesalePrice,
    num? dealerPrice,
    List<String>? serialNo,
    List<String>? selectedSerialNo,
    List<Variation>? variation,
  }) {
    return TransactionableProduct(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      unit: unit ?? this.unit,
      discount: discount ?? this.discount,
      discountInPercent: discountInPercent ?? this.discountInPercent,
      isPercentDiscount: isPercentDiscount ?? this.isPercentDiscount,
      tax: tax ?? this.tax,
      quantity: quantity ?? this.quantity,
      freeQuantity: freeQuantity ?? this.freeQuantity,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      salePrice: salePrice ?? this.salePrice,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      dealerPrice: dealerPrice ?? this.dealerPrice,
      serialNo: serialNo ?? this.serialNo,
      selectedSerialNo: selectedSerialNo ?? this.selectedSerialNo,
      variation: variation ?? this.variation,
    );
  }
}

class Variation {
  String colorId;
  String sizeId;
  String quantity;

  Variation({
    required this.colorId,
    required this.sizeId,
    required this.quantity,
  });
}
