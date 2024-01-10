import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'products_model.dart';

class _ProductRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  final dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 20),
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      compact: false,
    ));
  final Duration _defaultTimeOut = Duration(seconds: 20);

  List<Product> productList = <Product>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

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
      ).timeout(
        Duration(seconds: 20),
        onTimeout: () => http.Response('Connection timeout', 408),
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        ProductsModel productsModel = ProductsModel.fromJson(responseData);
        return productsModel.data?.products?.data ?? [];
      } else {
        return [];
      }
    } catch (e) {
      print(e.runtimeType);
      throw Exception("Error fetching products: $e");
    }
  }

  Future<Map<String, dynamic>?> addProduct({
    required String productName,
    required String productCategoryID,
    String? brandID,
    String? pModelID,
    String? unitID,
    String? warehouseID,
    List<String>? serialNo,
    String? skuCode,
    String? quantity,
    String? freeQuantity,
    String? lowQuantity,
    String? purchasePrice,
    String? salePrice,
    String? dealerPrice,
    String? wholesalePrice,
    String? discountType,
    String? discount,
    String? discountInPercent,
    String? productType = "Standard",
    String? warrantyID,
    String? manufacturer,
    String? manufacturingDate,
    String? expireDate,
    List<CustomVariation>? variations,
    List<File?>? images,
    String? description,
  }) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap({
      "name": productName,
      "product_category_id": productCategoryID,
      "brand_id": brandID,
      "p_model_id": pModelID,
      "unit_id": unitID,
      "warehouse_id": warehouseID,
      "sku_code": skuCode,
      "quantity": quantity,
      if (serialNo != null) "serial_no[]": serialNo,
      "free_quantity": freeQuantity,
      "low_quantity": lowQuantity,
      "purchase_price": purchasePrice,
      "sale_price": salePrice,
      "dealer_price": dealerPrice,
      "wholesale_price": wholesalePrice,
      "discount_type": discountType,
      "discount": discount,
      "discount_percent": discountInPercent,
      "warranty_id": warrantyID,
      "manufacturer": manufacturer,
      "manufacturer_date": manufacturingDate,
      "expire_date": expireDate,
      "description": description,
    });

    //Product Image fields
    if (images != null && images.isNotEmpty) {
      for (int i = 0; i < images.length; i++) {
        File? image = images[i];
        if (image != null) {
          _formData.files.add(MapEntry(
            "image[]",
            await dio.MultipartFile.fromFile(image.path),
          ));
        }
      }
    }

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.productList,
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode ?? -1,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> editProduct({
    required num productID,
    required String productName,
    required String productCategoryID,
    String? brandID,
    String? pModelID,
    String? unitID,
    String? warehouseID,
    List<String>? serialNo,
    String? skuCode,
    String? quantity,
    String? freeQuantity,
    String? lowQuantity,
    String? purchasePrice,
    String? salePrice,
    String? dealerPrice,
    String? wholesalePrice,
    String? discountType,
    String? discount,
    String? productType = "Standard",
    String? warrantyID,
    String? manufacturer,
    String? manufacturingDate,
    String? expireDate,
    List<CustomVariation>? variations,
    List<String>? oldImages,
    List<File?>? images,
    String? description,
  }) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap({
      "_method": "PUT",
      "name": productName,
      "product_category_id": productCategoryID,
      "brand_id": brandID,
      "p_model_id": pModelID,
      "unit_id": unitID,
      "warehouse_id": warehouseID,
      "sku_code": skuCode,
      "quantity": quantity,
      if (serialNo != null) "serial_no[]": serialNo,
      "free_quantity": freeQuantity,
      "low_quantity": lowQuantity,
      "purchase_price": purchasePrice,
      "sale_price": salePrice,
      "dealer_price": dealerPrice,
      "wholesale_price": wholesalePrice,
      "discount_type": discountType,
      "discount": discount,
      "warranty_id": warrantyID,
      "manufacturer": manufacturer,
      "manufacturer_date": manufacturingDate,
      "expire_date": expireDate,
      "description": description,
      if (oldImages != null) "image_old[]": oldImages,
    });

    //Product Image fields
    if (images != null && images.isNotEmpty) {
      for (int i = 0; i < images.length; i++) {
        File? image = images[i];
        if (image != null) {
          _formData.files.add(
            MapEntry("image[]", await dio.MultipartFile.fromFile(image.path)),
          );
        }
      }
    }

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.baseUrl + _apiConf.productList + "/$productID",
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        ),
        data: _formData,
      )
          .timeout(
        _defaultTimeOut,
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode ?? -1,
        "message": e.response?.data,
      };
    }
  }

  Future<void> deleteProduct(num productID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.productList + '/$productID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateProductList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }
}

class ProductRepoSingleton {
  static _ProductRepository? _instance;
  static _ProductRepository get instance => _instance ??= _ProductRepository();
  static void clearInstance() => _instance = null;
}
