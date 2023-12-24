import 'dart:convert';

class UserInfoModel {
  bool? success;
  Message? message;
  Data? data;

  UserInfoModel({
    this.success,
    this.message,
    this.data,
  });

  factory UserInfoModel.fromRawJson(String str) =>
      UserInfoModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserInfoModel.fromJson(Map<String, dynamic> json) => UserInfoModel(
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
  UserInfo? userInfo;

  Data({
    this.userInfo,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        userInfo: json["user_info"] == null
            ? null
            : UserInfo.fromJson(json["user_info"]),
      );

  Map<String, dynamic> toJson() => {
        "user_info": userInfo?.toJson(),
      };
}

class UserInfo {
  int? id;
  String? name;
  String? role;
  String? email;
  String? phone;
  DateTime? dob;
  String? address;
  String? image;
  String? lang;
  int? isOwner;
  int? isAccess;
  int? status;
  DateTime? emailVerifiedAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Business? business;
  Language? language;

  UserInfo({
    this.id,
    this.name,
    this.role,
    this.email,
    this.phone,
    this.dob,
    this.address,
    this.image,
    this.lang,
    this.isOwner,
    this.isAccess,
    this.status,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.business,
    this.language,
  });

  factory UserInfo.fromRawJson(String str) =>
      UserInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        id: json["id"],
        name: json["name"],
        role: json["role"],
        email: json["email"],
        phone: json["phone"],
        dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
        address: json["address"],
        image: json["image"],
        lang: json["lang"],
        isOwner: json["is_owner"],
        isAccess: json["is_access"],
        status: json["status"],
        emailVerifiedAt: json["email_verified_at"] == null
            ? null
            : DateTime.parse(json["email_verified_at"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
        business: json["business"] == null
            ? null
            : Business.fromJson(json["business"]),
        language: json["language"] == null
            ? null
            : Language.fromJson(json["language"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "role": role,
        "email": email,
        "phone": phone,
        "dob":
            "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
        "address": address,
        "image": image,
        "lang": lang,
        "is_owner": isOwner,
        "is_access": isAccess,
        "status": status,
        "email_verified_at": emailVerifiedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "business": business?.toJson(),
        "language": language?.toJson(),
      };
}

class Business {
  int? id;
  int? planId;
  int? userId;
  int? businessCategoryId;
  String? name;
  String? countryCode;
  String? businessAddress;
  num? balance;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  BusinessCategory? businessCategory;
  Plan? plan;

  Business({
    this.id,
    this.planId,
    this.userId,
    this.businessCategoryId,
    this.name,
    this.countryCode,
    this.businessAddress,
    this.balance,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.businessCategory,
    this.plan,
  });

  factory Business.fromRawJson(String str) =>
      Business.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        id: json["id"],
        planId: json["plan_id"],
        userId: json["user_id"],
        businessCategoryId: json["business_category_id"],
        name: json["name"],
        countryCode: json["country_code"],
        businessAddress: json["business_address"],
        balance: json["balance"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        businessCategory: json["business_category"] == null
            ? null
            : BusinessCategory.fromJson(json["business_category"]),
        plan: json["plan"] == null ? null : Plan.fromJson(json["plan"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "plan_id": planId,
        "user_id": userId,
        "business_category_id": businessCategoryId,
        "name": name,
        "country_code": countryCode,
        "business_address": businessAddress,
        "balance": balance,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "business_category": businessCategory?.toJson(),
        "plan": plan?.toJson(),
      };
}

class BusinessCategory {
  int? id;
  String? name;
  String? description;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  BusinessCategory({
    this.id,
    this.name,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessCategory.fromRawJson(String str) =>
      BusinessCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BusinessCategory.fromJson(Map<String, dynamic> json) =>
      BusinessCategory(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Plan {
  int? id;
  int? creatorId;
  String? name;
  String? subtitle;
  String? role;
  num? price;
  num? salesPrice;
  num? discount;
  int? duration;
  String? durationType;
  List<Feature>? features;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Plan({
    this.id,
    this.creatorId,
    this.name,
    this.subtitle,
    this.role,
    this.price,
    this.salesPrice,
    this.discount,
    this.duration,
    this.durationType,
    this.features,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Plan.fromRawJson(String str) => Plan.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
        id: json["id"],
        creatorId: json["creator_id"],
        name: json["name"],
        subtitle: json["subtitle"],
        role: json["role"],
        price: json["price"],
        salesPrice: json["sales_price"],
        discount: json["discount"],
        duration: json["duration"],
        durationType: json["duration_type"],
        features: json["features"] == null
            ? []
            : List<Feature>.from(
                json["features"]!.map((x) => Feature.fromJson(x))),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "creator_id": creatorId,
        "name": name,
        "subtitle": subtitle,
        "role": role,
        "price": price,
        "sales_price": salesPrice,
        "discount": discount,
        "duration": duration,
        "duration_type": durationType,
        "features": features == null
            ? []
            : List<dynamic>.from(features!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Feature {
  String? name;
  String? details;
  int? status;

  Feature({
    this.name,
    this.details,
    this.status,
  });

  factory Feature.fromRawJson(String str) => Feature.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Feature.fromJson(Map<String, dynamic> json) => Feature(
        name: json["name"],
        details: json["details"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "details": details,
        "status": status,
      };
}

class Language {
  String? name;
  String? alias;

  Language({
    this.name,
    this.alias,
  });

  factory Language.fromRawJson(String str) =>
      Language.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Language.fromJson(Map<String, dynamic> json) => Language(
        name: json["name"],
        alias: json["alias"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "alias": alias,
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
