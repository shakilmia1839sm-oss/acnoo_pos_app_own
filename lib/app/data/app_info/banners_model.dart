class BannersModel {
  bool? success;
  Message? message;
  List<Banner>? banners;

  BannersModel({
    this.success,
    this.message,
    this.banners,
  });

  factory BannersModel.fromJson(Map<String, dynamic> json) => BannersModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        banners: json["data"] == null
            ? []
            : List<Banner>.from(json["data"]!.map((x) => Banner.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": banners == null
            ? []
            : List<dynamic>.from(banners!.map((x) => x.toJson())),
      };
}

class Banner {
  int? id;
  Value? value;

  Banner({this.id, this.value});

  factory Banner.fromJson(Map<String, dynamic> json) => Banner(
        id: json["id"],
        value: json["value"] == null ? null : Value.fromJson(json["value"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "value": value?.toJson(),
      };
}

class Value {
  String? title;
  String? thumbnail;

  Value({
    this.title,
    this.thumbnail,
  });

  factory Value.fromJson(Map<String, dynamic> json) => Value(
        title: json["title"],
        thumbnail: json["thumbnail"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "thumbnail": thumbnail,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({
    this.message,
    this.alertType,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
