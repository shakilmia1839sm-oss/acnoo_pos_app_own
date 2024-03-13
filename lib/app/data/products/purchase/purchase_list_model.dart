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
  Purchase? purchase;
  List<PurchaseGrandInfo>? purchaseGrandInfo;
  List<PurchaseFilterTotal>? purchaseFilterTotal;

  Data({this.purchase, this.purchaseGrandInfo, this.purchaseFilterTotal});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchase: json["purchase"] == null
            ? null
            : Purchase.fromJson(json["purchase"]),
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
        "purchase": purchase?.toJson(),
        "purchase_grand_info": purchaseGrandInfo == null
            ? []
            : List<dynamic>.from(purchaseGrandInfo!.map((x) => x.toJson())),
        "purchase_filter_total": purchaseFilterTotal == null
            ? []
            : List<dynamic>.from(purchaseFilterTotal!.map((x) => x.toJson())),
      };
}

class Purchase {
  int? currentPage;
  List<PurchaseData>? data;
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

  Purchase({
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

  factory Purchase.fromJson(Map<String, dynamic> json) => Purchase(
        currentPage: json["current_page"],
        data: json["data"] == null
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

class PurchaseData {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  String? prefix;
  String? invoice;
  int? reward;
  num? totalAmount;
  num? discount;
  num? discountPercent;
  num? vat;
  num? vatPercent;
  num? serviceCharge;
  num? grandTotal;
  String? paidStatus;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  int? status;
  int? paymentTypeId;
  String? paymentAccountCard;
  DateTime? purchaseDate;
  DateTime? dueDate;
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
    this.dueAmount,
    this.payableDueAmount,
    this.status,
    this.paymentTypeId,
    this.paymentAccountCard,
    this.purchaseDate,
    this.dueDate,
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
        vat: json["vat"]?.toDouble(),
        vatPercent: json["vat_percent"]?.toDouble(),
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"]?.toDouble(),
        paidStatus: json["paid_status"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"]?.toDouble(),
        payableDueAmount: json["payable_due_amount"]?.toDouble(),
        status: json["status"],
        paymentTypeId: json["payment_type_id"],
        paymentAccountCard: json["payment_account_card"],
        purchaseDate: json["purchase_date"] == null
            ? null
            : DateTime.parse(json["purchase_date"]),
        dueDate:
            json["due_date"] == null ? null : DateTime.parse(json["due_date"]),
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
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "status": status,
        "payment_type_id": paymentTypeId,
        "payment_account_card": paymentAccountCard,
        "purchase_date": purchaseDate?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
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
  String? name;
  String? phone;
  String? email;
  String? address;
  int? balance;
  int? creditLimit;
  BalanceInfo? balanceInfo;

  Party({
    this.id,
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

class PaymentType {
  int? id;
  String? name;

  PaymentType({
    this.id,
    this.name,
  });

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
  List<String>? serialNo;
  int? quantity;
  int? freeQuantity;
  int? purchasePrice;
  int? totalPrice;
  int? salePrice;
  int? wholesalePrice;
  int? dealerPrice;
  List<Variation>? variation;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Product? product;
  PaymentType? warehouse;

  PurchaseDetail({
    this.id,
    this.purchaseId,
    this.productId,
    this.warehouseId,
    this.serialNo,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.totalPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.variation,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.product,
    this.warehouse,
  });

  factory PurchaseDetail.fromJson(Map<String, dynamic> json) => PurchaseDetail(
        id: json["id"],
        purchaseId: json["purchase_id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        totalPrice: json["total_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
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
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        warehouse: json["warehouse"] == null
            ? null
            : PaymentType.fromJson(json["warehouse"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_id": purchaseId,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "total_price": totalPrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "variation": variation == null
            ? []
            : List<dynamic>.from(variation!.map((x) => x)),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "product": product?.toJson(),
        "warehouse": warehouse?.toJson(),
      };
}

class Variation {
  int? id;
  int? colorId;
  int? sizeId;
  int? weightId;
  int? capacityId;
  int? typeId;
  int? quantity;
  List<String>? serialNo;

  Variation({
    this.id,
    this.colorId,
    this.sizeId,
    this.weightId,
    this.capacityId,
    this.typeId,
    this.quantity,
    this.serialNo,
  });

  factory Variation.fromJson(Map<String, dynamic> json) => Variation(
        id: json["id"],
        colorId: int.tryParse(json["color_id"].toString()),
        sizeId: int.tryParse(json["size_id"].toString()),
        weightId: int.tryParse(json["weight_id"].toString()),
        capacityId: int.tryParse(json["capacity_id"].toString()),
        typeId: int.tryParse(json["type_id"].toString()),
        quantity: int.tryParse(json["quantity"].toString()),
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "color_id": colorId,
        "size_id": sizeId,
        "weight_id": weightId,
        "capacity_id": capacityId,
        "type_id": typeId,
        "quantity": quantity,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
      };
}

class Product {
  int? id;
  int? businessId;
  int? productCategoryId;
  int? brandId;
  int? pModelId;
  int? unitId;
  String? name;
  String? productType;
  int? quantity;
  int? freeQuantity;
  int? lowQuantity;
  int? purchasePrice;
  int? unitPrice;
  int? salePrice;
  int? wholesalePrice;
  int? dealerPrice;
  String? discountType;
  int? discount;
  int? discountPercent;
  int? vat;
  List<String>? serialNo;
  String? skuCode;
  int? warrantyId;
  String? image;
  String? manufacturer;
  int? status;
  DateTime? manufacturerDate;
  DateTime? expireDate;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  List<Variation>? productStocks;

  Product({
    this.id,
    this.businessId,
    this.productCategoryId,
    this.brandId,
    this.pModelId,
    this.unitId,
    this.name,
    this.productType,
    this.quantity,
    this.freeQuantity,
    this.lowQuantity,
    this.purchasePrice,
    this.unitPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.discountType,
    this.discount,
    this.discountPercent,
    this.vat,
    this.serialNo,
    this.skuCode,
    this.warrantyId,
    this.image,
    this.manufacturer,
    this.status,
    this.manufacturerDate,
    this.expireDate,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.productStocks,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        businessId: json["business_id"],
        productCategoryId: json["product_category_id"],
        brandId: json["brand_id"],
        pModelId: json["p_model_id"],
        unitId: json["unit_id"],
        name: json["name"],
        productType: json["product_type"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        lowQuantity: json["low_quantity"],
        purchasePrice: json["purchase_price"],
        unitPrice: json["unit_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        vat: json["vat"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        skuCode: json["sku_code"],
        warrantyId: json["warranty_id"],
        // image: json["image"],
        manufacturer: json["manufacturer"],
        status: json["status"],
        manufacturerDate: json["manufacturer_date"] == null
            ? null
            : DateTime.parse(json["manufacturer_date"]),
        expireDate: json["expire_date"] == null
            ? null
            : DateTime.parse(json["expire_date"]),
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
        productStocks: json["product_stocks"] == null
            ? []
            : List<Variation>.from(
                json["product_stocks"]!.map((x) => Variation.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "product_category_id": productCategoryId,
        "brand_id": brandId,
        "p_model_id": pModelId,
        "unit_id": unitId,
        "name": name,
        "product_type": productType,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "low_quantity": lowQuantity,
        "purchase_price": purchasePrice,
        "unit_price": unitPrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
        "vat": vat,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "sku_code": skuCode,
        "warranty_id": warrantyId,
        "image": image,
        "manufacturer": manufacturer,
        "status": status,
        "manufacturer_date": manufacturerDate?.toIso8601String(),
        "expire_date": expireDate?.toIso8601String(),
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "product_stocks": productStocks == null
            ? []
            : List<dynamic>.from(productStocks!.map((x) => x.toJson())),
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
  double? purchaseTotal;
  int? purchasePaid;
  double? purchaseDue;

  PurchaseFilterTotal({
    this.purchaseTotal,
    this.purchasePaid,
    this.purchaseDue,
  });

  factory PurchaseFilterTotal.fromJson(Map<String, dynamic> json) =>
      PurchaseFilterTotal(
        purchaseTotal: json["purchase_total"]?.toDouble(),
        purchasePaid: json["purchase_paid"],
        purchaseDue: json["purchase_due"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "purchase_total": purchaseTotal,
        "purchase_paid": purchasePaid,
        "purchase_due": purchaseDue,
      };
}

class PurchaseGrandInfo {
  double? purchaseTotalAmount;
  int? purchasePaidAmount;
  double? purchaseDueAmount;

  PurchaseGrandInfo({
    this.purchaseTotalAmount,
    this.purchasePaidAmount,
    this.purchaseDueAmount,
  });

  factory PurchaseGrandInfo.fromJson(Map<String, dynamic> json) =>
      PurchaseGrandInfo(
        purchaseTotalAmount: json["purchase_total_amount"]?.toDouble(),
        purchasePaidAmount: json["purchase_paid_amount"],
        purchaseDueAmount: json["purchase_due_amount"]?.toDouble(),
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

  Message({
    this.message,
    this.alertType,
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
