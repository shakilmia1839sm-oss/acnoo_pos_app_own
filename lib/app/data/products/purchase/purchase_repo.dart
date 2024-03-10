import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../products/transactionable_product_model.dart';
import 'purchase_list_model.dart';

class _PurchaseRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  List<TransactionableProduct> items = <TransactionableProduct>[];
  PurchaseListModel? purchaseList;

  var purchaseLists = <PurchaseData>[].obs;

  //Handle converting image to base64 string
  Future<String> _imageToBase64(File image) async {
    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    String fileExtension = path.extension(image.path).split('.').join();
    return "data:image/$fileExtension;base64," + base64Image;
  }

  Future<bool> getPurchaseData() async {
    bool loadingComplete = true;
    if (purchaseList == null) {
      loadingComplete = false;
      purchaseList = await _fetchPurchaseList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePurchaseList() async {
    purchaseList = await _fetchPurchaseList();
  }

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  dio.Dio dioClient = dio.Dio();

  Future<Map<String, dynamic>?> addPurchase({
    required String invoiceNumber,
    required int partyID,
    required int userID,
    int? warehouseID,
    required String purchaseDate,
    String? dueDate,
    required List<TransactionableProduct> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    required num paidAmount,
    required num dueAmount,
    required num grandTotalAmount,
    int? isAdjustment,

    //Payment Info
    required int paymentTypeID,

    //Bank Payment
    //TODO:Add Bank Payment Later
    String? note,
    File? image,
  }) async {
    String _token = await _getJWT();
    String? _imageBase64 = image != null ? await _imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _newItems = List.generate(items.length, (index) {
      final item = items[index];
      List<Map<String, dynamic>> _newVariation = [];
      if (item.variation != null && item.variation!.isNotEmpty) {
        for (var _v in item.variation!) {
          print(_v.quantity);
          _newVariation.add({
            'color_id': _v.color?.id,
            'size_id': _v.size?.id,
            'weight_id': _v.weight?.id,
            'capacity_id': _v.capacity?.id,
            'type_id': _v.type?.id,
            'serial_no':
                item.productType == TransactionableProductType.VARIATION
                    ? item.selectedSerialNo
                    : [],
            "quantity": item.productType == TransactionableProductType.VARIATION
                ? item.quantity
                : null,
          });
        }
      }

      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "wholesale_price": item.wholesalePrice,
        "dealer_price": item.dealerPrice,
        "warehouse_id": item.warehouseId,
        "serial_no": item.productType == TransactionableProductType.VARIATION
            ? []
            : (item.selectedSerialNo ?? []),
        "variation": _newVariation,
      };
    });

    final newPurchase = {
      "invoice": invoiceNumber,
      "party_id": partyID,
      "user_id": userID,
      "warehouse_id": warehouseID,
      "payment_type_id": paymentTypeID,
      "purchase_date": purchaseDate,
      "due_date": dueDate,
      "items": _newItems,
      "total_amount": totalAmount,
      "discount": discountAmount,
      "discount_percent": discountInPercent,
      // "vat_amount": vatAmount,
      "vat": vatAmount,
      "vat_percent": vatInPercent,
      "grand_total": grandTotalAmount,
      "paid_amount": paidAmount,
      "due_amount": dueAmount,
      "is_adjustment": isAdjustment,
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(newPurchase));
    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.purchase,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        data: newPurchase,
      );
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updatePurchase({
    required int purchaseID,
    required String invoiceNumber,
    required int partyID,
    required int userID,
    int? warehouseID,
    required String purchaseDate,
    String? dueDate,
    required List<TransactionableProduct> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    required num paidAmount,
    required num dueAmount,
    required num grandTotalAmount,
    int? isAdjustment,

    //Payment Info
    required int paymentTypeID,

    //Bank Payment
    //TODO:Add Bank Payment Later
    String? note,
    File? image,
  }) async {
    String _token = await _getJWT();
    String? _imageBase64 = image != null ? await _imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> _newItems = List.generate(items.length, (index) {
      final item = items[index];
      List<Map<String, dynamic>> _newVariation = [];
      if (item.variation != null && item.variation!.isNotEmpty) {
        for (var _v in item.variation!) {
          print(_v.quantity);
          _newVariation.add({
            'color_id': _v.color?.id,
            'size_id': _v.size?.id,
            'weight_id': _v.weight?.id,
            'capacity_id': _v.capacity?.id,
            'type_id': _v.type?.id,
            'serial_no':
                item.productType == TransactionableProductType.VARIATION
                    ? item.selectedSerialNo
                    : [],
            "quantity": item.productType == TransactionableProductType.VARIATION
                ? item.quantity
                : null,
          });
        }
      }

      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "wholesale_price": item.wholesalePrice,
        "dealer_price": item.dealerPrice,
        "warehouse_id": item.warehouseId,
        "serial_no": item.productType == TransactionableProductType.VARIATION
            ? []
            : (item.selectedSerialNo ?? []),
        "variation": _newVariation,
      };
    });

    final newPurchase = {
      "invoice": invoiceNumber,
      "party_id": partyID,
      "user_id": userID,
      "warehouse_id": warehouseID,
      "payment_type_id": paymentTypeID,
      "purchase_date": purchaseDate,
      "due_date": dueDate,
      "items": _newItems,
      "total_amount": totalAmount,
      "discount": discountAmount,
      "discount_percent": discountInPercent,
      // "vat_amount": vatAmount,
      "vat": vatAmount,
      "vat_percent": vatInPercent,
      "grand_total": grandTotalAmount,
      "paid_amount": paidAmount,
      "due_amount": dueAmount,
      "is_adjustment": isAdjustment,
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(newPurchase));
    try {
      dio.Response response = await dioClient.patch(
        _apiConf.baseUrl + _apiConf.purchase + '/$purchaseID',
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        data: newPurchase,
      );
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> searchPurchaseList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    bool _loading = true;

    var _data = await _fetchPurchaseList(
      fromDate: fromDate,
      toDate: toDate,
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<PurchaseListModel?> _fetchPurchaseList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    String token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
    };

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.purchase).replace(
      queryParameters: queryParam.map((key, value) {
        if (value != null) {
          return MapEntry(key, value);
        }
        return MapEntry("", "");
      }),
    );

    print(_uri);

    try {
      http.Response response = await http.get(
        _uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        PurchaseListModel purchaseListModel =
            PurchaseListModel.fromJson(jsonDecode(response.body));

        return purchaseListModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }

  Future<void> deletePurchase(int purchaseID) async {
    String token = await _getJWT();
    try {
      dio.Response response = await dioClient.delete(
        _apiConf.baseUrl + _apiConf.purchase + '/$purchaseID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updatePurchaseList();

      print(response.data);
    } catch (e) {
      print(e);
    }
  }
}

class PurchaseRepoSingleton {
  static _PurchaseRepository? _instance;
  static _PurchaseRepository get instance =>
      _instance ??= _PurchaseRepository();
  static void clearInstance() => _instance = null;
}
