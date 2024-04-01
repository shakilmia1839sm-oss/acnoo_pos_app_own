class CurrencyModel {
  CurrencyModel({
    this.success,
    this.message,
    this.data,
  });

  CurrencyModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'] != null ? Message.fromJson(json['message']) : null;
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
    this.currencies,
  });

  Data.fromJson(dynamic json) {
    if (json['currencies'] != null) {
      currencies = [];
      json['currencies'].forEach((v) {
        currencies?.add(Currencies.fromJson(v));
      });
    }
  }

  List<Currencies>? currencies;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (currencies != null) {
      map['currencies'] = currencies?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Currencies {
  Currencies({
    this.id,
    this.name,
    this.isoCode,
    this.symbol,
    this.defaults,
    this.status,
  });

  Currencies.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    isoCode = json['iso_code'];
    symbol = json['symbol'];
    defaults = json['default'];
    status = json['status'];
  }

  int? id;
  String? name;
  String? isoCode;
  String? symbol;
  int? defaults;
  int? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['iso_code'] = isoCode;
    map['symbol'] = symbol;
    map['default'] = defaults;
    map['status'] = status;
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
