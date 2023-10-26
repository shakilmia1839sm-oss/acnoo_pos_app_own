// To parse this JSON data, do
//
//     final installmentTypeModel = installmentTypeModelFromJson(jsonString);

import 'dart:convert';

InstallmentTypeModel installmentTypeModelFromJson(String str) =>
    InstallmentTypeModel.fromJson(json.decode(str));

String installmentTypeModelToJson(InstallmentTypeModel data) =>
    json.encode(data.toJson());

class InstallmentTypeModel {
  Data data;

  InstallmentTypeModel({
    required this.data,
  });

  factory InstallmentTypeModel.fromJson(Map<String, dynamic> json) =>
      InstallmentTypeModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<InstallmentType> installmentTypes;

  Data({
    required this.installmentTypes,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        installmentTypes: List<InstallmentType>.from(
            json["installment_types"].map((x) => InstallmentType.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "installment_types":
            List<dynamic>.from(installmentTypes.map((x) => x.toJson())),
      };
}

class InstallmentType {
  int id;
  String name;
  String note;
  int status;
  DateTime createdAt;
  DateTime updatedAt;

  InstallmentType({
    required this.id,
    required this.name,
    required this.note,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InstallmentType.fromJson(Map<String, dynamic> json) =>
      InstallmentType(
        id: json["id"],
        name: json["name"],
        note: json["note"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "note": note,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
