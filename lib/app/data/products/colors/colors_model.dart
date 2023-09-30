// To parse this JSON data, do
//
//     final colorsModel = colorsModelFromJson(jsonString);

import 'dart:convert';

ColorsModel colorsModelFromJson(String str) => ColorsModel.fromJson(json.decode(str));

String colorsModelToJson(ColorsModel data) => json.encode(data.toJson());

class ColorsModel {
    Data data;

    ColorsModel({
        required this.data,
    });

    factory ColorsModel.fromJson(Map<String, dynamic> json) => ColorsModel(
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "data": data.toJson(),
    };
}

class Data {
    List<ProductColor> colors;

    Data({
        required this.colors,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        colors: List<ProductColor>.from(json["colors"].map((x) => ProductColor.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "colors": List<dynamic>.from(colors.map((x) => x.toJson())),
    };
}

class ProductColor {
    int id;
    int businessId;
    String name;
    dynamic hexCode;
    int status;
    DateTime createdAt;
    DateTime updatedAt;
    int laravelThroughKey;

    ProductColor({
        required this.id,
        required this.businessId,
        required this.name,
        required this.hexCode,
        required this.status,
        required this.createdAt,
        required this.updatedAt,
        required this.laravelThroughKey,
    });

    factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        hexCode: json["hex_code"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "hex_code": hexCode,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
    };
}
