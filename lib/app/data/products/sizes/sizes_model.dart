// To parse this JSON data, do
//
//     final sizesModel = sizesModelFromJson(jsonString);

import 'dart:convert';

SizesModel sizesModelFromJson(String str) => SizesModel.fromJson(json.decode(str));

String sizesModelToJson(SizesModel data) => json.encode(data.toJson());

class SizesModel {
    Data data;

    SizesModel({
        required this.data,
    });

    factory SizesModel.fromJson(Map<String, dynamic> json) => SizesModel(
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "data": data.toJson(),
    };
}

class Data {
    List<ProductSize> sizes;

    Data({
        required this.sizes,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        sizes: List<ProductSize>.from(json["sizes"].map((x) => ProductSize.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "sizes": List<dynamic>.from(sizes.map((x) => x.toJson())),
    };
}

class ProductSize {
    int id;
    int businessId;
    String name;
    int status;
    DateTime createdAt;
    DateTime updatedAt;
    int laravelThroughKey;

    ProductSize({
        required this.id,
        required this.businessId,
        required this.name,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
        required this.laravelThroughKey,
    });

    factory ProductSize.fromJson(Map<String, dynamic> json) => ProductSize(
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
