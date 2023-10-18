import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../services/api_services/api_const.dart';
import 'sales_list_model.dart';

class _SalesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  Future<String> _getJWT() async => await _box.read('jwt');

  SalesListModel? salesList;

  Future<bool> getSalesData() async {
    bool loadingComplete = true;
    if (salesList == null) {
      loadingComplete = false;
      salesList = await _fetchSalesList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateSalesList() async {
    salesList = await _fetchSalesList();
  }

  Future<SalesListModel?> _fetchSalesList() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.sale),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        SalesListModel salesListModel =
            SalesListModel.fromJson(jsonDecode(response.body));

        return salesListModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }
}

class SalesRepoSingleton {
  static _SalesRepository? _instance;
  static _SalesRepository get instance => _instance ??= _SalesRepository();
  static void clearInstance() => _instance = null;
}
