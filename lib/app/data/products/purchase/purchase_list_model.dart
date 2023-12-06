class PurchaseListModel {
  bool? success;
  Message? message;
  Data? data;

  PurchaseListModel({this.success, this.message, this.data});

  PurchaseListModel.fromJson(Map<String, dynamic> json) {
    if (json["success"] is bool) {
      success = json["success"];
    }
    if (json["message"] is Map) {
      message =
          json["message"] == null ? null : Message.fromJson(json["message"]);
    }
    if (json["data"] is Map) {
      data = json["data"] == null ? null : Data.fromJson(json["data"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    if (message != null) {
      _data["message"] = message?.toJson();
    }
    if (data != null) {
      _data["data"] = data?.toJson();
    }
    return _data;
  }
}

class Data {
  Purchase? purchase;
  List<PurchaseGrandInfo>? purchaseGrandInfo;
  List<PurchaseFilterTotal>? purchaseFilterTotal;

  Data({this.purchase, this.purchaseGrandInfo, this.purchaseFilterTotal});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["purchase"] is Map) {
      purchase =
          json["purchase"] == null ? null : Purchase.fromJson(json["purchase"]);
    }
    if (json["purchase_grand_info"] is List) {
      purchaseGrandInfo = json["purchase_grand_info"] == null
          ? null
          : (json["purchase_grand_info"] as List)
              .map((e) => PurchaseGrandInfo.fromJson(e))
              .toList();
    }
    if (json["purchase_filter_total"] is List) {
      purchaseFilterTotal = json["purchase_filter_total"] == null
          ? null
          : (json["purchase_filter_total"] as List)
              .map((e) => PurchaseFilterTotal.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (purchase != null) {
      _data["purchase"] = purchase?.toJson();
    }
    if (purchaseGrandInfo != null) {
      _data["purchase_grand_info"] =
          purchaseGrandInfo?.map((e) => e.toJson()).toList();
    }
    if (purchaseFilterTotal != null) {
      _data["purchase_filter_total"] =
          purchaseFilterTotal?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class PurchaseFilterTotal {
  int? purchaseTotal;
  int? purchasePaid;
  int? purchaseDue;

  PurchaseFilterTotal(
      {this.purchaseTotal, this.purchasePaid, this.purchaseDue});

  PurchaseFilterTotal.fromJson(Map<String, dynamic> json) {
    if (json["purchase_total"] is num) {
      purchaseTotal = (json["purchase_total"] as num).toInt();
    }
    if (json["purchase_paid"] is num) {
      purchasePaid = (json["purchase_paid"] as num).toInt();
    }
    if (json["purchase_due"] is num) {
      purchaseDue = (json["purchase_due"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["purchase_total"] = purchaseTotal;
    _data["purchase_paid"] = purchasePaid;
    _data["purchase_due"] = purchaseDue;
    return _data;
  }
}

class PurchaseGrandInfo {
  int? purchaseTotalAmount;
  int? purchasePaidAmount;
  int? purchaseDueAmount;

  PurchaseGrandInfo(
      {this.purchaseTotalAmount,
      this.purchasePaidAmount,
      this.purchaseDueAmount});

  PurchaseGrandInfo.fromJson(Map<String, dynamic> json) {
    if (json["purchase_total_amount"] is num) {
      purchaseTotalAmount = (json["purchase_total_amount"] as num).toInt();
    }
    if (json["purchase_paid_amount"] is num) {
      purchasePaidAmount = (json["purchase_paid_amount"] as num).toInt();
    }
    if (json["purchase_due_amount"] is num) {
      purchaseDueAmount = (json["purchase_due_amount"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["purchase_total_amount"] = purchaseTotalAmount;
    _data["purchase_paid_amount"] = purchasePaidAmount;
    _data["purchase_due_amount"] = purchaseDueAmount;
    return _data;
  }
}

class Purchase {
  int? currentPage;
  List<PurchaseData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Purchase(
      {this.currentPage,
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
      this.total});

  Purchase.fromJson(Map<String, dynamic> json) {
    if (json["current_page"] is num) {
      currentPage = (json["current_page"] as num).toInt();
    }
    if (json["data"] is List) {
      data = json["data"] == null
          ? null
          : (json["data"] as List)
              .map((e) => PurchaseData.fromJson(e))
              .toList();
    }
    if (json["first_page_url"] is String) {
      firstPageUrl = json["first_page_url"];
    }
    if (json["from"] is num) {
      from = (json["from"] as num).toInt();
    }
    if (json["last_page"] is num) {
      lastPage = (json["last_page"] as num).toInt();
    }
    if (json["last_page_url"] is String) {
      lastPageUrl = json["last_page_url"];
    }
    if (json["links"] is List) {
      links = json["links"] == null
          ? null
          : (json["links"] as List).map((e) => Links.fromJson(e)).toList();
    }
    if (json["next_page_url"] is String) {
      nextPageUrl = json["next_page_url"];
    }
    if (json["path"] is String) {
      path = json["path"];
    }
    if (json["per_page"] is num) {
      perPage = (json["per_page"] as num).toInt();
    }
    prevPageUrl = json["prev_page_url"];
    if (json["to"] is num) {
      to = (json["to"] as num).toInt();
    }
    if (json["total"] is num) {
      total = (json["total"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["current_page"] = currentPage;
    if (data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    _data["first_page_url"] = firstPageUrl;
    _data["from"] = from;
    _data["last_page"] = lastPage;
    _data["last_page_url"] = lastPageUrl;
    if (links != null) {
      _data["links"] = links?.map((e) => e.toJson()).toList();
    }
    _data["next_page_url"] = nextPageUrl;
    _data["path"] = path;
    _data["per_page"] = perPage;
    _data["prev_page_url"] = prevPageUrl;
    _data["to"] = to;
    _data["total"] = total;
    return _data;
  }
}

class Links {
  dynamic url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json["url"];
    if (json["label"] is String) {
      label = json["label"];
    }
    if (json["active"] is bool) {
      active = json["active"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["url"] = url;
    _data["label"] = label;
    _data["active"] = active;
    return _data;
  }
}

class PurchaseData {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  int? warehouseId;
  String? invoice;
  String? purchaseInvoice;
  int? reward;
  int? totalAmount;
  int? discount;
  int? discountPercent;
  int? vatAmount;
  int? vatPercent;
  int? paidAmount;
  int? dueAmount;
  int? grandTotal;
  String? paidStatus;
  int? status;
  int? paymentTypeId;
  dynamic paymentAccountCard;
  String? purchaseDate;
  dynamic dueDate;
  dynamic note;
  dynamic image;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? laravelThroughKey;
  Party? party;
  List<PurchaseDetails>? purchaseDetails;

  PurchaseData(
      {this.id,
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
      this.paidAmount,
      this.dueAmount,
      this.grandTotal,
      this.paidStatus,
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
      this.purchaseDetails});

  PurchaseData.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["business_id"] is num) {
      businessId = (json["business_id"] as num).toInt();
    }
    if (json["user_id"] is num) {
      userId = (json["user_id"] as num).toInt();
    }
    if (json["party_id"] is num) {
      partyId = (json["party_id"] as num).toInt();
    }
    if (json["warehouse_id"] is num) {
      warehouseId = (json["warehouse_id"] as num).toInt();
    }
    if (json["invoice"] is String) {
      invoice = json["invoice"];
    }
    if (json["purchase_invoice"] is String) {
      purchaseInvoice = json["purchase_invoice"];
    }
    if (json["reward"] is num) {
      reward = (json["reward"] as num).toInt();
    }
    if (json["total_amount"] is num) {
      totalAmount = (json["total_amount"] as num).toInt();
    }
    if (json["discount"] is num) {
      discount = (json["discount"] as num).toInt();
    }
    if (json["discount_percent"] is num) {
      discountPercent = (json["discount_percent"] as num).toInt();
    }
    if (json["vat_amount"] is num) {
      vatAmount = (json["vat_amount"] as num).toInt();
    }
    if (json["vat_percent"] is num) {
      vatPercent = (json["vat_percent"] as num).toInt();
    }
    if (json["paid_amount"] is num) {
      paidAmount = (json["paid_amount"] as num).toInt();
    }
    if (json["due_amount"] is num) {
      dueAmount = (json["due_amount"] as num).toInt();
    }
    if (json["grand_total"] is num) {
      grandTotal = (json["grand_total"] as num).toInt();
    }
    if (json["paid_status"] is String) {
      paidStatus = json["paid_status"];
    }
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["payment_type_id"] is num) {
      paymentTypeId = (json["payment_type_id"] as num).toInt();
    }
    paymentAccountCard = json["payment_account_card"];
    if (json["purchase_date"] is String) {
      purchaseDate = json["purchase_date"];
    }
    dueDate = json["due_date"];
    note = json["note"];
    image = json["image"];
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    deletedAt = json["deleted_at"];
    if (json["laravel_through_key"] is num) {
      laravelThroughKey = (json["laravel_through_key"] as num).toInt();
    }
    if (json["party"] is Map) {
      party = json["party"] == null ? null : Party.fromJson(json["party"]);
    }
    if (json["purchase_details"] is List) {
      purchaseDetails = json["purchase_details"] == null
          ? null
          : (json["purchase_details"] as List)
              .map((e) => PurchaseDetails.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["business_id"] = businessId;
    _data["user_id"] = userId;
    _data["party_id"] = partyId;
    _data["warehouse_id"] = warehouseId;
    _data["invoice"] = invoice;
    _data["purchase_invoice"] = purchaseInvoice;
    _data["reward"] = reward;
    _data["total_amount"] = totalAmount;
    _data["discount"] = discount;
    _data["discount_percent"] = discountPercent;
    _data["vat_amount"] = vatAmount;
    _data["vat_percent"] = vatPercent;
    _data["paid_amount"] = paidAmount;
    _data["due_amount"] = dueAmount;
    _data["grand_total"] = grandTotal;
    _data["paid_status"] = paidStatus;
    _data["status"] = status;
    _data["payment_type_id"] = paymentTypeId;
    _data["payment_account_card"] = paymentAccountCard;
    _data["purchase_date"] = purchaseDate;
    _data["due_date"] = dueDate;
    _data["note"] = note;
    _data["image"] = image;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["deleted_at"] = deletedAt;
    _data["laravel_through_key"] = laravelThroughKey;
    if (party != null) {
      _data["party"] = party?.toJson();
    }
    if (purchaseDetails != null) {
      _data["purchase_details"] =
          purchaseDetails?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class PurchaseDetails {
  int? id;
  int? purchaseId;
  int? productId;
  List<String>? serialNo;
  int? quantity;
  int? freeQuantity;
  int? purchasePrice;
  int? totalPrice;
  int? salePrice;
  int? wholesalePrice;
  int? dealerPrice;
  List<dynamic>? variation;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  Product? product;

  PurchaseDetails(
      {this.id,
      this.purchaseId,
      this.productId,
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
      this.product});

  PurchaseDetails.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["purchase_id"] is num) {
      purchaseId = (json["purchase_id"] as num).toInt();
    }
    if (json["product_id"] is num) {
      productId = (json["product_id"] as num).toInt();
    }
    if (json["serial_no"] is List<String>?) {
      serialNo = json["serial_no"] ?? [];
    }
    if (json["quantity"] is num) {
      quantity = (json["quantity"] as num).toInt();
    }
    if (json["free_quantity"] is num) {
      freeQuantity = (json["free_quantity"] as num).toInt();
    }
    if (json["purchase_price"] is num) {
      purchasePrice = (json["purchase_price"] as num).toInt();
    }
    if (json["total_price"] is num) {
      totalPrice = (json["total_price"] as num).toInt();
    }
    if (json["sale_price"] is num) {
      salePrice = (json["sale_price"] as num).toInt();
    }
    if (json["wholesale_price"] is num) {
      wholesalePrice = (json["wholesale_price"] as num).toInt();
    }
    if (json["dealer_price"] is num) {
      dealerPrice = (json["dealer_price"] as num).toInt();
    }
    if (json["variation"] is List) {
      variation = json["variation"] ?? [];
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    deletedAt = json["deleted_at"];
    if (json["product"] is Map) {
      product =
          json["product"] == null ? null : Product.fromJson(json["product"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["purchase_id"] = purchaseId;
    _data["product_id"] = productId;
    if (serialNo != null) {
      _data["serial_no"] = serialNo;
    }
    _data["quantity"] = quantity;
    _data["free_quantity"] = freeQuantity;
    _data["purchase_price"] = purchasePrice;
    _data["total_price"] = totalPrice;
    _data["sale_price"] = salePrice;
    _data["wholesale_price"] = wholesalePrice;
    _data["dealer_price"] = dealerPrice;
    if (variation != null) {
      _data["variation"] = variation;
    }
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["deleted_at"] = deletedAt;
    if (product != null) {
      _data["product"] = product?.toJson();
    }
    return _data;
  }
}

class Product {
  int? id;
  int? businessId;
  int? productCategoryId;
  dynamic brandId;
  dynamic pModelId;
  dynamic unitId;
  dynamic warehouseId;
  String? name;
  int? quantity;
  int? freeQuantity;
  int? lowQuantity;
  int? purchasePrice;
  int? unitPrice;
  int? salePrice;
  int? wholesalePrice;
  int? dealerPrice;
  dynamic discountType;
  int? discount;
  int? discountPercent;
  int? vat;
  List<dynamic>? serialNo;
  dynamic skuCode;
  dynamic warranty;
  List<String>? image;
  dynamic manufacturer;
  dynamic capacity;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  Product(
      {this.id,
      this.businessId,
      this.productCategoryId,
      this.brandId,
      this.pModelId,
      this.unitId,
      this.warehouseId,
      this.name,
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
      this.warranty,
      this.image,
      this.manufacturer,
      this.capacity,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Product.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["business_id"] is num) {
      businessId = (json["business_id"] as num).toInt();
    }
    if (json["product_category_id"] is num) {
      productCategoryId = (json["product_category_id"] as num).toInt();
    }
    brandId = json["brand_id"];
    pModelId = json["p_model_id"];
    unitId = json["unit_id"];
    warehouseId = json["warehouse_id"];
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["quantity"] is num) {
      quantity = (json["quantity"] as num).toInt();
    }
    if (json["free_quantity"] is num) {
      freeQuantity = (json["free_quantity"] as num).toInt();
    }
    if (json["low_quantity"] is num) {
      lowQuantity = (json["low_quantity"] as num).toInt();
    }
    if (json["purchase_price"] is num) {
      purchasePrice = (json["purchase_price"] as num).toInt();
    }
    if (json["unit_price"] is num) {
      unitPrice = (json["unit_price"] as num).toInt();
    }
    if (json["sale_price"] is num) {
      salePrice = (json["sale_price"] as num).toInt();
    }
    if (json["wholesale_price"] is num) {
      wholesalePrice = (json["wholesale_price"] as num).toInt();
    }
    if (json["dealer_price"] is num) {
      dealerPrice = (json["dealer_price"] as num).toInt();
    }
    discountType = json["discount_type"];
    if (json["discount"] is num) {
      discount = (json["discount"] as num).toInt();
    }
    if (json["discount_percent"] is num) {
      discountPercent = (json["discount_percent"] as num).toInt();
    }
    if (json["vat"] is num) {
      vat = (json["vat"] as num).toInt();
    }
    if (json["serial_no"] is List) {
      serialNo = json["serial_no"] ?? [];
    }
    skuCode = json["sku_code"];
    warranty = json["warranty"];
    if (json["image"] is List) {
      image = json["image"] == null ? null : List<String>.from(json["image"]);
    }
    manufacturer = json["manufacturer"];
    capacity = json["capacity"];
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    deletedAt = json["deleted_at"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["business_id"] = businessId;
    _data["product_category_id"] = productCategoryId;
    _data["brand_id"] = brandId;
    _data["p_model_id"] = pModelId;
    _data["unit_id"] = unitId;
    _data["warehouse_id"] = warehouseId;
    _data["name"] = name;
    _data["quantity"] = quantity;
    _data["free_quantity"] = freeQuantity;
    _data["low_quantity"] = lowQuantity;
    _data["purchase_price"] = purchasePrice;
    _data["unit_price"] = unitPrice;
    _data["sale_price"] = salePrice;
    _data["wholesale_price"] = wholesalePrice;
    _data["dealer_price"] = dealerPrice;
    _data["discount_type"] = discountType;
    _data["discount"] = discount;
    _data["discount_percent"] = discountPercent;
    _data["vat"] = vat;
    if (serialNo != null) {
      _data["serial_no"] = serialNo;
    }
    _data["sku_code"] = skuCode;
    _data["warranty"] = warranty;
    if (image != null) {
      _data["image"] = image;
    }
    _data["manufacturer"] = manufacturer;
    _data["capacity"] = capacity;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["deleted_at"] = deletedAt;
    return _data;
  }
}

class Party {
  int? id;
  int? businessId;
  String? name;
  dynamic email;
  String? phone;
  String? partyType;
  dynamic address;
  int? balance;
  int? creditLimit;
  BalanceInfo? balanceInfo;
  String? date;
  dynamic image;
  String? nidPassportImage;
  dynamic reference;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? totalAmount;
  int? totalPaid;
  int? totalDue;

  Party(
      {this.id,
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
      this.totalDue});

  Party.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = (json["id"] as num).toInt();
    }
    if (json["business_id"] is num) {
      businessId = (json["business_id"] as num).toInt();
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    email = json["email"];
    if (json["phone"] is String) {
      phone = json["phone"];
    }
    if (json["party_type"] is String) {
      partyType = json["party_type"];
    }
    address = json["address"];
    if (json["balance"] is num) {
      balance = (json["balance"] as num).toInt();
    }
    if (json["credit_limit"] is num) {
      creditLimit = (json["credit_limit"] as num).toInt();
    }
    if (json["balance_info"] is Map) {
      balanceInfo = json["balance_info"] == null
          ? null
          : BalanceInfo.fromJson(json["balance_info"]);
    }
    if (json["date"] is String) {
      date = json["date"];
    }
    image = json["image"];
    if (json["nid_passport_image"] is String) {
      nidPassportImage = json["nid_passport_image"];
    }
    reference = json["reference"];
    if (json["status"] is num) {
      status = (json["status"] as num).toInt();
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["total-amount"] is num) {
      totalAmount = (json["total-amount"] as num).toInt();
    }
    if (json["total-paid"] is num) {
      totalPaid = (json["total-paid"] as num).toInt();
    }
    if (json["total-due"] is num) {
      totalDue = (json["total-due"] as num).toInt();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["business_id"] = businessId;
    _data["name"] = name;
    _data["email"] = email;
    _data["phone"] = phone;
    _data["party_type"] = partyType;
    _data["address"] = address;
    _data["balance"] = balance;
    _data["credit_limit"] = creditLimit;
    if (balanceInfo != null) {
      _data["balance_info"] = balanceInfo?.toJson();
    }
    _data["date"] = date;
    _data["image"] = image;
    _data["nid_passport_image"] = nidPassportImage;
    _data["reference"] = reference;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["total-amount"] = totalAmount;
    _data["total-paid"] = totalPaid;
    _data["total-due"] = totalDue;
    return _data;
  }
}

class BalanceInfo {
  String? openingBalance;
  String? openingBalanceType;

  BalanceInfo({this.openingBalance, this.openingBalanceType});

  BalanceInfo.fromJson(Map<String, dynamic> json) {
    if (json["opening_balance"] is String) {
      openingBalance = json["opening_balance"];
    }
    if (json["opening_balance_type"] is String) {
      openingBalanceType = json["opening_balance_type"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["opening_balance"] = openingBalance;
    _data["opening_balance_type"] = openingBalanceType;
    return _data;
  }
}

class Message {
  String? message;
  String? alertType;

  Message({this.message, this.alertType});

  Message.fromJson(Map<String, dynamic> json) {
    if (json["message"] is String) {
      message = json["message"];
    }
    if (json["alert-type"] is String) {
      alertType = json["alert-type"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["message"] = message;
    _data["alert-type"] = alertType;
    return _data;
  }
}
