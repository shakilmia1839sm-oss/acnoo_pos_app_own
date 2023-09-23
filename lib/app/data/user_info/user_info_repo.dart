import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../services/api_services/api_const.dart';
import '../business/business_categories.dart';
import 'user_info_model.dart';

class _UserInfoRepo {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  UserInfo? userInfo;
  List<BusinessCategory> categoryList = [];

  Future<bool> getUserInfo() async {
    bool loadingComplete = true;
    if (userInfo == null) {
      loadingComplete = false;
      userInfo = await fetchUserInfo();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<String> _getJWT() async => await _box.read('jwt');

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
        UserModel userData = UserModel.fromJson(responseData);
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
}

class UserInfoRepoSingleton {
  static _UserInfoRepo? _instance;

  static _UserInfoRepo get instance => _instance ??= _UserInfoRepo();
  static void clearInstance() => _instance = null;
}
