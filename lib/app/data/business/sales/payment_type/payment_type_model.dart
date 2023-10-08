// To parse this JSON data, do
//
//     final paymentTypeModel = paymentTypeModelFromJson(jsonString);

import 'dart:convert';

PaymentTypeModel paymentTypeModelFromJson(String str) =>
    PaymentTypeModel.fromJson(json.decode(str));

String paymentTypeModelToJson(PaymentTypeModel data) =>
    json.encode(data.toJson());

class PaymentTypeModel {
  Data data;

  PaymentTypeModel({
    required this.data,
  });

  factory PaymentTypeModel.fromJson(Map<String, dynamic> json) =>
      PaymentTypeModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<PaymentType> paymentTypes;

  Data({
    required this.paymentTypes,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        paymentTypes: List<PaymentType>.from(
            json["payment_types"].map((x) => PaymentType.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "payment_types":
            List<dynamic>.from(paymentTypes.map((x) => x.toJson())),
      };
}

class PaymentType {
  int id;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;

  PaymentType({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentType.fromJson(Map<String, dynamic> json) => PaymentType(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
