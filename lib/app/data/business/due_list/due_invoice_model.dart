class DueInvoiceModel {
  bool? success;
  Message? message;
  List<DueInvoice>? data;

  DueInvoiceModel({this.success, this.message, this.data});

  factory DueInvoiceModel.fromJson(Map<String, dynamic> json) =>
      DueInvoiceModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null
            ? []
            : List<DueInvoice>.from(
                json["data"]!.map(
                  (x) => DueInvoice.fromJson(x),
                ),
              ),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data == null
            ? []
            : List<dynamic>.from(
                data!.map(
                  (x) => x.toJson(),
                ),
              ),
      };
}

class DueInvoice {
  int? invoiceID;
  int? userId;
  num? amount;
  int? paymentTypeId;
  String? note;
  int? partyId;
  int? businessId;
  String? receivedStatus;
  int? collectStatus;
  DateTime? collectDate;
  int? status;
  num? remainingDueAmount;
  String? prefix;
  String? invoice;
  DateTime? updatedAt;
  DateTime? createdAt;
  int? id;
  Sale? sale;
  Sale? purchase;
  User? user;
  PaymentType? paymentType;
  Party? party;

  DueInvoice({
    this.invoiceID,
    this.userId,
    this.amount,
    this.paymentTypeId,
    this.note,
    this.partyId,
    this.businessId,
    this.receivedStatus,
    this.collectStatus,
    this.collectDate,
    this.status,
    this.remainingDueAmount,
    this.prefix,
    this.invoice,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.sale,
    this.purchase,
    this.user,
    this.paymentType,
    this.party,
  });

  factory DueInvoice.fromJson(Map<String, dynamic> json) => DueInvoice(
        invoiceID: int.tryParse(
          (json["sale_id"] ?? json["purchase_id"]).toString(),
        ),
        userId: int.tryParse(json["user_id"].toString()),
        amount: num.tryParse(json["amount"].toString()),
        paymentTypeId: int.tryParse(json["payment_type_id"].toString()),
        note: json["note"],
        partyId: int.tryParse(json["party_id"].toString()),
        businessId: int.tryParse(json["business_id"].toString()),
        receivedStatus: json["received_status"],
        collectStatus: json["collect_status"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        status: json["status"],
        remainingDueAmount: json["remaining_due_amount"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        id: json["id"],
        sale: json["sale"] == null ? null : Sale.fromJson(json["sale"]),
        purchase:
            json["purchase"] == null ? null : Sale.fromJson(json["purchase"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
      );

  Map<String, dynamic> toJson() => {
        "sale_id": invoiceID,
        "user_id": userId,
        "amount": amount,
        "payment_type_id": paymentTypeId,
        "note": note,
        "party_id": partyId,
        "business_id": businessId,
        "received_status": receivedStatus,
        "collect_date": collectDate?.toIso8601String(),
        "status": status,
        "remaining_due_amount": remainingDueAmount,
        "prefix": prefix,
        "invoice": invoice,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "id": id,
        "sale": sale?.toJson(),
        "user": user?.toJson(),
        "payment_type": paymentType?.toJson(),
        "party": party?.toJson(),
      };
}

class Party {
  int? id;
  String? name;
  String? phone;
  dynamic address;
  dynamic email;
  String? partyType;

  Party({
    this.id,
    this.name,
    this.phone,
    this.address,
    this.email,
    this.partyType,
  });

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        name: json["name"],
        phone: json["phone"],
        address: json["address"],
        email: json["email"],
        partyType: json["party_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "address": address,
        "email": email,
        "party_type": partyType,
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

class Sale {
  int? id;
  int? partyId;
  String? prefix;
  String? invoice;

  Sale({this.id, this.partyId, this.prefix, this.invoice});

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        partyId: json["party_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "party_id": partyId,
        "prefix": prefix,
        "invoice": invoice,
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
