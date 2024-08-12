import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../core/exceptions/network_exeception.dart';
import '../../../services/api_services/api_const.dart';
import '../../../services/storage_service/local_storage_service.dart';
import '../auth/business_categories.dart' as businessCategories;
import 'invoice_prefix_model.dart' as ivPx;
import 'user_info_model.dart';

class _UserInfoRepo {
  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();
  final _apiConf = AcnooAppApi();

  UserInfo? userInfo;
  List<businessCategories.BusinessCategory> businessCategory = [];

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

  Future<bool> getUserInfo() async {
    if (userInfo == null) {
      userInfo = await fetchUserInfo();
    }

    if (businessCategory.isEmpty) {
      businessCategory = await _fetchBusinessCategory() ?? [];
    }

    return true;
  }

  Future<List<businessCategories.BusinessCategory>?>
      _fetchBusinessCategory() async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.businessCategories,
        options: dio.Options(headers: _getHeaders()),
      );

      if (_response.statusCode == 200) {
        businessCategories.BusinessCategoryModel _categoryModel =
            businessCategories.BusinessCategoryModel.fromJson(
          _response.data,
        );
        return _categoryModel.data?.businessCategories ?? [];
      } else {
        return [];
      }
    } on dio.DioException catch (e) {
      print(e.type);
      return [];
    }
  }

  Future<void> updateUserInfo() async {
    userInfo = await fetchUserInfo();
  }

  Future<String> _getJWT() async =>
      await _box.readData(_storageKeys.bearerToken);

  Future<bool> checkIfProfileUpdated(String token) async {
    UserInfo? userInfo;
    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.userInfo),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        userInfo =
            UserInfo.fromJson(jsonDecode(response.body)['data']['user_info']);
        if (userInfo.business?.id == null) {
          return false;
        } else {
          return true;
        }
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return false;
  }

  Future<UserInfo?> fetchUserInfo() async {
    String token = await _getJWT();
    var box = Hive.box(_apiConf.localBaseUrl);
    String cacheKey = 'userInfo';
    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.userInfo),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        await box.put(cacheKey, jsonDecode(response.body));
        var responseData = jsonDecode(response.body);
        UserInfoModel userData = UserInfoModel.fromJson(responseData);
        return userData.data?.userInfo;
      } else {
        print('Error: Status Code ${response.statusCode}');
        return null;
      }
    } on http.ClientException catch (e) {
      if (box.containsKey(cacheKey)) {
        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = UserInfoModel.fromJson(jsonDecode(jsonEncode(_data)));
        return parsedData.data?.userInfo;
      }
      return null;
    } catch (e) {
      if (box.containsKey(cacheKey)) {
        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = UserInfoModel.fromJson(jsonDecode(jsonEncode(_data)));
        return parsedData.data?.userInfo;
      }
      return null;
    }
  }

  Future<Map<String, dynamic>?> editProfile({
    required String token,
    String? fullName,
    required int businessCategoryID,
    required String businessName,
    String? phoneNumber,
    String? companyAddress,
    String? lang,
    num? openingBalance,
    File? profileImage,
  }) async {
    final _formData = dio.FormData.fromMap({
      "name": fullName,
      "business_category_id": businessCategoryID,
      "business_name": businessName,
      "phone": phoneNumber,
      "balance": openingBalance,
      "lang": lang,
      "business_address": companyAddress,
      "image": profileImage == null
          ? null
          : dio.MultipartFile.fromFile(profileImage.path),
    });

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.profileUpdate,
        options: dio.Options(headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        }),
        data: _formData,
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
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode ?? -1,
        "message": e.response?.statusMessage,
      };
    }
  }

  Future<int?> logOut() async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.logOut,
        options: dio.Options(
          headers: _getHeaders(token: await _getJWT()),
        ),
      );

      return _response.statusCode;
    } on dio.DioException catch (e) {
      return e.response?.statusCode;
    }
  }

  Future<ivPx.Data?> getNextInvoice() async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.prefixInvoice,
        options: dio.Options(
          headers: _getHeaders(token: await _getJWT()),
        ),
      );
      var _data = ivPx.InvoicePrefixModel.fromJson(_response.data);

      return _data.data;
    } on dio.DioException catch (e) {
      e.response?.data;
      return null;
    }
  }
}

class UserInfoRepoSingleton {
  static _UserInfoRepo? _instance;

  static _UserInfoRepo get instance => _instance ??= _UserInfoRepo();

  static void clearInstance() => _instance = null;
}
