// To parse this JSON data, do
//
//     final installmentDaysModel = installmentDaysModelFromJson(jsonString);

import 'dart:convert';

InstallmentDaysModel installmentDaysModelFromJson(String str) =>
    InstallmentDaysModel.fromJson(json.decode(str));

String installmentDaysModelToJson(InstallmentDaysModel data) =>
    json.encode(data.toJson());

class InstallmentDaysModel {
  Data data;

  InstallmentDaysModel({
    required this.data,
  });

  factory InstallmentDaysModel.fromJson(Map<String, dynamic> json) =>
      InstallmentDaysModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<Day> days;

  Data({
    required this.days,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        days: List<Day>.from(json["days"].map((x) => Day.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "days": List<dynamic>.from(days.map((x) => x.toJson())),
      };
}

class Day {
  int id;
  String name;
  String shortName;
  int isoNum;
  int numericNum;
  int status;
  DateTime createdAt;
  DateTime updatedAt;

  Day({
    required this.id,
    required this.name,
    required this.shortName,
    required this.isoNum,
    required this.numericNum,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Day.fromJson(Map<String, dynamic> json) => Day(
        id: json["id"],
        name: json["name"],
        shortName: json["short_name"],
        isoNum: json["iso_num"],
        numericNum: json["numeric_num"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "short_name": shortName,
        "iso_num": isoNum,
        "numeric_num": numericNum,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
