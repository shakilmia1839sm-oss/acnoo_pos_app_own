import 'dart:convert';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import './colors_model.dart' as pCm;

class ProductColorRepoSingleton {
  //----------------Singleton Instance----------------//
  ProductColorRepoSingleton._();
  static ProductColorRepoSingleton? _instance;

  factory ProductColorRepoSingleton.getInstance() =>
      _instance ??= ProductColorRepoSingleton._();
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
        baseUrl: AcnooAppApi().baseUrl),
  )..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: false,
      ),
    );
  final _cancelToken = dio.CancelToken();
  //----------Http Client---------//

  //----------Color List Cache---------//
  List<pCm.ProductColor> productColor = [];
  //----------Color List Cache---------//

  //----------Create New Color---------//
  Future<Map<String, dynamic>?> createColor({
    required String colorName,
    String? hexCode,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      'name': colorName,
      'hex_code': hexCode,
    });
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.productColor,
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
  //----------Create New Color---------//

  //----------Update New Color---------//
  Future<Map<String, dynamic>?> updateColor({
    required int colorId,
    required String colorName,
    String? hexCode,
  }) async {
    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.productColor + "/$colorId",
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: {
          'name': colorName,
          'hex_code': hexCode,
        },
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
  //----------Update New Color---------//

  //----------Get Color List---------//
  Future<void> getColorList({bool reload = false}) async {
    if (!reload && productColor.isNotEmpty) return;
    var box = Hive.box(_apiConf.localBaseUrl);
    String cacheKey = _apiConf.productColor;
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.productColor,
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
        await box.put(cacheKey, jsonDecode(_response.data));
        final _data = pCm.ColorsModel.fromJson(_response.data);
        productColor = _data.data?.colors ?? [];
      } else if (_response.statusCode == 204) {
        productColor = [];
      }
    } on dio.DioException catch (e) {
      if (box.containsKey(cacheKey)) {
        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = pCm.ColorsModel.fromJson(jsonDecode(jsonEncode(_data)));
        productColor = parsedData.data?.colors ?? [];
      }
    } catch (e) {
      if (box.containsKey(cacheKey)) {
        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = pCm.ColorsModel.fromJson(jsonDecode(jsonEncode(_data)));
        productColor = parsedData.data?.colors ?? [];
      }
    }
  }
  //----------Get Color List---------//

  //----------Delete Color---------//
  Future<Map<String, dynamic>?> deleteColor(int colorID) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.baseUrl + _apiConf.productColor + '/$colorID',
        options: dio.Options(headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${_getJWT()}',
        }),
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
        "statusCode": _response.statusCode,
        // "message": _response.data?['message'],
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode ?? -1,
        "message": e.response?.data?['message']?['message'],
      };
    }
  }
  //----------Delete Color---------//
}
