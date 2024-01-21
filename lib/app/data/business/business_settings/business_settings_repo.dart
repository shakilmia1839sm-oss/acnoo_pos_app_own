import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'business_settings_mode.dart' as bsm;

class BusinessSettingsRepository extends GetxService {
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();
  late AcnooLocalStorageService _box;
  late String _token;

  Future<BusinessSettingsRepository> init() async {
    _box = Get.find<AcnooLocalStorageService>();
    return this;
  }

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
    ..interceptors.add(
      PrettyDioLogger(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
        compact: false,
      ),
    );
  //----------Http Client---------//
  bsm.BaseSettings? cloudSettings;

  //-----------Get Settings-------------//
  Future<void> getBusinessSettings({
    bool reloadSettings = false,
  }) async {
    try {
      final response = await _dioClient.get(
        _apiConf.businessSettings,
        options: dio.Options(
          headers: _getHeaders(token: _token),
        ),
      );

      if (response.statusCode == 200) {
        final _model = bsm.BusinessSettingsModel.fromJson(response.data);

        cloudSettings = reloadSettings
            ? _model.data.baseSettings
            : cloudSettings ?? _model.data.baseSettings;
      }
    } on dio.DioException catch (e) {
      print(e);
    }
  }

  //-----------Get Settings-------------//
  @override
  void onInit() {
    _token = _box.readData(_storageKeys.bearerToken);
    super.onInit();
  }

  @override
  void onReady() async {
    await getBusinessSettings();
    super.onReady();
  }
}
