import 'dart:convert';

class PurchaseListModel {
  bool? success;
  Message? message;
  Data? data;

  PurchaseListModel({
    this.success,
    this.message,
    this.data,
  });

  factory PurchaseListModel.fromRawJson(String str) =>
      PurchaseListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Data({
    this.purchase,
    this.purchaseGrandInfo,
    this.purchaseFilterTotal,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  dynamic nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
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

  factory Purchase.fromRawJson(String str) =>
      Purchase.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  int? warehouseId;
  String? invoice;
  String? purchaseInvoice;
  num? reward;
  num? totalAmount;
  num? discount;
  num? discountPercent;
  num? vatAmount;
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
  int? laravelThroughKey;
  Party? party;
  List<PurchaseDetail>? purchaseDetails;
  PaymentType? paymentType;
  PaymentType? user;
  PaymentType? warehouse;

  PurchaseData({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.warehouseId,
    this.invoice,
    this.purchaseInvoice,
    this.reward,
    this.totalAmount,
    this.discount,
    this.discountPercent,
    this.vatAmount,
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
    this.laravelThroughKey,
    this.party,
    this.purchaseDetails,
    this.paymentType,
    this.user,
    this.warehouse,
  });

  factory PurchaseData.fromRawJson(String str) =>
      PurchaseData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurchaseData.fromJson(Map<String, dynamic> json) => PurchaseData(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        invoice: json["invoice"],
        purchaseInvoice: json["purchase_invoice"],
        reward: json["reward"],
        totalAmount: json["total_amount"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        vatAmount: json["vat"],
        vatPercent: json["vat_percent"],
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"],
        paidStatus: json["paid_status"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        payableDueAmount: json["payable_due_amount"],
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
        deletedAt: json["deleted_at"],
        laravelThroughKey: json["laravel_through_key"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        purchaseDetails: json["purchase_details"] == null
            ? []
            : List<PurchaseDetail>.from(json["purchase_details"]!
                .map((x) => PurchaseDetail.fromJson(x))),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        user: json["user"] == null ? null : PaymentType.fromJson(json["user"]),
        warehouse: json["warehouse"] == null
            ? null
            : PaymentType.fromJson(json["warehouse"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "invoice": invoice,
        "purchase_invoice": purchaseInvoice,
        "reward": reward,
        "total_amount": totalAmount,
        "discount": discount,
        "discount_percent": discountPercent,
        "vat": vatAmount,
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
        "deleted_at": deletedAt,
        "laravel_through_key": laravelThroughKey,
        "party": party?.toJson(),
        "purchase_details": purchaseDetails == null
            ? []
            : List<dynamic>.from(purchaseDetails!.map((x) => x.toJson())),
        "payment_type": paymentType?.toJson(),
        "user": user?.toJson(),
        "warehouse": warehouse?.toJson(),
      };
}

class PaymentType {
  int? id;
  String? name;

  PaymentType({
    this.id,
    this.name,
  });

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
  num? totalAmount;
  num? totalPaid;
  num? totalDue;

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
    this.totalAmount,
    this.totalPaid,
    this.totalDue,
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
        "reference": reference == null
            ? []
            : List<dynamic>.from(reference!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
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

class PurchaseDetail {
  int? id;
  int? purchaseId;
  int? productId;
  List<String>? serialNo;
  int? quantity;
  int? freeQuantity;
  num? discount;
  num? purchasePrice;
  num? totalPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  List<dynamic>? variation;
  String? warranty;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  Product? product;

  PurchaseDetail({
    this.id,
    this.purchaseId,
    this.productId,
    this.serialNo,
    this.quantity,
    this.freeQuantity,
    this.discount,
    this.purchasePrice,
    this.totalPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.variation,
    this.warranty,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.product,
  });

  factory PurchaseDetail.fromRawJson(String str) =>
      PurchaseDetail.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurchaseDetail.fromJson(Map<String, dynamic> json) => PurchaseDetail(
        id: json["id"],
        purchaseId: json["purchase_id"],
        productId: json["product_id"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        quantity: json["quantity"],
        discount: json["discount"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        totalPrice: json["total_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        variation: json["variation"] == null
            ? []
            : List<dynamic>.from(json["variation"]!.map((x) => x)),
        warranty: json["warranty"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "purchase_id": purchaseId,
        "product_id": productId,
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
      };
}

class Product {
  int? id;
  int? businessId;
  int? productCategoryId;
  int? brandId;
  int? pModelId;
  int? unitId;
  int? warehouseId;
  String? name;
  String? productType;
  int? quantity;
  int? freeQuantity;
  int? lowQuantity;
  num? purchasePrice;
  num? unitPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;
  num? discountPercent;
  num? vat;
  List<String>? serialNo;
  String? skuCode;
  int? warrantyId;
  List<String>? image;
  String? manufacturer;
  int? status;
  DateTime? manufacturerDate;
  DateTime? expireDate;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;

  Product({
    this.id,
    this.businessId,
    this.productCategoryId,
    this.brandId,
    this.pModelId,
    this.unitId,
    this.warehouseId,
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
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        businessId: json["business_id"],
        productCategoryId: json["product_category_id"],
        brandId: json["brand_id"],
        pModelId: json["p_model_id"],
        unitId: json["unit_id"],
        warehouseId: json["warehouse_id"],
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
        image: json["image"] == null
            ? []
            : List<String>.from(json["image"]!.map((x) => x)),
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "product_category_id": productCategoryId,
        "brand_id": brandId,
        "p_model_id": pModelId,
        "unit_id": unitId,
        "warehouse_id": warehouseId,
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
        "image": image == null ? [] : List<dynamic>.from(image!.map((x) => x)),
        "manufacturer": manufacturer,
        "status": status,
        "manufacturer_date":
            "${manufacturerDate!.year.toString().padLeft(4, '0')}-${manufacturerDate!.month.toString().padLeft(2, '0')}-${manufacturerDate!.day.toString().padLeft(2, '0')}",
        "expire_date":
            "${expireDate!.year.toString().padLeft(4, '0')}-${expireDate!.month.toString().padLeft(2, '0')}-${expireDate!.day.toString().padLeft(2, '0')}",
        "description": description,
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

class PurchaseFilterTotal {
  num? purchaseTotal;
  num? purchasePaid;
  num? purchaseDue;

  PurchaseFilterTotal({
    this.purchaseTotal,
    this.purchasePaid,
    this.purchaseDue,
  });

  factory PurchaseFilterTotal.fromRawJson(String str) =>
      PurchaseFilterTotal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  factory PurchaseGrandInfo.fromRawJson(String str) =>
      PurchaseGrandInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
