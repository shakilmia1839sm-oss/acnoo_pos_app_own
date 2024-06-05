class OverviewModel {
  OverviewModel({
    bool? success,
    Message? message,
    Dataa? dataa,
  }) {
    _success = success;
    _message = message;
    _dataa = dataa;
  }

  OverviewModel.fromJson(dynamic json) {
    _success = json['success'];
    _message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    _dataa = json['data'] != null ? Dataa.fromJson(json['data']) : null;
  }
  bool? _success;
  Message? _message;
  Dataa? _dataa;

  bool? get success => _success;
  Message? get message => _message;
  Dataa? get dataa => _dataa;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    if (_message != null) {
      map['message'] = _message?.toJson();
    }
    if (_dataa != null) {
      map['data'] = _dataa?.toJson();
    }
    return map;
  }
}

class Dataa {
  Dataa({
    num? productcategory,
    num? product,
    num? lowstockitem,
    num? grossTotal,
    ProductInfo? productinfo,
    List<PurchaseInfo>? purchaseinfo,
    List<SaleInfo>? saleinfo,
    List<LossProfit>? lossprofit,
    List<IncomeExpense>? incomeexpense,
    List<SaleChart>? salechart,
    List<PurchaseChart>? purchasechart,
  }) {
    _productcategory = productcategory;
    _product = product;
    _lowstockitem = lowstockitem;
    _grossTotal = grossTotal;
    _productinfo = productinfo;
    _purchaseinfo = purchaseinfo;
    _saleinfo = saleinfo;
    _lossprofit = lossprofit;
    _incomeexpense = incomeexpense;
    _salechart = salechart;
    _purchasechart = purchasechart;
  }

  Dataa.fromJson(dynamic json) {
    _productcategory = json['product-category'];
    _product = json['product'];
    _lowstockitem = json['low-stock-item'];
    _grossTotal = json['gross_total'];
    _productinfo = json['product-info'] != null
        ? ProductInfo.fromJson(json['product-info'])
        : null;
    if (json['purchase-info'] != null) {
      _purchaseinfo = [];
      json['purchase-info'].forEach((v) {
        _purchaseinfo?.add(PurchaseInfo.fromJson(v));
      });
    }
    if (json['sale-info'] != null) {
      _saleinfo = [];
      json['sale-info'].forEach((v) {
        _saleinfo?.add(SaleInfo.fromJson(v));
      });
    }
    if (json['loss-profit'] != null) {
      _lossprofit = [];
      json['loss-profit'].forEach((v) {
        _lossprofit?.add(LossProfit.fromJson(v));
      });
    }
    if (json['income-expense'] != null) {
      _incomeexpense = [];
      json['income-expense'].forEach((v) {
        _incomeexpense?.add(IncomeExpense.fromJson(v));
      });
    }
    if (json['sale-chart'] != null) {
      _salechart = [];
      json['sale-chart'].forEach((v) {
        _salechart?.add(SaleChart.fromJson(v));
      });
    }
    if (json['purchase-chart'] != null) {
      _purchasechart = [];
      json['purchase-chart'].forEach((v) {
        _purchasechart?.add(PurchaseChart.fromJson(v));
      });
    }
  }
  num? _productcategory;
  num? _product;
  num? _lowstockitem;
  num? _grossTotal;
  ProductInfo? _productinfo;
  List<PurchaseInfo>? _purchaseinfo;
  List<SaleInfo>? _saleinfo;
  List<LossProfit>? _lossprofit;
  List<IncomeExpense>? _incomeexpense;
  List<SaleChart>? _salechart;
  List<PurchaseChart>? _purchasechart;

  num? get productcategory => _productcategory;
  num? get product => _product;
  num? get lowstockitem => _lowstockitem;
  num? get grossTotal => _grossTotal;
  ProductInfo? get productinfo => _productinfo;
  List<PurchaseInfo>? get purchaseinfo => _purchaseinfo;
  List<SaleInfo>? get saleinfo => _saleinfo;
  List<LossProfit>? get lossprofit => _lossprofit;
  List<IncomeExpense>? get incomeexpense => _incomeexpense;
  List<SaleChart>? get salechart => _salechart;
  List<PurchaseChart>? get purchasechart => _purchasechart;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['product-category'] = _productcategory;
    map['product'] = _product;
    map['low-stock-item'] = _lowstockitem;
    map['gross_total'] = _grossTotal;
    if (_productinfo != null) {
      map['product-info'] = _productinfo?.toJson();
    }
    if (_purchaseinfo != null) {
      map['purchase-info'] = _purchaseinfo?.map((v) => v.toJson()).toList();
    }
    if (_saleinfo != null) {
      map['sale-info'] = _saleinfo?.map((v) => v.toJson()).toList();
    }
    if (_lossprofit != null) {
      map['loss-profit'] = _lossprofit?.map((v) => v.toJson()).toList();
    }
    if (_incomeexpense != null) {
      map['income-expense'] = _incomeexpense?.map((v) => v.toJson()).toList();
    }
    if (_salechart != null) {
      map['sale-chart'] = _salechart?.map((v) => v.toJson()).toList();
    }
    if (_purchasechart != null) {
      map['purchase-chart'] = _purchasechart?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class PurchaseChart {
  PurchaseChart({
    List<String>? name,
    List<Datac>? datac,
  }) {
    _name = name;
    _datac = datac;
  }

  PurchaseChart.fromJson(dynamic json) {
    _name = json['name'] != null ? json['name'].cast<String>() : [];
    if (json['data'] != null) {
      _datac = [];
      json['data'].forEach((v) {
        _datac?.add(Datac.fromJson(v));
      });
    }
  }
  List<String>? _name;
  List<Datac>? _datac;

  List<String>? get name => _name;
  List<Datac>? get datac => _datac;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    if (_datac != null) {
      map['data'] = _datac?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Datac {
  Datac({
    String? date,
    String? name,
    num? totalAmount,
  }) {
    _date = date;
    _name = name;
    _totalAmount = totalAmount;
  }

  Datac.fromJson(dynamic json) {
    _date = json['date'];
    _name = json['name'];
    _totalAmount = json['total_amount'];
  }
  String? _date;
  String? _name;
  num? _totalAmount;

  String? get date => _date;
  String? get name => _name;
  num? get totalAmount => _totalAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['name'] = _name;
    map['total_amount'] = _totalAmount;
    return map;
  }
}

class SaleChart {
  SaleChart({
    List<String>? name,
    List<Datab>? datab,
  }) {
    _name = name;
    _datab = datab;
  }

  SaleChart.fromJson(dynamic json) {
    _name = json['name'] != null ? json['name'].cast<String>() : [];
    if (json['data'] != null) {
      _datab = [];
      json['data'].forEach((v) {
        _datab?.add(Datab.fromJson(v));
      });
    }
  }
  List<String>? _name;
  List<Datab>? _datab;

  List<String>? get name => _name;
  List<Datab>? get datab => _datab;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    if (_datab != null) {
      map['data'] = _datab?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Datab {
  Datab({
    String? date,
    String? name,
    num? totalAmount,
  }) {
    _date = date;
    _name = name;
    _totalAmount = totalAmount;
  }

  Datab.fromJson(dynamic json) {
    _date = json['date'];
    _name = json['name'];
    _totalAmount = json['total_amount'];
  }
  String? _date;
  String? _name;
  num? _totalAmount;

  String? get date => _date;
  String? get name => _name;
  num? get totalAmount => _totalAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['name'] = _name;
    map['total_amount'] = _totalAmount;
    return map;
  }
}

class IncomeExpense {
  IncomeExpense({
    num? incomeinfo,
    num? expenseinfo,
  }) {
    _incomeinfo = incomeinfo;
    _expenseinfo = expenseinfo;
  }

  IncomeExpense.fromJson(dynamic json) {
    _incomeinfo = json['income_info'];
    _expenseinfo = json['expense_info'];
  }
  num? _incomeinfo;
  num? _expenseinfo;

  num? get incomeinfo => _incomeinfo;
  num? get expenseinfo => _expenseinfo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['income_info'] = _incomeinfo;
    map['expense_info'] = _expenseinfo;
    return map;
  }
}

class LossProfit {
  LossProfit({
    num? totalProfit,
    num? totalLoss,
  }) {
    _totalProfit = totalProfit;
    _totalLoss = totalLoss;
  }

  LossProfit.fromJson(dynamic json) {
    _totalProfit = json['total_profit'];
    _totalLoss = json['total_loss'];
  }
  num? _totalProfit;
  num? _totalLoss;

  num? get totalProfit => _totalProfit;
  num? get totalLoss => _totalLoss;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_profit'] = _totalProfit;
    map['total_loss'] = _totalLoss;
    return map;
  }
}

class SaleInfo {
  SaleInfo({
    num? grandTotal,
    num? paidTotal,
    num? dueTotal,
  }) {
    _grandTotal = grandTotal;
    _paidTotal = paidTotal;
    _dueTotal = dueTotal;
  }

  SaleInfo.fromJson(dynamic json) {
    _grandTotal = json['grand_total'];
    _paidTotal = json['paid_total'];
    _dueTotal = json['due_total'];
  }
  num? _grandTotal;
  num? _paidTotal;
  num? _dueTotal;

  num? get grandTotal => _grandTotal;
  num? get paidTotal => _paidTotal;
  num? get dueTotal => _dueTotal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['grand_total'] = _grandTotal;
    map['paid_total'] = _paidTotal;
    map['due_total'] = _dueTotal;
    return map;
  }
}

class PurchaseInfo {
  PurchaseInfo({
    num? totalAmount,
    num? paidTotal,
    num? dueTotal,
  }) {
    _totalAmount = totalAmount;
    _paidTotal = paidTotal;
    _dueTotal = dueTotal;
  }

  PurchaseInfo.fromJson(dynamic json) {
    _totalAmount = json['total_amount'];
    _paidTotal = json['paid_total'];
    _dueTotal = json['due_total'];
  }
  num? _totalAmount;
  num? _paidTotal;
  num? _dueTotal;

  num? get totalAmount => _totalAmount;
  num? get paidTotal => _paidTotal;
  num? get dueTotal => _dueTotal;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_amount'] = _totalAmount;
    map['paid_total'] = _paidTotal;
    map['due_total'] = _dueTotal;
    return map;
  }
}

class ProductInfo {
  ProductInfo({
    num? totalPurchasePrice,
    num? totalSalePrice,
    num? totalQuantity,
  }) {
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
    String? alerttype,
  }) {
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
