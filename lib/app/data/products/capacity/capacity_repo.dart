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

  // Dio Client
  final dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 20),
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      compact: false,
    ));
  final Duration _defaultTimeOut = Duration(seconds: 20);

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

  Future<bool> deleteCapacity(int capacityID) async {
    String token = await _getJWT();
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.baseUrl + _apiConf.productCapacity + '/$capacityID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updateCapacityList();
      return _response.statusCode == 204;
    } on dio.DioException catch (e) {
      print(e);
      return e.response?.statusCode == 204;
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

    dio.FormData _formData = dio.FormData.fromMap(
      {"name": newCapacity},
    );

    try {
      dio.Response response = await _dioClient.patch(
        _apiConf.baseUrl + _apiConf.productCapacity + '/$capacityID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: _formData,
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
