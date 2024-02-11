import 'dart:convert';

class DueCollectionReportModel {
  bool? success;
  Message? message;
  List<DueCollection>? dueCollections;

  DueCollectionReportModel({
    this.success,
    this.message,
    this.dueCollections,
  });

  factory DueCollectionReportModel.fromRawJson(String str) =>
      DueCollectionReportModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollectionReportModel.fromJson(Map<String, dynamic> json) =>
      DueCollectionReportModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        dueCollections: json["data"] == null
            ? []
            : List<DueCollection>.from(
                json["data"]!.map((x) => DueCollection.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": dueCollections == null
            ? []
            : List<dynamic>.from(dueCollections!.map((x) => x.toJson())),
      };
}

class DueCollection {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
  int? paymentTypeId;
  num? amount;
  num? remainingDueAmount;
  DateTime? collectDate;
  String? note;
  int? bankId;
  String? transactionid;
  String? image;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Purchase? sale;
  int? purchaseId;
  Purchase? purchase;

  DueCollection({
    this.id,
    this.saleId,
    this.userId,
    this.invoice,
    this.paymentTypeId,
    this.amount,
    this.remainingDueAmount,
    this.collectDate,
    this.note,
    this.bankId,
    this.transactionid,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.sale,
    this.purchaseId,
    this.purchase,
  });

  factory DueCollection.fromRawJson(String str) =>
      DueCollection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollection.fromJson(Map<String, dynamic> json) => DueCollection(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"],
        remainingDueAmount: json["remaining_due_amount"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        note: json["note"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        image: json["image"],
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
        sale: json["sale"] == null ? null : Purchase.fromJson(json["sale"]),
        purchaseId: json["purchase_id"],
        purchase: json["purchase"] == null
            ? null
            : Purchase.fromJson(json["purchase"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "remaining_due_amount": remainingDueAmount,
        "collect_date": collectDate?.toIso8601String(),
        "note": note,
        "bank_id": bankId,
        "transactionid": transactionid,
        "image": image,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "sale": sale?.toJson(),
        "purchase_id": purchaseId,
        "purchase": purchase?.toJson(),
      };
}

class Purchase {
  int? id;
  int? businessId;
  int? partyId;
  int? userId;
  String? invoice;
  num? grandTotal;
  num? dueAmount;
  num? payableDueAmount;
  Party? party;

  Purchase({
    this.id,
    this.businessId,
    this.partyId,
    this.userId,
    this.invoice,
    this.grandTotal,
    this.dueAmount,
    this.payableDueAmount,
    this.party,
  });

  factory Purchase.fromRawJson(String str) =>
      Purchase.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        id: json["id"],
        businessId: json["business_id"],
        partyId: json["party_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        grandTotal: json["grand_total"],
        dueAmount: json["due_amount"],
        payableDueAmount: json["payable_due_amount"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "party_id": partyId,
        "user_id": userId,
        "invoice": invoice,
        "grand_total": grandTotal,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "party": party?.toJson(),
      };
}

class Party {
  int? id;
  String? name;

  Party({
    this.id,
    this.name,
  });

  factory Party.fromRawJson(String str) => Party.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({
    this.message,
    this.alertType,
  });

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
