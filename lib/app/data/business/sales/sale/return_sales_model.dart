class SalesReturnListModel {
  bool? success;
  Message? message;
  Data? data;

  SalesReturnListModel({this.success, this.message, this.data});

  factory SalesReturnListModel.fromJson(Map<String, dynamic> json) =>
      SalesReturnListModel(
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
  num? totalGrandTotal;
  Pagination? pagination;

  Data({this.totalGrandTotal, this.pagination});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        totalGrandTotal: json["total_grand_total"],
        pagination: json["sale-return"] == null
            ? null
            : Pagination.fromJson(json["sale-return"]),
      );

  Map<String, dynamic> toJson() => {
        "total_grand_total": totalGrandTotal,
        "sale-return": pagination?.toJson(),
      };
}

class Pagination {
  int? currentPage;
  List<SaleReturnData>? saleReturnList;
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
    this.saleReturnList,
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
        saleReturnList: json["data"] == null
            ? []
            : List<SaleReturnData>.from(
                json["data"]!.map((x) => SaleReturnData.fromJson(x))),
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
        "data": saleReturnList == null
            ? []
            : List<dynamic>.from(saleReturnList!.map((x) => x.toJson())),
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

class SaleReturnData {
  int? id;
  int? businessId;
  int? saleId;
  int? userId;
  int? partyId;
  String? prefix;
  String? invoice;
  num? totalAmount;
  num? discount;
  num? grandTotal;
  num? paidDue;
  num? paidAmount;
  String? paymentBy;
  String? dueInfo;
  DateTime? returnDate;
  String? note;
  String? image;
  int? paidStatus;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  User? user;
  Party? party;
  List<SaleReturnDetail>? saleReturnDetails;
  Sale? sale;

  SaleReturnData({
    this.id,
    this.businessId,
    this.saleId,
    this.userId,
    this.partyId,
    this.prefix,
    this.invoice,
    this.totalAmount,
    this.discount,
    this.grandTotal,
    this.paidDue,
    this.paidAmount,
    this.paymentBy,
    this.dueInfo,
    this.returnDate,
    this.note,
    this.image,
    this.paidStatus,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.party,
    this.saleReturnDetails,
    this.sale,
  });

  factory SaleReturnData.fromJson(Map<String, dynamic> json) => SaleReturnData(
        id: json["id"],
        businessId: json["business_id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        discount: json["discount"],
        grandTotal: json["grand_total"],
        paidDue: json["paid_due"],
        paidAmount: json["paid_amount"],
        paymentBy: json["payment_by"],
        dueInfo: json["due_info"],
        returnDate: json["return_date"] == null
            ? null
            : DateTime.parse(json["return_date"]),
        note: json["note"],
        image: json["image"],
        paidStatus: json["paid_status"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        saleReturnDetails: json["sale_return_details"] == null
            ? []
            : List<SaleReturnDetail>.from(json["sale_return_details"]!
                .map((x) => SaleReturnDetail.fromJson(x))),
        sale: json["sale"] == null ? null : Sale.fromJson(json["sale"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "sale_id": saleId,
        "user_id": userId,
        "party_id": partyId,
        "prefix": prefix,
        "invoice": invoice,
        "total_amount": totalAmount,
        "discount": discount,
        "grand_total": grandTotal,
        "paid_due": paidDue,
        "paid_amount": paidAmount,
        "payment_by": paymentBy,
        "due_info": dueInfo,
        "return_date": returnDate?.toIso8601String(),
        "note": note,
        "image": image,
        "paid_status": paidStatus,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "user": user?.toJson(),
        "party": party?.toJson(),
        "sale_return_details": saleReturnDetails == null
            ? []
            : List<dynamic>.from(saleReturnDetails!.map((x) => x.toJson())),
        "sale": sale?.toJson(),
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

class Sale {
  int? id;
  int? businessId;
  int? userId;
  int? partyId;
  int? warehouseId;
  String? prefix;
  String? invoice;
  num? totalAmount;
  num? discountPercent;
  num? discount;
  num? vatPercent;
  num? vat;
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
  num? numInstallment;
  num? installmentAmount;
  int? installmentTypeId;
  List<String>? daysId;
  String? note;
  String? image;
  String? saleStatus;
  String? creditCash;
  String? paidStatus;
  String? returnStatus;
  num? reward;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  List<SaleDetail>? saleDetails;

  Sale({
    this.id,
    this.businessId,
    this.userId,
    this.partyId,
    this.warehouseId,
    this.prefix,
    this.invoice,
    this.totalAmount,
    this.discountPercent,
    this.discount,
    this.vatPercent,
    this.vat,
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
    this.saleDetails,
  });

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        discountPercent: json["discount_percent"],
        discount: json["discount"],
        vatPercent: json["vat_percent"],
        vat: json["vat"],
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
        returnStatus: json["return_status"],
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
        saleDetails: json["sale_details"] == null
            ? []
            : List<SaleDetail>.from(
                json["sale_details"]!.map((x) => SaleDetail.fromJson(x))),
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
        "vat": vat,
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
        "return_status": returnStatus,
        "reward": reward,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "sale_details": saleDetails == null
            ? []
            : List<dynamic>.from(saleDetails!.map((x) => x.toJson())),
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

  SaleDetail copyWith({
    int? id,
    int? saleId,
    int? productId,
    int? warehouseId,
    String? stockCode,
    List<String>? serialNo,
    List<String>? freeSerialNo,
    List<String>? saleFreeSerialNo,
    int? saleFreeQuantity,
    int? quantity,
    int? freeQuantity,
    num? purchasePrice,
    num? salePrice,
    num? saleDiscountPrice,
    num? discount,
    String? discountType,
    num? totalPrice,
    num? lossProfit,
    List<Variation>? variation,
    String? warranty,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    ProductStock? productStock,
  }) {
    return SaleDetail(
      id: id ?? this.id,
      saleId: saleId ?? this.saleId,
      productId: productId ?? this.productId,
      warehouseId: warehouseId ?? this.warehouseId,
      stockCode: stockCode ?? this.stockCode,
      serialNo: serialNo ?? this.serialNo,
      freeSerialNo: freeSerialNo ?? this.freeSerialNo,
      saleFreeSerialNo: saleFreeSerialNo ?? this.saleFreeSerialNo,
      saleFreeQuantity: saleFreeQuantity ?? this.saleFreeQuantity,
      quantity: quantity ?? this.quantity,
      freeQuantity: freeQuantity ?? this.freeQuantity,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      salePrice: salePrice ?? this.salePrice,
      saleDiscountPrice: saleDiscountPrice ?? this.saleDiscountPrice,
      discount: discount ?? this.discount,
      discountType: discountType ?? this.discountType,
      totalPrice: totalPrice ?? this.totalPrice,
      lossProfit: lossProfit ?? this.lossProfit,
      variation: variation ?? this.variation,
      warranty: warranty ?? this.warranty,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      productStock: productStock ?? this.productStock,
    );
  }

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
        saleDiscountPrice: json["sale_discount_price"],
        discount: json["discount"],
        discountType: json["discount_type"],
        totalPrice: json["total_price"],
        lossProfit: json["loss_profit"],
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
        "sale_free_serial_no": saleFreeSerialNo == null
            ? []
            : List<dynamic>.from(saleFreeSerialNo!.map((x) => x)),
        "sale_free_quantity": saleFreeQuantity,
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
        "deleted_at": deletedAt?.toIso8601String(),
        "product_stock": productStock?.toJson(),
      };
}

class ProductStock {
  int? id;
  int? productId;
  int? warehouseId;
  int? typeId;
  int? colorId;
  int? sizeId;
  int? weightId;
  int? capacityId;
  String? stockCode;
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
  List<String>? serialNo;
  List<String>? freeSerialNo;
  DateTime? createdAt;
  DateTime? updatedAt;
  Product? product;
  Capacity? color;
  Capacity? size;
  Capacity? type;
  Capacity? capacity;
  Capacity? weight;
  Capacity? warehouse;

  ProductStock({
    this.id,
    this.productId,
    this.warehouseId,
    this.typeId,
    this.colorId,
    this.sizeId,
    this.weightId,
    this.capacityId,
    this.stockCode,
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
    this.serialNo,
    this.freeSerialNo,
    this.createdAt,
    this.updatedAt,
    this.product,
    this.color,
    this.size,
    this.type,
    this.capacity,
    this.weight,
    this.warehouse,
  });

  factory ProductStock.fromJson(Map<String, dynamic> json) => ProductStock(
        id: json["id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        typeId: json["type_id"],
        colorId: json["color_id"],
        sizeId: json["size_id"],
        weightId: json["weight_id"],
        capacityId: json["capacity_id"],
        stockCode: json["stock_code"],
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
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        color: json["color"] == null ? null : Capacity.fromJson(json["color"]),
        size: json["size"] == null ? null : Capacity.fromJson(json["size"]),
        type: json["type"] == null ? null : Capacity.fromJson(json["type"]),
        capacity: json["capacity"] == null
            ? null
            : Capacity.fromJson(json["capacity"]),
        weight:
            json["weight"] == null ? null : Capacity.fromJson(json["weight"]),
        warehouse: json["warehouse"] == null
            ? null
            : Capacity.fromJson(json["warehouse"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "type_id": typeId,
        "color_id": colorId,
        "size_id": sizeId,
        "weight_id": weightId,
        "capacity_id": capacityId,
        "stock_code": stockCode,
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
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "product": product?.toJson(),
        "color": color?.toJson(),
        "size": size?.toJson(),
        "type": type?.toJson(),
        "capacity": capacity?.toJson(),
        "weight": weight?.toJson(),
        "warehouse": warehouse?.toJson(),
      };
}

class Capacity {
  int? id;
  String? name;

  Capacity({this.id, this.name});

  factory Capacity.fromJson(Map<String, dynamic> json) => Capacity(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Product {
  int? id;
  int? unitId;
  String? name;
  int? quantity;
  int? freeQuantity;

  Product({
    this.id,
    this.unitId,
    this.name,
    this.quantity,
    this.freeQuantity,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        unitId: json["unit_id"],
        name: json["name"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "unit_id": unitId,
        "name": name,
        "quantity": quantity,
        "free_quantity": freeQuantity,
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

class SaleReturnDetail {
  int? id;
  int? saleReturnId;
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
  num? totalPrice;
  List<Variation>? variation;
  DateTime? createdAt;
  DateTime? updatedAt;

  SaleReturnDetail({
    this.id,
    this.saleReturnId,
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
    this.totalPrice,
    this.variation,
    this.createdAt,
    this.updatedAt,
  });

  factory SaleReturnDetail.fromJson(Map<String, dynamic> json) =>
      SaleReturnDetail(
        id: json["id"],
        saleReturnId: json["sale_return_id"],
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
        totalPrice: json["total_price"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_return_id": saleReturnId,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "stock_code": stockCode,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "sale_free_serial_no": saleFreeSerialNo == null
            ? []
            : List<dynamic>.from(saleFreeSerialNo!.map((x) => x)),
        "sale_free_quantity": saleFreeQuantity,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "total_price": totalPrice,
        "variation": variation == null
            ? []
            : List<dynamic>.from(variation!.map((x) => x.toJson())),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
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
