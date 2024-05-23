class PurchaseListModel {
  bool? success;
  Message? message;
  Data? data;

  PurchaseListModel({this.success, this.message, this.data});

  factory PurchaseListModel.fromJson(Map<String, dynamic> json) =>
      PurchaseListModel(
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
  List<PurchaseGrandInfo>? purchaseGrandInfo;
  List<PurchaseFilterTotal>? purchaseFilterTotal;

  Data({this.pagination, this.purchaseGrandInfo, this.purchaseFilterTotal});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        pagination: json["purchase"] == null
            ? null
            : Pagination.fromJson(json["purchase"]),
        purchaseGrandInfo: json["purchase_grand_info"] == null
            ? []
            : List<PurchaseGrandInfo>.from(json["purchase_grand_info"]!
                .map((x) => PurchaseGrandInfo.fromJson(x))),
        purchaseFilterTotal: json["purchase_filter_total"] == null
            ? []
            : List<PurchaseFilterTotal>.from(json["purchase_filter_total"]!
                .map((x) => PurchaseFilterTotal.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "purchase": pagination?.toJson(),
        "purchase_grand_info": purchaseGrandInfo == null
            ? []
            : List<dynamic>.from(purchaseGrandInfo!.map((x) => x.toJson())),
        "purchase_filter_total": purchaseFilterTotal == null
            ? []
            : List<dynamic>.from(purchaseFilterTotal!.map((x) => x.toJson())),
      };
}

class Pagination {
  int? currentPage;
  List<PurchaseData>? purchaseList;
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
    this.purchaseList,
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
        purchaseList: json["data"] == null
            ? []
            : List<PurchaseData>.from(
                json["data"]!.map((x) => PurchaseData.fromJson(x))),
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
        "data": purchaseList == null
            ? []
            : List<dynamic>.from(purchaseList!.map((x) => x.toJson())),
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

class PurchaseData {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  String? prefix;
  String? invoice;
  num? reward;
  num? totalAmount;
  num? discount;
  num? discountPercent;
  num? vat;
  num? vatPercent;
  num? serviceCharge;
  num? grandTotal;
  String? paidStatus;
  num? paidAmount;
  num? paidAllAmount;
  num? dueAmount;
  num? payableDueAmount;
  num? previousDueAmount;
  int? status;
  int? paymentTypeId;
  String? paymentAccountCard;
  DateTime? purchaseDate;
  DateTime? dueDate;
  ReturnStatus? returnStatus;
  String? note;
  String? image;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Party? party;
  List<PurchaseDetail>? purchaseDetails;
  PaymentType? paymentType;
  PaymentType? user;

  PurchaseData({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.prefix,
    this.invoice,
    this.reward,
    this.totalAmount,
    this.discount,
    this.discountPercent,
    this.vat,
    this.vatPercent,
    this.serviceCharge,
    this.grandTotal,
    this.paidStatus,
    this.paidAmount,
    this.paidAllAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.previousDueAmount,
    this.status,
    this.paymentTypeId,
    this.paymentAccountCard,
    this.purchaseDate,
    this.dueDate,
    this.returnStatus,
    this.note,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.party,
    this.purchaseDetails,
    this.paymentType,
    this.user,
  });

  factory PurchaseData.fromJson(Map<String, dynamic> json) => PurchaseData(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        reward: json["reward"],
        totalAmount: json["total_amount"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        vat: json["vat"],
        vatPercent: json["vat_percent"],
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"],
        paidAllAmount: json["paid_all_amount"],
        paidStatus: json["paid_status"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        payableDueAmount: json["payable_due_amount"],
        previousDueAmount: json["previous_due_amount"],
        status: json["status"],
        paymentTypeId: json["payment_type_id"],
        paymentAccountCard: json["payment_account_card"],
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        dueDate:
            json["due_date"] == null ? null : DateTime.parse(json["due_date"]),
        returnStatus: json["return_status"] == null
            ? null
            : ReturnStatus.values.byName(json["return_status"]),
        note: json["note"],
        image: json["image"],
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
        purchaseDetails: json["purchase_details"] == null
            ? []
            : List<PurchaseDetail>.from(json["purchase_details"]!
                .map((x) => PurchaseDetail.fromJson(x))),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        user: json["user"] == null ? null : PaymentType.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "prefix": prefix,
        "invoice": invoice,
        "reward": reward,
        "total_amount": totalAmount,
        "discount": discount,
        "discount_percent": discountPercent,
        "vat": vat,
        "vat_percent": vatPercent,
        "service_charge": serviceCharge,
        "grand_total": grandTotal,
        "paid_status": paidStatus,
        "paid_amount": paidAmount,
        "paid_all_amount": paidAllAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "status": status,
        "payment_type_id": paymentTypeId,
        "payment_account_card": paymentAccountCard,
        "purchase_date": purchaseDate?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
        "return_status": returnStatus,
        "note": note,
        "image": image,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "party": party?.toJson(),
        "purchase_details": purchaseDetails == null
            ? []
            : List<dynamic>.from(purchaseDetails!.map((x) => x.toJson())),
        "payment_type": paymentType?.toJson(),
        "user": user?.toJson(),
      };
}

class Party {
  int? id;
  String? partyType;
  String? name;
  String? phone;
  String? email;
  String? address;
  num? balance;
  num? creditLimit;
  BalanceInfo? balanceInfo;

  Party({
    this.id,
    this.partyType,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.balance,
    this.creditLimit,
    this.balanceInfo,
  });

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        partyType: json["party_type"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        balance: json["balance"],
        creditLimit: json["credit_limit"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "party_type": partyType,
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "balance": balance,
        "credit_limit": creditLimit,
        "balance_info": balanceInfo?.toJson(),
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

class PurchaseDetail {
  int? id;
  int? purchaseId;
  int? productId;
  int? warehouseId;
  String? stockCode;
  List<String>? freeSerialNo;
  List<String>? serialNo;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? totalPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;
  num? discountPercent;
  List<Variation>? variation;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  ProductStock? productStock;
  PaymentType? warehouse;

  PurchaseDetail({
    this.id,
    this.purchaseId,
    this.productId,
    this.warehouseId,
    this.stockCode,
    this.freeSerialNo,
    this.serialNo,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.totalPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.discountType,
    this.discount,
    this.discountPercent,
    this.variation,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.productStock,
    this.warehouse,
  });

  factory PurchaseDetail.fromJson(Map<String, dynamic> json) => PurchaseDetail(
        id: json["id"],
        purchaseId: json["purchase_id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        stockCode: json["stock_code"],
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        totalPrice: json["total_price"],
        salePrice: json["sale_price"]?.toDouble(),
        wholesalePrice: json["wholesale_price"]?.toDouble(),
        dealerPrice: json["dealer_price"]?.toDouble(),
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        variation: json["variation"] == null
            ? []
            : List<Variation>.from(
                json["variation"]!.map((x) => Variation.fromJson(x))),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
        productStock: json["product_stock"] == null
            ? null
            : ProductStock.fromJson(json["product_stock"]),
        warehouse: json["warehouse"] == null
            ? null
            : PaymentType.fromJson(json["warehouse"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_id": purchaseId,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "stock_code": stockCode,
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "total_price": totalPrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
        "variation": variation == null
            ? []
            : List<dynamic>.from(variation!.map((x) => x.toJson())),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "product_stock": productStock?.toJson(),
        "warehouse": warehouse?.toJson(),
      };
}

class ProductStock {
  int? id;
  int? productId;
  String? stockCode;
  int? warehouseId;
  int? colorId;
  int? sizeId;
  int? typeId;
  int? capacityId;
  int? weightId;
  int? quantity;
  int? freeQuantity;
  List<String>? serialNo;
  List<String>? freeSerialNo;
  num? purchasePrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;
  num? discountPercent;
  Product? product;
  PaymentType? color;
  PaymentType? size;
  PaymentType? type;
  PaymentType? weight;
  PaymentType? capacity;

  ProductStock({
    this.id,
    this.productId,
    this.stockCode,
    this.warehouseId,
    this.colorId,
    this.sizeId,
    this.typeId,
    this.capacityId,
    this.weightId,
    this.quantity,
    this.freeQuantity,
    this.serialNo,
    this.freeSerialNo,
    this.purchasePrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.discountType,
    this.discount,
    this.discountPercent,
    this.product,
    this.color,
    this.size,
    this.type,
    this.weight,
    this.capacity,
  });

  factory ProductStock.fromJson(Map<String, dynamic> json) => ProductStock(
        id: json["id"],
        productId: json["product_id"],
        stockCode: json["stock_code"],
        warehouseId: json["warehouse_id"],
        colorId: json["color_id"],
        sizeId: json["size_id"],
        typeId: json["type_id"],
        capacityId: json["capacity_id"],
        weightId: json["weight_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"]?.toDouble(),
        wholesalePrice: json["wholesale_price"]?.toDouble(),
        dealerPrice: json["dealer_price"]?.toDouble(),
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        color:
            json["color"] == null ? null : PaymentType.fromJson(json["color"]),
        size: json["size"] == null ? null : PaymentType.fromJson(json["size"]),
        type: json["type"] == null ? null : PaymentType.fromJson(json["type"]),
        weight: json["weight"] == null
            ? null
            : PaymentType.fromJson(json["weight"]),
        capacity: json["capacity"] == null
            ? null
            : PaymentType.fromJson(json["capacity"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "stock_code": stockCode,
        "warehouse_id": warehouseId,
        "color_id": colorId,
        "size_id": sizeId,
        "type_id": typeId,
        "capacity_id": capacityId,
        "weight_id": weightId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
        "product": product?.toJson(),
        "color": color?.toJson(),
        "size": size?.toJson(),
        "type": type?.toJson(),
        "weight": weight?.toJson(),
        "capacity": capacity?.toJson(),
      };
}

class Product {
  int? id;
  int? unitId;
  String? name;
  int? quantity;
  int? freeQuantity;
  PaymentType? unit;
  PaymentType? warranty;

  Product({
    this.id,
    this.unitId,
    this.name,
    this.quantity,
    this.freeQuantity,
    this.unit,
    this.warranty,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        unitId: json["unit_id"],
        name: json["name"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        unit: json["unit"] == null ? null : PaymentType.fromJson(json["unit"]),
        warranty: json["warranty"] == null
            ? null
            : PaymentType.fromJson(json["warranty"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "unit_id": unitId,
        "name": name,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "unit": unit?.toJson(),
        "warranty": warranty?.toJson(),
      };
}

class Variation {
  int? colorId;
  int? sizeId;
  int? weightId;
  int? capacityId;
  int? typeId;

  Variation({
    this.colorId,
    this.sizeId,
    this.weightId,
    this.capacityId,
    this.typeId,
  });

  factory Variation.fromJson(Map<String, dynamic> json) => Variation(
        colorId: json["color_id"],
        sizeId: json["size_id"],
        weightId: json["weight_id"],
        capacityId: json["capacity_id"],
        typeId: json["type_id"],
      );

  Map<String, dynamic> toJson() => {
        "color_id": colorId,
        "size_id": sizeId,
        "weight_id": weightId,
        "capacity_id": capacityId,
        "type_id": typeId,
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

class PurchaseFilterTotal {
  num? purchaseTotal;
  num? purchasePaid;
  num? purchaseDue;

  PurchaseFilterTotal({
    this.purchaseTotal,
    this.purchasePaid,
    this.purchaseDue,
  });

  factory PurchaseFilterTotal.fromJson(Map<String, dynamic> json) =>
      PurchaseFilterTotal(
        purchaseTotal: json["purchase_total"],
        purchasePaid: json["purchase_paid"],
        purchaseDue: json["purchase_due"],
      );

  Map<String, dynamic> toJson() => {
        "purchase_total": purchaseTotal,
        "purchase_paid": purchasePaid,
        "purchase_due": purchaseDue,
      };
}

class PurchaseGrandInfo {
  num? purchaseTotalAmount;
  num? purchasePaidAmount;
  num? purchaseDueAmount;

  PurchaseGrandInfo({
    this.purchaseTotalAmount,
    this.purchasePaidAmount,
    this.purchaseDueAmount,
  });

  factory PurchaseGrandInfo.fromJson(Map<String, dynamic> json) =>
      PurchaseGrandInfo(
        purchaseTotalAmount: json["purchase_total_amount"],
        purchasePaidAmount: json["purchase_paid_amount"],
        purchaseDueAmount: json["purchase_due_amount"],
      );

  Map<String, dynamic> toJson() => {
        "purchase_total_amount": purchaseTotalAmount,
        "purchase_paid_amount": purchasePaidAmount,
        "purchase_due_amount": purchaseDueAmount,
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
