import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'product_brand_model_model.dart';

class _ProductBrandModelRepository {
  final GetStorage _box = GetStorage();
  final apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<BrandModel> productBrandModels = <BrandModel>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getProductBrandModelList() async {
    bool loadingComplete = true;
    if (productBrandModels.isEmpty) {
      loadingComplete = false;
      productBrandModels = await fetchProductBrandModels();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateProductBrandModelList() async {
    productBrandModels = await fetchProductBrandModels();
  }

  Future<List<BrandModel>> fetchProductBrandModels() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.productBrandModel),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        ProductBrandModel productBrandModelsModel =
            ProductBrandModel.fromJson(responseData);
        return productBrandModelsModel.data?.model ?? [];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching ProductBrandModels: $e");
    }
  }

  Future<void> deleteProductBrandModel(int productBrandModelID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(apiConf.baseUrl +
            apiConf.productBrandModel +
            '/$productBrandModelID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateProductBrandModelList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createProductBrandModel(
      {required String productBrandModelName}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.productBrandModel),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": productBrandModelName,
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

  Future<bool> editProductBrandModel(
      {required int productBrandModelID, required String newValue}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(apiConf.baseUrl +
            apiConf.productBrandModel +
            '/$productBrandModelID'),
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

class ProductBrandModelRepositorySingleton {
  static _ProductBrandModelRepository? _instance;

  static _ProductBrandModelRepository get instance =>
      _instance ??= _ProductBrandModelRepository();

  static void clearInstance() => _instance = null;
}
