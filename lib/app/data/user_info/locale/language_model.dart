class LanguageModel {
  bool? success;
  Message? message;
  Data? data;

  LanguageModel({this.success, this.message, this.data});

  LanguageModel.fromJson(Map<String, dynamic> json) {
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
  List<Language>? language;

  Data({this.language});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["language"] is List) {
      language = json["language"] == null
          ? null
          : (json["language"] as List)
              .map((e) => Language.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (language != null) {
      _data["language"] = language?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Language {
  int? id;
  String? name;
  String? alias;
  String? direction;

  Language({this.id, this.name, this.alias, this.direction});

  Language.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["alias"] is String) {
      alias = json["alias"];
    }
    if (json["direction"] is String) {
      direction = json["direction"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["alias"] = alias;
    _data["direction"] = direction;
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
