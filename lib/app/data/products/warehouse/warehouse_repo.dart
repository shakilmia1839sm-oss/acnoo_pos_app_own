import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'warehouse_model.dart';

class _WarehouseRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<Warehouse> warehouseList = <Warehouse>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<void> updateWarehouseList() async {
    warehouseList = await fetchWarehouse();
  }

  Future<bool> getWarehouseList() async {
    bool loadingComplete = true;
    if (warehouseList.isEmpty) {
      loadingComplete = false;
      warehouseList = await fetchWarehouse();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<Warehouse>> fetchWarehouse() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.warehouseList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        WarehouseModel warehouseModel = WarehouseModel.fromJson(responseData);
        return warehouseModel.data?.warehouse ?? [];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching warehouse: $e");
    }
  }

  Future<void> deleteWarehouse(int warehouseID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.warehouseList + '/$warehouseID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateWarehouseList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createWarehouse({
    required String warehouseName,
    String? phoneNumber,
    String? email,
    String? address,
    String? city,
    String? zipCode,
  }) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.warehouseList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": warehouseName,
          "phone": phoneNumber,
          "email": email,
          "address": address,
          "city": city,
          "zip_code": zipCode,
        },
      );

      print(response.body);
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

  Future<bool> editWarehouse({
    required int warehouseID,
    required String warehouseName,
    String? phoneNumber,
    String? email,
    String? address,
    String? city,
    String? zipCode,
  }) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl + _apiConf.warehouseList + '/$warehouseID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": warehouseName,
          "phone": phoneNumber,
          "email": email,
          "address": address,
          "city": city,
          "zip_code": zipCode,
        },
      );
      print(response.body);
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {}
    return false;
  }
}

class WarehouseRepoSingleton {
  static _WarehouseRepository? _instance;
  static _WarehouseRepository get instance =>
      _instance ??= _WarehouseRepository();
  static void clearInstance() => _instance = null;
}
