import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'sizes_model.dart' as pSm;

class ProductSizeRepoSingleton {
  //----------------Singleton Instance----------------//
  ProductSizeRepoSingleton._();
  static ProductSizeRepoSingleton? _instance;

  factory ProductSizeRepoSingleton.getInstance() =>
      _instance ??= ProductSizeRepoSingleton._();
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
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: false,
      ),
    );
  final _cancelToken = dio.CancelToken();
  //----------Http Client---------//

  //----------Size List Cache---------//
  List<pSm.ProductSize> productSize = [];
  //----------Size List Cache---------//

  //----------Create New Size---------//
  Future<Map<String, dynamic>?> createSize({
    required String sizeName,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({'name': sizeName});
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.productSize,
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
  //----------Create New Size---------//

  //----------Update New Size---------//
  Future<Map<String, dynamic>?> updateSize({
    required int sizeId,
    required String sizeName,
  }) async {
    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.productSize + "/$sizeId",
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: {'name': sizeName},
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
  //----------Update New Size---------//

  //----------Get Size List---------//
  Future<void> getSizeList({bool reload = false}) async {
    if (!reload && productSize.isNotEmpty) return;

    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.productSize,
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
        final _data = pSm.SizesModel.fromJson(_response.data);
        productSize = _data.data?.sizes ?? [];
      } else if (_response.statusCode == 204) {
        productSize = [];
      }
    } on dio.DioException catch (e) {
      print(e.message);
    }
  }
  //----------Get Size List---------//

  //----------Delete Size---------//
  Future<Map<String, dynamic>?> deleteSize(int sizeId) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.productSize + "/$sizeId",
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
  //----------Delete Size---------//
}
