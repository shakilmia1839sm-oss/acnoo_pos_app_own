import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:hive/hive.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../core/exceptions/network_exeception.dart';
import '../../../services/api_services/api_const.dart';
import '../../data/user_info/user_info_model.dart';

class UserAuthenticationProvider {
  final _apiConf = AcnooAppApi();

  final dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 50),
    connectTimeout: Duration(seconds: 50),
    receiveTimeout: Duration(seconds: 50),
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

  //-----------Validate Token-------------//
  Future<UserInfo?> validateToken(String? token) async {
    if (token == null) return null;

    var box = Hive.box(_apiConf.localBaseUrl);
    String cacheKey = 'userInfo';
    try {
      dio.Response _response = await _dioClient
          .get(
        '${_apiConf.baseUrl}${_apiConf.userInfo}',
        options: dio.Options(headers: _getHeaders(token: token)),
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () async {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      if (_response.statusCode == 200) {
        await box.put(cacheKey, jsonDecode(_response.data));
        final _data = UserInfoModel.fromJson(_response.data);
        print("API Data");
        print(_response.data);
        return _data.data?.userInfo;
      }
      return null;
    } on dio.DioException catch (e) {
      if(box.containsKey(cacheKey)){

        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = UserInfoModel.fromJson(jsonDecode(jsonEncode(_data)));
        return parsedData.data?.userInfo;
      }
      return null;
    } catch (e) {
      if(box.containsKey(cacheKey)){
        final _data = await box.get(cacheKey);
        print("Local Data");
        print(_data);
        var parsedData = UserInfoModel.fromJson(jsonDecode(jsonEncode(_data)));
        return parsedData.data?.userInfo;
      }
      return null;
    }
  }
  //-----------Validate Token-------------//

  //-----------User Registration-------------//
  Future<Map<String, dynamic>?> userRegistration({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final formData = dio.FormData.fromMap({
      'email': email,
      'password': password,
      'password_confirmation': confirmPassword,
    });

    try {
      final response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.userRegister,
        options: dio.Options(
          headers: _getHeaders(),
        ),
        data: formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': response.statusCode,
        'data': response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode':
            e.response?.statusCode ?? -1, // Use -1 if status code is null
        'data': e.response?.data,
      };
    }
  }
  //-----------User Registration-------------//

  //-----------User Verification-------------//
  /*Verify User*/
  Future<Map<String, dynamic>?> handleUserVerification({
    required String email,
    required String otpCode,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      'email': email,
      'otp': otpCode,
    });
    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.otpVerification,
        options: dio.Options(headers: _getHeaders()),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'data': e.response?.data,
      };
    }
  }

  //Resend Verification Code
  Future<Map<String, dynamic>?> resendVerificationCode(
      {required String userEmail}) async {
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.resendOtp,
        options: dio.Options(headers: _getHeaders()),
        data: {'email': userEmail},
      ).timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      print(e);
      return {
        'statusCode': e.response?.statusCode,
        'data': e.response?.data,
      };
    }
  }

  //Verify Reset Password OTP
  Future<Map<String, dynamic>?> verifyResetPassOTP({
    required String email,
    required String otpCode,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      'email': email,
      'otp': otpCode,
    });
    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + '/verify-reset-otp',
        options: dio.Options(headers: _getHeaders()),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'data': e.response?.data,
      };
    }
  }
  //-----------User Verification-------------//

  //-----------User Login-------------//
  Future<Map<String, dynamic>?> userLogin({
    required String email,
    required String password,
  }) async {
    dio.FormData _loginForm = dio.FormData.fromMap({
      'email': email,
      'password': password,
    });

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.userLogin,
        options: dio.Options(
          headers: _getHeaders(),
        ),
        data: _loginForm,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode ?? -1,
        'data': e.response?.data,
      };
    }
  }
  //-----------User Login-------------//

  //-----------Forgot Password-------------//
  Future<Map<String, dynamic>?> forgotPassword({
    required String userEmail,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({'email': userEmail});
    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.forgotPassword,
        options: dio.Options(headers: _getHeaders()),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode ?? -1,
        'data': e.response?.data,
      };
    }
  }
  //-----------Forgot Password-------------//

  //-----------Create New Password-------------//
  Future<Map<String, dynamic>?> createNewPassword({
    required String userEmail,
    required String password,
    required String confirmPassword,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      "email": userEmail,
      "password": password,
      "password_confirmation": confirmPassword,
    });

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.resetPassword,
        options: dio.Options(headers: _getHeaders()),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode ?? -1,
        'data': e.response?.data,
      };
    }
  }
  //-----------Create New Password-------------//

  //-----------User Profile -------------//
  Future<Map<String, dynamic>?> editProfile({
    required String token,
    String? name,
    required int businessCategoryID,
    required String businessName,
    File? image,
    String? phoneNumber,
    String? email,
    num? openingBalance,
    String? language,
    String? countryCode,
    String? businessAddress,
    String? dateOfBirth,
  }) async {
    dio.FormData _formData = dio.FormData.fromMap({
      "name": name,
      "business_category_id": businessCategoryID,
      "business_name": businessName,
      "image":
          image != null ? await dio.MultipartFile.fromFile(image.path) : null,
      "phone": phoneNumber,
      "balance": openingBalance,
      "lang": language,
      "country_code": countryCode,
      "business_address": businessAddress,
      "dob": dateOfBirth,
    });
    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.profileUpdate,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );

      return {
        'statusCode': _response.statusCode,
        'data': _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode ?? -1,
        'data': e.response?.data,
      };
    }
  }
  //-----------User Profile -------------//
}
