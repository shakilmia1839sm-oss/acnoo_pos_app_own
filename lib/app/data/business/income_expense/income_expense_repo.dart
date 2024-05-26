import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'expense_list_model.dart' as expense;
import 'income_expense_category_model.dart' as iecm;
import 'income_list_model.dart' as income;

class IncomeExpenseRepository {
  //----------------Singleton Instance----------------//
  IncomeExpenseRepository._();
  static IncomeExpenseRepository? _instance;

  factory IncomeExpenseRepository.getInstance() =>
      _instance ??= IncomeExpenseRepository._();
  static void dispose() => _instance = null;
  //----------------Singleton Instance----------------//

  final _apiConf = AcnooAppApi();
  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();
  String _getJWT() => _box.readData<String>(_storageKeys.bearerToken) ?? '';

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

  //----------Income List---------//
  Future<income.IncomeListModel?> fetchIncomeList({
    String? fromDate,
    String? toDate,
    String? searchQuery,
    String? nextPage,
    int? perPage,
    bool isReport = false,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.incomeList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        queryParameters: {
          "from_date": fromDate,
          "to_date": toDate,
          "search": searchQuery,
          "per_page": perPage,
          "page": nextPage,
          if (isReport) "filter-report": "Report",
        },
      );

      if (_response.statusCode == 200) {
        income.IncomeListModel _model =
            income.IncomeListModel.fromJson(_response.data);

        return _model;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<Map<String, dynamic>?> createIncome({
    required String incomeDate,
    int? categoryId,
    required String incomeName,
    String? paymentType,
    String? amount,
    String? note,
  }) async {
    final _formData = dio.FormData.fromMap({
      "income_date": incomeDate,
      "income_expense_category_id": categoryId,
      "sector": incomeName,
      "payment_type": paymentType,
      "amount": amount,
      "note": note,
    });
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.incomeList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: _formData,
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updateIncome({
    required int incomeId,
    required String incomeDate,
    int? categoryId,
    required String incomeName,
    String? paymentType,
    String? amount,
    String? note,
  }) async {
    final _formData = {
      "income_date": incomeDate,
      "income_expense_category_id": categoryId,
      "sector": incomeName,
      "payment_type": paymentType,
      "amount": amount,
      "note": note,
    };
    try {
      dio.Response _response = await _dioClient.put(
        _apiConf.incomeList + '/$incomeId',
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
          contentType: dio.Headers.formUrlEncodedContentType,
        ),
        data: _formData,
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> deleteIncome(int incomeId) async {
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.incomeList + '/$incomeId',
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }
  //----------Income List---------//

  //----------Income Expense Category---------//
  List<iecm.IncomeExpenseCategory> incomeExpenseCategory = [];

  Future<void> getIncomeExpenseCategory({bool update = false}) async {
    if (incomeExpenseCategory.isEmpty || update) {
      try {
        dio.Response _response = await _dioClient.get(
          _apiConf.incomeExpenseCategoryList,
          options: dio.Options(headers: _getHeaders(token: _getJWT())),
        );

        if (_response.statusCode == 200) {
          final _model =
              iecm.IncomeExpenseCategoryModel.fromJson(_response.data);

          incomeExpenseCategory = _model.data?.incomeExpenseCategory ?? [];
        }

        return;
      } on dio.DioException catch (e) {
        print(e.message);
        return;
      }
    }
  }

  Future<Map<String, dynamic>?> createCategory({
    required String categoryName,
    required String categoryType,
    String? description,
  }) async {
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.incomeExpenseCategoryList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: {
          'value': categoryType,
          'name': categoryName,
          'description': description,
        },
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updateCategory({
    required int categoryId,
    required String categoryName,
    required String categoryType,
    String? description,
  }) async {
    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.incomeExpenseCategoryList + '/$categoryId',
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: {
          'value': categoryType,
          'name': categoryName,
          'description': description,
        },
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> deleteIncomeExpenseCategory(
      int categoryId) async {
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.incomeExpenseCategoryList + '/$categoryId',
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }
  //----------Income Expense Category---------//

  //----------Expense List---------//
  Future<expense.ExpenseListModel?> fetchExpenseList({
    String? fromDate,
    String? toDate,
    String? searchQuery,
    String? nextPage,
    int? perPage,
    bool isReport = false,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.expenseList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        queryParameters: {
          "from_date": fromDate,
          "to_date": toDate,
          "search": searchQuery,
          "per_page": perPage,
          "page": nextPage,
          if (isReport) "filter-report": "Report",
        },
      );

      if (_response.statusCode == 200) {
        expense.ExpenseListModel _model =
            expense.ExpenseListModel.fromJson(_response.data);

        return _model;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<Map<String, dynamic>?> createExpense({
    required String expenseDate,
    int? categoryId,
    required String expenseName,
    String? paymentType,
    String? amount,
    String? note,
  }) async {
    final _formData = dio.FormData.fromMap({
      "expense_date": expenseDate,
      "income_expense_category_id": categoryId,
      "sector": expenseName,
      "payment_type": paymentType,
      "amount": amount,
      "note": note,
    });
    try {
      dio.Response _response = await _dioClient.post(
        _apiConf.expenseList,
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
        data: _formData,
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> updateExpense({
    required int expenseId,
    required String expenseDate,
    int? categoryId,
    required String expenseName,
    String? paymentType,
    String? amount,
    String? note,
  }) async {
    final _formData = {
      "expense_date": expenseDate,
      "income_expense_category_id": categoryId,
      "sector": expenseName,
      "payment_type": paymentType,
      "amount": amount,
      "note": note,
    };
    try {
      dio.Response _response = await _dioClient.patch(
        _apiConf.expenseList + '/$expenseId',
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
          contentType: dio.Headers.formUrlEncodedContentType,
        ),
        data: _formData,
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }

  Future<Map<String, dynamic>?> deleteExpense(int expenseId) async {
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.expenseList + '/$expenseId',
        options: dio.Options(headers: _getHeaders(token: _getJWT())),
      );

      return {
        "statusCode": _response.statusCode,
        "message": _response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.response?.data,
      };
    }
  }
  //----------Expense List---------//
}
