import 'dart:convert';

class BrandsModel {
  bool? success;
  Message? message;
  Data? data;

  BrandsModel({
    this.success,
    this.message,
    this.data,
  });

  factory BrandsModel.fromRawJson(String str) =>
      BrandsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BrandsModel.fromJson(Map<String, dynamic> json) => BrandsModel(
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
  List<Brand>? brand;

  Data({
    this.brand,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        brand: json["brand"] == null
            ? []
            : List<Brand>.from(json["brand"]!.map((x) => Brand.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "brand": brand == null
            ? []
            : List<dynamic>.from(brand!.map((x) => x.toJson())),
      };
}

class Brand {
  int? id;
  int? businessId;
  String? name;
  dynamic icon;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? laravelThroughKey;
  List<Model>? models;

  Brand({
    this.id,
    this.businessId,
    this.name,
    this.icon,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.laravelThroughKey,
    this.models,
  });

  factory Brand.fromRawJson(String str) => Brand.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        icon: json["icon"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
        models: json["models"] == null
            ? []
            : List<Model>.from(json["models"]!.map((x) => Model.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "icon": icon,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
        "models": models == null
            ? []
            : List<dynamic>.from(models!.map((x) => x.toJson())),
      };
}

class Model {
  int? id;
  int? brandId;
  String? name;

  Model({
    this.id,
    this.brandId,
    this.name,
  });

  factory Model.fromRawJson(String str) => Model.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Model.fromJson(Map<String, dynamic> json) => Model(
        id: json["id"],
        brandId: json["brand_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "brand_id": brandId,
        "name": name,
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
