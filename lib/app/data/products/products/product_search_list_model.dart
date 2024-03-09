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

  Data({
    this.products,
    this.pagination,
  });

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
  num? purchasePrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  int? totalQuantity;
  int? freeQuantity;
  String? discountType;
  num? discount;
  num? discountPercent;
  int? productCategoryId;
  String? productCategory;
  int? brandId;
  String? brand;
  int? pModelId;
  String? pModel;
  int? unitId;
  String? unit;
  int? quantity;
  int? lowQuantity;
  List<String>? serialNo;
  int? uniqueId;
  int? variationId;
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

  Product({
    this.id,
    this.name,
    this.skuCode,
    this.productType,
    this.purchasePrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.totalQuantity,
    this.freeQuantity,
    this.discountType,
    this.discount,
    this.discountPercent,
    this.productCategoryId,
    this.productCategory,
    this.brandId,
    this.brand,
    this.pModelId,
    this.pModel,
    this.unitId,
    this.unit,
    this.quantity,
    this.lowQuantity,
    this.serialNo,
    this.uniqueId,
    this.variationId,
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
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        skuCode: json["sku_code"],
        productType: json["product_type"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        totalQuantity: json["total_quantity"],
        freeQuantity: json["free_quantity"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountPercent: json["discount_percent"],
        productCategoryId: json["product_category_id"],
        productCategory: json["product_category"],
        brandId: json["brand_id"],
        brand: json["brand"],
        pModelId: json["p_model_id"],
        pModel: json["p_model"],
        unitId: json["unit_id"],
        unit: json["unit"],
        quantity: json["quantity"],
        lowQuantity: json["low_quantity"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        uniqueId: json["unique_id"],
        variationId: json["variation_id"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sku_code": skuCode,
        "product_type": productType,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "total_quantity": totalQuantity,
        "free_quantity": freeQuantity,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountPercent,
        "product_category_id": productCategoryId,
        "product_category": productCategory,
        "brand_id": brandId,
        "brand": brand,
        "p_model_id": pModelId,
        "p_model": pModel,
        "unit_id": unitId,
        "unit": unit,
        "quantity": quantity,
        "low_quantity": lowQuantity,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "unique_id": uniqueId,
        "variation_id": variationId,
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
      };

  Product copyWith({
    int? id,
    String? name,
    String? skuCode,
    String? productType,
    num? purchasePrice,
    num? salePrice,
    num? wholesalePrice,
    num? dealerPrice,
    int? totalQuantity,
    int? freeQuantity,
    String? discountType,
    num? discount,
    num? discountPercent,
    int? productCategoryId,
    String? productCategory,
    int? brandId,
    String? brand,
    int? pModelId,
    String? pModel,
    int? unitId,
    String? unit,
    int? quantity,
    int? lowQuantity,
    List<String>? serialNo,
    int? uniqueId,
    int? variationId,
    int? warehouseId,
    String? warehouse,
    int? colorId,
    String? color,
    int? sizeId,
    String? size,
    int? typeId,
    String? type,
    int? weightId,
    String? weight,
    int? capacityId,
    String? capacity,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      skuCode: skuCode ?? this.skuCode,
      productType: productType ?? this.productType,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      salePrice: salePrice ?? this.salePrice,
      wholesalePrice: wholesalePrice ?? this.wholesalePrice,
      dealerPrice: dealerPrice ?? this.dealerPrice,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      freeQuantity: freeQuantity ?? this.freeQuantity,
      discountType: discountType ?? this.discountType,
      discount: discount ?? this.discount,
      discountPercent: discountPercent ?? this.discountPercent,
      productCategoryId: productCategoryId ?? this.productCategoryId,
      productCategory: productCategory ?? this.productCategory,
      brandId: brandId ?? this.brandId,
      brand: brand ?? this.brand,
      pModelId: pModelId ?? this.pModelId,
      pModel: pModel ?? this.pModel,
      unitId: unitId ?? this.unitId,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      lowQuantity: lowQuantity ?? this.lowQuantity,
      serialNo: serialNo ?? List.from(this.serialNo ?? []),
      uniqueId: uniqueId ?? this.uniqueId,
      variationId: variationId ?? this.variationId,
      warehouseId: warehouseId ?? this.warehouseId,
      warehouse: warehouse ?? this.warehouse,
      colorId: colorId ?? this.colorId,
      color: color ?? this.color,
      sizeId: sizeId ?? this.sizeId,
      size: size ?? this.size,
      typeId: typeId ?? this.typeId,
      type: type ?? this.type,
      weightId: weightId ?? this.weightId,
      weight: weight ?? this.weight,
      capacityId: capacityId ?? this.capacityId,
      capacity: capacity ?? this.capacity,
    );
  }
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
