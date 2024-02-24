class ColorsModel {
  bool? success;
  Message? message;
  Data? data;

  ColorsModel({
    this.success,
    this.message,
    this.data,
  });

  factory ColorsModel.fromJson(Map<String, dynamic> json) => ColorsModel(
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
  List<ProductColor>? colors;

  Data({
    this.colors,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        colors: json["colors"] == null
            ? []
            : List<ProductColor>.from(
                json["colors"]!.map((x) => ProductColor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "colors": colors == null
            ? []
            : List<dynamic>.from(colors!.map((x) => x.toJson())),
      };
}

class ProductColor {
  int? id;
  int? businessId;
  String? name;
  String? hexCode;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  ProductColor({
    this.id,
    this.businessId,
    this.name,
    this.hexCode,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductColor.fromJson(Map<String, dynamic> json) => ProductColor(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        hexCode: json["hex_code"],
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
        "hex_code": hexCode,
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
