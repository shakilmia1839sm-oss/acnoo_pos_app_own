import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import 'installment_type_model.dart';

class _InstallmentTypeRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<InstallmentType> installmentType = <InstallmentType>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getInstallmentType() async {
    bool loadingComplete = true;
    if (installmentType.isEmpty) {
      loadingComplete = false;
      installmentType = await fetchInstallmentType();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<InstallmentType>> fetchInstallmentType() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.installmentType),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        InstallmentTypeModel installmentTypeModel =
            InstallmentTypeModel.fromJson(responseData);

        return installmentTypeModel.data.installmentTypes;
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return [];
  }
}

class InstallmentTypeRepoSingleton {
  static _InstallmentTypeRepository? _instance;

  static _InstallmentTypeRepository get instance =>
      _instance ??= _InstallmentTypeRepository();

  static void clearInstance() => _instance = null;
}
