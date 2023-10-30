// To parse this JSON data, do
//
//     final warehouseModel = warehouseModelFromJson(jsonString);

import 'dart:convert';

WarehouseModel warehouseModelFromJson(String str) =>
    WarehouseModel.fromJson(json.decode(str));

String warehouseModelToJson(WarehouseModel data) => json.encode(data.toJson());

class WarehouseModel {
  bool success;
  Message message;
  Data data;

  WarehouseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory WarehouseModel.fromJson(Map<String, dynamic> json) => WarehouseModel(
        success: json["success"],
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message.toJson(),
        "data": data.toJson(),
      };
}

class Data {
  List<Warehouse> warehouse;

  Data({
    required this.warehouse,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        warehouse: List<Warehouse>.from(
            json["warehouse"].map((x) => Warehouse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "warehouse": List<dynamic>.from(warehouse.map((x) => x.toJson())),
      };
}

class Warehouse {
  int id;
  int businessId;
  String name;
  String? phone;
  String? email;
  String? address;
  String? city;
  String? zipCode;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int laravelThroughKey;

  Warehouse({
    required this.id,
    required this.businessId,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.city,
    required this.zipCode,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.laravelThroughKey,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) => Warehouse(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        city: json["city"],
        zipCode: json["zip_code"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "city": city,
        "zip_code": zipCode,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
      };
}

class Message {
  String message;
  String alertType;

  Message({
    required this.message,
    required this.alertType,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
