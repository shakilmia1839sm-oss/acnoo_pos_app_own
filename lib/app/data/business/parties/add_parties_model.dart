// To parse this JSON data, do
//
//     final partiesPostModel = partiesPostModelFromJson(jsonString);

import 'dart:convert';

PartiesPostModel partiesPostModelFromJson(String str) =>
    PartiesPostModel.fromJson(json.decode(str));

String partiesPostModelToJson(PartiesPostModel data) =>
    json.encode(data.toJson());

class PartiesPostModel {
  String name;
  String partyType;
  String phone;
  String email;
  String address;
  String openingBalance;
  String openingBalanceType;
  String creditLimit;
  DateTime date;
  String nidPassportImage;
  List<AddPartyReferenceModel> reference;

  PartiesPostModel({
    required this.name,
    required this.partyType,
    required this.phone,
    required this.email,
    required this.address,
    required this.openingBalance,
    required this.openingBalanceType,
    required this.creditLimit,
    required this.date,
    required this.nidPassportImage,
    required this.reference,
  });

  factory PartiesPostModel.fromJson(Map<String, dynamic> json) =>
      PartiesPostModel(
        name: json["name"],
        partyType: json["party_type"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
        creditLimit: json["credit_limit"],
        date: DateTime.parse(json["date"]),
        nidPassportImage: json["nid_passport_image"],
        reference: List<AddPartyReferenceModel>.from(
            json["reference"].map((x) => AddPartyReferenceModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "party_type": partyType,
        "phone": phone,
        "email": email,
        "address": address,
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
        "credit_limit": creditLimit,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "nid_passport_image": nidPassportImage,
        "reference": List<dynamic>.from(reference.map((x) => x.toJson())),
      };
}

class AddPartyReferenceModel {
  String name;
  String phone;
  String? email;
  String? address;
  String? nidPassImage;

  AddPartyReferenceModel({
    required this.name,
    required this.phone,
    this.email,
    this.address,
    this.nidPassImage,
  });

  factory AddPartyReferenceModel.fromJson(Map<String, dynamic> json) =>
      AddPartyReferenceModel(
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        nidPassImage: json["nid_pass_image"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "nid_pass_image": nidPassImage,
      };
}
