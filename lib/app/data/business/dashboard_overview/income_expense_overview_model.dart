import 'dart:convert';

class IncomeExpenseOverviewModel {
  bool? success;
  Message? message;
  Data? data;

  IncomeExpenseOverviewModel({this.success, this.message, this.data});

  factory IncomeExpenseOverviewModel.fromRawJson(String str) =>
      IncomeExpenseOverviewModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IncomeExpenseOverviewModel.fromJson(Map<String, dynamic> json) =>
      IncomeExpenseOverviewModel(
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
  num? incomeInfo;
  num? expenseInfo;

  Data({
    this.incomeInfo,
    this.expenseInfo,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        incomeInfo: json["income-info"],
        expenseInfo: json["expense-info"],
      );

  Map<String, dynamic> toJson() => {
        "income-info": incomeInfo,
        "expense-info": expenseInfo,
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
