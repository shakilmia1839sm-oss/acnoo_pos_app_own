class ItemOverviewModel {
  ItemOverviewModel({
      bool? success, 
      Message? message, 
      Data? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  ItemOverviewModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'] != null ? Message.fromJson(json['message']) : null;
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  bool? _success;
  Message? _message;
  Data? _data;

  bool? get success => _success;
  Message? get message => _message;
  Data? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    if (_message != null) {
      map['message'] = _message?.toJson();
    }
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      num? productcategory, 
      num? product, 
      num? lowstockitem, 
      ProductInfo? productinfo,}){
    _productcategory = productcategory;
    _product = product;
    _lowstockitem = lowstockitem;
    _productinfo = productinfo;
}

  Data.fromJson(dynamic json) {
    _productcategory = json['product-category'];
    _product = json['product'];
    _lowstockitem = json['low-stock-item'];
    _productinfo = json['product-info'] != null ? ProductInfo.fromJson(json['product-info']) : null;
  }
  num? _productcategory;
  num? _product;
  num? _lowstockitem;
  ProductInfo? _productinfo;

  num? get productcategory => _productcategory;
  num? get product => _product;
  num? get lowstockitem => _lowstockitem;
  ProductInfo? get productinfo => _productinfo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['product-category'] = _productcategory;
    map['product'] = _product;
    map['low-stock-item'] = _lowstockitem;
    if (_productinfo != null) {
      map['product-info'] = _productinfo?.toJson();
    }
    return map;
  }

}

class ProductInfo {
  ProductInfo({
      num? totalPurchasePrice, 
      num? totalSalePrice, 
      num? totalQuantity,}){
    _totalPurchasePrice = totalPurchasePrice;
    _totalSalePrice = totalSalePrice;
    _totalQuantity = totalQuantity;
}

  ProductInfo.fromJson(dynamic json) {
    _totalPurchasePrice = json['total_purchase_price'];
    _totalSalePrice = json['total_sale_price'];
    _totalQuantity = json['total_quantity'];
  }
  num? _totalPurchasePrice;
  num? _totalSalePrice;
  num? _totalQuantity;

  num? get totalPurchasePrice => _totalPurchasePrice;
  num? get totalSalePrice => _totalSalePrice;
  num? get totalQuantity => _totalQuantity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_purchase_price'] = _totalPurchasePrice;
    map['total_sale_price'] = _totalSalePrice;
    map['total_quantity'] = _totalQuantity;
    return map;
  }

}

class Message {
  Message({
      String? message, 
      String? alerttype,}){
    _message = message;
    _alerttype = alerttype;
}

  Message.fromJson(dynamic json) {
    _message = json['message'];
    _alerttype = json['alert-type'];
  }
  String? _message;
  String? _alerttype;

  String? get message => _message;
  String? get alerttype => _alerttype;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    map['alert-type'] = _alerttype;
    return map;
  }

}