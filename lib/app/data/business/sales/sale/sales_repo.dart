import 'dart:convert';
import 'dart:developer';

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;

import '../../../../../services/api_services/api_const.dart';
import '../../../products/purchase/add_purchase_model.dart';
import '../installment_days/days_model.dart' as daysModel;
import 'sales_list_model.dart';

class _SalesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<PurchaseItem> items = <PurchaseItem>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  SalesListModel? salesList;
  dio.Dio dioClient = dio.Dio();

  Future<bool> getSalesData() async {
    bool loadingComplete = true;
    if (salesList == null) {
      loadingComplete = false;
      salesList = await _fetchSalesList();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateSalesList() async {
    salesList = await _fetchSalesList();
  }

  Future<SalesListModel?> _fetchSalesList() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.sale),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      if (response.statusCode == 200) {
        SalesListModel salesListModel =
            SalesListModel.fromJson(jsonDecode(response.body));

        return salesListModel;
      } else {
        return null;
      }
    } on http.ClientException catch (e) {
      print(e);
      return null;
    }
  }

  //Handle converting image to base64 string
  Future<String> imageToBase64(File image) async {
    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    String fileExtension = path.extension(image.path).split('.').join();
    return "data:image/$fileExtension;base64," + base64Image;
  }

  Future<Map<String, dynamic>?> addSale({
    required String saleMode,
    int? partyID,
    String? buyerName,
    String? buyerPhoneNumber,
    required int userID,
    int? warehouseID,
    required String saleDate,
    required List<PurchaseItem> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    required num grandTotal,
    required num paidAmount,
    required num dueAmount,
    required int paymentTypeID,
    num? payableDueAmount,
    int? duePaymentStatus,
    String? dueInstallmentDate,

    //Loan Payment
    num? interestRate,
    num? interestAmount,
    int? installmentTypeID,
    int? numberOfInstallment,
    num? installmentAmount,
    List<daysModel.Day>? daysID,

    //Bank Payment
    //TODO: Add Bank Info Later

    File? image,
    String? note,
  }) async {
    String token = await _getJWT();
    String? imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> newItems = List.generate(items.length, (index) {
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

    //Selected Loan Installment Days
    List<String>? _daysID = List.generate(
      daysID?.length ?? 0,
      (index) => daysID![index].id.toString(),
    );

    final Map<String, dynamic> newSale = {
      "credit_cash": saleMode,
      "party_id": "$partyID",
      "name": buyerName,
      "phone": buyerPhoneNumber,
      "user_id": "$userID",
      "warehouse_id": warehouseID == null ? null : "$warehouseID",
      "sale_date": "$saleDate",
      "items": newItems,
      "total_amount": "$totalAmount",
      "discount": "$discountAmount",
      "discount_percent": "$discountInPercent",
      "vat_amount": "$vatAmount",
      "vat_percent": "$vatInPercent",
      "grand_total": "$grandTotal",
      "paid_amount": "$paidAmount",
      "due_amount": "$dueAmount",
      "payment_type_id": "$paymentTypeID",

      //Loan Related Fields
      "interest_amount": "${interestAmount ?? 0}",
      "interest_rate": "${interestRate ?? 0}",
      "payable_due_amount": "${dueAmount + (interestAmount ?? 0)}",
      "installment_type_id": installmentTypeID,
      "installment_amount": "${installmentAmount ?? 0}",
      "num_installment": "${numberOfInstallment ?? 0}",
      "days_id": _daysID,
      "due_installment_date": "${dueInstallmentDate}",
      // "due_payment_status": 1, //1=duepayment,2=emi

      // "bank_id": 1,
      // "transactionid": "jlk5445",
      //"payment_account_card":"56564654",

      "note": note,
      "image": imageBase64
    };

    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.sale,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: newSale,
      );
      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      print(e.response?.data);
      return {
        "statusCode": -1,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updateSale({
    required int saleID,
    required String saleMode,
    int? partyID,
    String? buyerName,
    String? buyerPhoneNumber,
    required int userID,
    int? warehouseID,
    required String saleDate,
    required List<PurchaseItem> items,
    required num totalAmount,
    num? discountAmount,
    num? discountInPercent,
    num? vatAmount,
    num? vatInPercent,
    required num grandTotal,
    required num paidAmount,
    required num dueAmount,
    required int paymentTypeID,
    num? payableDueAmount,
    int? duePaymentStatus,
    String? dueInstallmentDate,

    //Loan Payment
    num? interestRate,
    num? interestAmount,
    int? installmentTypeID,
    int? numberOfInstallment,
    num? installmentAmount,
    List<daysModel.Day>? daysID,

    //Bank Payment
    //TODO: Add Bank Info Later

    File? image,
    String? note,
  }) async {
    String token = await _getJWT();
    String? imageBase64 = image != null ? await imageToBase64(image) : null;

    //Item Conversion
    List<Map<String, dynamic>> newItems = List.generate(items.length, (index) {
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

    //Selected Loan Installment Days
    List<String>? _daysID = List.generate(
      daysID?.length ?? 0,
      (index) => daysID![index].id.toString(),
    );

    final Map<String, dynamic> newSale = {
      "credit_cash": saleMode,
      "party_id": "$partyID",
      "name": buyerName,
      "phone": buyerPhoneNumber,
      "user_id": "$userID",
      "warehouse_id": warehouseID == null ? null : "$warehouseID",
      "sale_date": "$saleDate",
      "items": newItems,
      "total_amount": "$totalAmount",
      "discount": "$discountAmount",
      "discount_percent": "$discountInPercent",
      "vat_amount": "$vatAmount",
      "vat_percent": "$vatInPercent",
      "grand_total": "$grandTotal",
      "paid_amount": "$paidAmount",
      "due_amount": "$dueAmount",
      "payment_type_id": "$paymentTypeID",

      //Loan Related Fields
      "interest_amount": "${interestAmount ?? 0}",
      "interest_rate": "${interestRate ?? 0}",
      "payable_due_amount": "${dueAmount + (interestAmount ?? 0)}",
      "installment_type_id": installmentTypeID,
      "installment_amount": "${installmentAmount ?? 0}",
      "num_installment": "${numberOfInstallment ?? 0}",
      "days_id": _daysID,
      "due_installment_date": "${dueInstallmentDate}",
      // "due_payment_status": 1, //1=duepayment,2=emi

      // "bank_id": 1,
      // "transactionid": "jlk5445",
      //"payment_account_card":"56564654",

      "note": note,
      "image": imageBase64
    };

    log(jsonEncode(newSale));
    try {
      dio.Response response = await dioClient.put(
        _apiConf.baseUrl + _apiConf.sale + "/$saleID",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: newSale,
      );
      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      print(e.response?.data);
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }
  Future<Map<String, dynamic>?> updateSale({
    required int saleID,
    required String saleMode,
    int? partyID,
    String? buyerName,
    String? buyerPhoneNumber,
    required int userID,
    int? warehouseID,
    required String saleDate,
    required List<PurchaseItem> items,
    required num totalAmount,
    required num paidAmount,
    required num dueAmount,
    required int paymentTypeID,
    num? discount,
    num? discountInPercent,
    int? installmentTypeID,
    String? bankName,
    String? transactionID,
    String? paymentAccountCard,
    int? duePaymentStatus,
    String? dueInstallmentDate,
    int? numberOfInstallments,
    num? installmentAmount,
    // String? installmentStartDate,
    List<daysModel.Day>? daysID,
    String? note,
    File? image,
  }) async {
    String token = await _getJWT();
    String? imageBase64 = image != null ? await imageToBase64(image) : null;

    List<Map<String, dynamic>> newItems = List.generate(items.length, (index) {
      final item = items[index];
      return {
        "product_id": item.productId,
        "quantity": item.quantity,
        "free_quantity": item.freeQuantity,
        "purchase_price": item.purchasePrice,
        "sale_price": item.salePrice,
        "total_price": ((int.tryParse(item.salePrice) ?? 0) *
                (int.tryParse(item.quantity) ?? 0))
            .toString(),
        "serial_no": item.serialNo ?? [],
        "variation": item.variation ?? [],
      };
    });

    List<int?>? days = List.generate(
      daysID?.length ?? 0,
      (index) => daysID![index].id,
    );

    final newSales = {
      "credit_cash": saleMode,
      "party_id": partyID,
      "name": buyerName,
      "phone": buyerPhoneNumber,
      "user_id": userID.toString(),
      "warehouse_id": warehouseID,
      "sale_date": saleDate,
      "items": newItems,
      "total_amount": totalAmount.toString(),
      "discount": discount.toString(),
      "discount_percent": discountInPercent.toString(),
      "paid_amount": paidAmount.toString(),
      "due_amount": dueAmount.toString(),
      "payment_type_id": paymentTypeID.toString(),

      //Due Sales Related Fields
      "bank_name": bankName,
      "transactionid": transactionID,
      "payment_account_card": paymentAccountCard,

      //Loan Related Fields
      "installment_type_id": installmentTypeID,
      "due_payment_status": duePaymentStatus,
      "due_installment_date": dueInstallmentDate,
      "num_installment": (numberOfInstallments ?? 0).toString(),
      "installment_amount": (installmentAmount ?? 0).toString(),
      "days_id": days,
      "note": note,
      "image": imageBase64,
    };

    log(jsonEncode(newSales));

    try {
      dio.Response response = await dioClient.put(
        _apiConf.baseUrl + _apiConf.sale + "/$saleID",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: newSales,
      );

      print(response.statusCode);
      return {
        "statusCode": response.statusCode,
        "response": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "response": e.response?.data,
      };
    }
  }

  Future<void> deleteSales(int salesID) async {
    String token = await _getJWT();
    try {
      dio.Response response = await dioClient.delete(
        _apiConf.baseUrl + _apiConf.sale + '/$salesID',
        options: dio.Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      updateSalesList();

      print(response.data);
    } catch (e) {
      print(e);
    }
  }
}

class SalesRepoSingleton {
  static _SalesRepository? _instance;
  static _SalesRepository get instance => _instance ??= _SalesRepository();
  static void clearInstance() => _instance = null;
}
