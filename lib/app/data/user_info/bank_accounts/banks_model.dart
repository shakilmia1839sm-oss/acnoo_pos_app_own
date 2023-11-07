import 'dart:convert';

class BankListModel {
  bool success;
  Message message;
  Data data;

  BankListModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory BankListModel.fromRawJson(String str) =>
      BankListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BankListModel.fromJson(Map<String, dynamic> json) => BankListModel(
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
  List<Bank> banks;

  Data({
    required this.banks,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        banks: List<Bank>.from(json["banks"].map((x) => Bank.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "banks": List<dynamic>.from(banks.map((x) => x.toJson())),
      };
}

class Bank {
  int id;
  int businessId;
  String name;
  String? holder;
  String? account;
  String type;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int laravelThroughKey;

  Bank({
    required this.id,
    required this.businessId,
    required this.name,
    required this.holder,
    required this.account,
    required this.type,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.laravelThroughKey,
  });

  factory Bank.fromRawJson(String str) => Bank.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Bank.fromJson(Map<String, dynamic> json) => Bank(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        holder: json["holder"],
        account: json["account"],
        type: json["type"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "holder": holder,
        "account": account,
        "type": type,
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
