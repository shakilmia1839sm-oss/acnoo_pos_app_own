import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'banks_model.dart';

class _BanksRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<Bank> bankList = <Bank>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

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
        return bankListModel.data?.banks ?? [];
      } else {
        return [];
      }
    } on http.ClientException catch (e) {
      throw Exception("Error fetching bank accounts: $e");
    }
  }

  Future<Map<String, dynamic>?> addBankAccount({
    required String accountHolderName,
    required String bankName,
    required String accountNumber,
    required String type,
  }) async {
    final String _token = await _getJWT();
    final Map<String, dynamic> _accountInfo = {
      "name": bankName,
      "holder": accountHolderName,
      "account": accountNumber,
      "type": type,
    };

    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.banks),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: _accountInfo,
      );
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

  Future<Map<String, dynamic>?> updateBankAccount({
    required int bankID,
    required String accountHolderName,
    required String bankName,
    required String accountNumber,
    required String type,
  }) async {
    final String _token = await _getJWT();
    final Map<String, dynamic> _accountInfo = {
      "name": bankName,
      "holder": accountHolderName,
      "account": accountNumber,
      "type": type,
    };

    try {
      http.Response response = await http.put(
        Uri.parse(_apiConf.baseUrl + _apiConf.banks + "/$bankID"),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: _accountInfo,
      );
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
