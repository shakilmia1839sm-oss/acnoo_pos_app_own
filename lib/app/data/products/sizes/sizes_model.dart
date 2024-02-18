class SizesModel {
  bool? success;
  Message? message;
  Data? data;

  SizesModel({
    this.success,
    this.message,
    this.data,
  });

  factory SizesModel.fromJson(Map<String, dynamic> json) => SizesModel(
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
  List<ProductSize>? sizes;

  Data({
    this.sizes,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        sizes: json["sizes"] == null
            ? []
            : List<ProductSize>.from(
                json["sizes"]!.map((x) => ProductSize.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "sizes": sizes == null
            ? []
            : List<dynamic>.from(sizes!.map((x) => x.toJson())),
      };
}

class ProductSize {
  int? id;
  int? businessId;
  String? name;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  ProductSize({
    this.id,
    this.businessId,
    this.name,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductSize.fromJson(Map<String, dynamic> json) => ProductSize(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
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
