class DueListModel {
  bool? success;
  Message? message;
  List<DueData>? data;

  DueListModel({this.success, this.message, this.data});

  DueListModel.fromJson(Map<String, dynamic> json) {
    if (json["success"] is bool) {
      success = json["success"];
    }
    if (json["message"] is Map) {
      message =
          json["message"] == null ? null : Message.fromJson(json["message"]);
    }
    if (json["data"] is List) {
      data = json["data"] == null
          ? null
          : (json["data"] as List).map((e) => DueData.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    if (message != null) {
      _data["message"] = message?.toJson();
    }
    if (data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class DueData {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  int? warehouseId;
  String? invoice;
  int? totalAmount;
  int? discountPercent;
  int? discount;
  int? vatPercent;
  int? vatAmount;
  int? grandTotal;
  int? paidAmount;
  double? dueAmount;
  int? interestRate;
  int? interestAmount;
  double? payableDueAmount;
  double? dueInstallmentAmount;
  int? paymentTypeId;
  dynamic bankId;
  dynamic transactionid;
  String? saleDate;
  dynamic dueInstallmentDate;
  int? numInstallment;
  int? installmentAmount;
  dynamic installmentTypeId;
  List<dynamic>? daysId;
  dynamic note;
  dynamic image;
  String? saleStatus;
  String? creditCash;
  String? paidStatus;
  int? reward;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? laravelThroughKey;
  int? totalPaid;
  Party? party;

  DueData(
      {this.id,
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
      this.totalPaid,
      this.party});

  DueData.fromJson(Map<String, dynamic> json) {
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
    if (json["total_amount"] is num) {
      totalAmount = (json["total_amount"] as num).toInt();
    }
    if (json["discount_percent"] is num) {
      discountPercent = (json["discount_percent"] as num).toInt();
    }
    if (json["discount"] is num) {
      discount = (json["discount"] as num).toInt();
    }
    if (json["vat_percent"] is num) {
      vatPercent = (json["vat_percent"] as num).toInt();
    }
    if (json["vat_amount"] is num) {
      vatAmount = (json["vat_amount"] as num).toInt();
    }
    if (json["grand_total"] is num) {
      grandTotal = (json["grand_total"] as num).toInt();
    }
    if (json["paid_amount"] is num) {
      paidAmount = (json["paid_amount"] as num).toInt();
    }
    if (json["due_amount"] is num) {
      dueAmount = (json["due_amount"] as num).toDouble();
    }
    if (json["interest_rate"] is num) {
      interestRate = (json["interest_rate"] as num).toInt();
    }
    if (json["interest_amount"] is num) {
      interestAmount = (json["interest_amount"] as num).toInt();
    }
    if (json["payable_due_amount"] is num) {
      payableDueAmount = (json["payable_due_amount"] as num).toDouble();
    }
    if (json["due_installment_amount"] is num) {
      dueInstallmentAmount = (json["due_installment_amount"] as num).toDouble();
    }
    if (json["payment_type_id"] is num) {
      paymentTypeId = (json["payment_type_id"] as num).toInt();
    }
    bankId = json["bank_id"];
    transactionid = json["transactionid"];
    if (json["sale_date"] is String) {
      saleDate = json["sale_date"];
    }
    dueInstallmentDate = json["due_installment_date"];
    if (json["num_installment"] is num) {
      numInstallment = (json["num_installment"] as num).toInt();
    }
    if (json["installment_amount"] is num) {
      installmentAmount = (json["installment_amount"] as num).toInt();
    }
    installmentTypeId = json["installment_type_id"];
    if (json["days_id"] is List) {
      daysId = json["days_id"] ?? [];
    }
    note = json["note"];
    image = json["image"];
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
      reward = (json["reward"] as num).toInt();
    }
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
    if (json["laravel_through_key"] is num) {
      laravelThroughKey = (json["laravel_through_key"] as num).toInt();
    }
    if (json["total-paid"] is num) {
      totalPaid = (json["total-paid"] as num).toInt();
    }
    if (json["party"] is Map) {
      party = json["party"] == null ? null : Party.fromJson(json["party"]);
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
    _data["total-paid"] = totalPaid;
    if (party != null) {
      _data["party"] = party?.toJson();
    }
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
