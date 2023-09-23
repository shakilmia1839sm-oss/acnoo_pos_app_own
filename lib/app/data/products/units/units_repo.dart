import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import 'units_model.dart';

class _UnitRepository {
  final GetStorage box = GetStorage();
  final apiConf = AcnooAppApi();

  List<Unit> units = <Unit>[];

  Future<String> getJWT() async => await box.read('jwt');

  Future<bool> getUnitList() async {
    bool loadingComplete = true;
    if (units.isEmpty) {
      loadingComplete = false;
      units = await fetchUnits();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateUnitList() async {
    units = await fetchUnits();
  }

  Future<List<Unit>> fetchUnits() async {
    try {
      String token = await getJWT();
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.unitList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        UnitsModel unitsModel = UnitsModel.fromJson(responseData);
        return unitsModel.data.unit;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching units: $e");
    }
  }

  Future<void> deleteUnit(int unitID) async {
    String token = await getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(apiConf.baseUrl + apiConf.unitList + '/$unitID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateUnitList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createUnit({required String unitName}) async {
    String token = await getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.unitList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": unitName,
        },
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on http.ClientException catch (e) {
      print(e.message);
      return false;
    }
  }

  Future<bool> editUnit({required int unitID, required String newValue}) async {
    String token = await getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(apiConf.baseUrl + apiConf.unitList + '/$unitID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newValue,
        },
      );
      print(response.body);
      if (response.statusCode == 426) {
        return true;
      } else {
        return false;
      }
    } catch (e) {}
    return false;
  }
}

class UnitRepositorySingleton {
  static _UnitRepository? _instance;

  static _UnitRepository get instance => _instance ??= _UnitRepository();
  static void clearInstance() => _instance = null;
}
