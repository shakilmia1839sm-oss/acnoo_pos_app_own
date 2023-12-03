import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import 'payment_type_model.dart';

class _PaymentTypesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<PaymentType> paymentTypes = <PaymentType>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getPaymentTypes() async {
    bool loadingComplete = true;
    if (paymentTypes.isEmpty) {
      loadingComplete = false;
      paymentTypes = await fetchPaymentTypes();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<PaymentType>> fetchPaymentTypes() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.paymentType),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        PaymentTypeModel paymentTypeModel =
            PaymentTypeModel.fromJson(responseData);

        return paymentTypeModel.data.paymentTypes;
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return [];
  }
}

class PaymentTypesRepoSingleton {
  static _PaymentTypesRepository? _instance;

  static _PaymentTypesRepository get instance =>
      _instance ??= _PaymentTypesRepository();

  static void clearInstance() => _instance = null;
}
