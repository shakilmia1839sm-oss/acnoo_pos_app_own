import 'dart:convert';

class ItemOverviewModel {
  bool? success;
  Message? message;
  Data? data;

  ItemOverviewModel({
    this.success,
    this.message,
    this.data,
  });

  factory ItemOverviewModel.fromRawJson(String str) =>
      ItemOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemOverviewModel.fromJson(Map<String, dynamic> json) =>
      ItemOverviewModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class Data {
  int? productCategory;
  int? product;
  List<ProductInfo>? productInfo;

  Data({
    this.productCategory,
    this.product,
    this.productInfo,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productCategory: json["product-category"],
        product: json["product"],
        productInfo: json["product-info"] == null
            ? []
            : List<ProductInfo>.from(
                json["product-info"]!.map((x) => ProductInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product-category": productCategory,
        "product": product,
        "product-info": productInfo == null
            ? []
            : List<dynamic>.from(productInfo!.map((x) => x.toJson())),
      };
}

class ProductInfo {
  num? totalSalePrice;
  String? totalQuantity;
  int? laravelThroughKey;

  ProductInfo({
    this.totalSalePrice,
    this.totalQuantity,
    this.laravelThroughKey,
  });

  factory ProductInfo.fromRawJson(String str) =>
      ProductInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductInfo.fromJson(Map<String, dynamic> json) => ProductInfo(
        totalSalePrice: json["total_sale_price"],
        totalQuantity: json["total_quantity"],
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "total_sale_price": totalSalePrice,
        "total_quantity": totalQuantity,
        "laravel_through_key": laravelThroughKey,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({
    this.message,
    this.alertType,
  });

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
