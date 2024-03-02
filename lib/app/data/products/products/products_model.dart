import 'dart:convert';
import '../colors/colors_model.dart' as colorModel;
import '../sizes/sizes_model.dart' as sizeModel;
import '../weight/weights_mode.dart' as weightModel;
import '../capacity/capacities_model.dart' as capacityModel;
import '../types/types_model.dart' as typeModel;

class ProductsModel {
  bool? success;
  Message? message;
  Data? data;

  ProductsModel({this.success, this.message, this.data});

  factory ProductsModel.fromRawJson(String str) =>
      ProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  List<ProductInfo>? productInfo;
  num? lowStockItem;

  Data({this.products, this.productInfo, this.lowStockItem});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        products: json["products"] == null
            ? null
            : Products.fromJson(json["products"]),
        productInfo: json["product-info"] == null
            ? []
            : List<ProductInfo>.from(
                json["product-info"]!.map((x) => ProductInfo.fromJson(x))),
        lowStockItem: json["low-stock-item"],
      );
  Map<String, dynamic> toJson() => {
        "products": products?.toJson(),
        "product-info": productInfo == null
            ? []
            : List<dynamic>.from(productInfo!.map((x) => x.toJson())),
        "low-stock-item": lowStockItem,
      };
}

class ProductInfo {
  int? totalSalePrice;
  int? totalQuantity;

  ProductInfo({
    this.totalSalePrice,
    this.totalQuantity,
  });

  factory ProductInfo.fromJson(Map<String, dynamic> json) => ProductInfo(
        totalSalePrice: json["total_sale_price"],
        totalQuantity: json["total_quantity"],
      );

  Map<String, dynamic> toJson() => {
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

  factory Products.fromRawJson(String str) =>
      Products.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  int? warehouseId;
  String? name;
  String? productType;
  num? quantity;
  num? freeQuantity;
  num? lowQuantity;
  num? purchasePrice;
  num? unitPrice;
  num? salePrice;
  num? wholesalePrice;
  num? dealerPrice;
  String? discountType;
  num? discount;
  num? discountPercent;
  num? vat;
  List<String>? serialNo;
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
  int? laravelThroughKey;
  Brand? brand;
  PModel? pModel;
  ProductCategory? productCategory;
  Unit? unit;
  Warehouse? warehouse;
  List<ProductStocks>? productStocks;

  Product({
    this.id,
    this.businessId,
    this.productCategoryId,
    this.brandId,
    this.pModelId,
    this.unitId,
    this.warehouseId,
    this.name,
    this.productType,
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
    this.laravelThroughKey,
    this.brand,
    this.pModel,
    this.productCategory,
    this.unit,
    this.warehouse,
    this.productStocks,
  });

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        businessId: json["business_id"],
        productCategoryId: json["product_category_id"],
        brandId: json["brand_id"],
        pModelId: json["p_model_id"],
        unitId: json["unit_id"],
        warehouseId: json["warehouse_id"],
        name: json["name"],
        productType: json["product_type"],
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
        laravelThroughKey: json["laravel_through_key"],
        brand: json["brand"] == null ? null : Brand.fromJson(json["brand"]),
        pModel:
            json["p_model"] == null ? null : PModel.fromJson(json["p_model"]),
        productCategory: json["product_category"] == null
            ? null
            : ProductCategory.fromJson(json["product_category"]),
        unit: json["unit"] == null ? null : Unit.fromJson(json["unit"]),
        warehouse: json["warehouse"] == null
            ? null
            : Warehouse.fromJson(json["warehouse"]),
        productStocks: json["product_stocks"] == null
            ? []
            : (json["product_stocks"] as List)
                .map((x) => ProductStocks.fromJson(x))
                .toList(),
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
        "product_type": productType,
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
        "laravel_through_key": laravelThroughKey,
        "brand": brand?.toJson(),
        "p_model": pModel?.toJson(),
        "product_category": productCategory?.toJson(),
        "unit": unit?.toJson(),
        "warehouse": warehouse?.toJson(),
        "product_stocks": productStocks == null
            ? []
            : List<dynamic>.from(productStocks!.map((x) => x)),
      };
}

class ProductCategory {
  int? id;
  String? name;

  ProductCategory({this.id, this.name});

  factory ProductCategory.fromRawJson(String str) =>
      ProductCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class Brand {
  int? id;
  String? name;

  Brand({this.id, this.name});

  factory Brand.fromRawJson(String str) => Brand.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Brand.fromJson(Map<String, dynamic> json) =>
      Brand(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class Unit {
  int? id;
  String? name;

  Unit({this.id, this.name});

  factory Unit.fromRawJson(String str) => Unit.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Unit.fromJson(Map<String, dynamic> json) =>
      Unit(id: json["id"], name: json["name"]);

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

  factory PModel.fromRawJson(String str) => PModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class Warehouse {
  int? id;
  String? name;

  Warehouse({this.id, this.name});

  factory Warehouse.fromRawJson(String str) =>
      Warehouse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Warehouse.fromJson(Map<String, dynamic> json) =>
      Warehouse(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class ProductStocks {
  num? id;
  num? productId;
  num? colorId;
  num? sizeId;
  num? typeId;
  num? capacityId;
  num? weightId;
  Color? color;
  num? quantity;
  List<String>? serialNo;
  Size? size;
  Capacity? capacity;
  Weight? weight;
  Type? type;

  ProductStocks({
    this.id,
    this.productId,
    this.colorId,
    this.sizeId,
    this.typeId,
    this.capacityId,
    this.weightId,
    this.quantity,
    this.serialNo,
    this.color,
    this.size,
    this.capacity,
    this.weight,
    this.type,
  });

  ProductStocks.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["product_id"] is num) {
      productId = json["product_id"];
    }
    if (json["color_id"] is num) {
      colorId = json["color_id"];
    }
    if (json["size_id"] is num) {
      sizeId = json["size_id"];
    }
    if (json["type_id"] is num) {
      typeId = json["type_id"];
    }
    if (json["capacity_id"] is num) {
      capacityId = json["capacity_id"];
    }
    if (json["weight_id"] is num) {
      weightId = json["weight_id"];
    }
    if (json["quantity"] is num) {
      quantity = json["quantity"];
    }
    if (json['serial_no'] is List) {
      serialNo = json["serial_no"] == null
          ? []
          : List<String>.from(json["serial_no"]!.map((x) => x));
    }
    if (json["color"] is Map) {
      color = json["color"] == null ? null : Color.fromJson(json["color"]);
    }
    if (json["size"] is Map) {
      size = json["size"] == null ? null : Size.fromJson(json["size"]);
    }
    if (json["capacity"] is Map) {
      capacity =
          json["capacity"] == null ? null : Capacity.fromJson(json["capacity"]);
    }
    if (json["weight"] is Map) {
      weight = json["weight"] == null ? null : Weight.fromJson(json["weight"]);
    }
    if (json["type"] is Map) {
      type = json["type"] == null ? null : Type.fromJson(json["type"]);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["product_id"] = productId;
    _data["color_id"] = colorId;
    _data["size_id"] = sizeId;
    _data["type_id"] = typeId;
    _data["capacity_id"] = capacityId;
    _data["weight_id"] = weightId;
    if (color != null) {
      _data["color"] = color?.toJson();
    }
    if (size != null) {
      _data["size"] = size?.toJson();
    }
    if (capacity != null) {
      _data["capacity"] = capacity?.toJson();
    }
    if (weight != null) {
      _data["weight"] = weight?.toJson();
    }
    if (type != null) {
      _data["type"] = type?.toJson();
    }

    return _data;
  }
}

class Color {
  num? id;
  String? name;

  Color({this.id, this.name});

  Color.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    return _data;
  }
}

class Size {
  num? id;
  String? name;

  Size({this.id, this.name});

  Size.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    return _data;
  }
}

class Type {
  num? id;
  String? name;

  Type({this.id, this.name});

  Type.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    return _data;
  }
}

class Weight {
  num? id;
  String? name;

  Weight({this.id, this.name});

  Weight.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    return _data;
  }
}

class Capacity {
  num? id;
  String? name;

  Capacity({this.id, this.name});

  Capacity.fromJson(Map<String, dynamic> json) {
    if (json["id"] is num) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    return _data;
  }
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

  factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  num quantity;

  CustomVariation({
    this.id,
    this.color,
    this.size,
    this.weight,
    this.capacity,
    this.type,
    this.serialNo,
    required this.quantity,
  });

  factory CustomVariation.fromJson(Map<String, dynamic> json) {
    return CustomVariation(
      color: colorModel.ProductColor.fromJson(json['color']),
      size: sizeModel.ProductSize.fromJson(json['size']),
      weight: weightModel.Weight.fromJson(json['weight']),
      capacity: capacityModel.Capacity.fromJson(json['capacity']),
      type: typeModel.Types.fromJson(json['type']),
      serialNo: json["serial_no"] == null
          ? []
          : List<String>.from(json["serial_no"]!.map((x) => x)),
      quantity: json['quantity'],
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
      'quantity': quantity,
    };
  }
}
