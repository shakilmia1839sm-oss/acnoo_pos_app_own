class WarehouseProductModel {
  bool? success;
  Message? message;
  Data? data;

  WarehouseProductModel({this.success, this.message, this.data});

  factory WarehouseProductModel.fromJson(Map<String, dynamic> json) =>
      WarehouseProductModel(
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
  Items? items;
  num? totalValue;

  Data({this.items, this.totalValue});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        items: json["items"] == null ? null : Items.fromJson(json["items"]),
        totalValue: json["total-value"],
      );

  Map<String, dynamic> toJson() => {
        "items": items?.toJson(),
        "total-value": totalValue,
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
  String? prevPageUrl;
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
  int? productId;
  int? warehouseId;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? salePrice;
  num? purchaseProductValue;
  num? saleProductValue;
  Product? product;

  Datum({
    this.id,
    this.productId,
    this.warehouseId,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.salePrice,
    this.purchaseProductValue,
    this.saleProductValue,
    this.product,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        purchaseProductValue: json["purchase_product_value"],
        saleProductValue: json["sale_product_value"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "purchase_product_value": purchaseProductValue,
        "sale_product_value": saleProductValue,
        "product": product?.toJson(),
      };
}

class Product {
  int? id;
  String? name;
  int? productCategoryId;
  ProductCategory? productCategory;

  Product({
    this.id,
    this.name,
    this.productCategoryId,
    this.productCategory,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        productCategoryId: json["product_category_id"],
        productCategory: json["product_category"] == null
            ? null
            : ProductCategory.fromJson(json["product_category"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "product_category_id": productCategoryId,
        "product_category": productCategory?.toJson(),
      };
}

class ProductCategory {
  int? id;
  String? name;

  ProductCategory({this.id, this.name});

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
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
