// To parse this JSON data, do
//
//     final partiesModel = partiesModelFromJson(jsonString);

import 'dart:convert';

PartiesModel partiesModelFromJson(String str) =>
    PartiesModel.fromJson(json.decode(str));

String partiesModelToJson(PartiesModel data) => json.encode(data.toJson());

class PartiesModel {
  Data data;

  PartiesModel({
    required this.data,
  });

  factory PartiesModel.fromJson(Map<String, dynamic> json) => PartiesModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  Parties parties;

  Data({
    required this.parties,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        parties: Parties.fromJson(json["parties"]),
      );

  Map<String, dynamic> toJson() => {
        "parties": parties.toJson(),
      };
}

class Parties {
  List<Party> data;

  Parties({
    required this.data,
  });

  factory Parties.fromJson(Map<String, dynamic> json) => Parties(
        data: List<Party>.from(json["data"].map((x) => Party.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Party {
  int id;
  int businessId;
  String name;
  String email;
  String phone;
  String partyType;
  String? address;
  int balance;
  int creditLimit;
  BalanceInfo? balanceInfo;
  DateTime? date;
  dynamic image;
  String? nidPassportImage;
  List<Reference>? reference;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int laravelThroughKey;
  int totalAmount;
  int totalPaid;
  int totalDue;

  Party({
    required this.id,
    required this.businessId,
    required this.name,
    required this.email,
    required this.phone,
    required this.partyType,
    required this.address,
    required this.balance,
    required this.creditLimit,
    required this.balanceInfo,
    required this.date,
    required this.image,
    required this.nidPassportImage,
    required this.reference,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.laravelThroughKey,
    required this.totalAmount,
    required this.totalPaid,
    required this.totalDue,
  });

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        partyType: json["party_type"],
        address: json["address"],
        balance: json["balance"],
        creditLimit: json["credit_limit"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        image: json["image"],
        nidPassportImage: json["nid_passport_image"],
        reference: json["reference"] == null
            ? []
            : List<Reference>.from(
                json["reference"]!.map((x) => Reference.fromJson(x))),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        laravelThroughKey: json["laravel_through_key"],
        totalAmount: json["total-amount"],
        totalPaid: json["total-paid"],
        totalDue: json["total-due"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "email": email,
        "phone": phone,
        "party_type": partyType,
        "address": address,
        "balance": balance,
        "credit_limit": creditLimit,
        "balance_info": balanceInfo?.toJson(),
        "date": date?.toIso8601String(),
        "image": image,
        "nid_passport_image": nidPassportImage,
        "reference": reference == null
            ? []
            : List<dynamic>.from(reference!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
      };
}

class BalanceInfo {
  String openingBalance;
  String openingBalanceType;

  BalanceInfo({
    required this.openingBalance,
    required this.openingBalanceType,
  });

  factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
      );

  Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
      };
}

class Reference {
  String name;
  String phone;
  String email;
  String address;
  String? nidPassImage;

  Reference({
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.nidPassImage,
  });

  factory Reference.fromJson(Map<String, dynamic> json) => Reference(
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
