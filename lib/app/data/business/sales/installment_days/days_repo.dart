import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import 'days_model.dart';

class _InstallmentDaysRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<Day> installmentDays = <Day>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getInstallmentDays() async {
    bool loadingComplete = true;
    if (installmentDays.isEmpty) {
      loadingComplete = false;
      installmentDays = await fetchInstallmentDays();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<Day>> fetchInstallmentDays() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.installmentDays),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        InstallmentDaysModel installmentDaysModel =
            InstallmentDaysModel.fromJson(responseData);

        return installmentDaysModel.data.days;
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return [];
  }
}

class InstallmentDaysRepoSingleton {
  static _InstallmentDaysRepository? _instance;

  static _InstallmentDaysRepository get instance =>
      _instance ??= _InstallmentDaysRepository();

  static void clearInstance() => _instance = null;
}
