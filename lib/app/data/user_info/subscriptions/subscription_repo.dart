import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';

import 'plan_history_model.dart' as planHistory;

class SubscriptionRepository {
  //----------------Singleton Instance----------------//
  SubscriptionRepository._();
  static SubscriptionRepository? _instance;

  factory SubscriptionRepository.getInstance() =>
      _instance ??= SubscriptionRepository._();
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

  Future<planHistory.PlanHistoryModel?> getPlanHistory() async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.planHistory,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
      );
      final _model = planHistory.PlanHistoryModel.fromJson(_response.data);
      return _model;
    } on dio.DioException catch (e) {
      print(e.error);
      return null;
    }
  }
}
