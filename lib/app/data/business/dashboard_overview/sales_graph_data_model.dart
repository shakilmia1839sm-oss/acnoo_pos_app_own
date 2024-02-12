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
      List<String>? day, 
      List<Data>? data,}){
    _day = day;
    _data = data;
}

  Datas.fromJson(dynamic json) {
    _day = json['day'] != null ? json['day'].cast<String>() : [];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
  }
  List<String>? _day;
  List<Data>? _data;

  List<String>? get day => _day;
  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['day'] = _day;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Data {
  Data({
      String? date, 
      String? dayName, 
      num? totalSales,}){
    _date = date;
    _dayName = dayName;
    _totalSales = totalSales;
}

  Data.fromJson(dynamic json) {
    _date = json['date'];
    _dayName = json['day_name'];
    _totalSales = json['total_sales'];
  }
  String? _date;
  String? _dayName;
  num? _totalSales;

  String? get date => _date;
  String? get dayName => _dayName;
  num? get totalSales => _totalSales;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['day_name'] = _dayName;
    map['total_sales'] = _totalSales;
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