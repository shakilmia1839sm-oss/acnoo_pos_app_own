class ProductsModel {
  ProductsModel({
    this.success,
    this.message,
    this.data,
  });

  ProductsModel.fromJson(dynamic json) {
    success = json['success'];
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? success;
  Message? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    if (message != null) {
      map['message'] = message?.toJson();
    }
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }
}

class Data {
  Data({
    this.products,
  });

  Data.fromJson(dynamic json) {
    if (json['products'] != null) {
      products = [];
      json['products'].forEach((v) {
        products?.add(Product.fromJson(v));
      });
    }
  }
  List<Product>? products;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (products != null) {
      map['products'] = products?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Product {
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

  Product.fromJson(dynamic json) {
    id = json['id'];
    businessId = json['business_id'];
    productCategoryId = json['product_category_id'];
    brandId = json['brand_id'];
    pModelId = json['p_model_id'];
    unitId = json['unit_id'];
    warehouseId = json['warehouse_id'];
    name = json['name'];
    productType = json['product_type'];
    quantity = json['quantity'];
    freeQuantity = json['free_quantity'];
    lowQuantity = json['low_quantity'];
    purchasePrice = json['purchase_price'];
    unitPrice = json['unit_price'];
    salePrice = json['sale_price'];
    wholesalePrice = json['wholesale_price'];
    dealerPrice = json['dealer_price'];
    discountType = json['discount_type'];
    discount = json['discount'];
    discountPercent = json['discount_percent'];
    vat = json['vat'];
    serialNo =
        json['serial_no'] != null ? json['serial_no'].cast<String>() : [];
    skuCode = json['sku_code'];
    warrantyId = json['warranty_id'];
    image = json['image'] != null ? json['image'].cast<String>() : [];
    manufacturer = json['manufacturer'];
    status = json['status'];
    manufacturerDate = json['manufacturer_date'];
    expireDate = json['expire_date'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    laravelThroughKey = json['laravel_through_key'];
    brand = json['brand'] != null ? Brand.fromJson(json['brand']) : null;
    pModel = json['p_model'] != null ? PModel.fromJson(json['p_model']) : null;
    productCategory = json['product_category'] != null
        ? ProductCategory.fromJson(json['product_category'])
        : null;
    unit = json['unit'] != null ? Unit.fromJson(json['unit']) : null;
    warehouse = json['warehouse'] != null
        ? Warehouse.fromJson(json['warehouse'])
        : null;
    if (json['product_stocks'] != null) {
      var _stocks = json['product_stocks'] as List;
      if (_stocks.isNotEmpty) {
        productStocks = _stocks.map((e) => ProductStocks.fromJson(e)).toList();
      }
    }
  }
  num? id;
  num? businessId;
  num? productCategoryId;
  num? brandId;
  num? pModelId;
  num? unitId;
  num? warehouseId;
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
  num? warrantyId;
  List<String>? image;
  String? manufacturer;
  num? status;
  String? manufacturerDate;
  String? expireDate;
  String? description;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  num? laravelThroughKey;
  Brand? brand;
  PModel? pModel;
  ProductCategory? productCategory;
  Unit? unit;
  Warehouse? warehouse;
  List<ProductStocks>? productStocks;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['business_id'] = businessId;
    map['product_category_id'] = productCategoryId;
    map['brand_id'] = brandId;
    map['p_model_id'] = pModelId;
    map['unit_id'] = unitId;
    map['warehouse_id'] = warehouseId;
    map['name'] = name;
    map['product_type'] = productType;
    map['quantity'] = quantity;
    map['free_quantity'] = freeQuantity;
    map['low_quantity'] = lowQuantity;
    map['purchase_price'] = purchasePrice;
    map['unit_price'] = unitPrice;
    map['sale_price'] = salePrice;
    map['wholesale_price'] = wholesalePrice;
    map['dealer_price'] = dealerPrice;
    map['discount_type'] = discountType;
    map['discount'] = discount;
    map['discount_percent'] = discountPercent;
    map['vat'] = vat;
    map['serial_no'] = serialNo;
    map['sku_code'] = skuCode;
    map['warranty_id'] = warrantyId;
    map['image'] = image;
    map['manufacturer'] = manufacturer;
    map['status'] = status;
    map['manufacturer_date'] = manufacturerDate;
    map['expire_date'] = expireDate;
    map['description'] = description;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    map['laravel_through_key'] = laravelThroughKey;
    if (brand != null) {
      map['brand'] = brand?.toJson();
    }
    if (pModel != null) {
      map['p_model'] = pModel?.toJson();
    }
    if (productCategory != null) {
      map['product_category'] = productCategory?.toJson();
    }
    if (unit != null) {
      map['unit'] = unit?.toJson();
    }
    if (warehouse != null) {
      map['warehouse'] = warehouse?.toJson();
    }
    if (productStocks != null) {
      map['product_stocks'] = productStocks?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Warehouse {
  Warehouse({
    this.id,
    this.name,
  });

  Warehouse.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  num? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}

class Unit {
  Unit({
    this.id,
    this.name,
  });

  Unit.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  num? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}

class ProductCategory {
  ProductCategory({
    this.id,
    this.name,
  });

  ProductCategory.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  num? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}

class PModel {
  PModel({
    this.id,
    this.brandId,
    this.name,
  });

  PModel.fromJson(dynamic json) {
    id = json['id'];
    brandId = json['brand_id'];
    name = json['name'];
  }
  num? id;
  num? brandId;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['brand_id'] = brandId;
    map['name'] = name;
    return map;
  }
}

class Brand {
  Brand({
    this.id,
    this.name,
  });

  Brand.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  num? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}

class Message {
  Message({
    this.message,
    this.alerttype,
  });

  Message.fromJson(dynamic json) {
    message = json['message'];
    alerttype = json['alert-type'];
  }

  String? message;
  String? alerttype;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['alert-type'] = alerttype;
    return map;
  }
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

class CustomVariation {
  num? colorID;
  num? sizeID;
  num? weightId;
  num? capacityId;
  num? typeId;
  num quantity;
  CustomVariation({
    this.colorID,
    this.sizeID,
    this.weightId,
    this.capacityId,
    this.typeId,
    required this.quantity,
  });
}
