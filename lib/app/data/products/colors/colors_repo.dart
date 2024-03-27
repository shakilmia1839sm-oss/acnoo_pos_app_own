import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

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
  //----------Http Client---------//

  List<pCm.ProductColor> productColor = [];

  Future<void> getColorList() async {}
}
