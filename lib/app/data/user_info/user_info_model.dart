class UserModel {
  bool? success;
  Message? message;
  Data? data;

  UserModel({this.success, this.message, this.data});

  UserModel.fromJson(Map<String, dynamic> json) {
    if (json["success"] is bool) {
      success = json["success"];
    }
    if (json["message"] is Map) {
      message =
          json["message"] == null ? null : Message.fromJson(json["message"]);
    }
    if (json["data"] is Map) {
      data = json["data"] == null ? null : Data.fromJson(json["data"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    if (message != null) {
      _data["message"] = message?.toJson();
    }
    if (data != null) {
      _data["data"] = data?.toJson();
    }
    return _data;
  }
}

class Data {
  UserInfo? userInfo;

  Data({this.userInfo});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["user_info"] is Map) {
      userInfo = json["user_info"] == null
          ? null
          : UserInfo.fromJson(json["user_info"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (userInfo != null) {
      _data["user_info"] = userInfo?.toJson();
    }
    return _data;
  }
}

class UserInfo {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? gender;
  String? emailVerifiedAt;
  String? userType;
  int? userTypeId;
  String? address;
  int? countryId;
  String? image;
  String? lang;
  int? isOwner;
  int? isAccess;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Business? business;

  UserInfo(
      {this.id,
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
      this.business});

  UserInfo.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["phone"] is String) {
      phone = json["phone"];
    }
    if (json["gender"] is String) {
      gender = json["gender"];
    }
    if (json["email_verified_at"] is String) {
      emailVerifiedAt = json["email_verified_at"];
    }
    if (json["user_type"] is String) {
      userType = json["user_type"];
    }
    if (json["user_type_id"] is num) {
      userTypeId = (json["user_type_id"] as num).toInt();
    }
    if (json["address"] is String) {
      address = json["address"];
    }
    if (json["country_id"] is num) {
      countryId = (json["country_id"] as num).toInt();
    }
    if (json["image"] is String) {
      image = json["image"];
    }
    if (json["lang"] is String) {
      lang = json["lang"];
    }
    if (json["is_owner"] is num) {
      isOwner = (json["is_owner"] as num).toInt();
    }
    if (json["is_access"] is num) {
      isAccess = (json["is_access"] as num).toInt();
    }
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["deleted_at"] is String) {
      deletedAt = json["deleted_at"];
    }
    if (json["business"] is Map) {
      business =
          json["business"] == null ? null : Business.fromJson(json["business"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["email"] = email;
    _data["phone"] = phone;
    _data["gender"] = gender;
    _data["email_verified_at"] = emailVerifiedAt;
    _data["user_type"] = userType;
    _data["user_type_id"] = userTypeId;
    _data["address"] = address;
    _data["country_id"] = countryId;
    _data["image"] = image;
    _data["lang"] = lang;
    _data["is_owner"] = isOwner;
    _data["is_access"] = isAccess;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["deleted_at"] = deletedAt;
    if (business != null) {
      _data["business"] = business?.toJson();
    }
    return _data;
  }
}

class Business {
  int? id;
  int? userId;
  int? businessCategoryId;
  String? name;
  String? businessAddress;
  int? balance;
  int? status;
  String? createdAt;
  String? updatedAt;
  BusinessCategory? businessCategory;

  Business(
      {this.id,
      this.userId,
      this.businessCategoryId,
      this.name,
      this.businessAddress,
      this.balance,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.businessCategory});

  Business.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["user_id"] is num) {
      userId = (json["user_id"] as num).toInt();
    }
    if (json["business_category_id"] is num) {
      businessCategoryId = (json["business_category_id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["business_address"] is String) {
      businessAddress = json["business_address"];
    }
    if (json["balance"] is num) {
      balance = (json["balance"] as num).toInt();
    }
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["business_category"] is Map) {
      businessCategory = json["business_category"] == null
          ? null
          : BusinessCategory.fromJson(json["business_category"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["user_id"] = userId;
    _data["business_category_id"] = businessCategoryId;
    _data["name"] = name;
    _data["business_address"] = businessAddress;
    _data["balance"] = balance;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if (businessCategory != null) {
      _data["business_category"] = businessCategory?.toJson();
    }
    return _data;
  }
}

class BusinessCategory {
  int? id;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;

  BusinessCategory(
      {this.id, this.name, this.status, this.createdAt, this.updatedAt});

  BusinessCategory.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}

class Message {
  String? message;
  String? alertType;

  Message({this.message, this.alertType});

  Message.fromJson(Map<String, dynamic> json) {
    if (json["message"] is String) {
      message = json["message"];
    }
    if (json["alert-type"] is String) {
      alertType = json["alert-type"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["message"] = message;
    _data["alert-type"] = alertType;
    return _data;
  }
}
