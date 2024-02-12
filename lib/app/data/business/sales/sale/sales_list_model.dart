class SalesListModel {
  bool? success;
  Message? message;
  Data? data;

  SalesListModel({this.success, this.message, this.data});

  SalesListModel.fromJson(Map<String, dynamic> json) {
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
  Sale? sale;
  List<SaleFilterTotal>? saleFilterTotal;
  num? saleReturnTotal;

  Data({this.sale, this.saleFilterTotal, this.saleReturnTotal});

  Data.fromJson(Map<String, dynamic> json) {
    if (json["sale"] is Map) {
      sale = json["sale"] == null ? null : Sale.fromJson(json["sale"]);
    }
    if (json["sale_filter_total"] is List) {
      saleFilterTotal = json["sale_filter_total"] == null
          ? null
          : (json["sale_filter_total"] as List)
              .map((e) => SaleFilterTotal.fromJson(e))
              .toList();
    }
    if (json["sale_return_total"] is num) {
      saleReturnTotal = json["sale_return_total"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (sale != null) {
      _data["sale"] = sale?.toJson();
    }
    if (saleFilterTotal != null) {
      _data["sale_filter_total"] =
          saleFilterTotal?.map((e) => e.toJson()).toList();
    }
    _data["sale_return_total"] = saleReturnTotal;
    return _data;
  }
}

class SaleFilterTotal {
  num? saleTotal;
  num? salePaid;
  num? saleDue;

  SaleFilterTotal({this.saleTotal, this.salePaid, this.saleDue});

  SaleFilterTotal.fromJson(Map<String, dynamic> json) {
    if (json["sale_total"] is num) {
      saleTotal = json["sale_total"];
    }
    if (json["sale_paid"] is num) {
      salePaid = json["sale_paid"];
    }
    if (json["sale_due"] is num) {
      saleDue = json["sale_due"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["sale_total"] = saleTotal;
    _data["sale_paid"] = salePaid;
    _data["sale_due"] = saleDue;
    return _data;
  }
}

class Sale {
  int? currentPage;
  List<SaleData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Sale(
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

  Sale.fromJson(Map<String, dynamic> json) {
    if (json["current_page"] is num) {
      currentPage = json["current_page"];
    }
    if (json["data"] is List) {
      data = json["data"] == null
          ? null
          : (json["data"] as List).map((e) => SaleData.fromJson(e)).toList();
    }
    if (json["first_page_url"] is String) {
      firstPageUrl = json["first_page_url"];
    }
    if (json["from"] is num) {
      from = json["from"];
    }
    if (json["last_page"] is num) {
      lastPage = json["last_page"];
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
      perPage = json["per_page"];
    }
    prevPageUrl = json["prev_page_url"];
    if (json["to"] is num) {
      to = json["to"];
    }
    if (json["total"] is num) {
      total = json["total"];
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

class SaleData {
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
  String? saleDate;
  String? dueInstallmentDate;
  int? numInstallment;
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
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? laravelThroughKey;
  num? previousDue;
  num? paidAllAmount;
  Party? party;
  List<DueInstallments>? dueInstallments;
  List<SaleDetails>? saleDetails;

  SaleData({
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
    this.laravelThroughKey,
    this.previousDue,
    this.paidAllAmount,
    this.party,
    this.dueInstallments,
    this.saleDetails,
  });

  SaleData.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["business_id"] is num) {
      businessId = json["business_id"];
    }
    if (json["user_id"] is num) {
      userId = json["user_id"];
    }
    if (json["party_id"] is num) {
      partyId = json["party_id"];
    }
    if (json["warehouse_id"] is num) {
      warehouseId = json["warehouse_id"];
    }
    if (json["invoice"] is String) {
      invoice = json["invoice"];
    }
    if (json["total_amount"] is num) {
      totalAmount = json["total_amount"];
    }
    if (json["discount_percent"] is num) {
      discountPercent = json["discount_percent"];
    }
    if (json["discount"] is num) {
      discount = json["discount"];
    }
    if (json["vat_percent"] is num) {
      vatPercent = json["vat_percent"];
    }
    if (json["vat_amount"] is num) {
      vatAmount = json["vat_amount"];
    }
    if (json["service_charge"] is num) {
      serviceCharge = json["service_charge"];
    }

    if (json["grand_total"] is num) {
      grandTotal = json["grand_total"];
    }
    if (json["paid_amount"] is num) {
      paidAmount = json["paid_amount"];
    }
    if (json["due_amount"] is num) {
      dueAmount = json["due_amount"];
    }
    if (json["interest_rate"] is num) {
      interestRate = json["interest_rate"];
    }
    if (json["interest_amount"] is num) {
      interestAmount = json["interest_amount"];
    }
    if (json["payable_due_amount"] is num) {
      payableDueAmount = json["payable_due_amount"];
    }
    if (json["due_installment_amount"] is num) {
      dueInstallmentAmount = json["due_installment_amount"];
    }
    if (json["payment_type_id"] is num) {
      paymentTypeId = json["payment_type_id"];
    }
    if (json["bank_id"] is num) {
      bankId = json["bank_id"];
    }
    if (json["transactionid"] is String) {
      transactionid = json["transactionid"];
    }
    if (json["sale_date"] is String) {
      saleDate = json["sale_date"];
    }
    if (json["due_installment_date"] is String) {
      dueInstallmentDate = json["due_installment_date"];
    }
    if (json["num_installment"] is num) {
      numInstallment = json["num_installment"];
    }
    if (json["installment_amount"] is num) {
      installmentAmount = json["installment_amount"];
    }
    if (json["installment_type_id"] is num) {
      installmentTypeId = json["installment_type_id"];
    }
    if (json["days_id"] is List) {
      daysId =
          json["days_id"] == null ? null : List<String>.from(json["days_id"]);
    }
    if (json["note"] is String) {
      note = json["note"];
    }
    if (json["image"] is String) {
      image = json["image"];
    }
    if (json["sale_status"] is String) {
      saleStatus = json["sale_status"];
    }
    if (json["credit_cash"] is String) {
      creditCash = json["credit_cash"];
    }
    if (json["paid_status"] is String) {
      paidStatus = json["paid_status"];
    }
    if (json["reward"] is num) {
      reward = json["reward"];
    }
    if (json["status"] is num) {
      status = json["status"];
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["deleted_at"] is String) {
      deletedAt = json["deleted_at"];
    }
    if (json["laravel_through_key"] is num) {
      laravelThroughKey = json["laravel_through_key"];
    }
    if (json["previous_due"] is num) {
      previousDue = json["previous_due"];
    }
    if (json["paid_all_amount"] is num) {
      paidAllAmount = json["paid_all_amount"];
    }
    if (json["party"] is Map) {
      party = json["party"] == null ? null : Party.fromJson(json["party"]);
    }
    if (json["due_installments"] is List) {
      dueInstallments = json["due_installments"] == null
          ? null
          : (json["due_installments"] as List)
              .map((e) => DueInstallments.fromJson(e))
              .toList();
    }
    if (json["sale_details"] is List) {
      saleDetails = json["sale_details"] == null
          ? null
          : (json["sale_details"] as List)
              .map((e) => SaleDetails.fromJson(e))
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
    _data["total_amount"] = totalAmount;
    _data["discount_percent"] = discountPercent;
    _data["discount"] = discount;
    _data["vat_percent"] = vatPercent;
    _data["vat_amount"] = vatAmount;
    _data["service_charge"] = serviceCharge;
    _data["grand_total"] = grandTotal;
    _data["paid_amount"] = paidAmount;
    _data["due_amount"] = dueAmount;
    _data["interest_rate"] = interestRate;
    _data["interest_amount"] = interestAmount;
    _data["payable_due_amount"] = payableDueAmount;
    _data["due_installment_amount"] = dueInstallmentAmount;
    _data["payment_type_id"] = paymentTypeId;
    _data["bank_id"] = bankId;
    _data["transactionid"] = transactionid;
    _data["sale_date"] = saleDate;
    _data["due_installment_date"] = dueInstallmentDate;
    _data["num_installment"] = numInstallment;
    _data["installment_amount"] = installmentAmount;
    _data["installment_type_id"] = installmentTypeId;
    if (daysId != null) {
      _data["days_id"] = daysId;
    }
    _data["note"] = note;
    _data["image"] = image;
    _data["sale_status"] = saleStatus;
    _data["credit_cash"] = creditCash;
    _data["paid_status"] = paidStatus;
    _data["reward"] = reward;
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["deleted_at"] = deletedAt;
    _data["laravel_through_key"] = laravelThroughKey;
    _data["previous_due"] = previousDue;
    if (party != null) {
      _data["party"] = party?.toJson();
    }
    if (dueInstallments != null) {
      _data["due_installments"] =
          dueInstallments?.map((e) => e.toJson()).toList();
    }
    if (saleDetails != null) {
      _data["sale_details"] = saleDetails?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class SaleDetails {
  int? id;
  int? saleId;
  int? productId;
  List<String>? serialNo;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? salePrice;
  num? discount;
  String? discountType;
  num? totalPrice;
  num? lossProfit;
  List<dynamic>? variation;
  String? warranty;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Product? product;

  SaleDetails({
    this.id,
    this.saleId,
    this.productId,
    this.serialNo,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.salePrice,
    this.discount,
    this.discountType,
    this.totalPrice,
    this.lossProfit,
    this.variation,
    this.warranty,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.product,
  });

  SaleDetails.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["sale_id"] is num) {
      saleId = json["sale_id"];
    }
    if (json["product_id"] is num) {
      productId = json["product_id"];
    }
    if (json["serial_no"] != null && json["serial_no"] is List) {
      serialNo = List<String>.from(json["serial_no"]?.map((sl) => sl));
    }
    if (json["quantity"] is num) {
      quantity = json["quantity"];
    }
    if (json["free_quantity"] is num) {
      freeQuantity = json["free_quantity"];
    }
    if (json["purchase_price"] is num) {
      purchasePrice = json["purchase_price"];
    }
    if (json["sale_price"] is num) {
      salePrice = json["sale_price"];
    }
    if (json["discount"] is num) {
      discount = json["discount"];
    }
    if (json["discount_type"] is String) {
      discountType = json["discount_type"];
    }
    if (json["total_price"] is num) {
      totalPrice = json["total_price"];
    }
    if (json["loss_profit"] is num) {
      lossProfit = json["loss_profit"];
    }
    if (json["variation"] is List) {
      variation = json["variation"] ?? [];
    }
    if (json["warranty"] is String) {
      warranty = json["warranty"];
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["deleted_at"] is String) {
      deletedAt = json["deleted_at"];
    }
    if (json["product"] is Map) {
      product =
          json["product"] == null ? null : Product.fromJson(json["product"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["sale_id"] = saleId;
    _data["product_id"] = productId;
    if (serialNo != null) {
      _data["serial_no"] = serialNo;
    }
    _data["quantity"] = quantity;
    _data["free_quantity"] = freeQuantity;
    _data["purchase_price"] = purchasePrice;
    _data["sale_price"] = salePrice;
    _data["discount"] = discount;
    _data["discount_type"] = discountType;
    _data["total_price"] = totalPrice;
    _data["loss_profit"] = lossProfit;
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
  String? name;
  int? quantity;
  List<String>? serialNo;

  Product({this.id, this.name, this.quantity, this.serialNo});

  Product.fromJson(Map<String, dynamic> json) {
    if (json["id"] is int) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["quantity"] is int) {
      quantity = json["quantity"];
    }
    if (json["serial_no"] is List?) {
      serialNo = json["serial_no"] == null
          ? null
          : List<String>.from(json["serial_no"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["quantity"] = quantity;
    if (serialNo != null) {
      _data["serial_no"] = serialNo;
    }
    return _data;
  }
}

class DueInstallments {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
  int? paymentTypeId;
  num? amount;
  num? passAmount;
  int? passId;
  String? collectDate;
  String? receivedDate;
  int? dayId;
  String? collectStatus;
  String? passStatus;
  String? causeOfPass;
  String? note;
  String? image;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  DueInstallments(
      {this.id,
      this.saleId,
      this.userId,
      this.invoice,
      this.paymentTypeId,
      this.amount,
      this.passAmount,
      this.passId,
      this.collectDate,
      this.receivedDate,
      this.dayId,
      this.collectStatus,
      this.passStatus,
      this.causeOfPass,
      this.note,
      this.image,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  DueInstallments.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["sale_id"] is num) {
      saleId = json["sale_id"];
    }
    if (json["user_id"] is num) {
      userId = json["user_id"];
    }
    if (json["invoice"] is String) {
      invoice = json["invoice"];
    }
    if (json["payment_type_id"] is num) {
      paymentTypeId = json["payment_type_id"];
    }
    if (json["amount"] is num) {
      amount = json["amount"];
    }
    if (json["pass_amount"] is num) {
      passAmount = json["pass_amount"];
    }
    if (json["pass_id"] is num) {
      passId = json["pass_id"];
    }
    if (json["collect_date"] is String) {
      collectDate = json["collect_date"];
    }
    if (json["received_date"] is String) {
      receivedDate = json["received_date"];
    }
    if (json["day_id"] is num) {
      dayId = json["day_id"];
    }
    if (json["collect_status"] is String) {
      collectStatus = json["collect_status"];
    }
    if (json["pass_status"] is String) {
      passStatus = json["pass_status"];
    }
    if (json["cause_of_pass"] is String) {
      causeOfPass = json["cause_of_pass"];
    }
    if (json["note"] is String) {
      note = json["note"];
    }
    if (json["image"] is String) {
      image = json["image"];
    }
    if (json["status"] is num) {
      status = json["status"];
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["deleted_at"] is String) {
      deletedAt = json["deleted_at"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["sale_id"] = saleId;
    _data["user_id"] = userId;
    _data["invoice"] = invoice;
    _data["payment_type_id"] = paymentTypeId;
    _data["amount"] = amount;
    _data["pass_amount"] = passAmount;
    _data["pass_id"] = passId;
    _data["collect_date"] = collectDate;
    _data["received_date"] = receivedDate;
    _data["day_id"] = dayId;
    _data["collect_status"] = collectStatus;
    _data["pass_status"] = passStatus;
    _data["cause_of_pass"] = causeOfPass;
    _data["note"] = note;
    _data["image"] = image;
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
  String? email;
  String? phone;
  String? partyType;
  String? address;
  num? balance;
  num? creditLimit;
  BalanceInfo? balanceInfo;
  String? date;
  String? image;
  String? nidPassportImage;
  List<Reference>? reference;
  int? status;
  String? createdAt;
  String? updatedAt;
  num? totalAmount;
  num? totalPaid;
  num? totalDue;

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
      id = json["id"];
    }
    if (json["business_id"] is num) {
      businessId = json["business_id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["phone"] is String) {
      phone = json["phone"];
    }
    if (json["party_type"] is String) {
      partyType = json["party_type"];
    }
    if (json["address"] is String) {
      address = json["address"];
    }
    if (json["balance"] is num) {
      balance = json["balance"];
    }
    if (json["credit_limit"] is num) {
      creditLimit = json["credit_limit"];
    }
    if (json["balance_info"] is Map) {
      balanceInfo = json["balance_info"] == null
          ? null
          : BalanceInfo.fromJson(json["balance_info"]);
    }
    if (json["date"] is String) {
      date = json["date"];
    }
    if (json["image"] is String) {
      image = json["image"];
    }
    if (json["nid_passport_image"] is String) {
      nidPassportImage = json["nid_passport_image"];
    }
    if (json["reference"] is List) {
      reference = json["reference"] == null
          ? null
          : (json["reference"] as List)
              .map((e) => Reference.fromJson(e))
              .toList();
    }
    if (json["status"] is num) {
      status = json["status"];
    }
    if (json["created_at"] is String) {
      createdAt = json["created_at"];
    }
    if (json["updated_at"] is String) {
      updatedAt = json["updated_at"];
    }
    if (json["total-amount"] is num) {
      totalAmount = json["total-amount"];
    }
    if (json["total-paid"] is num) {
      totalPaid = json["total-paid"];
    }
    if (json["total-due"] is num) {
      totalDue = json["total-due"];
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
    if (reference != null) {
      _data["reference"] = reference?.map((e) => e.toJson()).toList();
    }
    _data["status"] = status;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["total-amount"] = totalAmount;
    _data["total-paid"] = totalPaid;
    _data["total-due"] = totalDue;
    return _data;
  }
}

class Reference {
  String? name;
  String? phone;
  String? email;
  String? address;
  String? nidPassImage;

  Reference(
      {this.name, this.phone, this.email, this.address, this.nidPassImage});

  Reference.fromJson(Map<String, dynamic> json) {
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["phone"] is String) {
      phone = json["phone"];
    }
    if (json["email"] is String) {
      email = json["email"];
    }
    if (json["address"] is String) {
      address = json["address"];
    }
    if (json["nid_pass_image"] is String) {
      nidPassImage = json["nid_pass_image"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["name"] = name;
    _data["phone"] = phone;
    _data["email"] = email;
    _data["address"] = address;
    _data["nid_pass_image"] = nidPassImage;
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
