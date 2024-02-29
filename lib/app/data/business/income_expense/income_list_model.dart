class IncomeListModel {
  bool? success;
  Message? message;
  Data? data;

  IncomeListModel({
    this.success,
    this.message,
    this.data,
  });

  factory IncomeListModel.fromJson(Map<String, dynamic> json) =>
      IncomeListModel(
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
  num? totalIncome;
  Income? income;

  Data({
    this.totalIncome,
    this.income,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        totalIncome: json["total-income"],
        income: json["income"] == null ? null : Income.fromJson(json["income"]),
      );

  Map<String, dynamic> toJson() => {
        "total-income": totalIncome,
        "income": income?.toJson(),
      };
}

class Income {
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Income({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Income.fromJson(Map<String, dynamic> json) => Income(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class Datum {
  int? id;
  int? businessId;
  int? incomeExpenseCategoryId;
  String? sector;
  num? amount;
  String? note;
  String? paymentType;
  DateTime? incomeDate;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  IncomeExpenseCategory? incomeExpenseCategory;

  Datum({
    this.id,
    this.businessId,
    this.incomeExpenseCategoryId,
    this.sector,
    this.amount,
    this.note,
    this.paymentType,
    this.incomeDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.incomeExpenseCategory,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        businessId: json["business_id"],
        incomeExpenseCategoryId: json["income_expense_category_id"],
        sector: json["sector"],
        amount: json["amount"],
        note: json["note"],
        paymentType: json["payment_type"],
        incomeDate: json["income_date"] == null
            ? null
            : DateTime.parse(json["income_date"]),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        incomeExpenseCategory: json["income_expense_category"] == null
            ? null
            : IncomeExpenseCategory.fromJson(json["income_expense_category"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "income_expense_category_id": incomeExpenseCategoryId,
        "sector": sector,
        "amount": amount,
        "note": note,
        "payment_type": paymentType,
        "income_date": incomeDate?.toIso8601String(),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "income_expense_category": incomeExpenseCategory?.toJson(),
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

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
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
