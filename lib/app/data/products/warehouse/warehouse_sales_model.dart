class WarehouseSalesModel {
  bool? success;
  Message? message;
  Data? data;

  WarehouseSalesModel({this.success, this.message, this.data});

  factory WarehouseSalesModel.fromJson(Map<String, dynamic> json) =>
      WarehouseSalesModel(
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
  Warehouse? warehouse;
  num? totalValue;
  num? totalSale;
  Items? items;

  Data({this.warehouse, this.totalValue, this.totalSale, this.items});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        warehouse: json["warehouse"] == null
            ? null
            : Warehouse.fromJson(json["warehouse"]),
        totalValue: json["total-value"],
        totalSale: json["total-sale"],
        items: json["items"] == null ? null : Items.fromJson(json["items"]),
      );

  Map<String, dynamic> toJson() => {
        "warehouse": warehouse?.toJson(),
        "total-value": totalValue,
        "total-sale": totalSale,
        "items": items?.toJson(),
      };
}

class Items {
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  dynamic prevPageUrl;
  int? to;
  int? total;

  Items({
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

  factory Items.fromJson(Map<String, dynamic> json) => Items(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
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

class Datum {
  int? id;
  int? saleId;
  int? productId;
  int? warehouseId;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? salePrice;
  num? totalPrice;
  num? purchaseSaleValue;
  Sale? sale;
  Product? product;

  Datum({
    this.id,
    this.saleId,
    this.productId,
    this.warehouseId,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.salePrice,
    this.totalPrice,
    this.purchaseSaleValue,
    this.sale,
    this.product,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        saleId: json["sale_id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        totalPrice: json["total_price"],
        purchaseSaleValue: json["purchase_sale_value"],
        sale: json["sale"] == null ? null : Sale.fromJson(json["sale"]),
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "total_price": totalPrice,
        "purchase_sale_value": purchaseSaleValue,
        "sale": sale?.toJson(),
        "product": product?.toJson(),
      };
}

class Product {
  int? id;
  String? name;

  Product({this.id, this.name});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Sale {
  int? id;
  String? prefix;
  String? invoice;
  num? grandTotal;
  num? paidAmount;
  num? payableDueAmount;
  num? dueInstallmentAmount;
  int? paymentTypeId;
  int? userId;
  DateTime? saleDate;
  String? saleStatus;
  String? paidStatus;
  int? partyId;
  Product? party;
  Product? user;
  Product? paymentType;

  Sale({
    this.id,
    this.prefix,
    this.invoice,
    this.grandTotal,
    this.paidAmount,
    this.payableDueAmount,
    this.dueInstallmentAmount,
    this.paymentTypeId,
    this.userId,
    this.saleDate,
    this.saleStatus,
    this.paidStatus,
    this.partyId,
    this.party,
    this.user,
    this.paymentType,
  });

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        grandTotal: json["grand_total"],
        paidAmount: json["paid_amount"],
        payableDueAmount: json["payable_due_amount"],
        dueInstallmentAmount: json["due_installment_amount"],
        paymentTypeId: json["payment_type_id"],
        userId: json["user_id"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        saleStatus: json["sale_status"],
        paidStatus: json["paid_status"],
        partyId: json["party_id"],
        party: json["party"] == null ? null : Product.fromJson(json["party"]),
        user: json["user"] == null ? null : Product.fromJson(json["user"]),
        paymentType: json["payment_type"] == null
            ? null
            : Product.fromJson(json["payment_type"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "prefix": prefix,
        "invoice": invoice,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "payable_due_amount": payableDueAmount,
        "due_installment_amount": dueInstallmentAmount,
        "payment_type_id": paymentTypeId,
        "user_id": userId,
        "sale_date": saleDate?.toIso8601String(),
        "sale_status": saleStatus,
        "paid_status": paidStatus,
        "party_id": partyId,
        "party": party?.toJson(),
        "user": user?.toJson(),
        "payment_type": paymentType?.toJson(),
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

class Warehouse {
  int? id;
  int? businessId;
  String? name;
  String? phone;
  String? email;
  String? address;
  String? city;
  String? zipCode;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Warehouse({
    this.id,
    this.businessId,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.city,
    this.zipCode,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) => Warehouse(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        city: json["city"],
        zipCode: json["zip_code"],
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
        "business_id": businessId,
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "city": city,
        "zip_code": zipCode,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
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
