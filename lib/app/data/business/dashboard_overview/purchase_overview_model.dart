import 'dart:convert';

class PurchaseOverviewModel {
  bool? success;
  Message? message;
  Data? data;

  PurchaseOverviewModel({this.success, this.message, this.data});

  factory PurchaseOverviewModel.fromRawJson(String str) =>
      PurchaseOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurchaseOverviewModel.fromJson(Map<String, dynamic> json) =>
      PurchaseOverviewModel(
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
  List<PurchaseInfo>? purchaseInfo;

  Data({this.purchaseInfo});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchaseInfo: json["purchase-info"] == null
            ? []
            : List<PurchaseInfo>.from(
                json["purchase-info"]!.map((x) => PurchaseInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "purchase-info": purchaseInfo == null
            ? []
            : List<dynamic>.from(purchaseInfo!.map((x) => x.toJson())),
      };
}

class PurchaseInfo {
  num? totalAmount;
  num? paidTotal;
  num? dueTotal;
  int? laravelThroughKey;

  PurchaseInfo({
    this.totalAmount,
    this.paidTotal,
    this.dueTotal,
    this.laravelThroughKey,
  });

  factory PurchaseInfo.fromRawJson(String str) =>
      PurchaseInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurchaseInfo.fromJson(Map<String, dynamic> json) => PurchaseInfo(
        totalAmount: json["total_amount"],
        paidTotal: json["paid_total"],
        dueTotal: json["due_total"],
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "total_amount": totalAmount,
        "paid_total": paidTotal,
        "due_total": dueTotal,
        "laravel_through_key": laravelThroughKey,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({this.message, this.alertType});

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
