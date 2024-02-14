class LossProfitModel {
  LossProfitModel({
      bool? success, 
      Message? message, 
      Datas? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  LossProfitModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'] != null ? Message.fromJson(json['message']) : null;
    _data = json['data'] != null ? Datas.fromJson(json['data']) : null;
  }
  bool? _success;
  Message? _message;
  Datas? _data;

  bool? get success => _success;
  Message? get message => _message;
  Datas? get data => _data;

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

class Datas {
  Datas({
      Data? data,
      Pagination? pagination,}){
    _data = data;
    _pagination = pagination;
}

  Datas.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _pagination = json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }
  Data? _data;
  Pagination? _pagination;

  Data? get data => _data;
  Pagination? get pagination => _pagination;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    if (_pagination != null) {
      map['pagination'] = _pagination?.toJson();
    }
    return map;
  }

}

class Pagination {
  Pagination({
      num? total, 
      num? perPage, 
      num? currentPage, 
      num? lastPage, 
      num? from, 
      num? to,}){
    _total = total;
    _perPage = perPage;
    _currentPage = currentPage;
    _lastPage = lastPage;
    _from = from;
    _to = to;
}

  Pagination.fromJson(dynamic json) {
    _total = json['total'];
    _perPage = json['per_page'];
    _currentPage = json['current_page'];
    _lastPage = json['last_page'];
    _from = json['from'];
    _to = json['to'];
  }
  num? _total;
  num? _perPage;
  num? _currentPage;
  num? _lastPage;
  num? _from;
  num? _to;

  num? get total => _total;
  num? get perPage => _perPage;
  num? get currentPage => _currentPage;
  num? get lastPage => _lastPage;
  num? get from => _from;
  num? get to => _to;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = _total;
    map['per_page'] = _perPage;
    map['current_page'] = _currentPage;
    map['last_page'] = _lastPage;
    map['from'] = _from;
    map['to'] = _to;
    return map;
  }

}

class Data {
  Data({
      num? overallTotalProfit, 
      num? overallTotalLoss, 
      List<LossProfit>? lossProfit,}){
    _overallTotalProfit = overallTotalProfit;
    _overallTotalLoss = overallTotalLoss;
    _lossProfit = lossProfit;
}

  Data.fromJson(dynamic json) {
    _overallTotalProfit = json['overall_total_profit'];
    _overallTotalLoss = json['overall_total_loss'];
    if (json['loss_profit'] != null) {
      _lossProfit = [];
      json['loss_profit'].forEach((v) {
        _lossProfit?.add(LossProfit.fromJson(v));
      });
    }
  }
  num? _overallTotalProfit;
  num? _overallTotalLoss;
  List<LossProfit>? _lossProfit;

  num? get overallTotalProfit => _overallTotalProfit;
  num? get overallTotalLoss => _overallTotalLoss;
  List<LossProfit>? get lossProfit => _lossProfit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['overall_total_profit'] = _overallTotalProfit;
    map['overall_total_loss'] = _overallTotalLoss;
    if (_lossProfit != null) {
      map['loss_profit'] = _lossProfit?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class LossProfit {
  LossProfit({
      num? id, 
      num? businessId, 
      num? partyId, 
      String? invoice, 
      num? grandTotal, 
      num? paidAmount, 
      num? dueAmount, 
      num? payableDueAmount, 
      num? saleDetailsSumProfit, 
      num? saleDetailsSumLoss, 
      Party? party, 
      List<SaleDetails>? saleDetails,}){
    _id = id;
    _businessId = businessId;
    _partyId = partyId;
    _invoice = invoice;
    _grandTotal = grandTotal;
    _paidAmount = paidAmount;
    _dueAmount = dueAmount;
    _payableDueAmount = payableDueAmount;
    _saleDetailsSumProfit = saleDetailsSumProfit;
    _saleDetailsSumLoss = saleDetailsSumLoss;
    _party = party;
    _saleDetails = saleDetails;
}

  LossProfit.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _partyId = json['party_id'];
    _invoice = json['invoice'];
    _grandTotal = json['grand_total'];
    _paidAmount = json['paid_amount'];
    _dueAmount = json['due_amount'];
    _payableDueAmount = json['payable_due_amount'];
    _saleDetailsSumProfit = json['sale_details_sum_profit'];
    _saleDetailsSumLoss = json['sale_details_sum_loss'];
    _party = json['party'] != null ? Party.fromJson(json['party']) : null;
    if (json['sale_details'] != null) {
      _saleDetails = [];
      json['sale_details'].forEach((v) {
        _saleDetails?.add(SaleDetails.fromJson(v));
      });
    }
  }
  num? _id;
  num? _businessId;
  num? _partyId;
  String? _invoice;
  num? _grandTotal;
  num? _paidAmount;
  num? _dueAmount;
  num? _payableDueAmount;
  num? _saleDetailsSumProfit;
  num? _saleDetailsSumLoss;
  Party? _party;
  List<SaleDetails>? _saleDetails;

  num? get id => _id;
  num? get businessId => _businessId;
  num? get partyId => _partyId;
  String? get invoice => _invoice;
  num? get grandTotal => _grandTotal;
  num? get paidAmount => _paidAmount;
  num? get dueAmount => _dueAmount;
  num? get payableDueAmount => _payableDueAmount;
  num? get saleDetailsSumProfit => _saleDetailsSumProfit;
  num? get saleDetailsSumLoss => _saleDetailsSumLoss;
  Party? get party => _party;
  List<SaleDetails>? get saleDetails => _saleDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['business_id'] = _businessId;
    map['party_id'] = _partyId;
    map['invoice'] = _invoice;
    map['grand_total'] = _grandTotal;
    map['paid_amount'] = _paidAmount;
    map['due_amount'] = _dueAmount;
    map['payable_due_amount'] = _payableDueAmount;
    map['sale_details_sum_profit'] = _saleDetailsSumProfit;
    map['sale_details_sum_loss'] = _saleDetailsSumLoss;
    if (_party != null) {
      map['party'] = _party?.toJson();
    }
    if (_saleDetails != null) {
      map['sale_details'] = _saleDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class SaleDetails {
  SaleDetails({
      num? id, 
      num? saleId, 
      num? productId, 
      num? quantity, 
      num? freeQuantity, 
      num? purchasePrice, 
      num? salePrice, 
      num? discount, 
      dynamic discountType, 
      num? totalPrice, 
      num? lossProfit, 
      List<String>? serialNo, 
      Product? product,}){
    _id = id;
    _saleId = saleId;
    _productId = productId;
    _quantity = quantity;
    _freeQuantity = freeQuantity;
    _purchasePrice = purchasePrice;
    _salePrice = salePrice;
    _discount = discount;
    _discountType = discountType;
    _totalPrice = totalPrice;
    _lossProfit = lossProfit;
    _serialNo = serialNo;
    _product = product;
}

  SaleDetails.fromJson(dynamic json) {
    _id = json['id'];
    _saleId = json['sale_id'];
    _productId = json['product_id'];
    _quantity = json['quantity'];
    _freeQuantity = json['free_quantity'];
    _purchasePrice = json['purchase_price'];
    _salePrice = json['sale_price'];
    _discount = json['discount'];
    _discountType = json['discount_type'];
    _totalPrice = json['total_price'];
    _lossProfit = json['loss_profit'];
    _serialNo = json['serial_no'] != null ? json['serial_no'].cast<String>() : [];
    _product = json['product'] != null ? Product.fromJson(json['product']) : null;
  }
  num? _id;
  num? _saleId;
  num? _productId;
  num? _quantity;
  num? _freeQuantity;
  num? _purchasePrice;
  num? _salePrice;
  num? _discount;
  dynamic _discountType;
  num? _totalPrice;
  num? _lossProfit;
  List<String>? _serialNo;
  Product? _product;

  num? get id => _id;
  num? get saleId => _saleId;
  num? get productId => _productId;
  num? get quantity => _quantity;
  num? get freeQuantity => _freeQuantity;
  num? get purchasePrice => _purchasePrice;
  num? get salePrice => _salePrice;
  num? get discount => _discount;
  dynamic get discountType => _discountType;
  num? get totalPrice => _totalPrice;
  num? get lossProfit => _lossProfit;
  List<String>? get serialNo => _serialNo;
  Product? get product => _product;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['sale_id'] = _saleId;
    map['product_id'] = _productId;
    map['quantity'] = _quantity;
    map['free_quantity'] = _freeQuantity;
    map['purchase_price'] = _purchasePrice;
    map['sale_price'] = _salePrice;
    map['discount'] = _discount;
    map['discount_type'] = _discountType;
    map['total_price'] = _totalPrice;
    map['loss_profit'] = _lossProfit;
    map['serial_no'] = _serialNo;
    if (_product != null) {
      map['product'] = _product?.toJson();
    }
    return map;
  }

}

class Product {
  Product({
      num? id, 
      String? name, 
      dynamic skuCode,}){
    _id = id;
    _name = name;
    _skuCode = skuCode;
}

  Product.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _skuCode = json['sku_code'];
  }
  num? _id;
  String? _name;
  dynamic _skuCode;

  num? get id => _id;
  String? get name => _name;
  dynamic get skuCode => _skuCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['sku_code'] = _skuCode;
    return map;
  }

}

class Party {
  Party({
      num? id, 
      String? name, 
      String? phone, 
      dynamic email,}){
    _id = id;
    _name = name;
    _phone = phone;
    _email = email;
}

  Party.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _phone = json['phone'];
    _email = json['email'];
  }
  num? _id;
  String? _name;
  String? _phone;
  dynamic _email;

  num? get id => _id;
  String? get name => _name;
  String? get phone => _phone;
  dynamic get email => _email;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['phone'] = _phone;
    map['email'] = _email;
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