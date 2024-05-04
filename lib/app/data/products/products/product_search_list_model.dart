class ProductSearchListModel {
  bool? success;
  Message? message;
  Data? data;

  ProductSearchListModel({this.success, this.message, this.data});

  factory ProductSearchListModel.fromJson(Map<String, dynamic> json) =>
      ProductSearchListModel(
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
  List<Product>? products;
  Pagination? pagination;

  Data({this.products, this.pagination});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? total;
  int? perPage;
  int? currentPage;
  int? lastPage;
  String? nextPageUrl;
  String? prevPageUrl;

  Pagination({
    this.total,
    this.perPage,
    this.currentPage,
    this.lastPage,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        total: json["total"],
        perPage: json["per_page"],
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        nextPageUrl: json["next_page_url"],
        prevPageUrl: json["prev_page_url"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "per_page": perPage,
        "current_page": currentPage,
        "last_page": lastPage,
        "next_page_url": nextPageUrl,
        "prev_page_url": prevPageUrl,
      };
}

class Product {
  int? id;
  String? name;
  String? skuCode;
  String? productType;
  int? productCategoryId;
  String? productCategory;
  int? brandId;
  String? brand;
  int? pModelId;
  String? pModel;
  int? unitId;
  String? unit;
  int? quantity;
  List<String>? serialNo;
  int? uniqueId;
  int? variationId;
  String? stockCode;
  int? warehouseId;
  String? warehouse;
  int? colorId;
  String? color;
  int? sizeId;
  String? size;
  int? typeId;
  String? type;
  int? weightId;
  String? weight;
  int? capacityId;
  String? capacity;
  List<String>? freeSerialNo;
  num? purchasePrice;
  num? salePrice;
  num? unitPrice;
  num? wholesalePrice;
  num? dealerPrice;
  num? totalQuantity;
  num? freeQuantity;
  num? lowQuantity;
  String? discountType;
  num? discount;
  num? discountPercent;

  Product({
    this.id,
    this.name,
    this.skuCode,
    this.productType,
    this.productCategoryId,
    this.productCategory,
    this.brandId,
    this.brand,
    this.pModelId,
    this.pModel,
    this.unitId,
    this.unit,
    this.quantity,
    this.serialNo,
    this.uniqueId,
    this.variationId,
    this.stockCode,
    this.warehouseId,
    this.warehouse,
    this.colorId,
    this.color,
    this.sizeId,
    this.size,
    this.typeId,
    this.type,
    this.weightId,
    this.weight,
    this.capacityId,
    this.capacity,
    this.freeSerialNo,
    this.purchasePrice,
    this.salePrice,
    this.unitPrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.totalQuantity,
    this.freeQuantity,
    this.lowQuantity,
    this.discountType,
    this.discount,
    this.discountPercent,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        skuCode: json["sku_code"],
        productType: json["product_type"],
        productCategoryId: json["product_category_id"],
        productCategory: json["product_category"],
        brandId: json["brand_id"],
        brand: json["brand"],
        pModelId: json["p_model_id"],
        pModel: json["p_model"],
        unitId: json["unit_id"],
        unit: json["unit"],
        quantity: json["quantity"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        uniqueId: json["unique_id"],
        variationId: json["variation_id"],
        stockCode: json["stock_code"],
        warehouseId: json["warehouse_id"],
        warehouse: json["warehouse"],
        colorId: json["color_id"],
        color: json["color"],
        sizeId: json["size_id"],
        size: json["size"],
        typeId: json["type_id"],
        type: json["type"],
        weightId: json["weight_id"],
        weight: json["weight"],
        capacityId: json["capacity_id"],
        capacity: json["capacity"],
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        unitPrice: json["unit_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        totalQuantity: json["total_quantity"],
        freeQuantity: json["free_quantity"],
        lowQuantity: json["low_quantity"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sku_code": skuCode,
        "product_type": productType,
        "product_category_id": productCategoryId,
        "product_category": productCategory,
        "brand_id": brandId,
        "brand": brand,
        "p_model_id": pModelId,
        "p_model": pModel,
        "unit_id": unitId,
        "unit": unit,
        "quantity": quantity,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "unique_id": uniqueId,
        "variation_id": variationId,
        "stock_code": stockCode,
        "warehouse_id": warehouseId,
        "warehouse": warehouse,
        "color_id": colorId,
        "color": color,
        "size_id": sizeId,
        "size": size,
        "type_id": typeId,
        "type": type,
        "weight_id": weightId,
        "weight": weight,
        "capacity_id": capacityId,
        "capacity": capacity,
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "total_quantity": totalQuantity,
        "free_quantity": freeQuantity,
        "low_quantity": lowQuantity,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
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
