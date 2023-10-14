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
    // serialNo =
    //     json['serial_no'] != null ? json['serial_no'].cast<String>() : [];
    if (json['serial_no'] != null) {
      serialNo = [];
      json['serial_no'].forEach((v) {
        serialNo?.add(v);
      });
    }
    skuCode = json['sku_code'];
    warranty = json['warranty'];
    image = json['image'];
    manufacturer = json['manufacturer'];
    capacity = json['capacity'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    laravelThroughKey = json['laravel_through_key'];
    brand = json['brand'] != null ? Brand.fromJson(json['brand']) : null;
    productCategory = json['product_category'] != null
        ? ProductCategory.fromJson(json['product_category'])
        : null;
    unit = json['unit'] != null ? Unit.fromJson(json['unit']) : null;
    if (json['product_stocks'] != null) {
      productStocks = [];
      json['product_stocks'].forEach((v) {
        productStocks?.add(ProductStocks.fromJson(v));
      });
    }
  }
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
  dynamic image;
  String? manufacturer;
  String? capacity;
  int? status;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  int? laravelThroughKey;
  Brand? brand;
  ProductCategory? productCategory;
  Unit? unit;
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
    if (serialNo != null) {
      map['serial_no'] = serialNo?.map((v) => v).toList();
    }
    map['sku_code'] = skuCode;
    map['warranty'] = warranty;
    map['image'] = image;
    map['manufacturer'] = manufacturer;
    map['capacity'] = capacity;
    map['status'] = status;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    map['laravel_through_key'] = laravelThroughKey;
    if (brand != null) {
      map['brand'] = brand?.toJson();
    }
    if (productCategory != null) {
      map['product_category'] = productCategory?.toJson();
    }
    if (unit != null) {
      map['unit'] = unit?.toJson();
    }
    if (productStocks != null) {
      map['product_stocks'] = productStocks?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class ProductStocks {
  ProductStocks({
    this.id,
    this.productId,
    this.colorId,
    this.sizeId,
    this.color,
    this.size,
  });

  ProductStocks.fromJson(dynamic json) {
    id = json['id'];
    productId = json['product_id'];
    colorId = json['color_id'];
    sizeId = json['size_id'];
    color = json['color'] != null ? Color.fromJson(json['color']) : null;
    size = json['size'] != null ? Size.fromJson(json['size']) : null;
  }
  int? id;
  int? productId;
  int? colorId;
  int? sizeId;
  Color? color;
  Size? size;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['product_id'] = productId;
    map['color_id'] = colorId;
    map['size_id'] = sizeId;
    if (color != null) {
      map['color'] = color?.toJson();
    }
    if (size != null) {
      map['size'] = size?.toJson();
    }
    return map;
  }
}

class Size {
  Size({
    this.id,
    this.name,
  });

  Size.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  int? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}

class Color {
  Color({
    this.id,
    this.name,
  });

  Color.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }
  int? id;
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
  int? id;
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
  int? id;
  String? name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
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
  int? id;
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

class CustomVariation {
  int? colorID;
  int? sizeID;
  int quantity;
  CustomVariation({this.colorID, this.sizeID, required this.quantity});
}
