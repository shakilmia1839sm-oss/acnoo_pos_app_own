class CapacitiesModel {
  bool? success;
  Message? message;
  Data? data;

  CapacitiesModel({this.success, this.message, this.data});

  CapacitiesModel.fromJson(Map<String, dynamic> json) {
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
  List<Capacity>? capacity;

  Data({this.capacity});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["capacity"] is List) {
      capacity = json["capacity"] == null
          ? null
          : (json["capacity"] as List)
              .map((e) => Capacity.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (capacity != null) {
      _data["capacity"] = capacity?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Capacity {
  int? id;
  int? businessId;
  String? name;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? laravelThroughKey;

  Capacity(
      {this.id,
      this.businessId,
      this.name,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.laravelThroughKey});

  Capacity.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["business_id"] is num) {
      businessId = (json["business_id"] as num).toInt();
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
    if (json["laravel_through_key"] is num) {
      laravelThroughKey = (json["laravel_through_key"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["business_id"] = businessId;
    _data["name"] = name;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["laravel_through_key"] = laravelThroughKey;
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
