import 'package:dio/dio.dart' as dio;
import 'package:electronics_pos/app/data/business/dashboard_overview/income_expense_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/loss_profit_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/purchase_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_graph_data_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_overview_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'item_overview_model.dart';

class OverviewRepository {
  //----------------Singleton Instance----------------//
  OverviewRepository._();
  static OverviewRepository? _instance;

  factory OverviewRepository.getInstance() {
    return _instance ??= OverviewRepository._();
  }

  static void dispose() => _instance = null;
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
    sendTimeout: Duration(seconds: 50),
    connectTimeout: Duration(seconds: 50),
    receiveTimeout: Duration(seconds: 50),
    baseUrl: AcnooAppApi().baseUrl,
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      compact: false,
    ));
  //----------Http Client---------//

  Future<ItemOverviewModel?> getItemOverview() async {
    try {
      String token = await _getJWT();
      dio.Response _response = await _dioClient.get(
        apiConf.itemOverview,
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      ItemOverviewModel? _itemOverview;
      if(_response.statusCode == 200){
        _itemOverview = ItemOverviewModel.fromJson(_response.data);
      }
      return _itemOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<OverviewModel?> getOverview(String from, String to) async {
    try {
      String token = await _getJWT();
      // String fromDate = DateFormat("dd/MM/yyyy").format(DateTime.parse(from));
      // String toDate = DateFormat("dd/MM/yyyy").format(DateTime.parse(to));
      dio.Response _response = await _dioClient.get(
        apiConf.overviewApp + "?from_date=$from&to_date=$to",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      OverviewModel? _itemOverview;
      if(_response.statusCode == 200){
        _itemOverview = OverviewModel.fromJson(_response.data);
      }
      return _itemOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<SalesOverviewModel?> getSalesOverview(DateTime from) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.saleOverview + "?from_date=$fromDate&to_date=$toDate",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      print(_response.data);
      SalesOverviewModel? _salesOverview;
     if(_response.statusCode == 200){
       _salesOverview = SalesOverviewModel.fromJson(_response.data);
      }
      return _salesOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<PurchaseOverviewModel?> getPurchaseOverview(DateTime from) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.purchaseOverview + "?from_date=$fromDate&to_date=$toDate",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      print(_response.data);
      PurchaseOverviewModel? _purchaseOverview;
      if(_response.statusCode == 200){
        _purchaseOverview = PurchaseOverviewModel.fromJson(_response.data);
      }
      return _purchaseOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<LossProfitOverviewModel?> getLossProfitOverview(DateTime from) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.lossProfitOverview + "?from_date=$fromDate&to_date=$toDate",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      print(_response.data);
      LossProfitOverviewModel? _lossProfitOverview;
      if(_response.statusCode == 200){
        _lossProfitOverview = LossProfitOverviewModel.fromJson(_response.data);
      }
      return _lossProfitOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<IncomeExpenseOverviewModel?> getIncomeExpenseOverview(
      DateTime from) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.incomeExpenseOverview + "?from_date=$fromDate&to_date=$toDate",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      print(_response.data);
      IncomeExpenseOverviewModel? _incomeExpenseOverviewModel;
      if(_response.statusCode == 200){
        _incomeExpenseOverviewModel =
          IncomeExpenseOverviewModel.fromJson(_response.data);
      }
      return _incomeExpenseOverviewModel;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<SalesGraphDataModel?> getSalesGraphOverview(
      DateTime from, String filter) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.salesGraphOverview +
            "?from_date=$fromDate&to_date=$toDate&filter=$filter",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      SalesGraphDataModel? _itemOverview;
      if(_response.statusCode == 200){
        _itemOverview = SalesGraphDataModel.fromJson(_response.data);
      }
      return _itemOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

  Future<SalesGraphDataModel?> getPurchaseGraphOverview(
      DateTime from, String filter) async {
    try {
      String token = await _getJWT();
      String fromDate = DateFormat("dd/MM/yyyy").format(from);
      String toDate = DateFormat("dd/MM/yyyy").format(DateTime.now());
      dio.Response _response = await _dioClient.get(
        apiConf.purchaseGraphOverview +
            "?from_date=$fromDate&to_date=$toDate&filter=$filter",
        options: dio.Options(
          headers: _getHeaders(token: token),
        ),
      );
      SalesGraphDataModel? _itemOverview;
      if(_response.statusCode == 200){
        _itemOverview = SalesGraphDataModel.fromJson(_response.data);
      }
      return _itemOverview;
    } on dio.DioException catch (e) {
      if (kDebugMode) print(e);
    }
    return null;
  }

// Future<>
}
