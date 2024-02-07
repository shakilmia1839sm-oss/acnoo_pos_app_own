import 'dart:convert';

class DueCollectionListModel {
  bool? success;
  Message? message;
  Data? data;

  DueCollectionListModel({
    this.success,
    this.message,
    this.data,
  });

  factory DueCollectionListModel.fromRawJson(String str) =>
      DueCollectionListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueCollectionListModel.fromJson(Map<String, dynamic> json) =>
      DueCollectionListModel(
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
  List<DueCollection>? dueCollection;

  Data({this.dueCollection});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        dueCollection: json["due_collection"] == null
            ? []
            : List<DueCollection>.from(
                json["due_collection"]!.map((x) => DueCollection.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "due_collection": dueCollection == null
            ? []
            : List<dynamic>.from(dueCollection!.map((x) => x.toJson())),
      };
}

class DueCollection {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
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
  Sale? sale;

  DueCollection({
    this.id,
    this.saleId,
    this.userId,
    this.invoice,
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
    this.sale,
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
        sale: json["sale"] == null ? null : Sale.fromJson(json["sale"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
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
        "sale": sale?.toJson(),
      };
}

class Sale {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  int? warehouseId;
  String? invoice;
  num? totalAmount;
  num? discountPercent;
  num? discount;
  num? vatPercent;
  num? vatAmount;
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
  int? reward;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Party? party;

  Sale({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.warehouseId,
    this.invoice,
    this.totalAmount,
    this.discountPercent,
    this.discount,
    this.vatPercent,
    this.vatAmount,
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
    this.reward,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.party,
  });

  factory Sale.fromRawJson(String str) => Sale.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        discountPercent: json["discount_percent"],
        discount: json["discount"]?.toDouble(),
        vatPercent: json["vat_percent"],
        vatAmount: json["vat_amount"]?.toDouble(),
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
        reward: json["reward"],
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
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "invoice": invoice,
        "total_amount": totalAmount,
        "discount_percent": discountPercent,
        "discount": discount,
        "vat_percent": vatPercent,
        "vat_amount": vatAmount,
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
        "reward": reward,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "party": party?.toJson(),
      };
}

class Party {
  int? id;
  int? businessId;
  String? name;
  String? email;
  String? phone;
  String? partyType;
  String? address;
  num? balance;
  num? creditLimit;
  BalanceInfo? balanceInfo;
  DateTime? date;
  String? image;
  String? nidPassportImage;
  List<Reference>? reference;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Party({
    this.id,
    this.businessId,
    this.name,
    this.email,
    this.phone,
    this.partyType,
    this.address,
    this.balance,
    this.creditLimit,
    this.balanceInfo,
    this.date,
    this.image,
    this.nidPassportImage,
    this.reference,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Party.fromRawJson(String str) => Party.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        partyType: json["party_type"],
        address: json["address"],
        balance: json["balance"],
        creditLimit: json["credit_limit"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        image: json["image"],
        nidPassportImage: json["nid_passport_image"],
        reference: json["reference"] == null
            ? []
            : List<Reference>.from(
                json["reference"]!.map((x) => Reference.fromJson(x))),
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "email": email,
        "phone": phone,
        "party_type": partyType,
        "address": address,
        "balance": balance,
        "credit_limit": creditLimit,
        "balance_info": balanceInfo?.toJson(),
        "date": date?.toIso8601String(),
        "image": image,
        "nid_passport_image": nidPassportImage,
        "reference": reference == null
            ? []
            : List<dynamic>.from(reference!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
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

class Reference {
  String? name;
  String? phone;
  String? email;
  String? address;
  String? nidPassImage;

  Reference({
    this.name,
    this.phone,
    this.email,
    this.address,
    this.nidPassImage,
  });

  factory Reference.fromRawJson(String str) =>
      Reference.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Reference.fromJson(Map<String, dynamic> json) => Reference(
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        nidPassImage: json["nid_pass_image"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "nid_pass_image": nidPassImage,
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
