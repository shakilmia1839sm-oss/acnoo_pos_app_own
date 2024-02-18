class BankListModel {
  bool? success;
  Message? message;
  Data? data;

  BankListModel({
    this.success,
    this.message,
    this.data,
  });

  factory BankListModel.fromJson(Map<String, dynamic> json) => BankListModel(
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
  List<Bank>? banks;

  Data({
    this.banks,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        banks: json["banks"] == null
            ? []
            : List<Bank>.from(json["banks"]!.map((x) => Bank.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "banks": banks == null
            ? []
            : List<dynamic>.from(banks!.map((x) => x.toJson())),
      };
}

class Bank {
  int? id;
  int? businessId;
  String? name;
  String? holder;
  String? account;
  String? type;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Bank({
    this.id,
    this.businessId,
    this.name,
    this.holder,
    this.account,
    this.type,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Bank.fromJson(Map<String, dynamic> json) => Bank(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        holder: json["holder"],
        account: json["account"],
        type: json["type"],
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
        "holder": holder,
        "account": account,
        "type": type,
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
