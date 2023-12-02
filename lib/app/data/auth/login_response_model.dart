class LoginResponseModel {
  bool? success;
  String? message;
  Data? data;

  LoginResponseModel({this.success, this.message, this.data});

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    if (json["success"] is bool) {
      success = json["success"];
    }
    if (json["message"] is String) {
      message = json["message"];
    }
    if (json["data"] is Map) {
      data = json["data"] == null ? null : Data.fromJson(json["data"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    _data["message"] = message;
    if (data != null) {
      _data["data"] = data?.toJson();
    }
    return _data;
  }
}

class Data {
  int? userId;
  String? email;
  String? token;
  String? tokenType;
  Business? business;

  Data({this.userId, this.email, this.token, this.tokenType, this.business});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["user_id"] is num) {
      userId = (json["user_id"] as num).toInt();
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["token"] is String) {
      token = json["token"];
    }
    if (json["token_type"] is String) {
      tokenType = json["token_type"];
    }
    if (json["business"] is Map) {
      business =
          json["business"] == null ? null : Business.fromJson(json["business"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["user_id"] = userId;
    _data["email"] = email;
    _data["token"] = token;
    _data["token_type"] = tokenType;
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
      this.updatedAt});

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
    return _data;
  }
}
