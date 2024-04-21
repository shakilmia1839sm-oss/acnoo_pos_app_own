import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';

import 'warranty_model.dart';

class _ProductWarrantyRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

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
  final Duration _defaultTimeOut = Duration(seconds: 20);
  //----------Http Client---------//

  List<Warranty> productWarrantys = <Warranty>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<void> getWarrantyList({bool reload = false}) async {
    if (!reload && productWarrantys.isNotEmpty) return;

    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.productWarranty,
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer ${_getJWT()}',
          },
        ),
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );
          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );

      if (_response.statusCode == 200) {
        final _data = WarrantiesModel.fromJson(_response.data);
        productWarrantys = _data.data?.warranty ?? [];
      } else if (_response.statusCode == 204) {
        productWarrantys = [];
      }
    } on dio.DioException catch (e) {
      print(e.message);
    }
  }

  Future<Map<String, dynamic>?> deleteWarranty(int warrantyID) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.productWarranty + "/$warrantyID",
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

  Future<bool> createWarranty({required String WarrantyName}) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap(
      {"name": WarrantyName},
    );
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.productWarranty,
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: _formData,
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on dio.DioException catch (e) {
      print(e.message);
      return false;
    }
  }

  Future<bool> editWarranty({
    required int warrantyID,
    required String newWarranty,
  }) async {
    String _token = await _getJWT();

    try {
      dio.Response response = await _dioClient.patch(
        _apiConf.baseUrl + _apiConf.productWarranty + '/$warrantyID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: {"name": newWarranty},
      );
      print(response.data);
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on dio.DioException catch (e) {
      print(e.message);
      return false;
    }
  }
}

class ProductWarrantyRepoSingleton {
  static _ProductWarrantyRepository? _instance;

  static _ProductWarrantyRepository get instance =>
      _instance ??= _ProductWarrantyRepository();

  static void clearInstance() => _instance = null;
}
