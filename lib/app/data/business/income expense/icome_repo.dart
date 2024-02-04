import 'package:electronics_pos/app/data/business/dashboard_overview/income_expense_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/loss_profit_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/purchase_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_overview_model.dart';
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

  Future<IncomeListModel?> getIncomeList() async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.get(
        apiConf.incomeList,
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

// Future<>
}