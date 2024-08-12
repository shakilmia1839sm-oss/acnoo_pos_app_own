import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'categories_model.dart';

class _CategoriesRepo {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<ProductCategory> categories = <ProductCategory>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<void> updateCategoryList() async {
    categories = await fetchCategories();
  }

  Future<bool> getCategoryList() async {
    bool loadingComplete = true;
    if (categories.isEmpty) {
      loadingComplete = false;
      categories = await fetchCategories();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<ProductCategory>> fetchCategories() async {
    var box = Hive.box(_apiConf.localBaseUrl);
    String cacheKey = _apiConf.categorylist;
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.categorylist),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        await box.put(cacheKey, jsonDecode(response.body));
        var responseData = jsonDecode(response.body);
        CategoriesModel categoriesModel =
            CategoriesModel.fromJson(responseData);
        return categoriesModel.data.productCategories;
      } else {
        return [];
      }
    } catch (e) {
      if (box.containsKey(cacheKey)) {
        final _data = await box.get(cacheKey);
        var parsedData = CategoriesModel.fromJson(jsonDecode(jsonEncode(_data)));
        return parsedData.data.productCategories;
      } else{
        return [];
      }
    }
  }

  Future<Map<String, dynamic>?> deleteCategory(int categoryID) async {
    try {
      http.Response _response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.categorylist + '/$categoryID'),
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

  Future<bool> createCategory({required String categoryName}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.categorylist),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": categoryName,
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

  Future<bool> editCategory(
      {required int categoryID, required String newValue}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl + _apiConf.categorylist + '/$categoryID'),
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

class ProductCategoriesRepoSingleton {
  static _CategoriesRepo? _instance;
  static _CategoriesRepo get instance => _instance ??= _CategoriesRepo();
  static void clearInstance() => _instance = null;
}
