class IncomeExpenseCategoryModel {
  bool? success;
  Message? message;
  Data? data;

  IncomeExpenseCategoryModel({
    this.success,
    this.message,
    this.data,
  });

  factory IncomeExpenseCategoryModel.fromJson(Map<String, dynamic> json) =>
      IncomeExpenseCategoryModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class Data {
  List<IncomeExpenseCategory>? incomeExpenseCategory;

  Data({this.incomeExpenseCategory});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        incomeExpenseCategory: json["income-expense-category"] == null
            ? []
            : List<IncomeExpenseCategory>.from(json["income-expense-category"]!
                .map((x) => IncomeExpenseCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "income-expense-category": incomeExpenseCategory == null
            ? []
            : List<dynamic>.from(incomeExpenseCategory!.map((x) => x.toJson())),
      };
}

class IncomeExpenseCategory {
  int? id;
  int? businessId;
  String? value;
  String? name;
  String? description;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  IncomeExpenseCategory({
    this.id,
    this.businessId,
    this.value,
    this.name,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory IncomeExpenseCategory.fromJson(Map<String, dynamic> json) =>
      IncomeExpenseCategory(
        id: json["id"],
        businessId: json["business_id"],
        value: json["value"],
        name: json["name"],
        description: json["description"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "value": value,
        "name": name,
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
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
