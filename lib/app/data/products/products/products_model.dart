import '../../../../core/helpers/extensions.dart';
import '../capacity/capacities_model.dart' as capacityModel;
import '../colors/colors_model.dart' as colorModel;
import '../sizes/sizes_model.dart' as sizeModel;
import '../types/types_model.dart' as typeModel;
import '../warehouse/warehouse_model.dart' as warehouseModel;
import '../weight/weights_mode.dart' as weightModel;

class ProductsModel {
  bool? success;
  Message? message;
  Data? data;

  ProductsModel({this.success, this.message, this.data});

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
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
  Products? products;
  ProductInfo? productInfo;
  int? lowStockItem;

  Data({this.products, this.productInfo, this.lowStockItem});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: json["products"] == null
            ? null
            : Products.fromJson(json["products"]),
        productInfo: json["product-info"] == null
            ? null
            : ProductInfo.fromJson(json["product-info"]),
        lowStockItem: json["low-stock-item"],
      );

  Map<String, dynamic> toJson() => {
        "products": products?.toJson(),
        "product-info": productInfo?.toJson(),
        "low-stock-item": lowStockItem,
      };
}

class ProductInfo {
  num? totalPurchasePrice;
  num? totalSalePrice;
  num? totalQuantity;

  ProductInfo({
    this.totalPurchasePrice,
    this.totalSalePrice,
    this.totalQuantity,
  });

  factory ProductInfo.fromJson(Map<String, dynamic> json) => ProductInfo(
        totalPurchasePrice: json["total_purchase_price"],
        totalSalePrice: json["total_sale_price"],
        totalQuantity: json["total_quantity"],
      );

  Map<String, dynamic> toJson() => {
        "total_purchase_price": totalPurchasePrice,
        "total_sale_price": totalSalePrice,
        "total_quantity": totalQuantity,
      };
}

class Products {
  int? currentPage;
  List<Product>? data;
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

  Products({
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

  factory Products.fromJson(Map<String, dynamic> json) => Products(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Product>.from(json["data"]!.map((x) => Product.fromJson(x))),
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

class Product {
  int? id;
  int? businessId;
  int? productCategoryId;
  int? brandId;
  int? pModelId;
  int? unitId;
  String? name;
  ProductType? productType;
  int? quantity;
  int? freeQuantity;
  num? vat;
  String? skuCode;
  int? warrantyId;
  List<String>? image;
  String? manufacturer;
  int? status;
  DateTime? manufacturerDate;
  DateTime? expireDate;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  num? stockValue;
  Brand? brand;
  PModel? pModel;
  Brand? productCategory;
  Brand? unit;
  List<ProductStock>? productStocks;

  Product({
    this.id,
    this.businessId,
    this.productCategoryId,
    this.brandId,
    this.pModelId,
    this.unitId,
    this.name,
    this.productType,
    this.quantity,
    this.freeQuantity,
    this.vat,
    this.skuCode,
    this.warrantyId,
    this.image,
    this.manufacturer,
    this.status,
    this.manufacturerDate,
    this.expireDate,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.stockValue,
    this.brand,
    this.pModel,
    this.productCategory,
    this.unit,
    this.productStocks,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        businessId: json["business_id"],
        productCategoryId: json["product_category_id"],
        brandId: json["brand_id"],
        pModelId: json["p_model_id"],
        unitId: json["unit_id"],
        name: json["name"],
        productType: json["product_type"] == null
            ? null
            : json["product_type"]?.trim().toLowerCase() == 'standard'
                ? ProductType.Standard
                : ProductType.Variation,
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        vat: json["vat"],
        skuCode: json["sku_code"],
        warrantyId: json["warranty_id"],
        image: json["image"] == null
            ? []
            : List<String>.from(json["image"]!.map((x) => x)),
        manufacturer: json["manufacturer"],
        status: json["status"],
        manufacturerDate: json["manufacturer_date"] == null
            ? null
            : DateTime.parse(json["manufacturer_date"]),
        expireDate: json["expire_date"] == null
            ? null
            : DateTime.parse(json["expire_date"]),
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null
            ? null
            : DateTime.parse(json["deleted_at"]),
        stockValue: json["stock_value"],
        brand: json["brand"] == null ? null : Brand.fromJson(json["brand"]),
        pModel:
            json["p_model"] == null ? null : PModel.fromJson(json["p_model"]),
        productCategory: json["product_category"] == null
            ? null
            : Brand.fromJson(json["product_category"]),
        unit: json["unit"] == null ? null : Brand.fromJson(json["unit"]),
        productStocks: json["product_stocks"] == null
            ? []
            : List<ProductStock>.from(
                json["product_stocks"]!.map((x) => ProductStock.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "product_category_id": productCategoryId,
        "brand_id": brandId,
        "p_model_id": pModelId,
        "unit_id": unitId,
        "name": name,
        "product_type": productType?.name.toTitleCase,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "vat": vat,
        "sku_code": skuCode,
        "warranty_id": warrantyId,
        "image": image == null ? [] : List<dynamic>.from(image!.map((x) => x)),
        "manufacturer": manufacturer,
        "status": status,
        "manufacturer_date": manufacturerDate?.toIso8601String(),
        "expire_date": expireDate?.toIso8601String(),
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "stock_value": stockValue,
        "brand": brand?.toJson(),
        "p_model": pModel?.toJson(),
        "product_category": productCategory?.toJson(),
        "unit": unit?.toJson(),
        "product_stocks": productStocks == null
            ? []
            : List<dynamic>.from(productStocks!.map((x) => x.toJson())),
      };
}

enum ProductType { Standard, Variation }

class Brand {
  int? id;
  String? name;

  Brand({this.id, this.name});

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class PModel {
  int? id;
  int? brandId;
  String? name;

  PModel({
    this.id,
    this.brandId,
    this.name,
  });

  factory PModel.fromJson(Map<String, dynamic> json) => PModel(
        id: json["id"],
        brandId: json["brand_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "brand_id": brandId,
        "name": name,
      };
}

class ProductStock {
  int? id;
  int? productId;
  int? warehouseId;
  int? colorId;
  int? sizeId;
  int? typeId;
  int? capacityId;
  int? weightId;
  int? quantity;
  int? freeQuantity;
  int? lowQuantity;
  List<String>? serialNo;
  List<String>? freeSerialNo;
  String? stockCode;
  num? purchasePrice;
  num? unitPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;
  num? discountInPercent;
  Brand? color;
  Brand? size;
  Brand? type;
  Brand? capacity;
  Brand? weight;
  Brand? warehouse;

  ProductStock({
    this.id,
    this.productId,
    this.warehouseId,
    this.colorId,
    this.sizeId,
    this.typeId,
    this.capacityId,
    this.weightId,
    this.quantity,
    this.freeQuantity,
    this.lowQuantity,
    this.serialNo,
    this.freeSerialNo,
    this.stockCode,
    this.purchasePrice,
    this.unitPrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.discountType,
    this.discount,
    this.discountInPercent,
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
        colorId: json["color_id"],
        sizeId: json["size_id"],
        typeId: json["type_id"],
        capacityId: json["capacity_id"],
        weightId: json["weight_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        lowQuantity: json["low_quantity"],
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        freeSerialNo: json["free_serial_no"] == null
            ? []
            : List<String>.from(json["free_serial_no"]!.map((x) => x)),
        stockCode: json["stock_code"],
        purchasePrice: json["purchase_price"],
        unitPrice: json["unit_price"],
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountInPercent: json["discount_percent"],
        color: json["color"] == null ? null : Brand.fromJson(json["color"]),
        size: json["size"] == null ? null : Brand.fromJson(json["size"]),
        type: json["type"] == null ? null : Brand.fromJson(json["type"]),
        capacity:
            json["capacity"] == null ? null : Brand.fromJson(json["capacity"]),
        weight: json["weight"] == null ? null : Brand.fromJson(json["weight"]),
        warehouse: json["warehouse"] == null
            ? null
            : Brand.fromJson(json["warehouse"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "warehouse_id": warehouseId,
        "color_id": colorId,
        "size_id": sizeId,
        "type_id": typeId,
        "capacity_id": capacityId,
        "weight_id": weightId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "low_quantity": lowQuantity,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "free_serial_no": freeSerialNo == null
            ? []
            : List<dynamic>.from(freeSerialNo!.map((x) => x)),
        "stock_code": stockCode,
        "purchase_price": purchasePrice,
        "unit_price": unitPrice,
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "discount_type": discountType,
        "discount": discount,
        "discount_percent": discountInPercent,
        "color": color?.toJson(),
        "size": size?.toJson(),
        "type": type?.toJson(),
        "capacity": capacity?.toJson(),
        "weight": weight?.toJson(),
        "warehouse": warehouse?.toJson(),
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

class CustomVariation {
  int? id;
  colorModel.ProductColor? color;
  sizeModel.ProductSize? size;
  weightModel.Weight? weight;
  capacityModel.Capacity? capacity;
  typeModel.Types? type;
  List<String>? serialNo;
  List<String>? freeSerialNo;
  warehouseModel.Warehouse? warehouse;
  num? quantity;
  num? freeQuantity;
  num? lowQuantity;
  num? purchasePrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;

  CustomVariation({
    this.id,
    this.color,
    this.size,
    this.weight,
    this.capacity,
    this.type,
    this.serialNo,
    this.freeSerialNo,
    this.warehouse,
    this.quantity,
    this.freeQuantity,
    this.lowQuantity,
    this.purchasePrice,
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.discountType,
    this.discount,
  });

  factory CustomVariation.fromJson(Map<String, dynamic> json) {
    return CustomVariation(
      color: colorModel.ProductColor.fromJson(json['color']),
      size: sizeModel.ProductSize.fromJson(json['size']),
      weight: weightModel.Weight.fromJson(json['weight']),
      capacity: capacityModel.Capacity.fromJson(json['capacity']),
      type: typeModel.Types.fromJson(json['type']),
      warehouse: warehouseModel.Warehouse.fromJson(json['warehouse']),
      serialNo: json["serial_no"] == null
          ? []
          : List<String>.from(json["serial_no"]!.map((x) => x)),
      freeSerialNo: json["free_serial_no"] == null
          ? []
          : List<String>.from(json["free_serial_no"]!.map((x) => x)),
      quantity: json['quantity'],
      freeQuantity: json['free_quantity'],
      lowQuantity: json['low_quantity'],
      purchasePrice: json["purchase_price"],
      salePrice: json["sale_price"],
      wholesalePrice: json["wholesale_price"],
      dealerPrice: json["dealer_price"],
      discountType: json["discount_type"],
      discount: json["discount"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'color': color?.toJson(),
      'size': size?.toJson(),
      'weight': weight?.toJson(),
      'capacity': capacity?.toJson(),
      'type': type?.toJson(),
      "serial_no":
          serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
      "free_serial_no": freeSerialNo == null
          ? []
          : List<dynamic>.from(freeSerialNo!.map((x) => x)),
      "warehouse": warehouse?.toJson(),
      "quantity": quantity,
      "free_quantity": freeQuantity,
      "low_quantity": lowQuantity,
      "purchase_price": purchasePrice,
      "sale_price": salePrice,
      "wholesale_price": wholesalePrice,
      "dealer_price": dealerPrice,
      "discount_type": discountType,
      "discount": discount,
    };
  }
}
