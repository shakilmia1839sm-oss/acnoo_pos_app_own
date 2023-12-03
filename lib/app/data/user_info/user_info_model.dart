class UserInfoModel {
  bool? success;
  Message? message;
  Data? data;

  UserInfoModel({this.success, this.message, this.data});

  UserInfoModel.fromJson(Map<String, dynamic> json) {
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
  String? role;
  String? email;
  String? phone;
  dynamic gender;
  dynamic address;
  dynamic countryId;
  String? image;
  String? lang;
  int? isOwner;
  int? isAccess;
  int? status;
  dynamic emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  Business? business;

  UserInfo(
      {this.id,
      this.name,
      this.role,
      this.email,
      this.phone,
      this.gender,
      this.address,
      this.countryId,
      this.image,
      this.lang,
      this.isOwner,
      this.isAccess,
      this.status,
      this.emailVerifiedAt,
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
    if (json["role"] is String) {
      role = json["role"];
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["phone"] is String) {
      phone = json["phone"];
    }
    gender = json["gender"];
    address = json["address"];
    countryId = json["country_id"];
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
    emailVerifiedAt = json["email_verified_at"];
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    deletedAt = json["deleted_at"];
    if (json["business"] is Map) {
      business =
          json["business"] == null ? null : Business.fromJson(json["business"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["role"] = role;
    _data["email"] = email;
    _data["phone"] = phone;
    _data["gender"] = gender;
    _data["address"] = address;
    _data["country_id"] = countryId;
    _data["image"] = image;
    _data["lang"] = lang;
    _data["is_owner"] = isOwner;
    _data["is_access"] = isAccess;
    _data["status"] = status;
    _data["email_verified_at"] = emailVerifiedAt;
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
  int? planId;
  int? userId;
  int? businessCategoryId;
  String? name;
  String? businessAddress;
  int? balance;
  int? status;
  String? createdAt;
  String? updatedAt;
  BusinessCategory? businessCategory;
  Plan? plan;

  Business(
      {this.id,
      this.planId,
      this.userId,
      this.businessCategoryId,
      this.name,
      this.businessAddress,
      this.balance,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.businessCategory,
      this.plan});

  Business.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["plan_id"] is num) {
      planId = (json["plan_id"] as num).toInt();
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
    if (json["plan"] is Map) {
      plan = json["plan"] == null ? null : Plan.fromJson(json["plan"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["plan_id"] = planId;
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
    if (plan != null) {
      _data["plan"] = plan?.toJson();
    }
    return _data;
  }
}

class Plan {
  int? id;
  int? creatorId;
  String? name;
  String? subtitle;
  String? role;
  int? price;
  int? salesPrice;
  int? discount;
  String? duration;
  List<Features>? features;
  dynamic status;
  String? createdAt;
  String? updatedAt;

  Plan(
      {this.id,
      this.creatorId,
      this.name,
      this.subtitle,
      this.role,
      this.price,
      this.salesPrice,
      this.discount,
      this.duration,
      this.features,
      this.status,
      this.createdAt,
      this.updatedAt});

  Plan.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["creator_id"] is num) {
      creatorId = (json["creator_id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["subtitle"] is String) {
      subtitle = json["subtitle"];
    }
    if (json["role"] is String) {
      role = json["role"];
    }
    if (json["price"] is num) {
      price = (json["price"] as num).toInt();
    }
    if (json["sales_price"] is num) {
      salesPrice = (json["sales_price"] as num).toInt();
    }
    if (json["discount"] is num) {
      discount = (json["discount"] as num).toInt();
    }
    if (json["duration"] is String) {
      duration = json["duration"];
    }
    if (json["features"] is List) {
      features = json["features"] == null
          ? null
          : (json["features"] as List)
              .map((e) => Features.fromJson(e))
              .toList();
    }
    status = json["status"];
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
    _data["creator_id"] = creatorId;
    _data["name"] = name;
    _data["subtitle"] = subtitle;
    _data["role"] = role;
    _data["price"] = price;
    _data["sales_price"] = salesPrice;
    _data["discount"] = discount;
    _data["duration"] = duration;
    if (features != null) {
      _data["features"] = features?.map((e) => e.toJson()).toList();
    }
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}

class Features {
  String? name;
  String? details;
  int? status;

  Features({this.name, this.details, this.status});

  Features.fromJson(Map<String, dynamic> json) {
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["details"] is String) {
      details = json["details"];
    }
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["name"] = name;
    _data["details"] = details;
    _data["status"] = status;
    return _data;
  }
}

class BusinessCategory {
  int? id;
  String? name;
  dynamic description;
  int? status;
  dynamic createdAt;
  dynamic updatedAt;

  BusinessCategory(
      {this.id,
      this.name,
      this.description,
      this.status,
      this.createdAt,
      this.updatedAt});

  BusinessCategory.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    description = json["description"];
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["description"] = description;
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
