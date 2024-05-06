import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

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
    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.userInfo),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);
        UserInfoModel userData = UserInfoModel.fromJson(responseData);
        return userData.data?.userInfo;
      } else {
        print('Error: Status Code ${response.statusCode}');
        return null;
      }
    } on http.ClientException catch (e) {
      print('Error: $e');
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
    http.MultipartRequest request = http.MultipartRequest(
      "POST",
      Uri.parse(_apiConf.baseUrl + _apiConf.profileUpdate),
    );

    // Add fields to the request if they are not null
    if (fullName != null) request.fields["name"] = fullName;
    request.fields["business_category_id"] = businessCategoryID.toString();
    request.fields["business_name"] = businessName;
    if (phoneNumber != null) request.fields["phone"] = phoneNumber;
    if (openingBalance != null)
      request.fields["balance"] = openingBalance.toString();
    if (lang != null) request.fields["lang"] = lang;
    if (companyAddress != null)
      request.fields["business_address"] = companyAddress;

    // Add image to the request if available
    if (profileImage != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image",
          File(profileImage.path).path,
        ),
      );
    }

    // Set authorization header
    request.headers.addAll(
      {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    try {
      var response = await http.Response.fromStream(await request.send());

      return {
        "statusCode": response.statusCode,
        "message": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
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
