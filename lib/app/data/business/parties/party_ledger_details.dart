class PartyLedgerDetails {
  PartyLedgerDetails({
      bool? success, 
      Message? message, 
      Datam? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  PartyLedgerDetails.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'] != null ? Message.fromJson(json['message']) : null;
    _data = json['data'] != null ? Datam.fromJson(json['data']) : null;
  }
  bool? _success;
  Message? _message;
  Datam? _data;

  bool? get success => _success;
  Message? get message => _message;
  Datam? get data => _data;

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

class Datam {
  Datam({
      Transaction? transaction, 
      num? salePurchaseTotal, 
      num? currentDue, 
      num? collectPaymentDue, 
      num? totalTransaction,}){
    _transaction = transaction;
    _salePurchaseTotal = salePurchaseTotal;
    _currentDue = currentDue;
    _collectPaymentDue = collectPaymentDue;
    _totalTransaction = totalTransaction;
}

  Datam.fromJson(dynamic json) {
    _transaction = json['transaction'] != null ? Transaction.fromJson(json['transaction']) : null;
    _salePurchaseTotal = json['salePurchaseTotal'];
    _currentDue = json['currentDue'];
    _collectPaymentDue = json['collectPaymentDue'];
    _totalTransaction = json['totalTransaction'];
  }
  Transaction? _transaction;
  num? _salePurchaseTotal;
  num? _currentDue;
  num? _collectPaymentDue;
  num? _totalTransaction;

  Transaction? get transaction => _transaction;
  num? get salePurchaseTotal => _salePurchaseTotal;
  num? get currentDue => _currentDue;
  num? get collectPaymentDue => _collectPaymentDue;
  num? get totalTransaction => _totalTransaction;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_transaction != null) {
      map['transaction'] = _transaction?.toJson();
    }
    map['salePurchaseTotal'] = _salePurchaseTotal;
    map['currentDue'] = _currentDue;
    map['collectPaymentDue'] = _collectPaymentDue;
    map['totalTransaction'] = _totalTransaction;
    return map;
  }

}

class Transaction {
  Transaction({
      num? currentPage, 
      List<Data>? data, 
      String? firstPageUrl, 
      num? from, 
      num? lastPage, 
      String? lastPageUrl, 
      List<Links>? links, 
      String? nextPageUrl, 
      String? path, 
      num? perPage, 
      dynamic prevPageUrl, 
      num? to, 
      num? total,}){
    _currentPage = currentPage;
    _data = data;
    _firstPageUrl = firstPageUrl;
    _from = from;
    _lastPage = lastPage;
    _lastPageUrl = lastPageUrl;
    _links = links;
    _nextPageUrl = nextPageUrl;
    _path = path;
    _perPage = perPage;
    _prevPageUrl = prevPageUrl;
    _to = to;
    _total = total;
}

  Transaction.fromJson(dynamic json) {
    _currentPage = json['current_page'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
    _firstPageUrl = json['first_page_url'];
    _from = json['from'];
    _lastPage = json['last_page'];
    _lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      _links = [];
      json['links'].forEach((v) {
        _links?.add(Links.fromJson(v));
      });
    }
    _nextPageUrl = json['next_page_url'];
    _path = json['path'];
    _perPage = json['per_page'];
    _prevPageUrl = json['prev_page_url'];
    _to = json['to'];
    _total = json['total'];
  }
  num? _currentPage;
  List<Data>? _data;
  String? _firstPageUrl;
  num? _from;
  num? _lastPage;
  String? _lastPageUrl;
  List<Links>? _links;
  String? _nextPageUrl;
  String? _path;
  num? _perPage;
  dynamic _prevPageUrl;
  num? _to;
  num? _total;

  num? get currentPage => _currentPage;
  List<Data>? get data => _data;
  String? get firstPageUrl => _firstPageUrl;
  num? get from => _from;
  num? get lastPage => _lastPage;
  String? get lastPageUrl => _lastPageUrl;
  List<Links>? get links => _links;
  String? get nextPageUrl => _nextPageUrl;
  String? get path => _path;
  num? get perPage => _perPage;
  dynamic get prevPageUrl => _prevPageUrl;
  num? get to => _to;
  num? get total => _total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = _currentPage;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['first_page_url'] = _firstPageUrl;
    map['from'] = _from;
    map['last_page'] = _lastPage;
    map['last_page_url'] = _lastPageUrl;
    if (_links != null) {
      map['links'] = _links?.map((v) => v.toJson()).toList();
    }
    map['next_page_url'] = _nextPageUrl;
    map['path'] = _path;
    map['per_page'] = _perPage;
    map['prev_page_url'] = _prevPageUrl;
    map['to'] = _to;
    map['total'] = _total;
    return map;
  }

}

class Links {
  Links({
      dynamic url, 
      String? label, 
      bool? active,}){
    _url = url;
    _label = label;
    _active = active;
}

  Links.fromJson(dynamic json) {
    _url = json['url'];
    _label = json['label'];
    _active = json['active'];
  }
  dynamic _url;
  String? _label;
  bool? _active;

  dynamic get url => _url;
  String? get label => _label;
  bool? get active => _active;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['url'] = _url;
    map['label'] = _label;
    map['active'] = _active;
    return map;
  }

}

class Data {
  Data({
      num? id, 
      num? businessId, 
      num? partyId, 
      num? transactionableId, 
      String? transactionableType, 
      String? transactionableDate, 
      String? createdAt, 
      String? updatedAt, 
      Transactionable? transactionable,}){
    _id = id;
    _businessId = businessId;
    _partyId = partyId;
    _transactionableId = transactionableId;
    _transactionableType = transactionableType;
    _transactionableDate = transactionableDate;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _transactionable = transactionable;
}

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _partyId = json['party_id'];
    _transactionableId = json['transactionable_id'];
    _transactionableType = json['transactionable_type'];
    _transactionableDate = json['transactionable_date'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _transactionable = json['transactionable'] != null ? Transactionable.fromJson(json['transactionable']) : null;
  }
  num? _id;
  num? _businessId;
  num? _partyId;
  num? _transactionableId;
  String? _transactionableType;
  String? _transactionableDate;
  String? _createdAt;
  String? _updatedAt;
  Transactionable? _transactionable;

  num? get id => _id;
  num? get businessId => _businessId;
  num? get partyId => _partyId;
  num? get transactionableId => _transactionableId;
  String? get transactionableType => _transactionableType;
  String? get transactionableDate => _transactionableDate;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  Transactionable? get transactionable => _transactionable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['business_id'] = _businessId;
    map['party_id'] = _partyId;
    map['transactionable_id'] = _transactionableId;
    map['transactionable_type'] = _transactionableType;
    map['transactionable_date'] = _transactionableDate;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    if (_transactionable != null) {
      map['transactionable'] = _transactionable?.toJson();
    }
    return map;
  }

}

class Transactionable {
  Transactionable({
      num? id, 
      num? businessId, 
      num? userId, 
      num? partyId, 
      dynamic warehouseId, 
      String? prefix, 
      String? invoice, 
      num? totalAmount, 
      num? discountPercent, 
      num? discount, 
      num? vatPercent, 
      num? vat, 
      num? serviceCharge, 
      num? grandTotal, 
      num? paidAmount, 
      num? dueAmount, 
      num? interestRate, 
      num? interestAmount, 
      num? payableDueAmount, 
      num? dueInstallmentAmount, 
      num? paymentTypeId, 
      dynamic bankId, 
      dynamic transactionid, 
      String? saleDate, 
      dynamic dueInstallmentDate, 
      num? numInstallment, 
      num? installmentAmount, 
      dynamic installmentTypeId, 
      List<dynamic>? daysId, 
      dynamic note, 
      dynamic image, 
      String? saleStatus, 
      String? creditCash, 
      String? paidStatus, 
      dynamic returnStatus, 
      num? reward, 
      num? status, 
      String? createdAt, 
      String? updatedAt, 
      dynamic deletedAt,}){
    _id = id;
    _businessId = businessId;
    _userId = userId;
    _partyId = partyId;
    _warehouseId = warehouseId;
    _prefix = prefix;
    _invoice = invoice;
    _totalAmount = totalAmount;
    _discountPercent = discountPercent;
    _discount = discount;
    _vatPercent = vatPercent;
    _vat = vat;
    _serviceCharge = serviceCharge;
    _grandTotal = grandTotal;
    _paidAmount = paidAmount;
    _dueAmount = dueAmount;
    _interestRate = interestRate;
    _interestAmount = interestAmount;
    _payableDueAmount = payableDueAmount;
    _dueInstallmentAmount = dueInstallmentAmount;
    _paymentTypeId = paymentTypeId;
    _bankId = bankId;
    _transactionid = transactionid;
    _saleDate = saleDate;
    _dueInstallmentDate = dueInstallmentDate;
    _numInstallment = numInstallment;
    _installmentAmount = installmentAmount;
    _installmentTypeId = installmentTypeId;
    _daysId = daysId;
    _note = note;
    _image = image;
    _saleStatus = saleStatus;
    _creditCash = creditCash;
    _paidStatus = paidStatus;
    _returnStatus = returnStatus;
    _reward = reward;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
}

  Transactionable.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _userId = json['user_id'];
    _partyId = json['party_id'];
    _warehouseId = json['warehouse_id'];
    _prefix = json['prefix'];
    _invoice = json['invoice'];
    _totalAmount = json['total_amount'];
    _discountPercent = json['discount_percent'];
    _discount = json['discount'];
    _vatPercent = json['vat_percent'];
    _vat = json['vat'];
    _serviceCharge = json['service_charge'];
    _grandTotal = json['grand_total'];
    _paidAmount = json['paid_amount'];
    _dueAmount = json['due_amount'];
    _interestRate = json['interest_rate'];
    _interestAmount = json['interest_amount'];
    _payableDueAmount = json['payable_due_amount'];
    _dueInstallmentAmount = json['due_installment_amount'];
    _paymentTypeId = json['payment_type_id'];
    _bankId = json['bank_id'];
    _transactionid = json['transactionid'];
    _saleDate = json['sale_date'];
    _dueInstallmentDate = json['due_installment_date'];
    _numInstallment = json['num_installment'];
    _installmentAmount = json['installment_amount'];
    _installmentTypeId = json['installment_type_id'];
    _note = json['note'];
    _image = json['image'];
    _saleStatus = json['sale_status'];
    _creditCash = json['credit_cash'];
    _paidStatus = json['paid_status'];
    _returnStatus = json['return_status'];
    _reward = json['reward'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
  }
  num? _id;
  num? _businessId;
  num? _userId;
  num? _partyId;
  dynamic _warehouseId;
  String? _prefix;
  String? _invoice;
  num? _totalAmount;
  num? _discountPercent;
  num? _discount;
  num? _vatPercent;
  num? _vat;
  num? _serviceCharge;
  num? _grandTotal;
  num? _paidAmount;
  num? _dueAmount;
  num? _interestRate;
  num? _interestAmount;
  num? _payableDueAmount;
  num? _dueInstallmentAmount;
  num? _paymentTypeId;
  dynamic _bankId;
  dynamic _transactionid;
  String? _saleDate;
  dynamic _dueInstallmentDate;
  num? _numInstallment;
  num? _installmentAmount;
  dynamic _installmentTypeId;
  List<dynamic>? _daysId;
  dynamic _note;
  dynamic _image;
  String? _saleStatus;
  String? _creditCash;
  String? _paidStatus;
  dynamic _returnStatus;
  num? _reward;
  num? _status;
  String? _createdAt;
  String? _updatedAt;
  dynamic _deletedAt;

  num? get id => _id;
  num? get businessId => _businessId;
  num? get userId => _userId;
  num? get partyId => _partyId;
  dynamic get warehouseId => _warehouseId;
  String? get prefix => _prefix;
  String? get invoice => _invoice;
  num? get totalAmount => _totalAmount;
  num? get discountPercent => _discountPercent;
  num? get discount => _discount;
  num? get vatPercent => _vatPercent;
  num? get vat => _vat;
  num? get serviceCharge => _serviceCharge;
  num? get grandTotal => _grandTotal;
  num? get paidAmount => _paidAmount;
  num? get dueAmount => _dueAmount;
  num? get interestRate => _interestRate;
  num? get interestAmount => _interestAmount;
  num? get payableDueAmount => _payableDueAmount;
  num? get dueInstallmentAmount => _dueInstallmentAmount;
  num? get paymentTypeId => _paymentTypeId;
  dynamic get bankId => _bankId;
  dynamic get transactionid => _transactionid;
  String? get saleDate => _saleDate;
  dynamic get dueInstallmentDate => _dueInstallmentDate;
  num? get numInstallment => _numInstallment;
  num? get installmentAmount => _installmentAmount;
  dynamic get installmentTypeId => _installmentTypeId;
  List<dynamic>? get daysId => _daysId;
  dynamic get note => _note;
  dynamic get image => _image;
  String? get saleStatus => _saleStatus;
  String? get creditCash => _creditCash;
  String? get paidStatus => _paidStatus;
  dynamic get returnStatus => _returnStatus;
  num? get reward => _reward;
  num? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['business_id'] = _businessId;
    map['user_id'] = _userId;
    map['party_id'] = _partyId;
    map['warehouse_id'] = _warehouseId;
    map['prefix'] = _prefix;
    map['invoice'] = _invoice;
    map['total_amount'] = _totalAmount;
    map['discount_percent'] = _discountPercent;
    map['discount'] = _discount;
    map['vat_percent'] = _vatPercent;
    map['vat'] = _vat;
    map['service_charge'] = _serviceCharge;
    map['grand_total'] = _grandTotal;
    map['paid_amount'] = _paidAmount;
    map['due_amount'] = _dueAmount;
    map['interest_rate'] = _interestRate;
    map['interest_amount'] = _interestAmount;
    map['payable_due_amount'] = _payableDueAmount;
    map['due_installment_amount'] = _dueInstallmentAmount;
    map['payment_type_id'] = _paymentTypeId;
    map['bank_id'] = _bankId;
    map['transactionid'] = _transactionid;
    map['sale_date'] = _saleDate;
    map['due_installment_date'] = _dueInstallmentDate;
    map['num_installment'] = _numInstallment;
    map['installment_amount'] = _installmentAmount;
    map['installment_type_id'] = _installmentTypeId;
    map['note'] = _note;
    map['image'] = _image;
    map['sale_status'] = _saleStatus;
    map['credit_cash'] = _creditCash;
    map['paid_status'] = _paidStatus;
    map['return_status'] = _returnStatus;
    map['reward'] = _reward;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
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