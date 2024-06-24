import 'package:dio/dio.dart' as dio;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../core/exceptions/network_exeception.dart';
import '../../../services/api_services/api_const.dart';
import 'faq_list_model.dart' as faqModel;
import 'terms_conditions_model.dart' as tcm;
import 'tutorial_list_model.dart' as tlm;
import 'banners_model.dart' as bannersModel;

class AppInfoRepository {
  //----------------Singleton Instance----------------//
  AppInfoRepository._();
  static AppInfoRepository? _instance;

  factory AppInfoRepository.getInstance() =>
      _instance ??= AppInfoRepository._();

  static void dispose() => _instance = null;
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

      if (_response.statusCode == 200) {
        final _model = faqModel.FaqListModel.fromJson(_response.data);

        return _model;
      }

      return null;
    } on dio.DioException catch (e) {
      return null;
    }
  }

  Future<tlm.TutorialListModel?> getTutorials() async {
    try {
      final response = await _dioClient.get(
        '/tutorial',
        options: dio.Options(headers: _getHeaders()),
      );

      final model = tlm.TutorialListModel.fromJson(response.data);

      final updatedData = model.data
          ?.map((tutData) => tutData.copyWith(
                thumbnail: apiConf.imageBaseUrl + (tutData.thumbnail ?? ''),
              ))
          .toList();

      return model.copyWith(data: updatedData);
    } on dio.DioException catch (e) {
      return null;
    }
  }

  Future<tcm.TermsConditionsModel?> getTermsConditions() async {
    try {
      dio.Response _response = await _dioClient.get(
        '/term-condition',
        options: dio.Options(headers: _getHeaders()),
      );
      final _model = tcm.TermsConditionsModel.fromJson(_response.data);
      return _model;
    } on dio.DioException catch (e) {
      return null;
    }
  }

  Future<bannersModel.BannersModel?> getBanners() async {
    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .get(
        "/banner",
        options: dio.Options(
          headers: _getHeaders(),
        ),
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
      final _data = bannersModel.BannersModel.fromJson(_response.data);
      return _data;
    } on dio.DioException catch (e) {
      print(e.toString());
      return null;
    }
  }
}
