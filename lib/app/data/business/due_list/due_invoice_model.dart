import 'dart:convert';

class DueInvoiceModel {
  bool? success;
  Message? message;
  DueInvoice? data;

  DueInvoiceModel({this.success, this.message, this.data});

  factory DueInvoiceModel.fromRawJson(String str) =>
      DueInvoiceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueInvoiceModel.fromJson(Map<String, dynamic> json) =>
      DueInvoiceModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : DueInvoice.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class DueInvoice {
  String? invoiceID;
  String? userId;
  String? amount;
  String? paymentTypeId;
  String? note;
  String? bankId;
  String? transactionid;
  DateTime? collectDate;
  int? status;
  String? invoice;
  DateTime? updatedAt;
  DateTime? createdAt;
  int? id;
  User? user;
  PaymentType? paymentType;
  Sale? sale;
  Purchase? purchase;

  DueInvoice({
    this.invoiceID,
    this.userId,
    this.amount,
    this.paymentTypeId,
    this.note,
    this.bankId,
    this.transactionid,
    this.collectDate,
    this.status,
    this.invoice,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.user,
    this.paymentType,
    this.sale,
    this.purchase,
  });

  factory DueInvoice.fromRawJson(String str) =>
      DueInvoice.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DueInvoice.fromJson(Map<String, dynamic> json) => DueInvoice(
        invoiceID: json["sale_id"] ?? json["purchase_id"],
        userId: json["user_id"],
        amount: json["amount"],
        paymentTypeId: json["payment_type_id"],
        note: json["note"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        status: json["status"],
        invoice: json["invoice"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        id: json["id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        sale: json["sale"] == null ? null : Sale.fromJson(json["sale"]),
        purchase: json["purchase"] == null
            ? null
            : Purchase.fromJson(json["purchase"]),
      );

  Map<String, dynamic> toJson() => {
        "sale_id": invoiceID,
        "user_id": userId,
        "amount": amount,
        "payment_type_id": paymentTypeId,
        "note": note,
        "bank_id": bankId,
        "transactionid": transactionid,
        "collect_date": collectDate?.toIso8601String(),
        "status": status,
        "invoice": invoice,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
        "user": user?.toJson(),
        "payment_type": paymentType?.toJson(),
        "sale": sale?.toJson(),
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

class Sale {
  int? id;
  int? partyId;
  Party? party;

  Sale({
    this.id,
    this.partyId,
    this.party,
  });

  factory Sale.fromRawJson(String str) => Sale.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        partyId: json["party_id"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "party_id": partyId,
        "party": party?.toJson(),
      };
}

class Purchase {
  int? id;
  int? partyId;
  Party? party;

  Purchase({this.id, this.partyId, this.party});

  factory Purchase.fromRawJson(String str) =>
      Purchase.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        id: json["id"],
        partyId: json["party_id"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "party_id": partyId,
        "party": party?.toJson(),
      };
}

class Party {
  int? id;
  String? partyType;
  String? name;
  String? phone;
  String? email;
  String? address;
  num? totalAmount;
  num? totalPaid;
  num? totalDue;

  Party({
    this.id,
    this.partyType,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.totalAmount,
    this.totalPaid,
    this.totalDue,
  });

  factory Party.fromRawJson(String str) => Party.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        partyType: json["party_type"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        totalAmount: json["total-amount"],
        totalPaid: json["total-paid"],
        totalDue: json["total-due"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
      };
}

class User {
  int? id;
  dynamic name;
  String? email;
  dynamic phone;

  User({
    this.id,
    this.name,
    this.email,
    this.phone,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
