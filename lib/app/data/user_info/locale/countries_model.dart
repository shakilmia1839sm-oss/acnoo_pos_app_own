class CountriesModel {
  bool? success;
  Message? message;
  Data? data;

  CountriesModel({this.success, this.message, this.data});

  CountriesModel.fromJson(Map<String, dynamic> json) {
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
  List<Countries>? countries;

  Data({this.countries});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["countries"] is List) {
      countries = json["countries"] == null
          ? null
          : (json["countries"] as List)
              .map((e) => Countries.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (countries != null) {
      _data["countries"] = countries?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Countries {
  int? id;
  String? name;
  String? nickName;
  String? isoCode;
  String? alpha2Code;
  String? alpha3Code;
  int? numCode;
  int? phoneCode;
  String? flag;
  String? currency;
  int? isDefault;
  int? status;
  String? createdAt;
  String? updatedAt;

  Countries(
      {this.id,
      this.name,
      this.nickName,
      this.isoCode,
      this.alpha2Code,
      this.alpha3Code,
      this.numCode,
      this.phoneCode,
      this.flag,
      this.currency,
      this.isDefault,
      this.status,
      this.createdAt,
      this.updatedAt});

  Countries.fromJson(Map<String, dynamic> json) {
    if (json["id"] is int) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["nick_name"] is String) {
      nickName = json["nick_name"];
    }
    if (json["iso_code"] is String) {
      isoCode = json["iso_code"];
    }
    if (json["alpha2_code"] is String) {
      alpha2Code = json["alpha2_code"];
    }
    if (json["alpha3_code"] is String) {
      alpha3Code = json["alpha3_code"];
    }
    if (json["num_code"] is int) {
      numCode = json["num_code"];
    }
    if (json["phone_code"] is int) {
      phoneCode = json["phone_code"];
    }
    if (json["flag"] is String) {
      flag = json["flag"];
    }
    if (json["currency"] is String) {
      currency = json["currency"];
    }
    if (json["default"] is int) {
      isDefault = json["default"];
    }
    if (json["status"] is int) {
      status = json["status"];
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
    _data["nick_name"] = nickName;
    _data["iso_code"] = isoCode;
    _data["alpha2_code"] = alpha2Code;
    _data["alpha3_code"] = alpha3Code;
    _data["num_code"] = numCode;
    _data["phone_code"] = phoneCode;
    _data["flag"] = flag;
    _data["currency"] = currency;
    _data["default"] = isDefault;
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
