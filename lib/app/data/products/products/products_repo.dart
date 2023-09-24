import 'dart:convert';
import 'dart:io';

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
        return productsModel.data!.products!;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }

  Future<Map<String, dynamic>?> addProduct({
    required int product_category_id,
    required int brand_id,
    required int p_model_id,
    required int unit_id,
    required int warehouse_id,
    required String name,
    required List<String> serial_no,
    required String sku_code,
    required int quantity,
    required int low_quantity,
    required double purchase_price,
    required double sale_price,
    required double dealer_price,
    required double wholesale_price,
    required String date,
    required String discount_type,
    required double discount,
    required String warranty,
    required String manufacturer,
    required String capacity,
    List<File?>? images,
  }) async {
    String token = await _getJWT();

    http.MultipartRequest request = http.MultipartRequest(
      "POST",
      Uri.parse(_apiConf.baseUrl + _apiConf.productList),
    );

    //Add Fields to request
    request.fields["product_category_id"] = "$product_category_id";
    request.fields["brand_id"] = "$brand_id";
    request.fields["p_model_id"] = "$p_model_id";
    request.fields["unit_id"] = "$unit_id";
    request.fields["warehouse_id"] = "$warehouse_id";
    request.fields["name"] = "$name";
    request.fields["serial_no"] = serial_no.join(',');
    request.fields["sku_code"] = "$sku_code";
    request.fields["quantity"] = "$quantity";
    request.fields["low_quantity"] = "$low_quantity";
    request.fields["purchase_price"] = "$purchase_price";
    request.fields["sale_price"] = "$sale_price";
    request.fields["dealer_price"] = "$dealer_price";
    request.fields["wholesale_price"] = "$wholesale_price";
    request.fields["date"] = "$date";
    request.fields["discount_type"] = "$discount_type";
    request.fields["discount"] = "$discount";
    request.fields["warranty"] = "$warranty";
    request.fields["manufacturer"] = "$manufacturer";
    request.fields["capacity"] = "$capacity";

    if (images != null && images.isNotEmpty) {
      for (int i = 0; i < images.length; i++) {
        File image = images[i]!;
        http.MultipartFile productImages = await http.MultipartFile.fromPath(
          'image[]',
          File(image.path).path,
        );

        // Add the MultipartFile to the request
        request.files.add(productImages);
      }
    }

    // Set authorization header
    request.headers.addAll(
      {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    try {
      var response = await http.Response.fromStream(await request.send());

      return {
        "statusCode": response.statusCode,
        "message": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
      };
    }
  }
}

class ProductRepoSingleton {
  static _ProductRepository? _instance;
  static _ProductRepository get instance => _instance ??= _ProductRepository();
  static void clearInstance() => _instance = null;
}
