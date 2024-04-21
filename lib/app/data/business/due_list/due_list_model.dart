import 'dart:convert';

class DueListModel {
  bool? success;
  Message? message;
  Data? data;

  DueListModel({
    this.success,
    this.message,
    this.data,
  });

  factory DueListModel.fromRawJson(String str) =>
      DueListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueListModel.fromJson(Map<String, dynamic> json) => DueListModel(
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
  List<DueParty>? dueList;
  num? purchaseDue;
  num? saleDue;

  Data({
    this.dueList,
    this.purchaseDue,
    this.saleDue,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dueList: json["due-list"] == null
            ? []
            : List<DueParty>.from(
                json["due-list"]!.map((x) => DueParty.fromJson(x))),
        purchaseDue: json["purchase-due"],
        saleDue: json["sale-due"],
      );

  Map<String, dynamic> toJson() => {
        "due-list": dueList == null
            ? []
            : List<dynamic>.from(dueList!.map((x) => x.toJson())),
        "purchase-due": purchaseDue,
        "sale-due": saleDue,
      };
}

class DueParty {
  int? id;
  String? name;
  String? email;
  String? address;
  String? phone;
  String? partyType;
  num? balance;
  BalanceInfo? balanceInfo;
  num? partyTotalTransaction;
  num? partyTotalDue;
  num? partyTotalPaid;
  List<Purchase>? purchase;
  List<Sale>? sales;

  DueParty({
    this.id,
    this.name,
    this.email,
    this.address,
    this.phone,
    this.partyType,
    this.balance,
    this.balanceInfo,
    this.partyTotalTransaction,
    this.partyTotalDue,
    this.partyTotalPaid,
    this.purchase,
    this.sales,
  });

  factory DueParty.fromRawJson(String str) =>
      DueParty.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueParty.fromJson(Map<String, dynamic> json) => DueParty(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        address: json["address"],
        phone: json["phone"],
        partyType: json["party_type"],
        balance: json["balance"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        partyTotalTransaction: json["party_total_transaction"],
        partyTotalDue: json["party_total_due"],
        partyTotalPaid: json["party_total_paid"],
        purchase: json["purchase"] == null
            ? []
            : List<Purchase>.from(
                json["purchase"]!.map((x) => Purchase.fromJson(x))),
        sales: json["sales"] == null
            ? []
            : List<Sale>.from(json["sales"]!.map((x) => Sale.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "address": address,
        "phone": phone,
        "party_type": partyType,
        "balance": balance,
        "balance_info": balanceInfo?.toJson(),
        "party_total_due": partyTotalDue,
        "purchase": purchase == null
            ? []
            : List<dynamic>.from(purchase!.map((x) => x.toJson())),
        "sales": sales == null
            ? []
            : List<dynamic>.from(sales!.map((x) => x.toJson())),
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

class Purchase {
  int? id;
  String? purchaseInvoice;
  int? businessId;
  int? userId;
  int? partyId;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  int? paymentTypeId;
  DateTime? purchaseDate;
  DateTime? dueDate;
  List<DueCollect>? duePayments;
  PaymentType? user;
  PaymentType? paymentType;

  Purchase({
    this.id,
    this.purchaseInvoice,
    this.businessId,
    this.userId,
    this.partyId,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.paymentTypeId,
    this.purchaseDate,
    this.dueDate,
    this.duePayments,
    this.user,
    this.paymentType,
  });

  factory Purchase.fromRawJson(String str) =>
      Purchase.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        id: json["id"],
        purchaseInvoice: json["invoice"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        grandTotal: json["grand_total"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        payableDueAmount: json["payable_due_amount"],
        paymentTypeId: json["payment_type_id"],
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        dueDate:
            json["due_date"] == null ? null : DateTime.parse(json["due_date"]),
        duePayments: json["due_payments"] == null
            ? []
            : List<DueCollect>.from(
                json["due_payments"]!.map((x) => DueCollect.fromJson(x))),
        user: json["user"] == null ? null : PaymentType.fromJson(json["user"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_invoice": purchaseInvoice,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "payment_type_id": paymentTypeId,
        "purchase_date": purchaseDate?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
        "due_payments": duePayments == null
            ? []
            : List<dynamic>.from(duePayments!.map((x) => x.toJson())),
        "user": user?.toJson(),
        "payment_type": paymentType?.toJson(),
      };
}

class DueCollect {
  int? id;
  int? purchaseId;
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
  PaymentType? paymentType;
  int? saleId;

  DueCollect({
    this.id,
    this.purchaseId,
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
    this.paymentType,
    this.saleId,
  });

  factory DueCollect.fromRawJson(String str) =>
      DueCollect.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollect.fromJson(Map<String, dynamic> json) => DueCollect(
        id: json["id"],
        purchaseId: json["purchase_id"],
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
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        saleId: json["sale_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_id": purchaseId,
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
        "payment_type": paymentType?.toJson(),
        "sale_id": saleId,
      };
}

class PaymentType {
  int? id;
  String? name;

  PaymentType({
    this.id,
    this.name,
  });

  factory PaymentType.fromRawJson(String str) =>
      PaymentType.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentType.fromJson(Map<String, dynamic> json) => PaymentType(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Sale {
  int? id;
  String? invoice;
  int? businessId;
  int? userId;
  int? partyId;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  String? paidStatus;
  int? paymentTypeId;
  DateTime? saleDate;
  DateTime? dueDate;
  List<DueCollect>? dueCollects;
  List<dynamic>? dueInstallments;
  PaymentType? user;
  PaymentType? paymentType;

  Sale({
    this.id,
    this.invoice,
    this.businessId,
    this.userId,
    this.partyId,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.paidStatus,
    this.paymentTypeId,
    this.saleDate,
    this.dueDate,
    this.dueCollects,
    this.dueInstallments,
    this.user,
    this.paymentType,
  });

  factory Sale.fromRawJson(String str) => Sale.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        invoice: json["invoice"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        grandTotal: json["grand_total"]?.toDouble(),
        paidAmount: json["paid_amount"]?.toDouble(),
        dueAmount: json["due_amount"]?.toDouble(),
        payableDueAmount: json["payable_due_amount"]?.toDouble(),
        paidStatus: json["paid_status"],
        paymentTypeId: json["payment_type_id"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        dueDate:
            json["due_date"] == null ? null : DateTime.parse(json["due_date"]),
        dueCollects: json["due_collects"] == null
            ? []
            : List<DueCollect>.from(
                json["due_collects"]!.map((x) => DueCollect.fromJson(x))),
        dueInstallments: json["due_installments"] == null
            ? []
            : List<dynamic>.from(json["due_installments"]!.map((x) => x)),
        user: json["user"] == null ? null : PaymentType.fromJson(json["user"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "invoice": invoice,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "paid_status": paidStatus,
        "payment_type_id": paymentTypeId,
        "sale_date": saleDate?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
        "due_collects": dueCollects == null
            ? []
            : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
        "due_installments": dueInstallments == null
            ? []
            : List<dynamic>.from(dueInstallments!.map((x) => x)),
        "user": user?.toJson(),
        "payment_type": paymentType?.toJson(),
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
