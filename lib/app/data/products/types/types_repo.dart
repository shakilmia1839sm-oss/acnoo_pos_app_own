import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../types/types_model.dart' as type;

class _ProductTypeRepository {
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

  List<type.Type> productTypes = <type.Type>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getTypeList() async {
    bool loadingComplete = true;
    if (productTypes.isEmpty) {
      loadingComplete = false;
      productTypes = await _fetchType();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateTypeList() async {
    productTypes = await _fetchType();
  }

  Future<List<type.Type>> _fetchType() async {
    try {
      String _token = await _getJWT();
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.productType,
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
        type.TypesModel _typesModel = type.TypesModel.fromJson(response.data);
        return _typesModel.data?.type ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<bool> deleteType(int typeID) async {
    String token = await _getJWT();
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.baseUrl + _apiConf.productType + '/$typeID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updateTypeList();
      return _response.statusCode == 204;
    } on dio.DioException catch (e) {
      print(e);
      return e.response?.statusCode == 204;
    }
  }

  Future<bool> createType({required String typeName}) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap(
      {"name": typeName},
    );
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.productType,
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

  Future<bool> editType({
    required int typeID,
    required String newType,
  }) async {
    String _token = await _getJWT();

    try {
      dio.Response response = await _dioClient.patch(
        _apiConf.baseUrl + _apiConf.productType + '/$typeID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: {"name": newType},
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

class ProductTypeRepoSingleton {
  static _ProductTypeRepository? _instance;

  static _ProductTypeRepository get instance =>
      _instance ??= _ProductTypeRepository();

  static void clearInstance() => _instance = null;
}
