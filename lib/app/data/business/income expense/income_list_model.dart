class IncomeListModel {
  IncomeListModel({
      bool? success, 
      Message? message, 
      Data? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  IncomeListModel.fromJson(dynamic json) {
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
      List<Income>? income, 
      num? totalincome,}){
    _income = income;
    _totalincome = totalincome;
}

  Data.fromJson(dynamic json) {
    if (json['income'] != null) {
      _income = [];
      json['income'].forEach((v) {
        _income?.add(Income.fromJson(v));
      });
    }
    _totalincome = json['total-income'];
  }
  List<Income>? _income;
  num? _totalincome;

  List<Income>? get income => _income;
  num? get totalincome => _totalincome;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_income != null) {
      map['income'] = _income?.map((v) => v.toJson()).toList();
    }
    map['total-income'] = _totalincome;
    return map;
  }

}

class Income {
  Income({
      num? id, 
      num? businessId, 
      num? incomeExpenseCategoryId, 
      String? sector, 
      num? amount, 
      String? note, 
      String? paymentType, 
      String? incomeDate, 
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
    _incomeDate = incomeDate;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _laravelThroughKey = laravelThroughKey;
    _incomeExpenseCategory = incomeExpenseCategory;
}

  Income.fromJson(dynamic json) {
    _id = json['id'];
    _businessId = json['business_id'];
    _incomeExpenseCategoryId = json['income_expense_category_id'];
    _sector = json['sector'];
    _amount = json['amount'];
    _note = json['note'];
    _paymentType = json['payment_type'];
    _incomeDate = json['income_date'];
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
  String? _incomeDate;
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
  String? get incomeDate => _incomeDate;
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
    map['income_date'] = _incomeDate;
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