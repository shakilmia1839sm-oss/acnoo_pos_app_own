import 'dart:convert';

class DueCollectionReportModel {
  bool? success;
  Message? message;
  Data? data;

  DueCollectionReportModel({
    this.success,
    this.message,
    this.data,
  });

  factory DueCollectionReportModel.fromRawJson(String str) =>
      DueCollectionReportModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollectionReportModel.fromJson(Map<String, dynamic> json) =>
      DueCollectionReportModel(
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
  List<TransactionInvoice>? data;
  num? totalDuePayment;
  num? totalDueCollect;

  Data({
    this.data,
    this.totalDuePayment,
    this.totalDueCollect,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        data: json["data"] == null
            ? []
            : List<TransactionInvoice>.from(
                json["data"]!.map((x) => TransactionInvoice.fromJson(x))),
        totalDuePayment: json["total_due_payment"],
        totalDueCollect: json["total_due_collect"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "total_due_payment": totalDuePayment,
        "total_due_collect": totalDueCollect,
      };
}

class TransactionInvoice {
  int? id;
  int? businessId;
  int? partyId;
  String? prefix;
  String? invoice;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  DateTime? saleDate;
  Party? party;
  List<DueCollection>? dueCollects;
  DateTime? purchaseDate;
  List<DueCollection>? duePayments;

  TransactionInvoice({
    this.id,
    this.businessId,
    this.partyId,
    this.prefix,
    this.invoice,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.saleDate,
    this.party,
    this.dueCollects,
    this.purchaseDate,
    this.duePayments,
  });

  factory TransactionInvoice.fromRawJson(String str) =>
      TransactionInvoice.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TransactionInvoice.fromJson(Map<String, dynamic> json) =>
      TransactionInvoice(
        id: json["id"],
        businessId: json["business_id"],
        partyId: json["party_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        grandTotal: json["grand_total"]?.toDouble(),
        paidAmount: json["paid_amount"]?.toDouble(),
        dueAmount: json["due_amount"]?.toDouble(),
        payableDueAmount: json["payable_due_amount"]?.toDouble(),
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        dueCollects: json["due_collects"] == null
            ? []
            : List<DueCollection>.from(
                json["due_collects"]!.map((x) => DueCollection.fromJson(x))),
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        duePayments: json["due_payments"] == null
            ? []
            : List<DueCollection>.from(
                json["due_payments"]!.map((x) => DueCollection.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "party_id": partyId,
        "prefix": prefix,
        "invoice": invoice,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "sale_date": saleDate?.toIso8601String(),
        "party": party?.toJson(),
        "due_collects": dueCollects == null
            ? []
            : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
        "purchase_date": purchaseDate?.toIso8601String(),
        "due_payments": duePayments == null
            ? []
            : List<dynamic>.from(duePayments!.map((x) => x.toJson())),
      };
}

class DueCollection {
  int? id;
  int? saleId;
  int? userId;
  String? prefix;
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
  int? purchaseId;

  DueCollection({
    this.id,
    this.saleId,
    this.userId,
    this.prefix,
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
    this.purchaseId,
  });

  factory DueCollection.fromRawJson(String str) =>
      DueCollection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollection.fromJson(Map<String, dynamic> json) => DueCollection(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"]?.toDouble(),
        remainingDueAmount: json["remaining_due_amount"]?.toDouble(),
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
        purchaseId: json["purchase_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "prefix": prefix,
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
        "deleted_at": deletedAt,
        "purchase_id": purchaseId,
      };
}

class Party {
  int? id;
  String? partyType;
  String? name;
  String? email;
  String? phone;
  String? address;
  num? balance;
  BalanceInfo? balanceInfo;

  Party({
    this.id,
    this.partyType,
    this.name,
    this.email,
    this.phone,
    this.address,
    this.balance,
    this.balanceInfo,
  });

  factory Party.fromRawJson(String str) => Party.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        partyType: json["party_type"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
        balance: json["balance"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "party_type": partyType,
        "name": name,
        "email": email,
        "phone": phone,
        "address": address,
        "balance": balance,
        "balance_info": balanceInfo?.toJson(),
      };
}

class BalanceInfo {
  String? openingBalance;
  String? openingBalanceType;

  BalanceInfo({
    this.openingBalance,
    this.openingBalanceType,
  });

  factory BalanceInfo.fromRawJson(String str) =>
      BalanceInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
      );

  Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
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
