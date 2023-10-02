import 'dart:convert';

import 'package:electronics_pos/app/data/business/parties/parties_model.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../services/api_services/api_const.dart';
import 'package:http/http.dart' as http;

class _PartiesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<Party> partiesList = <Party>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  Future<bool> getPartiesList() async {
    bool loadingComplete = true;
    if (partiesList.isEmpty) {
      loadingComplete = false;
      partiesList = await fetchParties();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePartiesList() async {
    partiesList = await fetchParties();
  }

  Future<List<Party>> fetchParties() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.partiesList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        PartiesModel partiesModel = PartiesModel.fromJson(responseData);
        return partiesModel.data.parties.data;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }
}

class PartiesRepoSingleton {
  static _PartiesRepository? _instance;

  static _PartiesRepository get instance => _instance ??= _PartiesRepository();

  static void clearInstance() => _instance = null;
}
