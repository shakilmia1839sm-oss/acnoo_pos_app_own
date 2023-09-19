// To parse this JSON data, do
//
//     final businessCategories = businessCategoriesFromJson(jsonString);

import 'dart:convert';

BusinessCategories businessCategoriesFromJson(String str) =>
    BusinessCategories.fromJson(json.decode(str));

String businessCategoriesToJson(BusinessCategories data) =>
    json.encode(data.toJson());

class BusinessCategories {
  Data data;

  BusinessCategories({
    required this.data,
  });

  factory BusinessCategories.fromJson(Map<String, dynamic> json) =>
      BusinessCategories(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<BusinessCategory> businessCategories;

  Data({
    required this.businessCategories,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        businessCategories: List<BusinessCategory>.from(
            json["business_categories"]
                .map((x) => BusinessCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "business_categories":
            List<dynamic>.from(businessCategories.map((x) => x.toJson())),
      };
}

class BusinessCategory {
  int id;
  String name;
  int status;
  dynamic createdAt;
  dynamic updatedAt;

  BusinessCategory({
    required this.id,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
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
