import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'capacities_model.dart';

class _ProductCapacityRepository {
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
  final Duration _defaultTimeOut = const Duration(seconds: 20);
  //----------Http Client---------//

  List<Capacity> productCapacitys = <Capacity>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getCapacityList() async {
    bool loadingComplete = true;
    if (productCapacitys.isEmpty) {
      loadingComplete = false;
      productCapacitys = await _fetchCapacity();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateCapacityList() async {
    productCapacitys = await _fetchCapacity();
  }

  Future<List<Capacity>> _fetchCapacity() async {
    try {
      String _token = await _getJWT();
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.productCapacity,
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      if (response.statusCode == 200) {
        CapacitiesModel _capacitiesModel =
            CapacitiesModel.fromJson(response.data);
        return _capacitiesModel.data?.capacity ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<Map<String, dynamic>?> deleteCapacity(int capacityId) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.productCapacity + "/$capacityId",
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

  Future<bool> createCapacity({required String capacityName}) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap(
      {"name": capacityName},
    );
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.productCapacity,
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

  Future<bool> editCapacity({
    required int capacityID,
    required String newCapacity,
  }) async {
    String _token = await _getJWT();

    try {
      dio.Response response = await _dioClient.patch(
        _apiConf.baseUrl + _apiConf.productCapacity + '/$capacityID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: {"name": newCapacity},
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

class ProductCapacityRepoSingleton {
  static _ProductCapacityRepository? _instance;

  static _ProductCapacityRepository get instance =>
      _instance ??= _ProductCapacityRepository();

  static void clearInstance() => _instance = null;
}
