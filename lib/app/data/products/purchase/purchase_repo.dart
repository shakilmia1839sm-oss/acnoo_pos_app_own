import 'dart:convert';

import 'package:electronics_pos/app/data/products/purchase/purchase_list_model.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../services/api_services/api_const.dart';
import 'add_purchase_model.dart';
import 'package:dio/dio.dart' as dio;

class _PurchaseRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<PurchaseItem> items = <PurchaseItem>[];
  PurchaseListModel? purchaseList;

  Future<bool> getPurchaseData() async {
    bool loadingComplete = true;
    if (purchaseList == null) {
      loadingComplete = false;
      purchaseList = await fetchPurchaseList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<String> _getJWT() async => await _box.read('jwt');

  dio.Dio dioClient = dio.Dio();
  Future<Map<String, dynamic>?> addPurchase({
    required int partyID,
    required int userID,
    int? warehouseID,
    required List<PurchaseItem> items,
    required int paymentTypeID,
    required String purchaseDate,
    required String dueDate,
    required int totalAmount,
    required int paidAmount,
    int? dueAmount,
  }) async {
    String token = await _getJWT();
    List<Map<String, dynamic>> newItems = List.generate(items.length, (index) {
      final item = items[index];
      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "wholesale_price": item.wholesalePrice,
        "dealer_price": item.dealerPrice,
        "serial_no": item.serialNo,
        "variation": item.variation ?? [],
      };
    });

    final newPurchase = {
      "party_id": partyID,
      "user_id": userID,
      "warehouse_id": warehouseID,
      "payment_type_id": paymentTypeID,
      "purchase_date": purchaseDate,
      "due_date": dueDate,
      "items": newItems,
      "total_amount": totalAmount,
      "paid_amount": paidAmount,
      "due_amount": dueAmount ?? 0,
      "is_adjustment": 1,
    };
    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.purchase,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: jsonEncode(newPurchase),
      );
      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": jsonEncode(response.data),
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": -1,
        "message": e.response?.data['message'],
      };
    }
  }

  Future<PurchaseListModel?> fetchPurchaseList() async {
    String token = await _getJWT();
    try {
      dio.Response response = await dioClient.get(
        _apiConf.baseUrl + _apiConf.purchase,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        PurchaseListModel purchaseListModel =
            PurchaseListModel.fromJson(response.data);
        return purchaseListModel;
      } else {
        return null;
      }
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }
}

class PurchaseRepoSingleton {
  static _PurchaseRepository? _instance;
  static _PurchaseRepository get instance =>
      _instance ??= _PurchaseRepository();
  static void clearInstance() => _instance = null;
}
