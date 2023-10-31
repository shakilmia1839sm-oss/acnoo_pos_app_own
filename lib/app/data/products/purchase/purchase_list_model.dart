class PurchaseListModel {
  PurchaseListModel({
    this.success,
    this.message,
    this.data,
  });

  PurchaseListModel.fromJson(dynamic json) {
    success = json['success'];
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  bool? success;
  Message? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    if (message != null) {
      map['message'] = message?.toJson();
    }
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }
}

class Data {
  Data({
    this.purchase,
  });

  Data.fromJson(dynamic json) {
    if (json['purchase'] != null) {
      purchase = [];
      json['purchase'].forEach((v) {
        purchase?.add(Purchase.fromJson(v));
      });
    }
  }

  List<Purchase>? purchase;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (purchase != null) {
      map['purchase'] = purchase?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Purchase {
  Purchase({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.warehouseId,
    this.invoice,
    this.reward,
    this.totalAmount,
    this.paidAmount,
    this.dueAmount,
    this.discount,
    this.discountPercent,
    this.vatAmount,
    this.vatPercent,
    this.status,
    this.paymentTypeId,
    this.paymentAccountCard,
    this.purchaseDate,
    this.dueDate,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.laravelThroughKey,
    this.party,
    this.purchaseDetails,
  });

  Purchase.fromJson(dynamic json) {
    id = json['id'];
    businessId = json['business_id'];
    userId = json['user_id'];
    partyId = json['party_id'];
    warehouseId = json['warehouse_id'];
    invoice = json['invoice'];
    reward = json['reward'];
    totalAmount = json['total_amount'];
    paidAmount = json['paid_amount'];
    dueAmount = json['due_amount'];
    discount = json['discount'];
    discountPercent = json['discount_percent'];
    vatAmount = json['vat_amount'];
    vatPercent = json['vat_percent'];
    status = json['status'];
    paymentTypeId = json['payment_type_id'];
    paymentAccountCard = json['payment_account_card'];
    purchaseDate = json['purchase_date'];
    dueDate = json['due_date'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    laravelThroughKey = json['laravel_through_key'];
    party = json['party'] != null ? Party.fromJson(json['party']) : null;
    if (json['purchase_details'] != null) {
      purchaseDetails = [];
      json['purchase_details'].forEach((v) {
        purchaseDetails?.add(PurchaseDetails.fromJson(v));
      });
    }
  }

  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  dynamic warehouseId;
  String? invoice;
  int? reward;
  num? totalAmount;
  num? paidAmount;
  num? dueAmount;
  num? discount;
  num? discountPercent;
  num? vatAmount;
  num? vatPercent;
  int? status;
  int? paymentTypeId;
  dynamic paymentAccountCard;
  String? purchaseDate;
  String? dueDate;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? laravelThroughKey;
  Party? party;
  List<PurchaseDetails>? purchaseDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['business_id'] = businessId;
    map['user_id'] = userId;
    map['party_id'] = partyId;
    map['warehouse_id'] = warehouseId;
    map['invoice'] = invoice;
    map['reward'] = reward;
    map['total_amount'] = totalAmount;
    map['paid_amount'] = paidAmount;
    map['due_amount'] = dueAmount;
    map['discount'] = discount;
    map['discount_percent'] = discountPercent;
    map['vat_amount'] = vatAmount;
    map['vat_percent'] = vatPercent;
    map['status'] = status;
    map['payment_type_id'] = paymentTypeId;
    map['payment_account_card'] = paymentAccountCard;
    map['purchase_date'] = purchaseDate;
    map['due_date'] = dueDate;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    map['laravel_through_key'] = laravelThroughKey;
    if (party != null) {
      map['party'] = party?.toJson();
    }
    if (purchaseDetails != null) {
      map['purchase_details'] =
          purchaseDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class PurchaseDetails {
  PurchaseDetails({
    this.id,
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
    this.product,
  });

  PurchaseDetails.fromJson(dynamic json) {
    id = json['id'];
    purchaseId = json['purchase_id'];
    productId = json['product_id'];
    serialNo =
        json['serial_no'] != null ? json['serial_no'].cast<String>() : [];
    quantity = json['quantity'];
    freeQuantity = json['free_quantity'];
    purchasePrice = json['purchase_price'];
    totalPrice = json['total_price'];
    salePrice = json['sale_price'];
    wholesalePrice = json['wholesale_price'];
    dealerPrice = json['dealer_price'];
    if (json['variation'] != null) {
      variation = [];
      json['variation'].forEach((v) {
        variation?.add(v);
      });
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    product =
        json['product'] != null ? Product.fromJson(json['product']) : null;
  }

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

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['purchase_id'] = purchaseId;
    map['product_id'] = productId;
    map['serial_no'] = serialNo;
    map['quantity'] = quantity;
    map['free_quantity'] = freeQuantity;
    map['purchase_price'] = purchasePrice;
    map['total_price'] = totalPrice;
    map['sale_price'] = salePrice;
    map['wholesale_price'] = wholesalePrice;
    map['dealer_price'] = dealerPrice;
    if (variation != null) {
      map['variation'] = variation?.map((v) => v.toJson()).toList();
    }
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    if (product != null) {
      map['product'] = product?.toJson();
    }
    return map;
  }
}

class Product {
  Product({
    this.id,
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
    this.deletedAt,
  });

  Product.fromJson(dynamic json) {
    id = json['id'];
    businessId = json['business_id'];
    productCategoryId = json['product_category_id'];
    brandId = json['brand_id'];
    pModelId = json['p_model_id'];
    unitId = json['unit_id'];
    warehouseId = json['warehouse_id'];
    name = json['name'];
    quantity = json['quantity'];
    freeQuantity = json['free_quantity'];
    lowQuantity = json['low_quantity'];
    purchasePrice = json['purchase_price'];
    unitPrice = json['unit_price'];
    salePrice = json['sale_price'];
    wholesalePrice = json['wholesale_price'];
    dealerPrice = json['dealer_price'];
    discountType = json['discount_type'];
    discount = json['discount'];
    discountPercent = json['discount_percent'];
    vat = json['vat'];
    if (json['serial_no'] != null) {
      serialNo = [];
      json['serial_no'].forEach((v) {
        serialNo?.add(v);
      });
    }
    skuCode = json['sku_code'];
    warranty = json['warranty'];
    image = json['image'];
    manufacturer = json['manufacturer'];
    capacity = json['capacity'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  int? id;
  int? businessId;
  int? productCategoryId;
  int? brandId;
  int? pModelId;
  int? unitId;
  int? warehouseId;
  String? name;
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
  List<dynamic>? serialNo;
  String? skuCode;
  String? warranty;
  dynamic image;
  String? manufacturer;
  String? capacity;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['business_id'] = businessId;
    map['product_category_id'] = productCategoryId;
    map['brand_id'] = brandId;
    map['p_model_id'] = pModelId;
    map['unit_id'] = unitId;
    map['warehouse_id'] = warehouseId;
    map['name'] = name;
    map['quantity'] = quantity;
    map['free_quantity'] = freeQuantity;
    map['low_quantity'] = lowQuantity;
    map['purchase_price'] = purchasePrice;
    map['unit_price'] = unitPrice;
    map['sale_price'] = salePrice;
    map['wholesale_price'] = wholesalePrice;
    map['dealer_price'] = dealerPrice;
    map['discount_type'] = discountType;
    map['discount'] = discount;
    map['discount_percent'] = discountPercent;
    map['vat'] = vat;
    if (serialNo != null) {
      map['serial_no'] = serialNo?.map((v) => v.toJson()).toList();
    }
    map['sku_code'] = skuCode;
    map['warranty'] = warranty;
    map['image'] = image;
    map['manufacturer'] = manufacturer;
    map['capacity'] = capacity;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    return map;
  }
}

class Party {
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
    this.totalamount,
    this.totalpaid,
    this.totaldue,
  });

  Party.fromJson(dynamic json) {
    id = json['id'];
    businessId = json['business_id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    partyType = json['party_type'];
    address = json['address'];
    balance = json['balance'];
    creditLimit = json['credit_limit'];
    balanceInfo = json['balance_info'] != null
        ? BalanceInfo.fromJson(json['balance_info'])
        : null;
    date = json['date'];
    image = json['image'];
    nidPassportImage = json['nid_passport_image'];
    if (json['reference'] != null) {
      reference = [];
      json['reference'].forEach((v) {
        reference?.add(Reference.fromJson(v));
      });
    }
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    totalamount = json['total-amount'];
    totalpaid = json['total-paid'];
    totaldue = json['total-due'];
  }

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
  List<Reference>? reference;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? totalamount;
  int? totalpaid;
  int? totaldue;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['business_id'] = businessId;
    map['name'] = name;
    map['email'] = email;
    map['phone'] = phone;
    map['party_type'] = partyType;
    map['address'] = address;
    map['balance'] = balance;
    map['credit_limit'] = creditLimit;
    if (balanceInfo != null) {
      map['balance_info'] = balanceInfo?.toJson();
    }
    map['date'] = date;
    map['image'] = image;
    map['nid_passport_image'] = nidPassportImage;
    if (reference != null) {
      map['reference'] = reference?.map((v) => v.toJson()).toList();
    }
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['total-amount'] = totalamount;
    map['total-paid'] = totalpaid;
    map['total-due'] = totaldue;
    return map;
  }
}

class Reference {
  Reference({
    this.name,
    this.phone,
    this.email,
    this.address,
    this.nidPassImage,
  });

  Reference.fromJson(dynamic json) {
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    address = json['address'];
    nidPassImage = json['nid_pass_image'];
  }

  String? name;
  String? phone;
  dynamic email;
  dynamic address;
  String? nidPassImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['phone'] = phone;
    map['email'] = email;
    map['address'] = address;
    map['nid_pass_image'] = nidPassImage;
    return map;
  }
}

class BalanceInfo {
  BalanceInfo({
    this.openingBalance,
    this.openingBalanceType,
  });

  BalanceInfo.fromJson(dynamic json) {
    openingBalance = json['opening_balance'];
    openingBalanceType = json['opening_balance_type'];
  }

  String? openingBalance;
  String? openingBalanceType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['opening_balance'] = openingBalance;
    map['opening_balance_type'] = openingBalanceType;
    return map;
  }
}

class Message {
  Message({
    this.message,
    this.alerttype,
  });

  Message.fromJson(dynamic json) {
    message = json['message'];
    alerttype = json['alert-type'];
  }

  String? message;
  String? alerttype;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['alert-type'] = alerttype;
    return map;
  }
}
