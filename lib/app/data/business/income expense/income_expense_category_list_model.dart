class IncomeExpenseCategoryListModel {
  IncomeExpenseCategoryListModel({
      bool? success, 
      Message? message, 
      Data? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  IncomeExpenseCategoryListModel.fromJson(dynamic json) {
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
      List<IncomeExpenseCategory>? incomeexpensecategory,}){
    _incomeexpensecategory = incomeexpensecategory;
}

  Data.fromJson(dynamic json) {
    if (json['income-expense-category'] != null) {
      _incomeexpensecategory = [];
      json['income-expense-category'].forEach((v) {
        _incomeexpensecategory?.add(IncomeExpenseCategory.fromJson(v));
      });
    }
  }
  List<IncomeExpenseCategory>? _incomeexpensecategory;

  List<IncomeExpenseCategory>? get incomeexpensecategory => _incomeexpensecategory;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_incomeexpensecategory != null) {
      map['income-expense-category'] = _incomeexpensecategory?.map((v) => v.toJson()).toList();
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
      dynamic deletedAt, 
      num? laravelThroughKey,}){
    _id = id;
    _businessId = businessId;
    _value = value;
    _name = name;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _laravelThroughKey = laravelThroughKey;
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
    _laravelThroughKey = json['laravel_through_key'];
  }
  num? _id;
  num? _businessId;
  String? _value;
  String? _name;
  num? _status;
  String? _createdAt;
  String? _updatedAt;
  dynamic _deletedAt;
  num? _laravelThroughKey;

  num? get id => _id;
  num? get businessId => _businessId;
  String? get value => _value;
  String? get name => _name;
  num? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;
  num? get laravelThroughKey => _laravelThroughKey;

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
    map['laravel_through_key'] = _laravelThroughKey;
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