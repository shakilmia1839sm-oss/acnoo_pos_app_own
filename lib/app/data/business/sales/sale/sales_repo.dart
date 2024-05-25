import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart' as path;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../../core/exceptions/network_exeception.dart';
import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../products/products/transactionable_product_model.dart' as tlm;
import '../installment_days/days_model.dart' as daysModel;
import '../sale_loss_profit_model.dart';
import 'return_sales_model.dart' as rSm;
import 'sales_list_model.dart' as slm;

class _SalesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<tlm.TransactionableProduct> items = <tlm.TransactionableProduct>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  List<slm.SaleData> saleList = <slm.SaleData>[];
  //----------Http Client----------//
  dio.Dio _dioClient = dio.Dio(
    dio.BaseOptions(
      sendTimeout: Duration(seconds: 20),
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
      baseUrl: AcnooAppApi().baseUrl,
    ),
  )..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: true,
      ),
    );
  //----------Http Client---------//

  Future<slm.SalesListModel?> getSaleList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
    int? perPage = 20,
    bool isReport = false,
  }) async {
    Map<String, dynamic> _queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
      "per_page": perPage,
      if (isReport) "filter_report": "Report",
    };

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.sale,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        queryParameters: _queryParam,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );

      if (_response.statusCode == 200) {
        final _data = slm.SalesListModel.fromJson(_response.data);
        return _data;
      }
      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<SalesLossProfitModel?> lossProfitList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
    bool isReport = false,
  }) async {
    Map<String, dynamic> _queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
      if (isReport) "filter_report": "Report",
    };

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.saleLossProfit,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        queryParameters: _queryParam,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );

      if (_response.statusCode == 200 || _response.statusCode == 404) {
        SalesLossProfitModel salesListModel =
            SalesLossProfitModel.fromJson(_response.data);

        return salesListModel;
      } else {
        return null;
      }
    } on dio.DioException catch (e) {
      print(e.message);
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
      num _itemQty = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          _itemQty = item.quantity - _saleFreeQuantity;
        } else {
          _itemQty = _mainSerial.length;
        }
      } else {
        if (item.quantity <= (item.productQuantity ?? 0)) {
          _saleFreeQuantity = 0;
          _itemQty = item.quantity;
        } else {
          _saleFreeQuantity = item.quantity - (item.productQuantity ?? 0);
          _itemQty = item.quantity - _saleFreeQuantity;
        }
      }

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": _itemQty,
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

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.sale,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newSale,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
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
      num _itemQty = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          _itemQty = item.quantity - _saleFreeQuantity;
        } else {
          _itemQty = _mainSerial.length;
        }
      } else {
        if (item.quantity <= (item.productQuantity ?? 0)) {
          _saleFreeQuantity = 0;
          _itemQty = item.quantity;
        } else {
          _saleFreeQuantity = item.quantity - (item.productQuantity ?? 0);
          _itemQty = item.quantity - _saleFreeQuantity;
        }
      }

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": _itemQty,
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
    final _cancelToken = dio.CancelToken();
    try {
      dio.Response response = await _dioClient
          .put(
        _apiConf.baseUrl + _apiConf.sale + '/$saleID',
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newSale,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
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
  Future<Map<String, dynamic>?> addSaleReturn({
    required int saleId,
    int? partyId,
    String? partyType,
    required int userId,
    required String returnDate,
    required List<tlm.TransactionableProduct> items,
    required List<tlm.TransactionableProduct> refItems,
    required num totalAmount,
    num discount = 0,
    required num grandTotal,
    required num paidAmount,
    required String paymentBy,
    required String paymentTypeId,
    String? note,
    File? image,
  }) async {
    String? _imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _returnItems = items.map((item) {
      final _refItem = refItems.firstWhere(
        (_) => _.productId == item.productId,
      );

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
      num _itemQty = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          _itemQty = item.quantity - _saleFreeQuantity;
        } else {
          _itemQty = _mainSerial.length;
        }
      } else {
        // if (item.quantity <= (_refItem.productQuantity ?? 0)) {
        //   _saleFreeQuantity = 0;
        //   _itemQty = item.quantity;
        // } else {
        //   _saleFreeQuantity = item.quantity - (_refItem.productQuantity ?? 0);
        //   _itemQty = item.quantity - _saleFreeQuantity;
        // }
        _saleFreeQuantity = 0;
        _itemQty = item.quantity;
      }

      final _fullReturn = _refItem.quantity == item.quantity;

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": _itemQty,
        "sale_free_quantity": _saleFreeQuantity,
        "free_quantity": _fullReturn ? _refItem.freeQuantity : 0,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": _totalPrice,
        "serial_no": _mainSerial,
        "sale_free_serial_no": _saleFreeSerial,
        "free_serial_no": _fullReturn ? _refItem.selectedfreeSerialNo : [],
        "variation": _isStandard ? [] : _newVariation,
      };
    }).toList();

    final _newReturn = {
      "sale_id": saleId,
      "party_id": partyId,
      "user_id": userId,
      "return_date": returnDate,
      "items": _returnItems,
      "total_amount": totalAmount,
      "discount": discount,
      "grand_total": grandTotal,
      "paid_amount": paidAmount,
      "payment_by": paymentBy,
      "payment_type_id": paymentTypeId,
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(_newReturn));
    final _cancelToken = dio.CancelToken();
    try {
      dio.Response response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.saleReturn,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newReturn,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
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

  Future<Map<String, dynamic>?> updateSaleReturn({
    required int returnId,
    required int saleId,
    int? partyId,
    String? partyType,
    required int userId,
    required String returnDate,
    required List<tlm.TransactionableProduct> items,
    required List<tlm.TransactionableProduct> refItems,
    required num totalAmount,
    num discount = 0,
    required num grandTotal,
    required num paidAmount,
    required String paymentBy,
    required String paymentTypeId,
    String? note,
    File? image,
  }) async {
    String? _imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _returnItems = items.map((item) {
      final _refItem = refItems.firstWhere(
        (_) => _.productId == item.productId,
      );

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
      num _itemQty = 0;

      item.selectedSerialNo?.forEach((element) {
        (item.freeSerialNo?.contains(element) ?? false)
            ? _saleFreeSerial.add(element)
            : _mainSerial.add(element);
      });

      if (_mainSerial.isNotEmpty || _saleFreeSerial.isNotEmpty) {
        _saleFreeQuantity = _saleFreeSerial.length;
        if (_saleFreeQuantity > 0) {
          _itemQty = item.quantity - _saleFreeQuantity;
        } else {
          _itemQty = _mainSerial.length;
        }
      } else {
        // if (item.quantity <= (_refItem.productQuantity ?? 0)) {
        //   _saleFreeQuantity = 0;
        //   _itemQty = item.quantity;
        // } else {
        //   _saleFreeQuantity = item.quantity - (_refItem.productQuantity ?? 0);
        //   _itemQty = item.quantity - _saleFreeQuantity;
        // }
        _saleFreeQuantity = 0;
        _itemQty = item.quantity;
      }

      final _fullReturn = _refItem.quantity == item.quantity;

      return {
        "product_id": item.productId,
        "warehouse_id": item.warehouseId,
        "stock_code": item.stockCode,
        "quantity": _itemQty,
        "sale_free_quantity": _saleFreeQuantity,
        "free_quantity": _fullReturn ? _refItem.freeQuantity : 0,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": _totalPrice,
        "serial_no": _mainSerial,
        "sale_free_serial_no": _saleFreeSerial,
        "free_serial_no": _fullReturn ? _refItem.selectedfreeSerialNo : [],
        "variation": _isStandard ? [] : _newVariation,
      };
    }).toList();

    final _newReturn = {
      "sale_id": saleId,
      "party_id": partyId,
      "user_id": userId,
      "return_date": returnDate,
      "items": _returnItems,
      "total_amount": totalAmount,
      "discount": discount,
      "grand_total": grandTotal,
      "paid_amount": paidAmount,
      "payment_by": paymentBy,
      "payment_type_id": paymentTypeId,
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(_newReturn));
    final _cancelToken = dio.CancelToken();
    try {
      dio.Response response = await _dioClient
          .put(
        _apiConf.baseUrl + _apiConf.saleReturn + "/$returnId",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        data: _newReturn,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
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

  Future<rSm.SalesReturnListModel?> getReturnSaleList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
    int? perPage = 20,
    bool isReport = false,
  }) async {
    Map<String, dynamic> _queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
      "per_page": perPage,
      if (isReport) "filter_report": "Report",
    };

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.saleReturn,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        queryParameters: _queryParam,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );

      if (_response.statusCode == 200) {
        final _data = rSm.SalesReturnListModel.fromJson(_response.data);

        return _data;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }
  //------Return Sale-------//

  //------Delete Sale-------//
  Future<void> deleteSales(int salesID) async {
    String token = await _getJWT();

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.baseUrl + _apiConf.sale + '/$salesID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );
      print(_response);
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
