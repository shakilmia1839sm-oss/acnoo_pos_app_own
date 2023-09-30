// To parse this JSON data, do
//
//     final productsModel = productsModelFromJson(jsonString);

import 'dart:convert';

ProductsModel productsModelFromJson(String str) =>
    ProductsModel.fromJson(json.decode(str));

String productsModelToJson(ProductsModel data) => json.encode(data.toJson());

class ProductsModel {
  Data? data;

  ProductsModel({
    this.data,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
      };
}

class Data {
  List<Product>? products;

  Data({
    this.products,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class Product {
  int? id;
  int? businessId;
  int? productCategoryId;
  int? brandId;
  int? pModelId;
  int? unitId;
  int? warehouseId;
  String? name;
  int? quantity;
  int? freeQuantity;
  int? lowQuantity;
  int? purchasePrice;
  int? unitPrice;
  int? salePrice;
  int? wholesalePrice;
  int? dealerPrice;
  String? discountType;
  int? discount;
  int? discountPercent;
  int? vat;
  List<String>? serialNo;
  String? skuCode;
  String? warranty;
  List<String>? image;
  String? manufacturer;
  String? capacity;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  int? laravelThroughKey;
  Brand? brand;
  Brand? productCategory;
  Unit? unit;

  Product({
    this.id,
    this.businessId,
    this.productCategoryId,
    this.brandId,
    this.pModelId,
    this.unitId,
    this.warehouseId,
    this.name,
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
    this.vat,
    this.serialNo,
    this.skuCode,
    this.warranty,
    this.image,
    this.manufacturer,
    this.capacity,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.laravelThroughKey,
    this.brand,
    this.productCategory,
    this.unit,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        businessId: json["business_id"],
        productCategoryId: json["product_category_id"],
        brandId: json["brand_id"],
        pModelId: json["p_model_id"],
        unitId: json["unit_id"],
        warehouseId: json["warehouse_id"],
        name: json["name"],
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
        vat: json["vat"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        skuCode: json["sku_code"],
        warranty: json["warranty"],
        image: json["image"] == null
            ? []
            : List<String>.from(json["image"]!.map((x) => x)),
        manufacturer: json["manufacturer"],
        capacity: json["capacity"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        laravelThroughKey: json["laravel_through_key"],
        brand: json["brand"] == null ? null : Brand.fromJson(json["brand"]),
        productCategory: json["product_category"] == null
            ? null
            : Brand.fromJson(json["product_category"]),
        unit: json["unit"] == null ? null : Unit.fromJson(json["unit"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "product_category_id": productCategoryId,
        "brand_id": brandId,
        "p_model_id": pModelId,
        "unit_id": unitId,
        "warehouse_id": warehouseId,
        "name": name,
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
        "vat": vat,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "sku_code": skuCode,
        "warranty": warranty,
        "image": image == null ? [] : List<dynamic>.from(image!.map((x) => x)),
        "manufacturer": manufacturer,
        "capacity": capacity,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
        "laravel_through_key": laravelThroughKey,
        "brand": brand?.toJson(),
        "product_category": productCategory?.toJson(),
        "unit": unit?.toJson(),
      };
}

class Brand {
  int? id;
  String? name;

  Brand({
    this.id,
    this.name,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class Unit {
  int? id;
  int? businessId;
  String? name;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Unit({
    this.id,
    this.businessId,
    this.name,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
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
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}


class CustomVariation {
  int? colorID;
  int? sizeID;
  int quantity;
  CustomVariation({this.colorID, this.sizeID, required this.quantity});
}
