import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;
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

  List<Capacity> productSizes = <Capacity>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getSizeList() async {
    bool loadingComplete = true;
    if (productSizes.isEmpty) {
      loadingComplete = false;
      productSizes = await fetchSizes();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateSizeList() async {
    productSizes = await fetchSizes();
  }

  Future<List<Capacity>> fetchSizes() async {
    try {
      String _token = await _getJWT();
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.productSize,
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
        var responseData = jsonDecode(response.data);

        CapacitiesModel _capacitiesModel =
            CapacitiesModel.fromJson(responseData);
        return _capacitiesModel.data?.capacity ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<void> deleteSize(int sizeID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize + '/$sizeID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateSizeList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createSize({required String sizeName}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": sizeName,
        },
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on http.ClientException catch (e) {
      print(e.message);
      return false;
    }
  }

  Future<bool> editSize({required int sizeID, required String newSize}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize + '/$sizeID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newSize,
        },
      );
      print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {}
    return false;
  }
}

class ProductCapacityRepoSingleton {
  static _ProductCapacityRepository? _instance;

  static _ProductCapacityRepository get instance =>
      _instance ??= _ProductCapacityRepository();

  static void clearInstance() => _instance = null;
}
