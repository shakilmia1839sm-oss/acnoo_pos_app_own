import '../products/products_model.dart';

class PurchaseItem {
  String productId;
  String productName;
  Unit? unit;
  int? discountInPercent;
  double? tax;
  String quantity;
  String freeQuantity;
  String purchasePrice;
  String salePrice;
  String wholesalePrice;
  String dealerPrice;
  List<String>? serialNo;
  List<Variation>? variation;

  PurchaseItem({
    required this.productId,
    required this.productName,
    this.unit,
    this.discountInPercent,
    this.tax,
    required this.quantity,
    required this.freeQuantity,
    required this.purchasePrice,
    required this.salePrice,
    required this.wholesalePrice,
    required this.dealerPrice,
    required this.serialNo,
    this.variation,
  });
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
