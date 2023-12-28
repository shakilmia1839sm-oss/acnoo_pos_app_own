class InvoicePrintModel {
  InvoicePrintModel({
      PrintCompanyInfo? printCompanyInfo, 
      PrintTaxes? printTaxes, 
      Action? action,}){
    _printCompanyInfo = printCompanyInfo;
    _printTaxes = printTaxes;
    _action = action;
}

  InvoicePrintModel.fromJson(dynamic json) {
    _printCompanyInfo = json['Print Company Info'] != null ? PrintCompanyInfo.fromJson(json['Print Company Info']) : null;
    _printTaxes = json['Print Taxes'] != null ? PrintTaxes.fromJson(json['Print Taxes']) : null;
    _action = json['Action'] != null ? Action.fromJson(json['Action']) : null;
  }
  PrintCompanyInfo? _printCompanyInfo;
  PrintTaxes? _printTaxes;
  Action? _action;

  PrintCompanyInfo? get printCompanyInfo => _printCompanyInfo;
  PrintTaxes? get printTaxes => _printTaxes;
  Action? get action => _action;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_printCompanyInfo != null) {
      map['Print Company Info'] = _printCompanyInfo?.toJson();
    }
    if (_printTaxes != null) {
      map['Print Taxes'] = _printTaxes?.toJson();
    }
    if (_action != null) {
      map['Action'] = _action?.toJson();
    }
    return map;
  }

}

class Action {
  Action({
      bool? print, 
      bool? posPrint, 
      bool? share,}){
    _print = print;
    _posPrint = posPrint;
    _share = share;
}

  Action.fromJson(dynamic json) {
    _print = json['Print'];
    _posPrint = json['Pos Print'];
    _share = json['Share'];
  }
  bool? _print;
  bool? _posPrint;
  bool? _share;

  bool? get print => _print;
  bool? get posPrint => _posPrint;
  bool? get share => _share;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Print'] = _print;
    map['Pos Print'] = _posPrint;
    map['Share'] = _share;
    return map;
  }

}

class PrintTaxes {
  PrintTaxes({
      bool? totalItemQuantity, 
      bool? vatgst,}){
    _totalItemQuantity = totalItemQuantity;
    _vatgst = vatgst;
}

  PrintTaxes.fromJson(dynamic json) {
    _totalItemQuantity = json['Total Item Quantity'];
    _vatgst = json['VAT/GST'];
  }
  bool? _totalItemQuantity;
  bool? _vatgst;

  bool? get totalItemQuantity => _totalItemQuantity;
  bool? get vatgst => _vatgst;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Total Item Quantity'] = _totalItemQuantity;
    map['VAT/GST'] = _vatgst;
    return map;
  }

}

class PrintCompanyInfo {
  PrintCompanyInfo({
      bool? companyName, 
      bool? mobilenumber, 
      bool? email, 
      bool? address,}){
    _companyName = companyName;
    _mobilenumber = mobilenumber;
    _email = email;
    _address = address;
}

  PrintCompanyInfo.fromJson(dynamic json) {
    _companyName = json['Company Name '];
    _mobilenumber = json['Mobile number'];
    _email = json['Email'];
    _address = json['Address'];
  }
  bool? _companyName;
  bool? _mobilenumber;
  bool? _email;
  bool? _address;

  bool? get companyName => _companyName;
  bool? get mobilenumber => _mobilenumber;
  bool? get email => _email;
  bool? get address => _address;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Company Name '] = _companyName;
    map['Mobile number'] = _mobilenumber;
    map['Email'] = _email;
    map['Address'] = _address;
    return map;
  }

}