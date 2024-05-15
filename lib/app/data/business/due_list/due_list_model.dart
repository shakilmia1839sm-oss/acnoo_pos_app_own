class DueListModel {
  bool? success;
  Message? message;
  Data? data;

  DueListModel({
    this.success,
    this.message,
    this.data,
  });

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
  List<DueParty>? dueParties;
  num? purchaseDue;
  num? saleDue;
  num? dealerDue;
  num? retailerDue;
  num? wholesalerDue;

  Data({
    this.dueParties,
    this.purchaseDue,
    this.saleDue,
    this.dealerDue,
    this.retailerDue,
    this.wholesalerDue,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dueParties: json["due-list"] == null
            ? []
            : List<DueParty>.from(
                json["due-list"]!.map((x) => DueParty.fromJson(x))),
        purchaseDue: json["purchase-due"],
        saleDue: json["sale-due"],
        dealerDue: json["dealer-due"],
        retailerDue: json["retailer-due"],
        wholesalerDue: json["wholesaler-due"],
      );

  Map<String, dynamic> toJson() => {
        "due-list": dueParties == null
            ? []
            : List<dynamic>.from(dueParties!.map((x) => x.toJson())),
        "purchase-due": purchaseDue,
        "sale-due": saleDue,
        "dealer-due": dealerDue,
        "retailer-due": retailerDue,
        "wholesaler-due": wholesalerDue,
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
  List<Purchase>? sales;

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
            : List<Purchase>.from(
                json["sales"]!.map((x) => Purchase.fromJson(x))),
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
        "party_total_transaction": partyTotalTransaction,
        "party_total_due": partyTotalDue,
        "party_total_paid": partyTotalPaid,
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
  String? prefix;
  String? invoice;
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
  String? paidStatus;
  DateTime? saleDate;
  List<DueCollect>? dueCollects;

  Purchase({
    this.id,
    this.prefix,
    this.invoice,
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
    this.paidStatus,
    this.saleDate,
    this.dueCollects,
  });

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        id: json["id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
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
        paidStatus: json["paid_status"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        dueCollects: json["due_collects"] == null
            ? []
            : List<DueCollect>.from(
                json["due_collects"]!.map((x) => DueCollect.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "prefix": prefix,
        "invoice": invoice,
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
        "paid_status": paidStatus,
        "sale_date": saleDate?.toIso8601String(),
        "due_collects": dueCollects == null
            ? []
            : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
      };
}

class DueCollect {
  int? id;
  int? purchaseId;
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
  PaymentType? paymentType;
  int? saleId;

  DueCollect({
    this.id,
    this.purchaseId,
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
    this.paymentType,
    this.saleId,
  });

  factory DueCollect.fromJson(Map<String, dynamic> json) => DueCollect(
        id: json["id"],
        purchaseId: json["purchase_id"],
        userId: json["user_id"],
        prefix: json["prefix"],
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
        "deleted_at": deletedAt?.toIso8601String(),
        "payment_type": paymentType?.toJson(),
        "sale_id": saleId,
      };
}

class PaymentType {
  int? id;
  String? name;

  PaymentType({this.id, this.name});

  factory PaymentType.fromJson(Map<String, dynamic> json) => PaymentType(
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

  Message({this.message, this.alertType});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
