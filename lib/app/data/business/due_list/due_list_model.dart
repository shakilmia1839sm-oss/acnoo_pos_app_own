import 'dart:convert';

class DueListModel {
  bool? success;
  Message? message;
  Data? data;

  DueListModel({this.success, this.message, this.data});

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
  DueList? dueList;
  num? purchaseDue;
  num? saleDue;

  Data({this.dueList, this.purchaseDue, this.saleDue});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dueList: json["due-list"] == null
            ? null
            : DueList.fromJson(json["due-list"]),
        purchaseDue: json["purchase-due"],
        saleDue: json["sale-due"],
      );

  Map<String, dynamic> toJson() => {
        "due-list": dueList?.toJson(),
        "purchase-due": purchaseDue,
        "sale-due": saleDue,
      };
}

class DueList {
  int? currentPage;
  List<DueParty>? data;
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

  DueList({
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

  factory DueList.fromRawJson(String str) => DueList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueList.fromJson(Map<String, dynamic> json) => DueList(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<DueParty>.from(
                json["data"]!.map((x) => DueParty.fromJson(x))),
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

class DueParty {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? partyType;
  num? balance;
  BalanceInfo? balanceInfo;
  num? totalAmount;
  num? totalPaid;
  num? totalDue;
  List<Purchase>? purchase;
  List<Sale>? sales;

  DueParty({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.partyType,
    this.balance,
    this.balanceInfo,
    this.totalAmount,
    this.totalPaid,
    this.totalDue,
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
        phone: json["phone"],
        partyType: json["party_type"],
        balance: json["balance"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        totalAmount: json["total-amount"],
        totalPaid: json["total-paid"],
        totalDue: json["total-due"],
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
        "phone": phone,
        "party_type": partyType,
        "balance": balance,
        "balance_info": balanceInfo?.toJson(),
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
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
  String? purchaseInvoice;
  int? businessId;
  int? partyId;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  int? paymentTypeId;
  DateTime? purchaseDate;
  List<DueCollect>? dueCollects;

  Purchase({
    this.id,
    this.purchaseInvoice,
    this.businessId,
    this.partyId,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.paymentTypeId,
    this.purchaseDate,
    this.dueCollects,
  });

  factory Purchase.fromRawJson(String str) =>
      Purchase.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Purchase.fromJson(Map<String, dynamic> json) {
    return Purchase(
      id: json["id"],
      purchaseInvoice: json["purchase_invoice"],
      businessId: json["business_id"],
      partyId: json["party_id"],
      grandTotal: json["grand_total"],
      paidAmount: json["paid_amount"],
      dueAmount: json["due_amount"],
      payableDueAmount: json["payable_due_amount"],
      paymentTypeId: json["payment_type_id"],
      purchaseDate: json["purchase_date"] == null
          ? null
          : DateTime.parse(json["purchase_date"]),
      dueCollects: json["due_payments"] == null
          ? []
          : List<DueCollect>.from(
              json["due_payments"]!.map((x) => DueCollect.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_invoice": purchaseInvoice,
        "business_id": businessId,
        "party_id": partyId,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "payment_type_id": paymentTypeId,
        "purchase_date":
            "${purchaseDate!.year.toString().padLeft(4, '0')}-${purchaseDate!.month.toString().padLeft(2, '0')}-${purchaseDate!.day.toString().padLeft(2, '0')}",
      };
}

class Sale {
  int? id;
  String? invoice;
  int? businessId;
  int? partyId;
  num? grandTotal;
  num? paidAmount;
  num? payableDueAmount;
  String? paidStatus;
  int? paymentTypeId;
  DateTime? saleDate;
  List<DueCollect>? dueCollects;
  List<DueInstallment>? dueInstallments;

  Sale({
    this.id,
    this.invoice,
    this.businessId,
    this.partyId,
    this.grandTotal,
    this.paidAmount,
    this.payableDueAmount,
    this.paidStatus,
    this.paymentTypeId,
    this.saleDate,
    this.dueCollects,
    this.dueInstallments,
  });

  factory Sale.fromRawJson(String str) => Sale.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        invoice: json["invoice"],
        businessId: json["business_id"],
        partyId: json["party_id"],
        grandTotal: json["grand_total"]?.toDouble(),
        paidAmount: json["paid_amount"],
        payableDueAmount: json["payable_due_amount"],
        paidStatus: json["paid_status"],
        paymentTypeId: json["payment_type_id"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        dueCollects: json["due_collects"] == null
            ? []
            : List<DueCollect>.from(
                json["due_collects"]!.map((x) => DueCollect.fromJson(x))),
        dueInstallments: json["due_installments"] == null
            ? []
            : List<DueInstallment>.from(json["due_installments"]!
                .map((x) => DueInstallment.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "invoice": invoice,
        "business_id": businessId,
        "party_id": partyId,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "payable_due_amount": payableDueAmount,
        "paid_status": paidStatus,
        "payment_type_id": paymentTypeId,
        "sale_date": saleDate?.toIso8601String(),
        "due_collects": dueCollects == null
            ? []
            : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
        "due_installments": dueInstallments == null
            ? []
            : List<dynamic>.from(dueInstallments!.map((x) => x.toJson())),
      };
}

class DueCollect {
  int? id;
  int? invoiceId;
  int? userId;
  String? invoice;
  PaymentType? paymentType;
  int? paymentTypeId;
  num? amount;
  DateTime? collectDate;
  String? note;
  int? bankId;
  String? transactionid;
  String? image;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  DueCollect({
    this.id,
    this.invoiceId,
    this.userId,
    this.invoice,
    this.paymentType,
    this.paymentTypeId,
    this.amount,
    this.collectDate,
    this.note,
    this.bankId,
    this.transactionid,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory DueCollect.fromRawJson(String str) =>
      DueCollect.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollect.fromJson(Map<String, dynamic> json) {
    return DueCollect(
      id: json["id"],
      invoiceId: json["sale_id"] ?? json["purchase_id"],
      userId: json["user_id"],
      invoice: json["invoice"],
      paymentType: json["payment_type"] == null
          ? null
          : PaymentType.fromJson(json["payment_type"]),
      paymentTypeId: json["payment_type_id"],
      amount: json["amount"]?.toDouble(),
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
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": invoiceId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "collect_date": collectDate?.toIso8601String(),
        "note": note,
        "bank_id": bankId,
        "transactionid": transactionid,
        "image": image,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
      };
}

class PaymentType {
  int? id;
  String? name;

  PaymentType({this.id, this.name});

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

class DueInstallment {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
  int? paymentTypeId;
  num? amount;
  num? passAmount;
  int? passId;
  DateTime? collectDate;
  DateTime? receivedDate;
  int? dayId;
  String? collectStatus;
  String? passStatus;
  String? causeOfPass;
  String? note;
  String? image;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  DueInstallment({
    this.id,
    this.saleId,
    this.userId,
    this.invoice,
    this.paymentTypeId,
    this.amount,
    this.passAmount,
    this.passId,
    this.collectDate,
    this.receivedDate,
    this.dayId,
    this.collectStatus,
    this.passStatus,
    this.causeOfPass,
    this.note,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory DueInstallment.fromRawJson(String str) =>
      DueInstallment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueInstallment.fromJson(Map<String, dynamic> json) => DueInstallment(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"],
        passAmount: json["pass_amount"],
        passId: json["pass_id"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        receivedDate: json["received_date"] == null
            ? null
            : DateTime.parse(json["received_date"]),
        dayId: json["day_id"],
        collectStatus: json["collect_status"],
        passStatus: json["pass_status"],
        causeOfPass: json["cause_of_pass"],
        note: json["note"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "pass_amount": passAmount,
        "pass_id": passId,
        "collect_date": collectDate?.toIso8601String(),
        "received_date": receivedDate?.toIso8601String(),
        "day_id": dayId,
        "collect_status": collectStatus,
        "pass_status": passStatus,
        "cause_of_pass": causeOfPass,
        "note": note,
        "image": image,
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

  factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
