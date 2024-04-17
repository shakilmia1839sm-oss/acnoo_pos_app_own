class WarehouseListModel {
  bool? success;
  Message? message;
  Data? data;

  WarehouseListModel({this.success, this.message, this.data});

  factory WarehouseListModel.fromJson(Map<String, dynamic> json) =>
      WarehouseListModel(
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
  List<Warehouse>? warehouse;

  Data({this.warehouse});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        warehouse: json["warehouse"] == null
            ? []
            : List<Warehouse>.from(
                json["warehouse"]!.map((x) => Warehouse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "warehouse": warehouse == null
            ? []
            : List<dynamic>.from(warehouse!.map((x) => x.toJson())),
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
  // List<ProductStock>? productStocks;
  num? totalProduct;
  num? totalFreeProduct;
  num? purchaseProductValue;
  num? saleProductValue;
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
    // this.productStocks,
    this.totalProduct,
    this.totalFreeProduct,
    this.purchaseProductValue,
    this.saleProductValue,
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
        /*
        productStocks: json["product_stocks"] == null
            ? []
            : List<ProductStock>.from(
                json["product_stocks"]!.map((x) => ProductStock.fromJson(x))),
        */
        totalProduct: json["total_product"],
        totalFreeProduct: json["total_free_product"],
        purchaseProductValue: json["purchase_product_value"],
        saleProductValue: json["sale_product_value"],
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
        /*
        "product_stocks": productStocks == null
            ? []
            : List<dynamic>.from(productStocks!.map((x) => x.toJson())),
        */
        "total_product": totalProduct,
        "total_free_product": totalFreeProduct,
        "purchase_product_value": purchaseProductValue,
        "sale_product_value": saleProductValue,
      };
}

/*
class ProductStock {
  int? id;
  int? productId;
  int? warehouseId;
  Product? product;

  ProductStock({this.id, this.productId, this.warehouseId, this.product});

  factory ProductStock.fromJson(Map<String, dynamic> json) => ProductStock(
        id: json["id"],
        productId: json["product_id"],
        warehouseId: json["warehouse_id"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "product": product?.toJson(),
      };
}
*/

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
