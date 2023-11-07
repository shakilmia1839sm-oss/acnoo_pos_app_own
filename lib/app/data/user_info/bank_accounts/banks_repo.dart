import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import 'banks_model.dart';

class _BanksRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<Bank> bankList = <Bank>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  Future<void> updateBankList() async {
    bankList = await _fetchBankList();
  }

  Future<bool> getBankList() async {
    bool loadingComplete = true;
    if (bankList.isEmpty) {
      loadingComplete = false;
      bankList = await _fetchBankList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<Bank>> _fetchBankList() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.banks),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);
        print(responseData);

        BankListModel bankListModel = BankListModel.fromJson(responseData);
        return bankListModel.data.banks;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching categories: $e");
    }
  }

  Future<void> deleteBank(int bankID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.banks + '/$bankID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateBankList();
      print(response.body);
    } catch (e) {
      print(e);
    }
  }
}

class BanksRepoSingleton {
  static _BanksRepository? _instance;
  static _BanksRepository get instance => _instance ??= _BanksRepository();
  static void clearInstance() => _instance = null;
}
