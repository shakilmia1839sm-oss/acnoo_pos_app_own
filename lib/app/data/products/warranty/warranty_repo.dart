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

  List<Warranty> productWarrantys = <Warranty>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getWarrantyList() async {
    bool loadingComplete = true;
    if (productWarrantys.isEmpty) {
      loadingComplete = false;
      productWarrantys = await _fetchWarranty();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateWarrantyList() async {
    productWarrantys = await _fetchWarranty();
  }

  Future<List<Warranty>> _fetchWarranty() async {
    try {
      String _token = await _getJWT();
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.productWarranty,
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
        WarrantiesModel _warrantysModel =
            WarrantiesModel.fromJson(response.data);
        return _warrantysModel.data?.warranty ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      throw Exception("Error fetching warranty: $e");
    }
  }

  Future<bool> deleteWarranty(int warrantyID) async {
    String token = await _getJWT();
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.baseUrl + _apiConf.productWarranty + '/$warrantyID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updateWarrantyList();
      return _response.statusCode == 204;
    } on dio.DioException catch (e) {
      print(e);
      return e.response?.statusCode == 204;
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
