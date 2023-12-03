class BusinessCategoryModel {
  bool? success;
  Message? message;
  Data? data;

  BusinessCategoryModel({this.success, this.message, this.data});

  BusinessCategoryModel.fromJson(Map<String, dynamic> json) {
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
  List<BusinessCategory>? businessCategories;

  Data({this.businessCategories});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["business_categories"] is List) {
      businessCategories = json["business_categories"] == null
          ? null
          : (json["business_categories"] as List)
              .map((e) => BusinessCategory.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (businessCategories != null) {
      _data["business_categories"] =
          businessCategories?.map((e) => e.toJson()).toList();
    }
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
