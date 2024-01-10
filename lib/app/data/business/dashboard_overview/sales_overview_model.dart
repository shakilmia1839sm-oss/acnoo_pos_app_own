import 'dart:convert';

class SalesOverviewModel {
  bool? success;
  Message? message;
  Data? data;

  SalesOverviewModel({this.success, this.message, this.data});

  factory SalesOverviewModel.fromRawJson(String str) =>
      SalesOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SalesOverviewModel.fromJson(Map<String, dynamic> json) =>
      SalesOverviewModel(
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
  List<SaleInfo>? saleInfo;

  Data({this.saleInfo});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        saleInfo: json["sale-info"] == null
            ? []
            : List<SaleInfo>.from(
                json["sale-info"]!.map((x) => SaleInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "sale-info": saleInfo == null
            ? []
            : List<dynamic>.from(saleInfo!.map((x) => x.toJson())),
      };
}

class SaleInfo {
  num? grandTotal;
  num? paidTotal;
  num? dueTotal;
  int? laravelThroughKey;

  SaleInfo({
    this.grandTotal,
    this.paidTotal,
    this.dueTotal,
    this.laravelThroughKey,
  });

  factory SaleInfo.fromRawJson(String str) =>
      SaleInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaleInfo.fromJson(Map<String, dynamic> json) => SaleInfo(
        grandTotal: json["grand_total"]?.toDouble(),
        paidTotal: json["paid_total"],
        dueTotal: json["due_total"]?.toDouble(),
        laravelThroughKey: json["laravel_through_key"],
      );

  Map<String, dynamic> toJson() => {
        "grand_total": grandTotal,
        "paid_total": paidTotal,
        "due_total": dueTotal,
        "laravel_through_key": laravelThroughKey,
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
