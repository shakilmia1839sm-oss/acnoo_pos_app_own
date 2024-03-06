import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../services/api_services/api_const.dart';
import '../../../services/storage_service/local_storage_service.dart';

import 'faq_list_model.dart' as faqModel;

class AppInfoRepository {
  //----------------Singleton Instance----------------//
  AppInfoRepository._();
  static AppInfoRepository? _instance;

  factory AppInfoRepository.getInstance() =>
      _instance ??= AppInfoRepository._();

  static void dispose() => _instance = null;
  //----------------Singleton Instance----------------//

  final apiConf = AcnooAppApi();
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
  //----------Http Client----------//

  Future<String?> getAboutUs() async {
    try {
      dio.Response _response = await _dioClient.get(
        '/about-us',
        options: dio.Options(headers: _getHeaders()),
      );

      if (_response.statusCode == null) return null;

      if (_response.statusCode! >= 200 && _response.statusCode! < 300) {
        return _response.data?['data']?['value']?.toString();
      } else {
        return _response.statusMessage;
      }
    } on dio.DioException catch (e) {
      return e.response?.statusMessage;
    }
  }

  Future<faqModel.FaqListModel?> getFAQs() async {
    try {
      dio.Response _response = await _dioClient.get(
        '/faq',
        options: dio.Options(headers: _getHeaders()),
      );

      final _model = faqModel.FaqListModel.fromJson(_response.data);

      return _model;
    } on dio.DioException catch (e) {
      return null;
    }
  }
}
