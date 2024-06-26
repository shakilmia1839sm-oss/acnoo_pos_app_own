import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:electronics_pos/app/data/products/products/single_product_by_code_model.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'product_search_list_model.dart' as pslm;
import 'products_model.dart';

class _ProductRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  final dio.Dio _dioClient = dio.Dio(
    dio.BaseOptions(
      sendTimeout: Duration(seconds: 20),
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    ),
  )..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: false,
      ),
    );
  final _cancelToken = dio.CancelToken();
  final Duration _defaultTimeOut = Duration(seconds: 20);

  List<Product> productList = <Product>[];

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  Future<void> updateProductList() async {
    productList = await _fetchProducts().then(
      (value) => productList = value?.data?.products?.data ?? [],
    );
  }

  Future<bool> getProductList() async {
    bool loadingComplete = true;
    if (productList.isEmpty) {
      loadingComplete = false;
      await _fetchProducts().then(
        (value) => productList = value?.data?.products?.data ?? [],
      );
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<List<pslm.Product>?> searchProductList({
    String? searchQuery,
    String? nextPage,
    int perPage = 5,
    int? warehouseId,
    String? filter,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.baseUrl + _apiConf.productListSearch,
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer ${_getJWT()}',
          },
        ),
        queryParameters: {
          "per_page": perPage,
          "warehouse_id": warehouseId,
          "search": searchQuery,
          "filter": filter,
        },
      );
      if (_response.statusCode == 200) {
        final _model = pslm.ProductSearchListModel.fromJson(_response.data);
        return _model.data?.products;
      }
    } on dio.DioException catch (e) {
      print(e.error.toString());
      return null;
    }
    return null;
  }

  ProductsModel? productsModel;
  Future<ProductsModel?> _fetchProducts({
    String? searchQuery,
    String? nextPage,
    String? perPage,
  }) async {
    String token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "search": searchQuery,
      "page": nextPage,
      "per_page": 2500.toString(), //perPage,
    };

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.productList).replace(
      queryParameters: queryParam.map((key, value) {
        if (value != null) {
          return MapEntry(key, value);
        }
        return MapEntry("", "");
      }),
    );

    try {
      http.Response response = await http.get(
        _uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        productsModel = ProductsModel.fromJson(jsonDecode(response.body));

        return productsModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }


  Future<SingleProductbyCodeModel?> fetchSingleProduct({
    String? code,
  }) async {
    String token = await _getJWT();

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.productByCode+'?code=$code');

    try {
      http.Response response = await http.get(
        _uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        var productModel = SingleProductbyCodeModel.fromJson(jsonDecode(response.body));

        return productModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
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
    List<String>? freeSerialNo,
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
    ProductType? productType = ProductType.Standard,
    String? warrantyID,
    String? manufacturer,
    String? manufacturingDate,
    String? expireDate,
    List<CustomVariation?>? variations,
    List<File?>? images,
    String? description,
  }) async {
    String _token = await _getJWT();

    dio.FormData _formData = dio.FormData.fromMap({
      "product_category_id": productCategoryID,
      "brand_id": brandID,
      "p_model_id": pModelID,
      "unit_id": unitID,
      "warehouse_id": warehouseID,
      "name": productName,
      if (productType == ProductType.Standard)
        if (serialNo == null || serialNo.isEmpty)
          "serial_no[]": []
        else
          for (int i = 0; i < serialNo.length; i++)
            "serial_no[$i]": serialNo[i],
      if (freeSerialNo == null || freeSerialNo.isEmpty)
        "free_serial_no[]": []
      else
        for (int j = 0; j < freeSerialNo.length; j++)
          "free_serial_no[$j]": freeSerialNo[j],
      "sku_code": skuCode,
      "quantity": quantity,
      "free_quantity": freeQuantity,
      "low_quantity": lowQuantity,
      "purchase_price": purchasePrice,
      "sale_price": salePrice,
      "dealer_price": dealerPrice,
      "wholesale_price": wholesalePrice,
      "discount_type": discountType,
      "discount": discount,
      "product_type": productType?.name,
      "warranty_id": warrantyID,
      "manufacturer": manufacturer,
      "expire_date": expireDate,
      "manufacturer_date": manufacturingDate,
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
    // Variation Fields
    if (productType == ProductType.Variation &&
        (variations != null && variations.isNotEmpty)) {
      List<MapEntry<String, String>> _variationEntries = [];

      for (int i = 0; i < variations.length; i++) {
        var _vari = variations[i];

        bool _hasSerialNumbers =
            _vari?.serialNo != null && _vari!.serialNo!.isNotEmpty;
        bool _hasFreeSerial =
            _vari?.freeSerialNo != null && _vari!.freeSerialNo!.isNotEmpty;

        _variationEntries.addAll([
          MapEntry(
            "variation[$i][warehouse_id]",
            '${_vari?.warehouse?.id ?? ''}',
          ),
          MapEntry("variation[$i][color_id]", '${_vari?.color?.id ?? ''}'),
          MapEntry("variation[$i][size_id]", '${_vari?.size?.id ?? ''}'),
          MapEntry("variation[$i][weight_id]", '${_vari?.weight?.id ?? ''}'),
          MapEntry(
            "variation[$i][capacity_id]",
            '${_vari?.capacity?.id ?? ''}',
          ),
          MapEntry("variation[$i][type_id]", '${_vari?.type?.id ?? ''}'),
          MapEntry("variation[$i][quantity]", '${_vari?.quantity ?? ''}'),
          MapEntry(
            "variation[$i][free_quantity]",
            "${_vari?.freeQuantity ?? ''}",
          ),
          MapEntry(
            "variation[$i][low_quantity]",
            "${_vari?.lowQuantity ?? ''}",
          ),
          if (!_hasSerialNumbers)
            MapEntry('variation[$i][serial_no][]', '')
          else
            ..._vari.serialNo!.asMap().entries.map(
                  (sl) =>
                      MapEntry('variation[$i][serial_no][${sl.key}]', sl.value),
                ),
          if (!_hasFreeSerial)
            MapEntry('variation[$i][free_serial_no][]', '')
          else
            ..._vari.freeSerialNo!.asMap().entries.map((fSl) => MapEntry(
                  'variation[$i][free_serial_no][${fSl.key}]',
                  fSl.value,
                )),
          MapEntry(
              "variation[$i][purchase_price]", "${_vari?.purchasePrice ?? ''}"),
          MapEntry("variation[$i][sale_price]", "${_vari?.salePrice ?? ''}"),
          MapEntry(
            "variation[$i][wholesale_price]",
            "${_vari?.wholesalePrice ?? ''}",
          ),
          MapEntry(
            "variation[$i][dealer_price]",
            "${_vari?.dealerPrice ?? ''}",
          ),
          MapEntry(
            "variation[$i][discount_type]",
            "${_vari?.discountType ?? ''}",
          ),
          MapEntry("variation[$i][discount]", "${_vari?.discount ?? '0'}"),
        ]);
      }

      _formData.fields.addAll(_variationEntries);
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
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );
          _cancelToken.cancel(_reason);
          throw _reason;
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
    List<String>? freeSerialNo,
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
    ProductType? productType = ProductType.Standard,
    String? warrantyID,
    String? manufacturer,
    String? manufacturingDate,
    String? expireDate,
    List<CustomVariation?>? variations,
    List<String>? oldImages,
    List<File?>? images,
    String? description,
  }) async {
    String _token = await _getJWT();
    dio.FormData _formData = dio.FormData.fromMap({
      "_method": "PUT",
      "product_category_id": productCategoryID,
      "brand_id": brandID,
      "p_model_id": pModelID,
      "unit_id": unitID,
      "warehouse_id": warehouseID,
      "name": productName,
      if (productType == ProductType.Standard)
        if (serialNo == null || serialNo.isEmpty)
          "serial_no[]": []
        else
          for (int i = 0; i < serialNo.length; i++)
            "serial_no[$i]": serialNo[i],
      if (freeSerialNo == null || freeSerialNo.isEmpty)
        "free_serial_no[]": []
      else
        for (int j = 0; j < freeSerialNo.length; j++)
          "free_serial_no[$j]": freeSerialNo[j],
      "sku_code": skuCode,
      "quantity": quantity,
      "free_quantity": freeQuantity,
      "low_quantity": lowQuantity,
      "purchase_price": purchasePrice,
      "sale_price": salePrice,
      "dealer_price": dealerPrice,
      "wholesale_price": wholesalePrice,
      "discount_type": discountType,
      "discount": discount,
      "product_type": productType?.name,
      "warranty_id": warrantyID,
      "manufacturer": manufacturer,
      "expire_date": expireDate,
      "manufacturer_date": manufacturingDate,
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

    // Variation Fields
    if (productType == ProductType.Variation &&
        (variations != null && variations.isNotEmpty)) {
      List<MapEntry<String, String>> _variationEntries = [];

      for (int i = 0; i < variations.length; i++) {
        var _vari = variations[i];

        bool _hasSerialNumbers =
            _vari?.serialNo != null && _vari!.serialNo!.isNotEmpty;
        bool _hasFreeSerial =
            _vari?.freeSerialNo != null && _vari!.freeSerialNo!.isNotEmpty;

        _variationEntries.addAll([
          MapEntry(
            "variation[$i][warehouse_id]",
            '${_vari?.warehouse?.id ?? ''}',
          ),
          MapEntry("variation[$i][color_id]", '${_vari?.color?.id ?? ''}'),
          MapEntry("variation[$i][size_id]", '${_vari?.size?.id ?? ''}'),
          MapEntry("variation[$i][weight_id]", '${_vari?.weight?.id ?? ''}'),
          MapEntry(
            "variation[$i][capacity_id]",
            '${_vari?.capacity?.id ?? ''}',
          ),
          MapEntry("variation[$i][type_id]", '${_vari?.type?.id ?? ''}'),
          MapEntry("variation[$i][quantity]", '${_vari?.quantity ?? ''}'),
          MapEntry(
            "variation[$i][free_quantity]",
            "${_vari?.freeQuantity ?? ''}",
          ),
          MapEntry(
            "variation[$i][low_quantity]",
            "${_vari?.lowQuantity ?? ''}",
          ),
          if (!_hasSerialNumbers)
            MapEntry('variation[$i][serial_no][]', '')
          else
            ..._vari.serialNo!.asMap().entries.map(
                  (sl) =>
                      MapEntry('variation[$i][serial_no][${sl.key}]', sl.value),
                ),
          if (!_hasFreeSerial)
            MapEntry('variation[$i][free_serial_no][]', '')
          else
            ..._vari.freeSerialNo!.asMap().entries.map((fSl) => MapEntry(
                  'variation[$i][free_serial_no][${fSl.key}]',
                  fSl.value,
                )),
          MapEntry(
              "variation[$i][purchase_price]", "${_vari?.purchasePrice ?? ''}"),
          MapEntry("variation[$i][sale_price]", "${_vari?.salePrice ?? ''}"),
          MapEntry(
            "variation[$i][wholesale_price]",
            "${_vari?.wholesalePrice ?? ''}",
          ),
          MapEntry(
            "variation[$i][dealer_price]",
            "${_vari?.dealerPrice ?? ''}",
          ),
          MapEntry(
            "variation[$i][discount_type]",
            "${_vari?.discountType ?? ''}",
          ),
          MapEntry("variation[$i][discount]", "${_vari?.discount ?? ''}"),
        ]);
      }

      _formData.fields.addAll(_variationEntries);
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
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );
          _cancelToken.cancel(_reason);
          throw _reason;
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

  Future<Map<String, dynamic>?> deleteProduct(int productID) async {
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.baseUrl + _apiConf.productList + '/$productID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer ${_getJWT()}',
          },
        ),
      );

      return {
        "statusCode": _response.statusCode,
        // "message": _response.data?['message'],
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode ?? -1,
        "message": e.response?.data?['message']?['message'],
      };
    }
  }
}

class ProductRepoSingleton {
  static _ProductRepository? _instance;
  static _ProductRepository get instance => _instance ??= _ProductRepository();
  static void clearInstance() => _instance = null;
}
