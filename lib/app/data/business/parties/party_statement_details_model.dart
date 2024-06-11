class PartyStatementDetailsModel {
  bool? success;
  Message? message;
  Data? data;

  PartyStatementDetailsModel({this.success, this.message, this.data});

  factory PartyStatementDetailsModel.fromJson(Map<String, dynamic> json) =>
      PartyStatementDetailsModel(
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
  Party? party;
  List<Transaction>? transactions;
  Pagination? pagination;
  num? salePurchaseTotal;
  num? salePurchaseDue;
  num? collectPaymentDue;
  num? salePurchasePaid;
  num? salePurchaseReturn;
  num? receivedAmount;
  num? salePurchaseTotalAll;
  num? salePurchasePaidAll;
  num? salePurchaseDueAll;
  num? collectPaymentDueAll;
  num? salePurchaseReturnAll;
  num? receivedAmountAll;

  Data({
    this.party,
    this.transactions,
    this.pagination,
    this.salePurchaseTotal,
    this.salePurchaseDue,
    this.collectPaymentDue,
    this.salePurchasePaid,
    this.salePurchaseReturn,
    this.receivedAmount,
    this.salePurchaseTotalAll,
    this.salePurchasePaidAll,
    this.salePurchaseDueAll,
    this.collectPaymentDueAll,
    this.salePurchaseReturnAll,
    this.receivedAmountAll,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        transactions: json["transaction"] == null
            ? []
            : List<Transaction>.from(
                json["transaction"]!.map((x) => Transaction.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
        salePurchaseTotal: json["salePurchaseTotal"]?.toDouble(),
        salePurchaseDue: json["salePurchaseDue"],
        collectPaymentDue: json["collectPaymentDue"],
        salePurchasePaid: json["salePurchasePaid"]?.toDouble(),
        salePurchaseReturn: json["salePurchaseReturn"],
        receivedAmount: json["receivedAmount"]?.toDouble(),
        salePurchaseTotalAll: json["salePurchaseTotalAll"]?.toDouble(),
        salePurchasePaidAll: json["salePurchasePaidAll"]?.toDouble(),
        salePurchaseDueAll: json["salePurchaseDueAll"],
        collectPaymentDueAll: json["collectPaymentDueAll"],
        salePurchaseReturnAll: json["salePurchaseReturnAll"],
        receivedAmountAll: json["receivedAmountAll"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "party": party?.toJson(),
        "transaction": transactions == null
            ? []
            : List<dynamic>.from(transactions!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
        "salePurchaseTotal": salePurchaseTotal,
        "salePurchaseDue": salePurchaseDue,
        "collectPaymentDue": collectPaymentDue,
        "salePurchasePaid": salePurchasePaid,
        "salePurchaseReturn": salePurchaseReturn,
        "receivedAmount": receivedAmount,
        "salePurchaseTotalAll": salePurchaseTotalAll,
        "salePurchasePaidAll": salePurchasePaidAll,
        "salePurchaseDueAll": salePurchaseDueAll,
        "collectPaymentDueAll": collectPaymentDueAll,
        "salePurchaseReturnAll": salePurchaseReturnAll,
        "receivedAmountAll": receivedAmountAll,
      };
}

class Party {
  int? id;
  String? name;
  String? phone;
  String? email;
  String? address;
  num? balance;
  BalanceInfo? balanceInfo;
  DateTime? createdAt;

  Party({
    this.id,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.balance,
    this.balanceInfo,
    this.createdAt,
  });

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        balance: json["balance"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "balance": balance,
        "balance_info": balanceInfo?.toJson(),
        "created_at": createdAt?.toIso8601String(),
      };
}

class BalanceInfo {
  String? openingBalance;
  String? openingBalanceType;

  BalanceInfo({this.openingBalance, this.openingBalanceType});

  factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
      );

  Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
      };
}

class Pagination {
  int? total;
  int? perPage;
  int? currentPage;
  int? lastPage;
  String? nextPageUrl;
  String? prevPageUrl;

  Pagination({
    this.total,
    this.perPage,
    this.currentPage,
    this.lastPage,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        total: json["total"],
        perPage: json["per_page"],
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        nextPageUrl: json["next_page_url"],
        prevPageUrl: json["prev_page_url"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "per_page": perPage,
        "current_page": currentPage,
        "last_page": lastPage,
        "next_page_url": nextPageUrl,
        "prev_page_url": prevPageUrl,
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
  int? saleId;
  int? purchaseId;
  int? partyId;
  int? userId;
  User? user;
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
  String? receivedStatus;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  int? warehouseId;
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
  DateTime? saleDate;
  DateTime? dueInstallmentDate;
  num? numInstallment;
  num? installmentAmount;
  int? installmentTypeId;
  List<String>? daysId;
  String? saleStatus;
  String? creditCash;
  String? paidStatus;
  ReturnStatus? returnStatus;
  num? reward;
  String? paymentAccountCard;
  DateTime? purchaseDate;
  DateTime? dueDate;

  Transactionable({
    this.id,
    this.businessId,
    this.saleId,
    this.partyId,
    this.userId,
    this.user,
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
    this.receivedStatus,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.warehouseId,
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
    this.saleDate,
    this.dueInstallmentDate,
    this.numInstallment,
    this.installmentAmount,
    this.installmentTypeId,
    this.daysId,
    this.saleStatus,
    this.creditCash,
    this.paidStatus,
    this.returnStatus,
    this.reward,
    this.purchaseId,
    this.paymentAccountCard,
    this.purchaseDate,
    this.dueDate,
  });

  factory Transactionable.fromJson(Map<String, dynamic> json) =>
      Transactionable(
        id: json["id"],
        businessId: json["business_id"],
        saleId: json["sale_id"],
        partyId: json["party_id"],
        userId: json["user_id"],
        user: json["user"] == null ? null : User.fromJson(json['user']),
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
        receivedStatus: json["received_status"],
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
        warehouseId: json["warehouse_id"],
        totalAmount: json["total_amount"],
        discountPercent: json["discount_percent"],
        discount: json["discount"],
        vatPercent: json["vat_percent"],
        vat: json["vat"],
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        interestRate: json["interest_rate"],
        interestAmount: json["interest_amount"],
        payableDueAmount: json["payable_due_amount"],
        dueInstallmentAmount: json["due_installment_amount"],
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
        saleStatus: json["sale_status"],
        creditCash: json["credit_cash"],
        paidStatus: json["paid_status"],
        returnStatus: json["return_status"] == null
            ? null
            : ReturnStatus.values.byName(json["return_status"]),
        reward: json["reward"],
        purchaseId: json["purchase_id"],
        paymentAccountCard: json["payment_account_card"],
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        dueDate:
            json["due_date"] == null ? null : DateTime.parse(json["due_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "sale_id": saleId,
        "party_id": partyId,
        "user_id": userId,
        "user": user?.toJson(),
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
        "received_status": receivedStatus,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "warehouse_id": warehouseId,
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
        "sale_date": saleDate?.toIso8601String(),
        "due_installment_date": dueInstallmentDate?.toIso8601String(),
        "num_installment": numInstallment,
        "installment_amount": installmentAmount,
        "installment_type_id": installmentTypeId,
        "days_id":
            daysId == null ? [] : List<dynamic>.from(daysId!.map((x) => x)),
        "sale_status": saleStatus,
        "credit_cash": creditCash,
        "paid_status": paidStatus,
        "return_status": returnStatus,
        "reward": reward,
        "purchase_id": purchaseId,
        "payment_account_card": paymentAccountCard,
        "purchase_date": purchaseDate?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
      };
}

class User {
  int? id;
  String? name;
  String? email;
  String? phone;

  User({this.id, this.name, this.email, this.phone});

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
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
