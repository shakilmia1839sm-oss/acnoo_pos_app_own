import 'dart:convert';

class LossProfitOverviewModel {
  bool? success;
  Message? message;
  Data? data;

  LossProfitOverviewModel({this.success, this.message, this.data});

  factory LossProfitOverviewModel.fromRawJson(String str) =>
      LossProfitOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LossProfitOverviewModel.fromJson(Map<String, dynamic> json) =>
      LossProfitOverviewModel(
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
  List<LossProfitInfo>? lossProfitInfo;

  Data({this.lossProfitInfo});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        lossProfitInfo: json["loss-profit-info"] == null
            ? []
            : List<LossProfitInfo>.from(json["loss-profit-info"]!
                .map((x) => LossProfitInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "loss-profit-info": lossProfitInfo == null
            ? []
            : List<dynamic>.from(lossProfitInfo!.map((x) => x.toJson())),
      };
}

class LossProfitInfo {
  num? totalProfit;
  num? totalLoss;

  LossProfitInfo({this.totalProfit, this.totalLoss});

  factory LossProfitInfo.fromRawJson(String str) =>
      LossProfitInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LossProfitInfo.fromJson(Map<String, dynamic> json) => LossProfitInfo(
        totalProfit: json["total_profit"],
        totalLoss: json["total_loss"],
      );

  Map<String, dynamic> toJson() => {
        "total_profit": totalProfit,
        "total_loss": totalLoss,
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
