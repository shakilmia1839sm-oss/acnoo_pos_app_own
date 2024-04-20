import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';

import 'weights_mode.dart';

class _ProductWeightRepository {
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

  List<Weight> productWeights = <Weight>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getWeightList() async {
    bool loadingComplete = true;
    if (productWeights.isEmpty) {
      loadingComplete = false;
      productWeights = await _fetchWeight();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateWeightList() async {
    productWeights = await _fetchWeight();
  }

  Future<List<Weight>> _fetchWeight() async {
    try {
      String _token = await _getJWT();
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.productWeight,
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
        WeightsModel _weightsModel = WeightsModel.fromJson(response.data);
        return _weightsModel.data?.weight ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<Map<String, dynamic>?> deleteWeight(int weightID) async {
    try {
      dio.Response _response = await _dioClient
          .delete(
        _apiConf.productWeight + "/$weightID",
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

  Future<bool> createWeight({required String weightName}) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap(
      {"name": weightName},
    );
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.productWeight,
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

  Future<bool> editWeight({
    required int weightID,
    required String newWeight,
  }) async {
    String _token = await _getJWT();

    try {
      dio.Response response = await _dioClient.patch(
        _apiConf.baseUrl + _apiConf.productWeight + '/$weightID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: {"name": newWeight},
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

class ProductWeightRepoSingleton {
  static _ProductWeightRepository? _instance;

  static _ProductWeightRepository get instance =>
      _instance ??= _ProductWeightRepository();

  static void clearInstance() => _instance = null;
}
