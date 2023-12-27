// To parse this JSON data, do
//
//     final partiesPostModel = partiesPostModelFromJson(jsonString);

import 'dart:convert';
import 'dart:io';

import 'parties_model.dart';

PartiesPostModel partiesPostModelFromJson(String str) =>
    PartiesPostModel.fromJson(json.decode(str));

String partiesPostModelToJson(PartiesPostModel data) =>
    json.encode(data.toJson());

class PartiesPostModel {
  String? name;
  String? partyType;
  String? phone;
  String? email;
  String? address;
  String? openingBalance;
  String? openingBalanceType;
  String? creditLimit;
  DateTime? date;
  String? nidPassportImage;
  List<Reference?> reference;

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
        reference: List<Reference?>.from(
          json["reference"].map(
            (x) => Reference.fromJson(x),
          ),
        ),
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
            "${date?.day.toString().padLeft(2, '0')}/${date?.month.toString().padLeft(2, '0')}/${date?.year.toString().padLeft(4, '0')}",
        "nid_passport_image": nidPassportImage,
        "reference": reference.map((x) => x?.toJson()).toList(),
      };
}

class AddPartyReferenceModel {
  int? id;
  String name;
  String phone;
  String? email;
  String? address;
  String? nidPassImage;
  File? imageFile;
  bool editing;

  AddPartyReferenceModel({
    this.id,
    required this.name,
    required this.phone,
    this.email,
    this.address,
    this.nidPassImage,
    this.imageFile,
    this.editing = false,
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
