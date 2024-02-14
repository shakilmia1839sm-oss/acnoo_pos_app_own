class SalesGraphDataModel {
  SalesGraphDataModel({
      bool? success, 
      Message? message, 
      Datas? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  SalesGraphDataModel.fromJson(dynamic json) {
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
      List<String>? name, 
      List<Data>? data,}){
    _name = name;
    _data = data;
}

  Datas.fromJson(dynamic json) {
    _name = json['name'] != null ? json['name'].cast<String>() : [];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
  }
  List<String>? _name;
  List<Data>? _data;

  List<String>? get name => _name;
  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Data {
  Data({
      String? date, 
      String? name, 
      num? totalAmount,}){
    _date = date;
    _name = name;
    _totalAmount = totalAmount;
}

  Data.fromJson(dynamic json) {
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