import 'dart:convert';

class BusinessCategoriesModel {
  List<BusinessCategory>? businessCategories;

  BusinessCategoriesModel({
    this.businessCategories,
  });

  factory BusinessCategoriesModel.fromRawJson(String str) =>
      BusinessCategoriesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BusinessCategoriesModel.fromJson(Map<String, dynamic> json) =>
      BusinessCategoriesModel(
        businessCategories: json["business_categories"] == null
            ? []
            : List<BusinessCategory>.from(json["business_categories"]!
                .map((x) => BusinessCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "business_categories": businessCategories == null
            ? []
            : List<dynamic>.from(businessCategories!.map((x) => x.toJson())),
      };
}

class BusinessCategory {
  int? id;
  String? name;
  int? status;
  dynamic createdAt;
  dynamic updatedAt;

  BusinessCategory({
    this.id,
    this.name,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessCategory.fromRawJson(String str) =>
      BusinessCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
