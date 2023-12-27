import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'colors_model.dart';

class _ProductColorsRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  var productColor = <ProductColor>[].obs;

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<bool> getColorList() async {
    bool loadingComplete = true;
    if (productColor.isEmpty) {
      loadingComplete = false;
      productColor.value = await fetchColors();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateColorList() async {
    fetchColors().then((value) {
      productColor.clear();
      productColor.value = value;
    });

  }

  Future<List<ProductColor>> fetchColors() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.productColor),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        ColorsModel colorModel = ColorsModel.fromJson(responseData);
        return colorModel.data.colors;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<void> deleteColor(int colorID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.productColor + '/$colorID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateColorList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createColor({
    required String colorName,
    String? hexCode,
  }) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.productColor),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": colorName,
          "hex_code": hexCode,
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

  Future<bool> editColor(
      {required int colorID,
      required String newColor,
      String? newHexCode}) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(_apiConf.baseUrl + _apiConf.productColor + '/$colorID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newColor,
          "hex_code": newHexCode,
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

class ProductColorRepoSingleton {
  static _ProductColorsRepository? _instance;

  static _ProductColorsRepository get instance =>
      _instance ??= _ProductColorsRepository();

  static void clearInstance() => _instance = null;
}
