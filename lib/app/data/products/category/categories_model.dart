// To parse this JSON data, do
//
//     final categoriesModel = categoriesModelFromJson(jsonString);

import 'dart:convert';

CategoriesModel categoriesModelFromJson(String str) =>
    CategoriesModel.fromJson(json.decode(str));

String categoriesModelToJson(CategoriesModel data) =>
    json.encode(data.toJson());

class CategoriesModel {
  Data data;

  CategoriesModel({
    required this.data,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<ProductCategory> productCategories;

  Data({
    required this.productCategories,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productCategories: List<ProductCategory>.from(
            json["product_categories"].map((x) => ProductCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product_categories":
            List<dynamic>.from(productCategories.map((x) => x.toJson())),
      };
}

class ProductCategory {
  int id;
  int businessId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  // int laravelThroughKey;
  // List<dynamic> products;

  ProductCategory({
    required this.id,
    required this.businessId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    // required this.laravelThroughKey,
    // required this.products,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        // laravelThroughKey: json["laravel_through_key"],
        // products: List<dynamic>.from(json["products"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        // "laravel_through_key": laravelThroughKey,
        // "products": List<dynamic>.from(products.map((x) => x)),
      };
}
