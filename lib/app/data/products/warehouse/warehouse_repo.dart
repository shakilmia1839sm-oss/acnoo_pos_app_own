import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../products/transactionable_product_model.dart';
import 'warehouse_model.dart' as wm;
import 'warehouse_product_model.dart' as wpm;
import 'warehouse_purchase_model.dart' as wprm;
import 'warehouse_sales_model.dart' as wsm;
import 'stock_transfer_list_model.dart' as stlm;

class WarehouseRepository {
  //----------------Singleton Instance----------------//
  WarehouseRepository._();
  static WarehouseRepository? _instance;

  factory WarehouseRepository.getInstance() =>
      _instance ??= WarehouseRepository._();
  static void dispose() => _instance = null;
  //----------------Singleton Instance----------------//

  final _apiConf = AcnooAppApi();
  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();
  String _getJWT() => _box.readData<String>(_storageKeys.bearerToken) ?? '';

  //-----------Request Header-------------//
  Map<String, String?> _getHeaders({String? token}) {
    Map<String, String?> headers = {
      'Accept': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }
  //-----------Request Header-------------//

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
        requestHeader: false,
        requestBody: false,
        responseBody: false,
        compact: false,
      ),
    );
  final dio.CancelToken _cancelToken = dio.CancelToken();
  //----------Http Client---------//

  //----------Warehouse List Cache---------//
  List<wm.Warehouse> warehouseList = <wm.Warehouse>[];
  //----------Warehouse List Cache---------//

  //----------Get Warehouse List---------//
  Future<void> getWarehouseList({bool reload = false}) async {
    if (!reload && warehouseList.isNotEmpty) return;

    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.warehouseList,
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
        ),
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      if (_response.statusCode == 200) {
        final _data = wm.WarehouseListModel.fromJson(_response.data);
        warehouseList = _data.data?.warehouse ?? [];
      } else if (_response.statusCode == 204) {
        warehouseList = [];
      }
    } on dio.DioException catch (e) {
      print(e.message);
    }
  }
  //----------Get Warehouse List---------//

  //----------Create New Warehouse---------//
  Future<Map<String, dynamic>?> createWarehouse({
    required String warehouseName,
    String? phoneNumber,
    String? email,
    String? address,
    String? city,
    String? zipCode,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      "name": warehouseName,
      "phone": phoneNumber,
      "email": email,
      "address": address,
      "city": city,
      "zip_code": zipCode,
    });
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.warehouseList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: _formData,
      );

      return {
        'statusCode': _response.statusCode,
        'message': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data,
      };
    }
  }
  //----------Create New Warehouse---------//

  //----------Update Warehouse Size---------//
  Future<Map<String, dynamic>?> updateWarehouse({
    required int warehouseId,
    required String warehouseName,
    String? phoneNumber,
    String? email,
    String? address,
    String? city,
    String? zipCode,
  }) async {
    final _formData = {
      "name": warehouseName,
      "phone": phoneNumber,
      "email": email,
      "address": address,
      "city": city,
      "zip_code": zipCode,
    };
    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.warehouseList + "/$warehouseId",
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
        ),
        data: _formData,
      );

      return {
        'statusCode': _response.statusCode,
        'message': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data,
      };
    }
  }
  //----------Update Warehouse Size---------//

  //----------Delete Warehouse---------//
  Future<Map<String, dynamic>?> deleteWarehouse(int warehouseId) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.warehouseList + "/$warehouseId",
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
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

      if (_response.statusCode == 204) {
        await getWarehouseList(reload: true);
      }

      return {
        'statusCode': _response.statusCode,
        // 'message': 'Warehouse deleted sucessfully',
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data?['message']?['message'],
      };
    }
  }
  //----------Delete Warehouse---------//

  //----------Get Warehouse Details---------//
  Future<Map<String, dynamic>?> getWarehouseDetails(
    int warehouseId, {
    WarehouseDetailsType filter = WarehouseDetailsType.product,
    String? searchQuery,
    String? nextPage,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.warehouseList + '/$warehouseId',
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        cancelToken: _cancelToken,
        queryParameters: {
          "filter": filter.name,
          "search": searchQuery,
          "per_page": 20,
        },
      ).timeout(const Duration(seconds: 20), onTimeout: () {
        final _reason =
            CustomTimeoutException(requestOptions: dio.RequestOptions());
        _cancelToken.cancel(_reason);
        throw _reason;
      });

      if (_response.statusCode == 200) {
        final _data = filter == WarehouseDetailsType.product
            ? wpm.WarehouseProductModel.fromJson(_response.data)
            : filter == WarehouseDetailsType.purchase
                ? wprm.WarehousePurchaseModel.fromJson(_response.data)
                : wsm.WarehouseSalesModel.fromJson(_response.data);

        return {'data': _data};
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }
  //----------Get Warehouse Details---------//

  //----------Stock Transfer---------//
  Future<stlm.StockTransferListModel?> getStockTransferList({
    String? fromDate,
    String? toDate,
    // String? filter,
    String? searchQuery,
    String? nextPage,
    int? perPage = 20,
    bool isReport = false,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.stockTransfer,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        cancelToken: _cancelToken,
        queryParameters: {
          "from_date": fromDate,
          "to_date": toDate,
          // "filter": filter,
          "search": searchQuery,
          "page": nextPage,
          "per_page": perPage,
          if (isReport) "filter_report": "Report",
        },
      ).timeout(const Duration(seconds: 20), onTimeout: () {
        final _reason =
            CustomTimeoutException(requestOptions: dio.RequestOptions());
        _cancelToken.cancel(_reason);
        throw _reason;
      });

      if (_response.statusCode == 200) {
        final _data = stlm.StockTransferListModel.fromJson(_response.data);
        return _data;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<Map<String, dynamic>?> addStockTransfer({
    required String transferDate,
    int? fromWarehouse,
    int? toWarehouse,
    int totalQty = 0,
    int totalFreeQty = 0,
    num totalAmount = 0,
    required List<TransactionableProduct> items,
  }) async {
    final _formData = dio.FormData.fromMap({
      "transfer_date": transferDate,
      "from_warehouse_id": fromWarehouse,
      "to_warehouse_id": toWarehouse,
      "quantity": totalQty,
      "free_quantity": totalFreeQty,
      "amount": totalAmount,
    });

    if (items.isNotEmpty) {
      List<MapEntry<String, String>> _itemEntries = [];
      for (int i = 0; i < items.length; i++) {
        final _item = items[i];
        final _hasSerial = (_item.selectedSerialNo?.isNotEmpty ?? false) &&
            (_item.selectedfreeSerialNo?.isNotEmpty ?? false);

        _itemEntries.addAll(
          [
            MapEntry("item[$i][stock_id]", _item.variationId.toString()),
            MapEntry("item[$i][quantity]", _item.quantity.toString()),
            MapEntry("item[$i][free_quantity]", _item.freeQuantity.toString()),
            if (!_hasSerial)
              MapEntry("item[0][serial_no][0]", '')
            else
              ..._item.selectedSerialNo!.asMap().entries.map(
                    (sl) =>
                        MapEntry("item[$i][serial_no][${sl.key}]", sl.value),
                  ),
            if (!_hasSerial)
              MapEntry("item[0][free_serial_no][0]", '')
            else
              ..._item.selectedfreeSerialNo!.asMap().entries.map(
                    (sl) => MapEntry(
                      "item[$i][free_serial_no][${sl.key}]",
                      sl.value,
                    ),
                  )
          ],
        );
      }

      _formData.fields.addAll(_itemEntries);
    }

    final _d = <String, dynamic>{};
    _formData.fields.forEach((element) {
      _d[element.key] = element.value;
    });

    log(jsonEncode(_d));

    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.stockTransfer,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: _formData,
      );

      return {
        'statusCode': _response.statusCode,
        'message': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updateStockTransfer({
    required int transferId,
    required String transferDate,
    int? fromWarehouse,
    int? toWarehouse,
    int totalQty = 0,
    int totalFreeQty = 0,
    num totalAmount = 0,
    required List<TransactionableProduct> items,
  }) async {
    final _formData = {
      "transfer_date": transferDate,
      "from_warehouse_id": fromWarehouse,
      "to_warehouse_id": toWarehouse,
      "quantity": totalQty,
      "free_quantity": totalFreeQty,
      "amount": totalAmount,
    };

    if (items.isNotEmpty) {
      Map<String, dynamic> _itemEntries = {};

      for (int i = 0; i < items.length; i++) {
        final _item = items[i];
        final _hasSerial = (_item.selectedSerialNo?.isNotEmpty ?? false) &&
            (_item.selectedfreeSerialNo?.isNotEmpty ?? false);

        _itemEntries["item[$i][stock_id]"] = _item.variationId;
        _itemEntries["item[$i][quantity]"] = _item.quantity;
        _itemEntries["item[$i][free_quantity]"] = _item.freeQuantity;
        if (!_hasSerial) _itemEntries["item[0][serial_no][0]"] = '';
        if (_hasSerial)
          _item.selectedSerialNo?.asMap().entries.forEach((sl) {
            _itemEntries["item[$i][serial_no][${sl.key}]"] = sl.value;
          });

        if (!_hasSerial) _itemEntries["item[0][free_serial_no][0]"] = '';
        if (_hasSerial)
          _item.selectedfreeSerialNo?.asMap().entries.forEach((sl) {
            _itemEntries["item[$i][free_serial_no][${sl.key}]"] = sl.value;
          });
      }

      _formData.addAll(_itemEntries);
    }

    final _d = <String, dynamic>{};
    _formData.entries.forEach((element) {
      _d[element.key] = element.value;
    });
    log(jsonEncode(_d));

    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.stockTransfer + '/$transferId',
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
          contentType: dio.Headers.formUrlEncodedContentType,
        ),
        data: _formData,
      );

      return {
        'statusCode': _response.statusCode,
        'message': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> deleteStockTransfer(int transferId) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.stockTransfer + "/$transferId",
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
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

      if (_response.statusCode == 204) {
        await getWarehouseList(reload: true);
      }

      return {
        'statusCode': _response.statusCode,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'message': e.response?.data?['message']?['message'],
      };
    }
  }
  //----------Stock Transfer---------//
}

enum WarehouseDetailsType {
  product(label: 'Product List'),
  sale(label: 'Sale History'),
  purchase(label: 'Purchase History');

  final String label;
  const WarehouseDetailsType({required this.label});
}
