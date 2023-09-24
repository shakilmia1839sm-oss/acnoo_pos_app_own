import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import 'products_model.dart';

class _ProductRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<Product> productList = <Product>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  Future<void> updateProductList() async {
    productList = await fetchProducts();
  }

  Future<bool> getProductList() async {
    bool loadingComplete = true;
    if (productList.isEmpty) {
      loadingComplete = false;
      productList = await fetchProducts();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<Product>> fetchProducts() async {
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.productList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        ProductsModel productsModel = ProductsModel.fromJson(responseData);
        return productsModel.data.products;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }

  Future<void> addProduct() async {}
}

class ProductRepoSingleton {
  static _ProductRepository? _instance;
  static _ProductRepository get instance => _instance ??= _ProductRepository();
  static void clearInstance() => _instance = null;
}
