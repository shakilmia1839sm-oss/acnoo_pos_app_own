import 'dart:convert';

class PartiesModel {
  bool? success;
  Message? message;
  Data? data;

  PartiesModel({this.success, this.message, this.data});

  factory PartiesModel.fromJson(Map<String, dynamic> json) => PartiesModel(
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
  Parties? parties;

  Data({this.parties});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        parties:
            json["parties"] == null ? null : Parties.fromJson(json["parties"]),
      );

  Map<String, dynamic> toJson() => {
        "parties": parties?.toJson(),
      };
}

class Parties {
  int? currentPage;
  List<Party>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Parties({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Parties.fromJson(Map<String, dynamic> json) => Parties(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Party>.from(json["data"]!.map((x) => Party.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class Party {
  int? id;
  int? datumBusinessId;
  String? name;
  String? email;
  String? phone;
  String? partyType;
  String? address;
  num? balance;
  num? closingBalance;
  num? creditLimit;
  BalanceInfo? balanceInfo;
  DateTime? date;
  String? image;
  String? nidPassportImage;
  List<Reference>? reference;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? openingBalance;
  String? openingBalanceType;
  String? nidPassportImagePath;
  String? businessName;
  int? businessId;
  int? businessBusinessCategoryId;
  String? businessCategoryName;
  int? businessCategoryId;
  bool? hasTransaction;
  num? partyGrandTotal;
  num? partyPaidAmount;
  num? partyDueTotal;

  Party({
    this.id,
    this.datumBusinessId,
    this.name,
    this.email,
    this.phone,
    this.partyType,
    this.address,
    this.balance,
    this.closingBalance,
    this.creditLimit,
    this.balanceInfo,
    this.date,
    this.image,
    this.nidPassportImage,
    this.reference,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.openingBalance,
    this.openingBalanceType,
    this.nidPassportImagePath,
    this.businessName,
    this.businessId,
    this.businessBusinessCategoryId,
    this.businessCategoryName,
    this.businessCategoryId,
    this.hasTransaction,
    this.partyGrandTotal,
    this.partyPaidAmount,
    this.partyDueTotal,
  });

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        datumBusinessId: json["business_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        partyType: json["party_type"],
        address: json["address"],
        balance: json["balance"],
        closingBalance: json["closing_balance"],
        creditLimit: json["credit_limit"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(jsonDecode(json["balance_info"])),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        image: json["image"],
        nidPassportImage: json["nid_passport_image"],
        reference: json["reference"] == null
            ? []
            : List<Reference>.from(jsonDecode(json["reference"])!
                .map((x) => Reference.fromJson(x))),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
        nidPassportImagePath: json["nid_passport_image_path"],
        businessName: json["business.name"],
        businessId: json["business.id"],
        businessBusinessCategoryId: json["business.business_category_id"],
        businessCategoryName: json["business_category.name"],
        businessCategoryId: json["business_category.id"],
        hasTransaction:
            !(json["is_transaction"] == null || json["is_transaction"] == 0),
        partyGrandTotal: json["party_grand_total"],
        partyPaidAmount: json["party_paid_amount"],
        partyDueTotal: json["party_due_total"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": datumBusinessId,
        "name": name,
        "email": email,
        "phone": phone,
        "party_type": partyType,
        "address": address,
        "balance": balance,
        "closing_balance": closingBalance,
        "credit_limit": creditLimit,
        "balance_info": balanceInfo?.toJson(),
        "date": date?.toIso8601String(),
        "image": image,
        "nid_passport_image": nidPassportImage,
        "reference": reference == null
            ? []
            : List<dynamic>.from(reference!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
        "nid_passport_image_path": nidPassportImagePath,
        "business.name": businessName,
        "business.id": businessId,
        "business.business_category_id": businessBusinessCategoryId,
        "business_category.name": businessCategoryName,
        "business_category.id": businessCategoryId,
        "has_transaction": hasTransaction,
      };
}

class BalanceInfo {
  String? openingBalance;
  String? openingBalanceType;

  BalanceInfo({this.openingBalance, this.openingBalanceType});

  factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"].toString(),
        openingBalanceType: json["opening_balance_type"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
      };
}

class Reference {
  String? name;
  String? phone;
  String? email;
  String? address;
  String? nidPassImage;

  Reference({
    this.name,
    this.phone,
    this.email,
    this.address,
    this.nidPassImage,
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

class Link {
  String? url;
  String? label;
  bool? active;

  Link({this.url, this.label, this.active});

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({this.message, this.alertType});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
