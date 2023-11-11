import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:path/path.dart' as path;

import 'package:get_storage/get_storage.dart';

import '../../../../services/api_services/api_const.dart';
import 'purchase_list_model.dart';
import 'add_purchase_model.dart';
import 'package:dio/dio.dart' as dio;

class _PurchaseRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<PurchaseItem> items = <PurchaseItem>[];
  PurchaseListModel? purchaseList;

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
      purchaseList = await fetchPurchaseList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePurchaseList() async {
    purchaseList = await fetchPurchaseList();
  }

  Future<String> _getJWT() async => await _box.read('jwt');

  dio.Dio dioClient = dio.Dio();

  Future<Map<String, dynamic>?> addPurchase({
    required int partyID,
    required int userID,
    int? warehouseID,
    required String purchaseDate,
    String? dueDate,
    required List<PurchaseItem> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    required num paidAmount,
    required num dueAmount,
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
      num? _totalPrice = (num.tryParse(item.salePrice) ?? 0) *
          (num.tryParse(item.quantity) ?? 0);
      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": "$_totalPrice",
        "serial_no": item.serialNo ?? [],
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
      "items": _newItems,
      "total_amount": totalAmount,
      "discount": discountAmount,
      "discount_percent": discountInPercent,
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
    required int partyID,
    required int userID,
    int? warehouseID,
    required String purchaseDate,
    String? dueDate,
    required List<PurchaseItem> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    required num paidAmount,
    required num dueAmount,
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
      num? _totalPrice = (num.tryParse(item.salePrice) ?? 0) *
          (num.tryParse(item.quantity) ?? 0);
      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": "$_totalPrice",
        "serial_no": item.serialNo ?? [],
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
      "items": _newItems,
      "total_amount": totalAmount,
      "discount": discountAmount,
      "discount_percent": discountInPercent,
      "paid_amount": paidAmount,
      "due_amount": dueAmount,
      "is_adjustment": isAdjustment,
      "note": note,
      "image": _imageBase64,
    };

    log(jsonEncode(newPurchase));
    try {
      dio.Response response = await dioClient.patch(
        _apiConf.baseUrl + _apiConf.purchase + "/$purchaseID",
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
        print(response.data);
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
