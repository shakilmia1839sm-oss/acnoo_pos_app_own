// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  Data? data;

  UserModel({
    this.data,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
      };
}

class Data {
  UserInfo? userInfo;

  Data({
    this.userInfo,
  });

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
  String? email;
  String? phone;
  dynamic gender;
  dynamic emailVerifiedAt;
  String? userType;
  int? userTypeId;
  dynamic address;
  dynamic countryId;
  String? image;
  String? lang;
  int? isOwner;
  int? isAccess;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  Business? business;

  UserInfo({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.gender,
    this.emailVerifiedAt,
    this.userType,
    this.userTypeId,
    this.address,
    this.countryId,
    this.image,
    this.lang,
    this.isOwner,
    this.isAccess,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.business,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        gender: json["gender"],
        emailVerifiedAt: json["email_verified_at"],
        userType: json["user_type"],
        userTypeId: json["user_type_id"],
        address: json["address"],
        countryId: json["country_id"],
        image: json["image"],
        lang: json["lang"],
        isOwner: json["is_owner"],
        isAccess: json["is_access"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        business: json["business"] == null
            ? null
            : Business.fromJson(json["business"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "gender": gender,
        "email_verified_at": emailVerifiedAt,
        "user_type": userType,
        "user_type_id": userTypeId,
        "address": address,
        "country_id": countryId,
        "image": image,
        "lang": lang,
        "is_owner": isOwner,
        "is_access": isAccess,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "business": business?.toJson(),
      };
}

class Business {
  int? id;
  int? userId;
  int? businessCategoryId;
  String? name;
  dynamic businessAddress;
  int? balance;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  BusinessCategory? businessCategory;

  Business({
    this.id,
    this.userId,
    this.businessCategoryId,
    this.name,
    this.businessAddress,
    this.balance,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.businessCategory,
  });

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        id: json["id"],
        userId: json["user_id"],
        businessCategoryId: json["business_category_id"],
        name: json["name"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "business_category_id": businessCategoryId,
        "name": name,
        "business_address": businessAddress,
        "balance": balance,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "business_category": businessCategory?.toJson(),
      };
}

class BusinessCategory {
  int? id;
  String? name;
  int? status;
  dynamic createdAt;
  dynamic updatedAt;

  BusinessCategory({
    this.id,
    this.name,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessCategory.fromJson(Map<String, dynamic> json) =>
      BusinessCategory(
        id: json["id"],
        name: json["name"],
        status: json["status"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
