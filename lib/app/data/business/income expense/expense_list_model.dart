class ExpenseListModel {
  ExpenseListModel({
      bool? success, 
      Message? message, 
      Datas? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  ExpenseListModel.fromJson(dynamic json) {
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
      num? totalexpense, 
      Expense? expense,}){
    _totalexpense = totalexpense;
    _expense = expense;
}

  Datas.fromJson(dynamic json) {
    _totalexpense = json['total-expense'];
    _expense = json['expense'] != null ? Expense.fromJson(json['expense']) : null;
  }
  num? _totalexpense;
  Expense? _expense;

  num? get totalexpense => _totalexpense;
  Expense? get expense => _expense;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total-expense'] = _totalexpense;
    if (_expense != null) {
      map['expense'] = _expense?.toJson();
    }
    return map;
  }

}

class Expense {
  Expense({
      num? currentPage, 
      List<Data>? data, 
      String? firstPageUrl, 
      num? from, 
      num? lastPage, 
      String? lastPageUrl, 
      List<Links>? links, 
      dynamic nextPageUrl, 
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

  Expense.fromJson(dynamic json) {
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
  dynamic _nextPageUrl;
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
  dynamic get nextPageUrl => _nextPageUrl;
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
      num? incomeExpenseCategoryId, 
      String? sector, 
      num? amount, 
      String? note, 
      String? paymentType, 
      String? expenseDate, 
      num? status, 
      String? createdAt, 
      String? updatedAt, 
      num? laravelThroughKey, 
      IncomeExpenseCategory? incomeExpenseCategory,}){
    _id = id;
    _businessId = businessId;
    _incomeExpenseCategoryId = incomeExpenseCategoryId;
    _sector = sector;
    _amount = amount;
    _note = note;
    _paymentType = paymentType;
    _expenseDate = expenseDate;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _laravelThroughKey = laravelThroughKey;
    _incomeExpenseCategory = incomeExpenseCategory;
}

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _incomeExpenseCategoryId = json['income_expense_category_id'];
    _sector = json['sector'];
    _amount = json['amount'];
    _note = json['note'];
    _paymentType = json['payment_type'];
    _expenseDate = json['expense_date'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _laravelThroughKey = json['laravel_through_key'];
    _incomeExpenseCategory = json['income_expense_category'] != null ? IncomeExpenseCategory.fromJson(json['income_expense_category']) : null;
  }
  num? _id;
  num? _businessId;
  num? _incomeExpenseCategoryId;
  String? _sector;
  num? _amount;
  String? _note;
  String? _paymentType;
  String? _expenseDate;
  num? _status;
  String? _createdAt;
  String? _updatedAt;
  num? _laravelThroughKey;
  IncomeExpenseCategory? _incomeExpenseCategory;

  num? get id => _id;
  num? get businessId => _businessId;
  num? get incomeExpenseCategoryId => _incomeExpenseCategoryId;
  String? get sector => _sector;
  num? get amount => _amount;
  String? get note => _note;
  String? get paymentType => _paymentType;
  String? get expenseDate => _expenseDate;
  num? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  num? get laravelThroughKey => _laravelThroughKey;
  IncomeExpenseCategory? get incomeExpenseCategory => _incomeExpenseCategory;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['business_id'] = _businessId;
    map['income_expense_category_id'] = _incomeExpenseCategoryId;
    map['sector'] = _sector;
    map['amount'] = _amount;
    map['note'] = _note;
    map['payment_type'] = _paymentType;
    map['expense_date'] = _expenseDate;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['laravel_through_key'] = _laravelThroughKey;
    if (_incomeExpenseCategory != null) {
      map['income_expense_category'] = _incomeExpenseCategory?.toJson();
    }
    return map;
  }

}

class IncomeExpenseCategory {
  IncomeExpenseCategory({
      num? id, 
      num? businessId, 
      String? value, 
      String? name, 
      num? status, 
      String? createdAt, 
      String? updatedAt, 
      dynamic deletedAt,}){
    _id = id;
    _businessId = businessId;
    _value = value;
    _name = name;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
}

  IncomeExpenseCategory.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _value = json['value'];
    _name = json['name'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
  }
  num? _id;
  num? _businessId;
  String? _value;
  String? _name;
  num? _status;
  String? _createdAt;
  String? _updatedAt;
  dynamic _deletedAt;

  num? get id => _id;
  num? get businessId => _businessId;
  String? get value => _value;
  String? get name => _name;
  num? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['business_id'] = _businessId;
    map['value'] = _value;
    map['name'] = _name;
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