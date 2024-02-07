import 'package:dio/dio.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/income_expense_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/loss_profit_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/purchase_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_overview_model.dart';
import 'package:electronics_pos/app/data/business/income%20expense/expense_list_model.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_list_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../services/storage_service/local_storage_service.dart';

import 'package:dio/dio.dart' as dio;

import '../../../../services/api_services/api_const.dart';

class IncomeRepository {
  //----------------Singleton Instance----------------//
  IncomeRepository._();
  static IncomeRepository? _instance;

  factory IncomeRepository.getInstance() {
    return _instance ??= IncomeRepository._();
  }

  void dispose() => _instance = null;
  //----------------Singleton Instance----------------//

  final apiConf = AcnooAppApi();
  final GetStorage _box = GetStorage();
  final _storageKeys = AcnooLocalStorageKeys();
  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  //-----------Request Header-------------//
  Map<String, String?> _getHeaders({String? token}) {
    Map<String, String?> headers = {
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }
  //-----------Request Header-------------//

  //----------Http Client----------//
  dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 20),
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
    baseUrl: AcnooAppApi().baseUrl,
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      compact: false,
    ));
  //----------Http Client---------//

  Future<IncomeExpenseCategoryListModel?> getCategoryList() async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.get(
        apiConf.categoryList,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      IncomeExpenseCategoryListModel? _catList =
      IncomeExpenseCategoryListModel.fromJson(_response.data);
      return _catList;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<IncomeListModel?> getIncomeList(DateTime from, String? query) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.incomeList+ "?from_date=$fromDate&to_date=$toDate&search=${query ?? ""}&per_page=1000",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      IncomeListModel? _incomeList =
      IncomeListModel.fromJson(_response.data);
      return _incomeList;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> createCategory(String value, String title) async {
    try {
      String token = await _getJWT();
      var data = FormData.fromMap({
        'value': value,
        'name': title
      });
      dio.Response _response = await _dioClient.post(
        apiConf.categoryList,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }


  Future<bool?> createIncome(String date, String title, String categoryId, String amount, String method ,String note) async {
    try {
      String token = await _getJWT();
      var data = FormData.fromMap({
        'income_date': date,
        'income_expense_category_id': categoryId,
        'sector': title,
        'payment_type': method,
        'amount': amount,
        'note': note
      });
      dio.Response _response = await _dioClient.post(
        apiConf.incomeList,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> createExpense(String date, String title, String categoryId, String amount, String method ,String note) async {
    try {
      String token = await _getJWT();
      var data = FormData.fromMap({
        'expense_date': date,
        'income_expense_category_id': categoryId,
        'sector': title,
        'payment_type': method,
        'amount': amount,
        'note': note
      });
      dio.Response _response = await _dioClient.post(
        apiConf.expenseList,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> updateCategory(String value, String title, String id) async {
    try {
      String token = await _getJWT();
      var data = {
        'value': value,
        'name': title
      };
      dio.Response _response = await _dioClient.request(
        apiConf.categoryList + "/$id",
        options: dio.Options(
          method: 'PATCH',
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }


  Future<bool?> updateIncome(String date, String title, String categoryId, String amount, String method ,String note, String id) async {
    try {
      String token = await _getJWT();
      var data = {
        'income_date': date,
        'income_expense_category_id': categoryId,
        'sector': title,
        'payment_type': method,
        'amount': amount,
        'note': note
      };
      dio.Response _response = await _dioClient.put(
        apiConf.incomeList + "/$id",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> updateExpense(String date, String title, String categoryId, String amount, String method ,String note, String id) async {
    try {
      String token = await _getJWT();
      var data = {
        'expense_date': date,
        'income_expense_category_id': categoryId,
        'sector': title,
        'payment_type': method,
        'amount': amount,
        'note': note
      };
      dio.Response _response = await _dioClient.put(
        apiConf.expenseList + "/$id",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
        data: data,
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }


  Future<bool?> deleteCategory(String id) async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.delete(
        apiConf.categoryList+ "/$id",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> deleteIncome(String id) async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.delete(
        apiConf.incomeList+ "/$id",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<ExpenseListModel?> getExpenseList(DateTime from, String? query) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.expenseList+ "?from_date=$fromDate&to_date=$toDate&search=${query ?? ""}&per_page=1000",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      ExpenseListModel? _expenseList =
      ExpenseListModel.fromJson(_response.data);
      return _expenseList;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<bool?> deleteExpense(String id) async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.delete(
        apiConf.expenseList+ "/$id",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      return true;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

// Future<>
}