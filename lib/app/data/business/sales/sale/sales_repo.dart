import 'dart:convert';
import 'dart:developer';

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../sale_loss_profit_model.dart';
import '../../../products/products/transactionable_product_model.dart';
import '../installment_days/days_model.dart' as daysModel;
import 'sales_list_model.dart';

class _SalesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<TransactionableProduct> items = <TransactionableProduct>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  SalesListModel? salesList;

  List<SaleData> saleList = <SaleData>[];
  dio.Dio dioClient = dio.Dio()
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      compact: false,
    ));

  Future<bool> getSalesData() async {
    bool loadingComplete = true;
    if (salesList == null) {
      loadingComplete = false;
      salesList = await _fetchSalesList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<bool> updateSalesList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
  }) async {
    bool _loading = false;
    try {
      _loading = true;
      var _data = await _fetchSalesList(
        fromDate: fromDate,
        toDate: toDate,
        filter: filter,
        searchQuery: searchQuery,
      );

      salesList = _data;

      _loading = false;
    } catch (e) {}

    return _loading;
  }

  Future<Map<String, dynamic>?> searchSalesList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    bool _loading = true;

    var _data = await _fetchSalesList(
      fromDate: fromDate,
      toDate: toDate,
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<SalesListModel?> _fetchSalesList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    String token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
    };

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.sale).replace(
      queryParameters: queryParam.map((key, value) {
        if (value != null) {
          return MapEntry(key, value);
        }
        return MapEntry("", "");
      }),
    );

    print(_uri);

    try {
      http.Response response = await http.get(
        _uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        SalesListModel salesListModel =
            SalesListModel.fromJson(jsonDecode(response.body));
        return salesListModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }

  Future<SalesLossProfitModel?> lossProfitList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    String token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
    };

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.saleLossProfit).replace(
      queryParameters: queryParam.map((key, value) {
        if (value != null) {
          return MapEntry(key, value);
        }
        return MapEntry("", "");
      }),
    );

    try {
      http.Response response = await http.get(
        _uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        SalesLossProfitModel salesListModel =
            SalesLossProfitModel.fromJson(jsonDecode(response.body));

        return salesListModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }

  //Handle converting image to base64 string
  Future<String> imageToBase64(File image) async {
    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    String fileExtension = path.extension(image.path).split('.').join();
    return "data:image/$fileExtension;base64," + base64Image;
  }

  //------Add Sale-------//
  Future<Map<String, dynamic>?> addSale({
    required String saleMode,
    int? partyID,
    String? partyType,
    String? buyerName,
    String? buyerPhoneNumber,
    required int userID,
    int? warehouseID,
    required String saleDate,
    required List<tlm.TransactionableProduct> items,
    required num subtotalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    num? serviceCharge,
    required num grandTotal,
    required num paidAmount,
    required num dueAmount,
    required int paymentTypeID,
    String? dueInstallmentDate,

    //Loan Payment
    num? interestRate,
    num? interestAmount,
    int? installmentTypeID,
    int? numberOfInstallment,
    num? installmentAmount,
    List<daysModel.Day>? daysID,

    //Bank & Mobile Banking Payment
    int? bankID,
    String? transactionID,

    //Cheque Payment
    String? chequeNo,
    File? image,
    String? note,
  }) async {
    String? imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _newItems = items.map((item) {
      List<Map<String, dynamic>> _newVariation = [];
      bool _isStandard =
          item.productType == tlm.TransactionableProductType.STANDARD;

      if (item.variation != null && item.variation!.isNotEmpty) {
        _newVariation = item.variation!.map((v) {
          return {
            'color_id': v.color?.id,
            'size_id': v.size?.id,
            'weight_id': v.weight?.id,
            'capacity_id': v.capacity?.id,
            'type_id': v.type?.id,
          };
        }).toList();
      }

      num _totalPrice = switch (partyType) {
            "2" => item.dealerPrice,
            "3" => item.salePrice,
            "4" => item.wholesalePrice,
            _ => item.salePrice,
          } *
          item.quantity;
      List<String> _mainSerial = [];
      List<String> _saleFreeSerial = [];
      num _saleFreeQuantity = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          item.quantity = item.quantity - _saleFreeQuantity;
        }
      } else {
        if (item.quantity <= (item.productQuantity ?? 0)) {
          _saleFreeQuantity = 0;
      } else {
        _saleFreeQuantity = item.quantity - (item.productQuantity ?? 0);
        }
      }

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "sale_free_quantity": _saleFreeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": switch (partyType) {
          "2" => item.dealerPrice,
          "3" => item.salePrice,
          "4" => item.wholesalePrice,
          _ => item.salePrice,
        },
        "total_price": _totalPrice,
        "serial_no": _mainSerial,
        "free_serial_no": item.selectedfreeSerialNo,
        "sale_free_serial_no": _saleFreeSerial,
        "discount_type":
            (item.isPercentDiscount ?? false) ? "Percentage" : "Fixed",
        "discount": (item.isPercentDiscount ?? false)
            ? item.discountInPercent
            : item.discount,
        "variation": _isStandard ? [] : _newVariation,
      };
    }).toList();

    //Selected Loan Installment Days
    List<String>? _daysID = List.generate(
      daysID?.length ?? 0,
      (index) => daysID![index].id.toString(),
    );

    final Map<String, dynamic> _newSale = {
      "credit_cash": saleMode,
      "party_id": "$partyID",
      "name": buyerName,
      "phone": buyerPhoneNumber,
      "user_id": "$userID",
      "sale_date": "$saleDate",
      "items": _newItems,
      "total_amount": "$subtotalAmount",
      "discount": "$discountAmount",
      "discount_percent": "$discountInPercent",
      "vat": "$vatAmount",
      "vat_percent": "$vatInPercent",
      if (serviceCharge != null) "service_charge": serviceCharge,
      "grand_total": "$grandTotal",
      "paid_amount": "$paidAmount",
      "due_amount": "$dueAmount",
      "payment_type_id": "$paymentTypeID",

      //Loan Related Fields
      "interest_amount": "${interestAmount ?? 0}",
      "interest_rate": "${interestRate ?? 0}",
      "payable_due_amount": "${dueAmount + (interestAmount ?? 0)}",
      "installment_type_id": installmentTypeID,
      "installment_amount": "${installmentAmount ?? 0}",
      "num_installment": "${numberOfInstallment ?? 0}",
      "days_id": _daysID,
      "due_installment_date": "${dueInstallmentDate}",
      // "due_payment_status": 1, //1=duepayment,2=emi

      "bank_id": bankID,
      "transactionid": transactionID,
      //"payment_account_card":"56564654",

      // TODO: Add Cheque Payment Here
      "note": note,
      "image": imageBase64
    };

    log(jsonEncode(_newSale));
    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.sale,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newSale,
      );
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      print(e.response?.data);
      return {
        "statusCode": -1,
        "message": e.response?.data,
      };
    }
  }
  //------Add Sale-------//

  //------Edit Sale-------//
  Future<Map<String, dynamic>?> updateSale({
    required int saleID,
    required String saleMode,
    int? partyID,
    String? partyType,
    String? buyerName,
    String? buyerPhoneNumber,
    required int userID,
    int? warehouseID,
    required String saleDate,
    required List<tlm.TransactionableProduct> items,
    required num subtotalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    num? serviceCharge,
    required num grandTotal,
    required num paidAmount,
    required num dueAmount,
    required int paymentTypeID,
    String? dueInstallmentDate,

    //Loan Payment
    num? interestRate,
    num? interestAmount,
    int? installmentTypeID,
    int? numberOfInstallment,
    num? installmentAmount,
    List<daysModel.Day>? daysID,

    //Bank & Mobile Banking Payment
    int? bankID,
    String? transactionID,

    //Cheque Payment
    String? chequeNo,
    File? image,
    String? note,
  }) async {
    String? imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _newItems = items.map((item) {
      List<Map<String, dynamic>> _newVariation = [];
      bool _isStandard =
          item.productType == tlm.TransactionableProductType.STANDARD;

      if (item.variation != null && item.variation!.isNotEmpty) {
        _newVariation = item.variation!.map((v) {
          return {
            'color_id': v.color?.id,
            'size_id': v.size?.id,
            'weight_id': v.weight?.id,
            'capacity_id': v.capacity?.id,
            'type_id': v.type?.id,
          };
        }).toList();
      }

      num _totalPrice = switch (partyType) {
            "2" => item.dealerPrice,
            "3" => item.salePrice,
            "4" => item.wholesalePrice,
            _ => item.salePrice,
          } *
          item.quantity;
      List<String> _mainSerial = [];
      List<String> _saleFreeSerial = [];
      num _saleFreeQuantity = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          item.quantity = item.quantity - _saleFreeQuantity;
        }
      } else {
        if (item.quantity <= (item.productQuantity ?? 0)) {
          _saleFreeQuantity = 0;
      } else {
        _saleFreeQuantity = item.quantity - (item.productQuantity ?? 0);
        }
      }

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "sale_free_quantity": _saleFreeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": switch (partyType) {
          "2" => item.dealerPrice,
          "3" => item.salePrice,
          "4" => item.wholesalePrice,
          _ => item.salePrice,
        },
        "total_price": _totalPrice,
        "serial_no": _mainSerial,
        "free_serial_no": item.selectedfreeSerialNo,
        "sale_free_serial_no": _saleFreeSerial,
        "discount_type":
            (item.isPercentDiscount ?? false) ? "Percentage" : "Fixed",
        "discount": (item.isPercentDiscount ?? false)
            ? item.discountInPercent
            : item.discount,
        "variation": _isStandard ? [] : _newVariation,
      };
    }).toList();

    //Selected Loan Installment Days
    List<String>? _daysID = List.generate(
      daysID?.length ?? 0,
      (index) => daysID![index].id.toString(),
    );

    final Map<String, dynamic> _newSale = {
      "credit_cash": saleMode,
      "party_id": "$partyID",
      "name": buyerName,
      "phone": buyerPhoneNumber,
      "user_id": "$userID",
      "sale_date": "$saleDate",
      "items": _newItems,
      "total_amount": "$subtotalAmount",
      "discount": "$discountAmount",
      "discount_percent": "$discountInPercent",
      "vat": "$vatAmount",
      "vat_percent": "$vatInPercent",
      if (serviceCharge != null) "service_charge": serviceCharge,
      "grand_total": "$grandTotal",
      "paid_amount": "$paidAmount",
      "due_amount": "$dueAmount",
      "payment_type_id": "$paymentTypeID",

      //Loan Related Fields
      "interest_amount": "${interestAmount ?? 0}",
      "interest_rate": "${interestRate ?? 0}",
      "payable_due_amount": "${dueAmount + (interestAmount ?? 0)}",
      "installment_type_id": installmentTypeID,
      "installment_amount": "${installmentAmount ?? 0}",
      "num_installment": "${numberOfInstallment ?? 0}",
      "days_id": _daysID,
      "due_installment_date": "${dueInstallmentDate}",
      // "due_payment_status": 1, //1=duepayment,2=emi

      "bank_id": bankID,
      "transactionid": transactionID,
      //"payment_account_card":"56564654",

      // TODO: Add Cheque Payment Here
      "note": note,
      "image": imageBase64
    };

    log(jsonEncode(_newSale));
    try {
      dio.Response response = await dioClient.put(
        _apiConf.baseUrl + _apiConf.sale + '/$saleID',
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newSale,
      );
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      print(e.response?.data);
      return {
        "statusCode": -1,
        "message": e.response?.data,
      };
    }
  }

  //------Edit Sale-------//

  //------Return Sale-------//
  Future<Map<String, dynamic>?> returnSale({
    required int saleID,
    required int partyID,
    required int paymentTypeId,
    required int userID,
    int? warehouseID,
    required String returnDate,
    required List<TransactionableProduct> items,
    required num totalAmount,
    required num grandTotal,
    required num paidAmount,
    required String paymentBy,
    // int? paymentTypeID,
    String? note,
    File? image,
  }) async {
    String _token = await _getJWT();
    String? _imageBase64 = image != null ? await imageToBase64(image) : null;
    print(_token);
    //Item Conversion
    List<Map<String, dynamic>> _newItems = List.generate(items.length, (index) {
      final item = items[index];

      num? _totalPrice = item.salePrice * item.quantity;
      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": "$_totalPrice",
        "serial_no": item.serialNo ?? [],
        "variation": item.variation ?? [],
      };
    });

    //Return Data
    final Map<String, dynamic> newReturn = {
      "sale_id": "$saleID",
      "party_id": "$partyID",
      "user_id": "$userID",
      "warehouse_id": 1,
      "return_date": returnDate,
      "items": _newItems,
      "total_amount": "$totalAmount",
      "discount": "0",
      "grand_total": "$grandTotal",
      "paid_amount": "$paidAmount",
      "payment_by": paymentBy, //cash,walet,due-cash,due-wallet
      "payment_type_id": paymentTypeId, //loan=5
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(newReturn));
    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.saleReturn,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        data: jsonEncode(newReturn),
      );

      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      print(e);
      throw e;
    }
  }
  //------Return Sale-------//

  //------Delete Sale-------//
  Future<void> deleteSales(int salesID) async {
    String token = await _getJWT();
    try {
      dio.Response response = await dioClient.delete(
        _apiConf.baseUrl + _apiConf.sale + '/$salesID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updateSalesList();

      print(response.data);
    } catch (e) {
      print(e);
    }
  }
  //------Delete Sale-------//
}

class SalesRepoSingleton {
  static _SalesRepository? _instance;
  static _SalesRepository get instance => _instance ??= _SalesRepository();
  static void clearInstance() => _instance = null;
}
