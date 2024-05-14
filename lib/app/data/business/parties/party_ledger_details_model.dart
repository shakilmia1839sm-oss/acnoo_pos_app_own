class PartyLedgerDetailsModel {
  bool? success;
  Message? message;
  Data? data;

  PartyLedgerDetailsModel({this.success, this.message, this.data});

  factory PartyLedgerDetailsModel.fromJson(Map<String, dynamic> json) =>
      PartyLedgerDetailsModel(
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
  Pagination? pagination;
  num? salePurchaseTotal;
  num? currentDue;
  num? collectPaymentDue;
  num? totalTransaction;

  Data({
    this.pagination,
    this.salePurchaseTotal,
    this.currentDue,
    this.collectPaymentDue,
    this.totalTransaction,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        pagination: json["transaction"] == null
            ? null
            : Pagination.fromJson(json["transaction"]),
        salePurchaseTotal: json["salePurchaseTotal"]?.toDouble(),
        currentDue: json["currentDue"]?.toDouble(),
        collectPaymentDue: json["collectPaymentDue"]?.toDouble(),
        totalTransaction: json["totalTransaction"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "transaction": pagination?.toJson(),
        "salePurchaseTotal": salePurchaseTotal,
        "currentDue": currentDue,
        "collectPaymentDue": collectPaymentDue,
        "totalTransaction": totalTransaction,
      };
}

class Pagination {
  int? currentPage;
  List<Transaction>? transactions;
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

  Pagination({
    this.currentPage,
    this.transactions,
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

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        transactions: json["data"] == null
            ? []
            : List<Transaction>.from(
                json["data"]!.map((x) => Transaction.fromJson(x))),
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
        "data": transactions == null
            ? []
            : List<dynamic>.from(transactions!.map((x) => x.toJson())),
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

class Transaction {
  int? id;
  int? businessId;
  int? partyId;
  int? transactionableId;
  String? transactionableType;
  DateTime? transactionableDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  Transactionable? transactionable;

  Transaction({
    this.id,
    this.businessId,
    this.partyId,
    this.transactionableId,
    this.transactionableType,
    this.transactionableDate,
    this.createdAt,
    this.updatedAt,
    this.transactionable,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json["id"],
        businessId: json["business_id"],
        partyId: json["party_id"],
        transactionableId: json["transactionable_id"],
        transactionableType: json["transactionable_type"],
        transactionableDate: json["transactionable_date"] == null
            ? null
            : DateTime.parse(json["transactionable_date"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        transactionable: json["transactionable"] == null
            ? null
            : Transactionable.fromJson(json["transactionable"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "party_id": partyId,
        "transactionable_id": transactionableId,
        "transactionable_type": transactionableType,
        "transactionable_date": transactionableDate?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "transactionable": transactionable?.toJson(),
      };
}

class Transactionable {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  int? warehouseId;
  String? prefix;
  String? invoice;
  num? totalAmount;
  num? discountPercent;
  num? discount;
  num? vatPercent;
  num? vat;
  num? serviceCharge;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? interestRate;
  num? interestAmount;
  num? payableDueAmount;
  num? dueInstallmentAmount;
  int? paymentTypeId;
  int? bankId;
  String? transactionid;
  DateTime? saleDate;
  DateTime? dueInstallmentDate;
  num? numInstallment;
  num? installmentAmount;
  int? installmentTypeId;
  List<String>? daysId;
  String? note;
  String? image;
  String? saleStatus;
  String? creditCash;
  String? paidStatus;
  ReturnStatus? returnStatus;
  num? reward;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  int? saleId;
  num? amount;
  num? remainingDueAmount;
  DateTime? collectDate;

  Transactionable({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.warehouseId,
    this.prefix,
    this.invoice,
    this.totalAmount,
    this.discountPercent,
    this.discount,
    this.vatPercent,
    this.vat,
    this.serviceCharge,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.interestRate,
    this.interestAmount,
    this.payableDueAmount,
    this.dueInstallmentAmount,
    this.paymentTypeId,
    this.bankId,
    this.transactionid,
    this.saleDate,
    this.dueInstallmentDate,
    this.numInstallment,
    this.installmentAmount,
    this.installmentTypeId,
    this.daysId,
    this.note,
    this.image,
    this.saleStatus,
    this.creditCash,
    this.paidStatus,
    this.returnStatus,
    this.reward,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.saleId,
    this.amount,
    this.remainingDueAmount,
    this.collectDate,
  });

  factory Transactionable.fromJson(Map<String, dynamic> json) =>
      Transactionable(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"]?.toDouble(),
        discountPercent: json["discount_percent"],
        discount: json["discount"]?.toDouble(),
        vatPercent: json["vat_percent"],
        vat: json["vat"]?.toDouble(),
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"]?.toDouble(),
        paidAmount: json["paid_amount"]?.toDouble(),
        dueAmount: json["due_amount"]?.toDouble(),
        interestRate: json["interest_rate"],
        interestAmount: json["interest_amount"],
        payableDueAmount: json["payable_due_amount"]?.toDouble(),
        dueInstallmentAmount: json["due_installment_amount"]?.toDouble(),
        paymentTypeId: json["payment_type_id"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        dueInstallmentDate: json["due_installment_date"] == null
            ? null
            : DateTime.parse(json["due_installment_date"]),
        numInstallment: json["num_installment"],
        installmentAmount: json["installment_amount"],
        installmentTypeId: json["installment_type_id"],
        daysId: json["days_id"] == null
            ? []
            : List<String>.from(json["days_id"]!.map((x) => x)),
        note: json["note"],
        image: json["image"],
        saleStatus: json["sale_status"],
        creditCash: json["credit_cash"],
        paidStatus: json["paid_status"],
        returnStatus: json["return_status"] == null
            ? null
            : ReturnStatus.values.byName(json["return_status"]),
        reward: json["reward"]?.toDouble(),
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
        saleId: json["sale_id"],
        amount: json["amount"]?.toDouble(),
        remainingDueAmount: json["remaining_due_amount"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "prefix": prefix,
        "invoice": invoice,
        "total_amount": totalAmount,
        "discount_percent": discountPercent,
        "discount": discount,
        "vat_percent": vatPercent,
        "vat": vat,
        "service_charge": serviceCharge,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "interest_rate": interestRate,
        "interest_amount": interestAmount,
        "payable_due_amount": payableDueAmount,
        "due_installment_amount": dueInstallmentAmount,
        "payment_type_id": paymentTypeId,
        "bank_id": bankId,
        "transactionid": transactionid,
        "sale_date": saleDate?.toIso8601String(),
        "due_installment_date": dueInstallmentDate?.toIso8601String(),
        "num_installment": numInstallment,
        "installment_amount": installmentAmount,
        "installment_type_id": installmentTypeId,
        "days_id":
            daysId == null ? [] : List<dynamic>.from(daysId!.map((x) => x)),
        "note": note,
        "image": image,
        "sale_status": saleStatus,
        "credit_cash": creditCash,
        "paid_status": paidStatus,
        "return_status": returnStatus,
        "reward": reward,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "sale_id": saleId,
        "amount": amount,
        "remaining_due_amount": remainingDueAmount,
        "collect_date": collectDate?.toIso8601String(),
      };
}

class Link {
  String? url;
  String? label;
  bool? active;

  Link({this.url, this.label, this.active});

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

enum ReturnStatus {
  Return("Return"),
  FullReturn("Full Return");

  final String? displayTag;

  const ReturnStatus(this.displayTag);
}
