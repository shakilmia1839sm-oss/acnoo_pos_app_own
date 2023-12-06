import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'product_brand_model_model.dart';

class _ProductBrandModelRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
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
        Uri.parse(_apiConf.baseUrl + _apiConf.productBrandModel),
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
        Uri.parse(_apiConf.baseUrl +
            _apiConf.productBrandModel +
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

  Future<Map<String, dynamic>?> createProductBrandModel({
    required int brandID,
    required String productBrandModelName,
  }) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.productBrandModel),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "brand_id": "$brandID",
          "name": productBrandModelName,
        },
      );

      return {
        'statusCode': response.statusCode,
        'data': response.body,
      };
    } on http.ClientException catch (e) {
      return {
        'statusCode': -1,
        'data': e.message,
      };
    }
  }

  Future<Map<String, dynamic>?> editProductBrandModel({
    required int productBrandModelID,
    required int brandID,
    required String newValue,
  }) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl +
            _apiConf.productBrandModel +
            '/$productBrandModelID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "brand_id": "$brandID",
          "name": newValue,
        },
      );
      return {
        'statusCode': response.statusCode,
        'data': response.body,
      };
    } on http.ClientException catch (e) {
      return {
        'statusCode': -1,
        'data': e.message,
      };
    }
  }
}

class ProductBrandModelRepositorySingleton {
  static _ProductBrandModelRepository? _instance;

  static _ProductBrandModelRepository get instance =>
      _instance ??= _ProductBrandModelRepository();

  static void clearInstance() => _instance = null;
}
