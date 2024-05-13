class PlanHistoryModel {
  bool? success;
  Message? message;
  Data? data;

  PlanHistoryModel({this.success, this.message, this.data});

  factory PlanHistoryModel.fromJson(Map<String, dynamic> json) =>
      PlanHistoryModel(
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
  Plan? activePlan;
  List<Plan>? planHistory;

  Data({
    this.activePlan,
    this.planHistory,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        activePlan: json["active-plan"] == null
            ? null
            : Plan.fromJson(json["active-plan"]),
        planHistory: json["plan-history"] == null
            ? []
            : List<Plan>.from(
                json["plan-history"]!.map((x) => Plan.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "active-plan": activePlan?.toJson(),
        "plan-history": planHistory == null
            ? []
            : List<dynamic>.from(planHistory!.map((x) => x.toJson())),
      };
}

class Plan {
  int? id;
  int? businessId;
  int? planId;
  num? price;
  num? salePrice;
  num? discount;
  num? duration;
  String? durationType;
  DateTime? startedAt;
  DateTime? endedAt;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  num? durationTime;
  Business? business;
  PlanDetails? plan;

  Plan({
    this.id,
    this.businessId,
    this.planId,
    this.price,
    this.salePrice,
    this.discount,
    this.duration,
    this.durationType,
    this.startedAt,
    this.endedAt,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.durationTime,
    this.business,
    this.plan,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
        id: json["id"],
        businessId: json["business_id"],
        planId: json["plan_id"],
        price: json["price"],
        salePrice: json["sale_price"],
        discount: json["discount"],
        duration: json["duration"],
        durationType: json["duration_type"],
        startedAt: json["started_at"] == null
            ? null
            : DateTime.parse(json["started_at"]),
        endedAt:
            json["ended_at"] == null ? null : DateTime.parse(json["ended_at"]),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        durationTime: json["duration_time"],
        business: json["business"] == null
            ? null
            : Business.fromJson(json["business"]),
        plan: json["plan"] == null ? null : PlanDetails.fromJson(json["plan"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "plan_id": planId,
        "price": price,
        "sale_price": salePrice,
        "discount": discount,
        "duration": duration,
        "duration_type": durationType,
        "started_at": startedAt?.toIso8601String(),
        "ended_at": endedAt,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "duration_time": durationTime,
        "business": business?.toJson(),
        "plan": plan?.toJson(),
      };
}

class Business {
  int? id;
  String? name;

  Business({this.id, this.name});

  factory Business.fromJson(Map<String, dynamic> json) => Business(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class PlanDetails {
  int? id;
  String? name;
  String? subtitle;
  List<Feature>? features;

  PlanDetails({this.id, this.name, this.subtitle, this.features});

  factory PlanDetails.fromJson(Map<String, dynamic> json) => PlanDetails(
        id: json["id"],
        name: json["name"],
        subtitle: json["subtitle"],
        features: json["features"] == null
            ? []
            : List<Feature>.from(
                json["features"]!.map((x) => Feature.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "subtitle": subtitle,
        "features": features == null
            ? []
            : List<dynamic>.from(features!.map((x) => x.toJson())),
      };
}

class Feature {
  String? name;
  String? details;
  int? status;

  Feature({
    this.name,
    this.details,
    this.status,
  });

  factory Feature.fromJson(Map<String, dynamic> json) => Feature(
        name: json["name"],
        details: json["details"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "details": details,
        "status": status,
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
