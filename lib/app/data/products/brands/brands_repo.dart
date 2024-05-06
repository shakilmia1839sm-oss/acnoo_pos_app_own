import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'brands_model.dart';

class _BrandRepository {
  final GetStorage _box = GetStorage();
  final apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<Brand> brands = <Brand>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getBrandList() async {
    bool loadingComplete = true;
    if (brands.isEmpty) {
      loadingComplete = false;
      brands = await fetchBrands();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateBrandList() async => brands = await fetchBrands();

  Future<List<Brand>> fetchBrands() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.brandList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        BrandsModel brandsModel = BrandsModel.fromJson(responseData);
        return brandsModel.data?.brand ?? [];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<Map<String, dynamic>?> deleteBrand(int brandID) async {
    try {
      http.Response _response = await http.delete(
        Uri.parse(apiConf.baseUrl + apiConf.brandList + '/$brandID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${_getJWT()}',
        },
      );
      if (_response.statusCode >= 200 && _response.statusCode <= 299) {
        return {
          "statusCode": _response.statusCode,
          // "message": jsonDecode(_response.body)?['message']?['message'],
        };
      }
      return {
        "statusCode": _response.statusCode,
        "message": jsonDecode(_response.body)?['message']?['message'],
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
      };
    }
  }

  Future<bool> createBrand({required String brandName}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.brandList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": brandName,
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

  Future<bool> editBrand(
      {required int brandID, required String newValue}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(apiConf.baseUrl + apiConf.brandList + '/$brandID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newValue,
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

class BrandRepositorySingleton {
  static _BrandRepository? _instance;

  static _BrandRepository get instance => _instance ??= _BrandRepository();

  static void clearInstance() => _instance = null;
}
