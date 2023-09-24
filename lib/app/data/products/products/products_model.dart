// To parse this JSON data, do
//
//     final productsModel = productsModelFromJson(jsonString);

import 'dart:convert';

ProductsModel productsModelFromJson(String str) =>
    ProductsModel.fromJson(json.decode(str));

String productsModelToJson(ProductsModel data) => json.encode(data.toJson());

class ProductsModel {
  Data data;

  ProductsModel({
    required this.data,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class Data {
  List<Product> products;

  Data({
    required this.products,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: List<Product>.from(
            json["products"].map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
      };
}

class Product {
  int id;
  int businessId;
  int productCategoryId;
  int brandId;
  int pModelId;
  int unitId;
  int warehouseId;
  String name;
  int quantity;
  int freeQuantity;
  int lowQuantity;
  int purchasePrice;
  int unitPrice;
  int salePrice;
  int wholesalePrice;
  int dealerPrice;
  String discountType;
  int discount;
  int discountPercent;
  int vat;
  List<String> serialNo;
  String skuCode;
  String warranty;
  dynamic image;
  String manufacturer;
  String capacity;
  int status;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  int laravelThroughKey;
  Brand brand;
  Brand productCategory;
  Unit unit;

  Product({
    required this.id,
    required this.businessId,
    required this.productCategoryId,
    required this.brandId,
    required this.pModelId,
    required this.unitId,
    required this.warehouseId,
    required this.name,
    required this.quantity,
    required this.freeQuantity,
    required this.lowQuantity,
    required this.purchasePrice,
    required this.unitPrice,
    required this.salePrice,
    required this.wholesalePrice,
    required this.dealerPrice,
    required this.discountType,
    required this.discount,
    required this.discountPercent,
    required this.vat,
    required this.serialNo,
    required this.skuCode,
    required this.warranty,
    required this.image,
    required this.manufacturer,
    required this.capacity,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.laravelThroughKey,
    required this.brand,
    required this.productCategory,
    required this.unit,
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
        serialNo: List<String>.from(json["serial_no"].map((x) => x)),
        skuCode: json["sku_code"],
        warranty: json["warranty"],
        image: json["image"],
        manufacturer: json["manufacturer"],
        capacity: json["capacity"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        laravelThroughKey: json["laravel_through_key"],
        brand: Brand.fromJson(json["brand"]),
        productCategory: Brand.fromJson(json["product_category"]),
        unit: Unit.fromJson(json["unit"]),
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
        "serial_no": List<dynamic>.from(serialNo.map((x) => x)),
        "sku_code": skuCode,
        "warranty": warranty,
        "image": image,
        "manufacturer": manufacturer,
        "capacity": capacity,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "deleted_at": deletedAt,
        "laravel_through_key": laravelThroughKey,
        "brand": brand.toJson(),
        "product_category": productCategory.toJson(),
        "unit": unit.toJson(),
      };
}

class Brand {
  int id;
  String name;

  Brand({
    required this.id,
    required this.name,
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
  int id;
  int businessId;
  String name;
  int status;
  DateTime createdAt;
  DateTime updatedAt;

  Unit({
    required this.id,
    required this.businessId,
    required this.name,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Unit.fromJson(Map<String, dynamic> json) => Unit(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}
