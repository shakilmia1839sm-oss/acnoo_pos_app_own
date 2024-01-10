import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'item_overview_model.dart';
import 'package:dio/dio.dart' as dio;

import '../../../../services/api_services/api_const.dart';

class OverviewRepository {
  //----------------Singleton Instance----------------//
  OverviewRepository._();
  static OverviewRepository? _instance;

  factory OverviewRepository.getInstance() {
    return _instance ??= OverviewRepository._();
  }

  void dispose() => _instance = null;
  //----------------Singleton Instance----------------//

  final apiConf = AcnooAppApi();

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
  dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 20),
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
    baseUrl: AcnooAppApi().baseUrl,
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      compact: false,
    ));
  //----------Http Client---------//

  Future<ItemOverviewModel?> getItemOverview(String token) async {
    try {
      dio.Response _response = await _dioClient.get(
        apiConf.itemOverview,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      ItemOverviewModel? _itemOverview =
          ItemOverviewModel.fromJson(_response.data);
      return _itemOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

// Future<>
}
