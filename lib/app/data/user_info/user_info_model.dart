import 'dart:convert';

class UserInfo {
  UserInfoClass userInfo;

  UserInfo({required this.userInfo});

  factory UserInfo.fromRawJson(String str) =>
      UserInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
        userInfo: UserInfoClass.fromJson(json["user_info"]),
      );

  Map<String, dynamic> toJson() => {
        "user_info": userInfo.toJson(),
      };
}

class UserInfoClass {
  int id;
  String name;
  String email;
  String phone;
  dynamic gender;
  dynamic emailVerifiedAt;
  String userType;
  int userTypeId;
  dynamic address;
  dynamic countryId;
  String image;
  String lang;
  int isOwner;
  int isAccess;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  Business business;

  UserInfoClass({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.emailVerifiedAt,
    required this.userType,
    required this.userTypeId,
    required this.address,
    required this.countryId,
    required this.image,
    required this.lang,
    required this.isOwner,
    required this.isAccess,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.business,
  });

  factory UserInfoClass.fromRawJson(String str) =>
      UserInfoClass.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserInfoClass.fromJson(Map<String, dynamic> json) => UserInfoClass(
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
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        business: Business.fromJson(json["business"]),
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
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
        "business": business.toJson(),
      };
}

class Business {
  int id;
  int userId;
  int businessCategoryId;
  String name;
  dynamic businessAddress;
  int balance;
  int status;
  DateTime createdAt;
  DateTime updatedAt;

  Business({
    required this.id,
    required this.userId,
    required this.businessCategoryId,
    required this.name,
    required this.businessAddress,
    required this.balance,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Business.fromRawJson(String str) =>
      Business.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        id: json["id"],
        userId: json["user_id"],
        businessCategoryId: json["business_category_id"],
        name: json["name"],
        businessAddress: json["business_address"],
        balance: json["balance"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "business_category_id": businessCategoryId,
        "name": name,
        "business_address": businessAddress,
        "balance": balance,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
