import 'dart:convert';

import 'package:electronics_pos/app/data/products/sizes/sizes_model.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';

class _ProductSizesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<ProductSize> productSizes = <ProductSize>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  Future<bool> getSizeList() async {
    bool loadingComplete = true;
    if (productSizes.isEmpty) {
      loadingComplete = false;
      productSizes = await fetchSizes();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateSizeList() async {
    productSizes = await fetchSizes();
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
        return sizesModel.data.sizes;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }
}


class ProductSizesRepoSingleton {
  static _ProductSizesRepository? _instance;

  static _ProductSizesRepository get instance =>
      _instance ??= _ProductSizesRepository();

  static void clearInstance() => _instance = null;
}
