class WarehouseModel {
  bool? success;
  Message? message;
  Data? data;

  WarehouseModel({
    this.success,
    this.message,
    this.data,
  });

  factory WarehouseModel.fromJson(Map<String, dynamic> json) => WarehouseModel(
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
  List<Warehouse>? warehouse;

  Data({
    this.warehouse,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        warehouse: json["warehouse"] == null
            ? []
            : List<Warehouse>.from(
                json["warehouse"]!.map((x) => Warehouse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "warehouse": warehouse == null
            ? []
            : List<dynamic>.from(warehouse!.map((x) => x.toJson())),
      };
}

class Warehouse {
  int? id;
  int? businessId;
  String? name;
  String? phone;
  String? email;
  String? address;
  String? city;
  String? zipCode;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Warehouse({
    this.id,
    this.businessId,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.city,
    this.zipCode,
    this.status,
    this.createdAt,
    this.updatedAt,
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
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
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
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Message {
  String? message;
  String? alertType;

  Message({
    this.message,
    this.alertType,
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
