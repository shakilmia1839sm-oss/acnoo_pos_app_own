// To parse this JSON data, do
//
//     final unitsModel = unitsModelFromJson(jsonString);

import 'dart:convert';

UnitsModel unitsModelFromJson(String str) =>
    UnitsModel.fromJson(json.decode(str));

String unitsModelToJson(UnitsModel data) => json.encode(data.toJson());

class UnitsModel {
  Data data;

  UnitsModel({
    required this.data,
  });

  factory UnitsModel.fromJson(Map<String, dynamic> json) => UnitsModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<Unit> unit;

  Data({
    required this.unit,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        unit: List<Unit>.from(json["unit"].map((x) => Unit.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "unit": List<dynamic>.from(unit.map((x) => x.toJson())),
      };
}

class Unit {
  int id;
  int businessId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int laravelThroughKey;

  Unit({
    required this.id,
    required this.businessId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.laravelThroughKey,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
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
