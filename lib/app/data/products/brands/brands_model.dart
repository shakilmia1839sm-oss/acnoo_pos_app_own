// To parse this JSON data, do
//
//     final brandsModel = brandsModelFromJson(jsonString);

import 'dart:convert';

BrandsModel brandsModelFromJson(String str) =>
    BrandsModel.fromJson(json.decode(str));

String brandsModelToJson(BrandsModel data) => json.encode(data.toJson());

class BrandsModel {
  Data data;

  BrandsModel({
    required this.data,
  });

  factory BrandsModel.fromJson(Map<String, dynamic> json) => BrandsModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<Brand> brand;

  Data({
    required this.brand,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        brand: List<Brand>.from(json["brand"].map((x) => Brand.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "brand": List<dynamic>.from(brand.map((x) => x.toJson())),
      };
}

class Brand {
  int id;
  int businessId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int laravelThroughKey;

  Brand({
    required this.id,
    required this.businessId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.laravelThroughKey,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
      };
}
