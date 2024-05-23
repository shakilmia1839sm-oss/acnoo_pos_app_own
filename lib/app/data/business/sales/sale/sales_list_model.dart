class SalesListModel {
  bool? success;
  Message? message;
  Data? data;

  SalesListModel({this.success, this.message, this.data});

  factory SalesListModel.fromJson(Map<String, dynamic> json) => SalesListModel(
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
  List<SaleFilterTotal>? saleFilterTotal;
  num? saleReturnTotal;

  Data({this.pagination, this.saleFilterTotal, this.saleReturnTotal});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        pagination:
            json["sale"] == null ? null : Pagination.fromJson(json["sale"]),
        saleFilterTotal: json["sale_filter_total"] == null
            ? []
            : List<SaleFilterTotal>.from(json["sale_filter_total"]!
                .map((x) => SaleFilterTotal.fromJson(x))),
        saleReturnTotal: json["sale_return_total"],
      );

  Map<String, dynamic> toJson() => {
        "sale": pagination?.toJson(),
        "sale_filter_total": saleFilterTotal == null
            ? []
            : List<dynamic>.from(saleFilterTotal!.map((x) => x.toJson())),
        "sale_return_total": saleReturnTotal,
      };
}

class Pagination {
  int? currentPage;
  List<SaleData>? data;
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

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<SaleData>.from(
                json["data"]!.map((x) => SaleData.fromJson(x))),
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

class SaleData {
  int? id;
  int? businessId;
  int? userId;
  User? user;
  int? partyId;
  int? warehouseId;
  String? prefix;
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
  DateTime? saleDate;
  DateTime? dueInstallmentDate;
  int? numInstallment;
  num? installmentAmount;
  int? installmentTypeId;
  List<String>? daysId;
  String? note;
  String? image;
  String? saleStatus;
  String? creditCash;
  String? paidStatus;
  ReturnStatus? returnStatus;
  num? reward;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  num? paidAllAmount;
  num? previousDue;
  Party? party;
  PaymentType? paymentType;
  PaymentType? installmentType;
  List<DueCollect>? dueCollects;
  List<DueInstallment>? dueInstallments;
  List<SaleDetail>? saleDetails;

  SaleData({
    this.id,
    this.businessId,
    this.userId,
    this.user,
    this.partyId,
    this.warehouseId,
    this.prefix,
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
    this.returnStatus,
    this.reward,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.paidAllAmount,
    this.previousDue,
    this.party,
    this.paymentType,
    this.installmentType,
    this.dueCollects,
    this.dueInstallments,
    this.saleDetails,
  });

  factory SaleData.fromJson(Map<String, dynamic> json) => SaleData(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        discountPercent: json["discount_percent"],
        discount: json["discount"],
        vatPercent: json["vat_percent"],
        vatAmount: json["vat"],
        serviceCharge: json["service_charge"],
        grandTotal: json["grand_total"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        interestRate: json["interest_rate"],
        interestAmount: json["interest_amount"],
        payableDueAmount: json["payable_due_amount"],
        dueInstallmentAmount: json["due_installment_amount"],
        paymentTypeId: json["payment_type_id"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        dueInstallmentDate: json["due_installment_date"] == null
            ? null
            : DateTime.parse(json["due_installment_date"]),
        numInstallment: json["num_installment"],
        installmentAmount: json["installment_amount"],
        installmentTypeId: json["installment_type_id"],
        daysId: json["days_id"] == null
            ? []
            : List<String>.from(json["days_id"]!.map((x) => x)),
        note: json["note"],
        image: json["image"],
        saleStatus: json["sale_status"],
        creditCash: json["credit_cash"],
        paidStatus: json["paid_status"],
        returnStatus: json["return_status"] == null
            ? null
            : ReturnStatus.values.byName(json["return_status"]),
        reward: json["reward"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
        paidAllAmount: json["paid_all_amount"],
        previousDue: json["previous_due"] ?? json["previous_due_amount"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
        installmentType: json["installment_type"] == null
            ? null
            : PaymentType.fromJson(json["installment_type"]),
        dueCollects: json["due_collects"] == null
            ? []
            : List<DueCollect>.from(
                json["due_collects"]!.map((x) => DueCollect.fromJson(x))),
        dueInstallments: json["due_installments"] == null
            ? []
            : List<DueInstallment>.from(json["due_installments"]!
                .map((x) => DueInstallment.fromJson(x))),
        saleDetails: json["sale_details"] == null
            ? []
            : List<SaleDetail>.from(
                json["sale_details"]!.map((x) => SaleDetail.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "prefix": prefix,
        "invoice": invoice,
        "total_amount": totalAmount,
        "discount_percent": discountPercent,
        "discount": discount,
        "vat_percent": vatPercent,
        "vat": vatAmount,
        "service_charge": serviceCharge,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "interest_rate": interestRate,
        "interest_amount": interestAmount,
        "payable_due_amount": payableDueAmount,
        "due_installment_amount": dueInstallmentAmount,
        "payment_type_id": paymentTypeId,
        "bank_id": bankId,
        "transactionid": transactionid,
        "sale_date": saleDate?.toIso8601String(),
        "due_installment_date": dueInstallmentDate?.toIso8601String(),
        "num_installment": numInstallment,
        "installment_amount": installmentAmount,
        "installment_type_id": installmentTypeId,
        "days_id":
            daysId == null ? [] : List<dynamic>.from(daysId!.map((x) => x)),
        "note": note,
        "image": image,
        "sale_status": saleStatus,
        "credit_cash": creditCash,
        "paid_status": paidStatus,
        "reward": reward,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "paid_all_amount": paidAllAmount,
        "party": party?.toJson(),
        "previous_due": previousDue,
        "payment_type": paymentType?.toJson(),
        "installment_type": installmentType?.toJson(),
        "due_collects": dueCollects == null
            ? []
            : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
        "due_installments": dueInstallments == null
            ? []
            : List<dynamic>.from(dueInstallments!.map((x) => x.toJson())),
        "sale_details": saleDetails == null
            ? []
            : List<dynamic>.from(saleDetails!.map((x) => x.toJson())),
      };
}

class DueCollect {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
  int? paymentTypeId;
  num? amount;
  num? remainingDueAmount;
  DateTime? collectDate;
  String? note;
  int? bankId;
  String? transactionid;
  String? image;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  PaymentType? paymentType;

  DueCollect({
    this.id,
    this.saleId,
    this.userId,
    this.invoice,
    this.paymentTypeId,
    this.amount,
    this.remainingDueAmount,
    this.collectDate,
    this.note,
    this.bankId,
    this.transactionid,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.paymentType,
  });

  factory DueCollect.fromJson(Map<String, dynamic> json) => DueCollect(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"],
        remainingDueAmount: json["remaining_due_amount"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        note: json["note"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        image: json["image"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        paymentType: json["payment_type"] == null
            ? null
            : PaymentType.fromJson(json["payment_type"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "remaining_due_amount": remainingDueAmount,
        "collect_date": collectDate?.toIso8601String(),
        "note": note,
        "bank_id": bankId,
        "transactionid": transactionid,
        "image": image,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "payment_type": paymentType?.toJson(),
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

class DueInstallment {
  int? id;
  int? saleId;
  int? userId;
  String? invoice;
  int? paymentTypeId;
  num? amount;
  num? passAmount;
  int? passId;
  DateTime? collectDate;
  DateTime? receivedDate;
  int? dayId;
  String? collectStatus;
  String? passStatus;
  String? causeOfPass;
  String? note;
  String? image;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  DueInstallment({
    this.id,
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
  });

  factory DueInstallment.fromJson(Map<String, dynamic> json) => DueInstallment(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"],
        passAmount: json["pass_amount"],
        passId: json["pass_id"],
        collectDate: json["collect_date"] == null
            ? null
            : DateTime.parse(json["collect_date"]),
        receivedDate: json["received_date"] == null
            ? null
            : DateTime.parse(json["received_date"]),
        dayId: json["day_id"],
        collectStatus: json["collect_status"],
        passStatus: json["pass_status"],
        causeOfPass: json["cause_of_pass"],
        note: json["note"],
        image: json["image"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "pass_amount": passAmount,
        "pass_id": passId,
        "collect_date": collectDate?.toIso8601String(),
        "received_date": receivedDate?.toIso8601String(),
        "day_id": dayId,
        "collect_status": collectStatus,
        "pass_status": passStatus,
        "cause_of_pass": causeOfPass,
        "note": note,
        "image": image,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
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

class SaleDetail {
  int? id;
  int? saleId;
  int? productId;
  int? warehouseId;
  String? stockCode;
  List<String>? serialNo;
  List<String>? freeSerialNo;
  List<String>? saleFreeSerialNo;
  int? saleFreeQuantity;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? salePrice;
  num? saleDiscountPrice;
  num? discount;
  String? discountType;
  num? totalPrice;
  num? lossProfit;
  List<Variation>? variation;
  String? warranty;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  ProductStock? productStock;

  SaleDetail({
    this.id,
    this.saleId,
    this.productId,
    this.warehouseId,
    this.stockCode,
    this.serialNo,
    this.freeSerialNo,
    this.saleFreeSerialNo,
    this.saleFreeQuantity,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.salePrice,
    this.saleDiscountPrice,
    this.discount,
    this.discountType,
    this.totalPrice,
    this.lossProfit,
    this.variation,
    this.warranty,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.productStock,
  });

  factory SaleDetail.fromJson(Map<String, dynamic> json) => SaleDetail(
        id: json["id"],
        saleId: json["sale_id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        stockCode: json["stock_code"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        saleFreeSerialNo: json["sale_free_serial_no"] == null
            ? []
            : List<String>.from(json["sale_free_serial_no"]!.map((x) => x)),
        saleFreeQuantity: json["sale_free_quantity"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        saleDiscountPrice: json["sale_discount_price"]?.toDouble(),
        discount: json["discount"],
        discountType: json["discount_type"],
        totalPrice: json["total_price"],
        lossProfit: json["loss_profit"]?.toDouble(),
        variation: json["variation"] == null
            ? []
            : List<Variation>.from(
                json["variation"]!.map((x) => Variation.fromJson(x))),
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
        productStock: json["product_stock"] == null
            ? null
            : ProductStock.fromJson(json["product_stock"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "stock_code": stockCode,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "sale_discount_price": saleDiscountPrice,
        "discount": discount,
        "discount_type": discountType,
        "total_price": totalPrice,
        "loss_profit": lossProfit,
        "variation": variation == null
            ? []
            : List<dynamic>.from(variation!.map((x) => x.toJson())),
        "warranty": warranty,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "product_stock": productStock?.toJson(),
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
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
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

  Product({
    this.id,
    this.unitId,
    this.name,
    this.quantity,
    this.freeQuantity,
    this.unit,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        unitId: json["unit_id"],
        name: json["name"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        unit: json["unit"] == null ? null : PaymentType.fromJson(json["unit"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "unit_id": unitId,
        "name": name,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "unit": unit?.toJson(),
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

class SaleFilterTotal {
  num? saleTotal;
  num? salePaid;
  num? saleDue;

  SaleFilterTotal({this.saleTotal, this.salePaid, this.saleDue});

  factory SaleFilterTotal.fromJson(Map<String, dynamic> json) =>
      SaleFilterTotal(
        saleTotal: json["sale_total"],
        salePaid: json["sale_paid"],
        saleDue: json["sale_due"],
      );

  Map<String, dynamic> toJson() => {
        "sale_total": saleTotal,
        "sale_paid": salePaid,
        "sale_due": saleDue,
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

enum ReturnStatus {
  Return("Return"),
  FullReturn("Full Return");

  final String? displayTag;

  const ReturnStatus(this.displayTag);
}
