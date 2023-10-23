// To parse this JSON data, do
//
//     final salesListModel = salesListModelFromJson(jsonString);

import 'dart:convert';

SalesListModel salesListModelFromJson(String str) =>
    SalesListModel.fromJson(json.decode(str));

String salesListModelToJson(SalesListModel data) => json.encode(data.toJson());

class SalesListModel {
  bool success;
  Message message;
  Data data;

  SalesListModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory SalesListModel.fromJson(Map<String, dynamic> json) => SalesListModel(
        success: json["success"],
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message.toJson(),
        "data": data.toJson(),
      };
}

class Data {
  Sale sale;

  Data({
    required this.sale,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        sale: Sale.fromJson(json["sale"]),
      );

  Map<String, dynamic> toJson() => {
        "sale": sale.toJson(),
      };
}

class Sale {
  int currentPage;
  List<SaleData> data;
  String firstPageUrl;
  int from;
  int lastPage;
  String lastPageUrl;
  List<Link> links;
  dynamic nextPageUrl;
  String path;
  int perPage;
  dynamic prevPageUrl;
  int to;
  int total;

  Sale({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    required this.nextPageUrl,
    required this.path,
    required this.perPage,
    required this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        currentPage: json["current_page"],
        data:
            List<SaleData>.from(json["data"].map((x) => SaleData.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": List<dynamic>.from(links.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class SaleData {
  int id;
  int businessId;
  int userId;
  int partyId;
  int? warehouseId;
  String invoice;
  int totalAmount;
  int paidAmount;
  int dueAmount;
  int? paymentTypeId;
  String? bankName;
  String? transactionid;
  String? paymentAccountCard;
  int discount;
  int discountPercent;
  int vatPercent;
  int vatAmount;
  DateTime saleDate;
  int dueInstallmentAmount;
  int numInstallment;
  int installmentAmount;
  int? installmentTypeId;
  dynamic note;
  String saleStatus;
  String creditCash;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  int laravelThroughKey;
  Party party;
  List<DueInstallment> dueInstallments;
  List<SaleDetail> saleDetails;

  SaleData({
    required this.id,
    required this.businessId,
    required this.userId,
    required this.partyId,
    required this.warehouseId,
    required this.invoice,
    required this.totalAmount,
    required this.paidAmount,
    required this.dueAmount,
    required this.paymentTypeId,
    required this.bankName,
    required this.transactionid,
    required this.paymentAccountCard,
    required this.discount,
    required this.discountPercent,
    required this.vatPercent,
    required this.vatAmount,
    required this.saleDate,
    required this.dueInstallmentAmount,
    required this.numInstallment,
    required this.installmentAmount,
    required this.installmentTypeId,
    required this.note,
    required this.saleStatus,
    required this.creditCash,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.laravelThroughKey,
    required this.party,
    required this.dueInstallments,
    required this.saleDetails,
  });

  factory SaleData.fromJson(Map<String, dynamic> json) => SaleData(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        paymentTypeId: json["payment_type_id"],
        bankName: json["bank_name"],
        transactionid: json["transactionid"],
        paymentAccountCard: json["payment_account_card"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        vatPercent: json["vat_percent"],
        vatAmount: json["vat_amount"],
        saleDate: DateTime.parse(json["sale_date"]),
        dueInstallmentAmount: json["due_installment_amount"],
        numInstallment: json["num_installment"],
        installmentAmount: json["installment_amount"],
        installmentTypeId: json["installment_type_id"],
        note: json["note"],
        saleStatus: json["sale_status"],
        creditCash: json["credit_cash"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        laravelThroughKey: json["laravel_through_key"],
        party: Party.fromJson(json["party"]),
        dueInstallments: List<DueInstallment>.from(
            json["due_installments"].map((x) => DueInstallment.fromJson(x))),
        saleDetails: List<SaleDetail>.from(
            json["sale_details"].map((x) => SaleDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "invoice": invoice,
        "total_amount": totalAmount,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payment_type_id": paymentTypeId,
        "bank_name": bankName,
        "transactionid": transactionid,
        "payment_account_card": paymentAccountCard,
        "discount": discount,
        "discount_percent": discountPercent,
        "vat_percent": vatPercent,
        "vat_amount": vatAmount,
        "sale_date": saleDate.toIso8601String(),
        "due_installment_amount": dueInstallmentAmount,
        "num_installment": numInstallment,
        "installment_amount": installmentAmount,
        "installment_type_id": installmentTypeId,
        "note": note,
        "sale_status": saleStatus,
        "credit_cash": creditCash,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
        "laravel_through_key": laravelThroughKey,
        "party": party.toJson(),
        "due_installments":
            List<dynamic>.from(dueInstallments.map((x) => x.toJson())),
        "sale_details": List<dynamic>.from(saleDetails.map((x) => x.toJson())),
      };
}

class DueInstallment {
  int id;
  int saleId;
  dynamic userId;
  String invoice;
  dynamic paymentTypeId;
  int amount;
  DateTime collectDate;
  DateTime receivedDate;
  int dayId;
  String collectStatus;
  String passStatus;
  dynamic causeOfPass;
  dynamic note;
  String image;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;

  DueInstallment({
    required this.id,
    required this.saleId,
    required this.userId,
    required this.invoice,
    required this.paymentTypeId,
    required this.amount,
    required this.collectDate,
    required this.receivedDate,
    required this.dayId,
    required this.collectStatus,
    required this.passStatus,
    required this.causeOfPass,
    required this.note,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  factory DueInstallment.fromJson(Map<String, dynamic> json) => DueInstallment(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"],
        collectDate: DateTime.parse(json["collect_date"]),
        receivedDate: DateTime.parse(json["received_date"]),
        dayId: json["day_id"],
        collectStatus: json["collect_status"],
        passStatus: json["pass_status"],
        causeOfPass: json["cause_of_pass"],
        note: json["note"],
        image: json["image"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "collect_date": collectDate.toIso8601String(),
        "received_date": receivedDate.toIso8601String(),
        "day_id": dayId,
        "collect_status": collectStatus,
        "pass_status": passStatus,
        "cause_of_pass": causeOfPass,
        "note": note,
        "image": image,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
      };
}

class Party {
  int id;
  int businessId;
  String name;
  dynamic email;
  String phone;
  String partyType;
  dynamic address;
  int balance;
  int creditLimit;
  BalanceInfo? balanceInfo;
  DateTime? date;
  dynamic image;
  String nidPassportImage;
  dynamic reference;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  int totalAmount;
  int totalPaid;
  int totalDue;

  Party({
    required this.id,
    required this.businessId,
    required this.name,
    required this.email,
    required this.phone,
    required this.partyType,
    required this.address,
    required this.balance,
    required this.creditLimit,
    required this.balanceInfo,
    required this.date,
    required this.image,
    required this.nidPassportImage,
    required this.reference,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.totalAmount,
    required this.totalPaid,
    required this.totalDue,
  });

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
        reference: json["reference"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        totalAmount: json["total-amount"],
        totalPaid: json["total-paid"],
        totalDue: json["total-due"],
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
        "reference": reference,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
      };
}

class BalanceInfo {
  String openingBalance;
  String openingBalanceType;

  BalanceInfo({
    required this.openingBalance,
    required this.openingBalanceType,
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

class SaleDetail {
  int id;
  int saleId;
  int productId;
  List<String> serialNo;
  int quantity;
  int purchasePrice;
  int salePrice;
  int totalPrice;
  int loseProfit;
  List<Variation>? variation;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  Product product;

  SaleDetail({
    required this.id,
    required this.saleId,
    required this.productId,
    required this.serialNo,
    required this.quantity,
    required this.purchasePrice,
    required this.salePrice,
    required this.totalPrice,
    required this.loseProfit,
    required this.variation,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.product,
  });

  factory SaleDetail.fromJson(Map<String, dynamic> json) => SaleDetail(
        id: json["id"],
        saleId: json["sale_id"],
        productId: json["product_id"],
        serialNo: List<String>.from(json["serial_no"].map((x) => x)),
        quantity: json["quantity"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        totalPrice: json["total_price"],
        loseProfit: json["lose_profit"],
        variation: json["variation"] == null
            ? []
            : List<Variation>.from(
                json["variation"]!.map((x) => Variation.fromJson(x))),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        product: Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "product_id": productId,
        "serial_no": List<dynamic>.from(serialNo.map((x) => x)),
        "quantity": quantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "total_price": totalPrice,
        "lose_profit": loseProfit,
        "variation": variation == null
            ? []
            : List<dynamic>.from(variation!.map((x) => x.toJson())),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
        "product": product.toJson(),
      };
}

class Product {
  int id;
  String name;

  Product({
    required this.id,
    required this.name,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Variation {
  String colorId;
  String sizeId;
  String quantity;

  Variation({
    required this.colorId,
    required this.sizeId,
    required this.quantity,
  });

  factory Variation.fromJson(Map<String, dynamic> json) => Variation(
        colorId: json["color_id"],
        sizeId: json["size_id"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "color_id": colorId,
        "size_id": sizeId,
        "quantity": quantity,
      };
}

class Link {
  String? url;
  String label;
  bool active;

  Link({
    required this.url,
    required this.label,
    required this.active,
  });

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
  String message;
  String alertType;

  Message({
    required this.message,
    required this.alertType,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
