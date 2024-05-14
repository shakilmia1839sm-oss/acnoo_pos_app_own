class StockTransferListModel {
  bool? success;
  Message? message;
  Data? data;

  StockTransferListModel({this.success, this.message, this.data});

  factory StockTransferListModel.fromJson(Map<String, dynamic> json) =>
      StockTransferListModel(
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

  Data({this.pagination});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        pagination: json["stock-transfer"] == null
            ? null
            : Pagination.fromJson(json["stock-transfer"]),
      );

  Map<String, dynamic> toJson() => {
        "stock-transfer": pagination?.toJson(),
      };
}

class Pagination {
  int? currentPage;
  List<StockTransfer>? stockTransfers;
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
    this.stockTransfers,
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
        stockTransfers: json["data"] == null
            ? []
            : List<StockTransfer>.from(
                json["data"]!.map((x) => StockTransfer.fromJson(x))),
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
        "data": stockTransfers == null
            ? []
            : List<dynamic>.from(stockTransfers!.map((x) => x.toJson())),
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

class StockTransfer {
  int? id;
  int? businessId;
  int? userId;
  String? prefix;
  String? invoice;
  int? fromWarehouseId;
  int? toWarehouseId;
  int? quantity;
  int? freeQuantity;
  num? amount;
  int? status;
  DateTime? transferDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  FromWarehouse? user;
  FromWarehouse? fromWarehouse;
  FromWarehouse? toWarehouse;
  List<StockTransferDetail>? stockTransferDetails;

  StockTransfer({
    this.id,
    this.businessId,
    this.userId,
    this.prefix,
    this.invoice,
    this.fromWarehouseId,
    this.toWarehouseId,
    this.quantity,
    this.freeQuantity,
    this.amount,
    this.status,
    this.transferDate,
    this.createdAt,
    this.updatedAt,
    this.user,
    this.fromWarehouse,
    this.toWarehouse,
    this.stockTransferDetails,
  });

  factory StockTransfer.fromJson(Map<String, dynamic> json) => StockTransfer(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        fromWarehouseId: json["from_warehouse_id"],
        toWarehouseId: json["to_warehouse_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        amount: json["amount"],
        status: json["status"],
        transferDate: json["transfer_date"] == null
            ? null
            : DateTime.parse(json["transfer_date"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        user:
            json["user"] == null ? null : FromWarehouse.fromJson(json["user"]),
        fromWarehouse: json["from_warehouse"] == null
            ? null
            : FromWarehouse.fromJson(json["from_warehouse"]),
        toWarehouse: json["to_warehouse"] == null
            ? null
            : FromWarehouse.fromJson(json["to_warehouse"]),
        stockTransferDetails: json["stock_transfer_details"] == null
            ? []
            : List<StockTransferDetail>.from(json["stock_transfer_details"]!
                .map((x) => StockTransferDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "prefix": prefix,
        "invoice": invoice,
        "from_warehouse_id": fromWarehouseId,
        "to_warehouse_id": toWarehouseId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "amount": amount,
        "status": status,
        "transfer_date": transferDate?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "user": user?.toJson(),
        "from_warehouse": fromWarehouse?.toJson(),
        "to_warehouse": toWarehouse?.toJson(),
        "stock_transfer_details": stockTransferDetails == null
            ? []
            : List<dynamic>.from(stockTransferDetails!.map((x) => x.toJson())),
      };
}

class FromWarehouse {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? address;

  FromWarehouse({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.address,
  });

  factory FromWarehouse.fromJson(Map<String, dynamic> json) => FromWarehouse(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "address": address,
      };
}

class StockTransferDetail {
  int? id;
  int? stockTransferId;
  int? productId;
  int? productStockId;
  String? fromStockCode;
  String? toStockCode;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? unitPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  int? typeId;
  int? colorId;
  int? sizeId;
  int? weightId;
  int? capacityId;
  String? discountType;
  num? discount;
  num? discountPercent;
  List<String>? serialNo;
  List<String>? freeSerialNo;
  int? status;
  FromStock? fromStock;

  StockTransferDetail({
    this.id,
    this.stockTransferId,
    this.productId,
    this.productStockId,
    this.fromStockCode,
    this.toStockCode,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.unitPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.typeId,
    this.colorId,
    this.sizeId,
    this.weightId,
    this.capacityId,
    this.discountType,
    this.discount,
    this.discountPercent,
    this.serialNo,
    this.freeSerialNo,
    this.status,
    this.fromStock,
  });

  factory StockTransferDetail.fromJson(Map<String, dynamic> json) =>
      StockTransferDetail(
        id: json["id"],
        stockTransferId: json["stock_transfer_id"],
        productId: json["product_id"],
        productStockId: json["product_stock_id"],
        fromStockCode: json["from_stock_code"],
        toStockCode: json["to_stock_code"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        unitPrice: json["unit_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        typeId: json["type_id"],
        colorId: json["color_id"],
        sizeId: json["size_id"],
        weightId: json["weight_id"],
        capacityId: json["capacity_id"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        status: json["status"],
        fromStock: json["from_stock"] == null
            ? null
            : FromStock.fromJson(json["from_stock"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "stock_transfer_id": stockTransferId,
        "product_id": productId,
        "product_stock_id": productStockId,
        "from_stock_code": fromStockCode,
        "to_stock_code": toStockCode,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "unit_price": unitPrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "type_id": typeId,
        "color_id": colorId,
        "size_id": sizeId,
        "weight_id": weightId,
        "capacity_id": capacityId,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "status": status,
        "from_stock": fromStock?.toJson(),
      };
}

class FromStock {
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
  Capacity? product;
  Capacity? color;
  Capacity? size;
  Capacity? type;
  Capacity? weight;
  Capacity? capacity;

  FromStock({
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
    this.weight,
    this.capacity,
  });

  factory FromStock.fromJson(Map<String, dynamic> json) => FromStock(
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
            json["product"] == null ? null : Capacity.fromJson(json["product"]),
        color: json["color"] == null ? null : Capacity.fromJson(json["color"]),
        size: json["size"] == null ? null : Capacity.fromJson(json["size"]),
        type: json["type"] == null ? null : Capacity.fromJson(json["type"]),
        weight:
            json["weight"] == null ? null : Capacity.fromJson(json["weight"]),
        capacity: json["capacity"] == null
            ? null
            : Capacity.fromJson(json["capacity"]),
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
        "weight": weight?.toJson(),
        "capacity": capacity?.toJson(),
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
