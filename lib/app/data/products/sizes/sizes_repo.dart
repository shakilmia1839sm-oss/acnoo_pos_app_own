import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'sizes_model.dart';

class _ProductSizesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();
  var productSizes = <ProductSize>[].obs;

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getSizeList() async {
    bool loadingComplete = true;
    if (productSizes.isEmpty) {
      loadingComplete = false;
      productSizes.value = await fetchSizes();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateSizeList() async {
    productSizes.value = await fetchSizes();
  }

  Future<List<ProductSize>> fetchSizes() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        SizesModel sizesModel = SizesModel.fromJson(responseData);
        return sizesModel.data?.sizes ?? [];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<void> deleteSize(int sizeID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize + '/$sizeID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateSizeList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createSize({required String sizeName}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": sizeName,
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

  Future<bool> editSize({required int sizeID, required String newSize}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl + _apiConf.productSize + '/$sizeID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newSize,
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

class ProductSizesRepoSingleton {
  static _ProductSizesRepository? _instance;

  static _ProductSizesRepository get instance =>
      _instance ??= _ProductSizesRepository();

  static void clearInstance() => _instance = null;
}
