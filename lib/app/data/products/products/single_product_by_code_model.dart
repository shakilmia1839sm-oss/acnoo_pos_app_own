import '../products/products_model.dart';
class SingleProductbyCodeModel {
  SingleProductbyCodeModel({
      bool? success, 
      Message? message,
    Product? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  SingleProductbyCodeModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'] != null ? Message.fromJson(json['message']) : null;
    _data = json['data'] != null ? Product.fromJson(json['data']) : null;
  }
  bool? _success;
  Message? _message;
  Product? _data;

  bool? get success => _success;
  Message? get message => _message;
  Product? get data => _data;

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