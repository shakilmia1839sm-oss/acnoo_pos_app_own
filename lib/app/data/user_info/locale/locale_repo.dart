import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'language_model.dart';

class _LocaleRepository {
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

  List<Language> languages = <Language>[];
  List countries = [];

  Future<bool> getLocale() async {
    bool loadingComplete = true;
    if (languages.isEmpty || countries.isEmpty) {
      loadingComplete = false;
      languages = await _fetchLanguages() ?? [];
      loadingComplete = true;
    }
    return loadingComplete;
  }

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<List<Language>?> _fetchLanguages() async {
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.languages,
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
        ),
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      ;

      if (_response.statusCode == 200) {
        LanguageModel _languageModel = LanguageModel.fromJson(_response.data);
      }
    } on dio.DioException catch (e) {
      throw Exception(e.message);
    }
    return null;
  }
}

class LocaleRepoSingleton {
  static _LocaleRepository? _instance;

  static _LocaleRepository get instance => _instance ??= _LocaleRepository();

  static void clearInstance() => _instance = null;
}
