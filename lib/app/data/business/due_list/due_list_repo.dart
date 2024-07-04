import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../../../modules/quick_access/due/model/due_model.dart';

import 'due_collection_list_model.dart';
import 'due_list_model.dart';

class _DueListRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  DueListModel? dueListModel;

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  dio.Dio _dioClient = dio.Dio()
    ..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        compact: false,
      ),
    );

  Future<void> updateDueList() async => dueListModel = await _fetchDueData();

  Future<bool> getDueList() async {
    bool loadingComplete = true;
    if (dueListModel == null) {
      loadingComplete = false;
      dueListModel = await _fetchDueData();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<Map<String, dynamic>?> searchDueList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    bool _loading = true;

    var _data = await _fetchDueData(
      fromDate: fromDate,
      toDate: toDate,
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<DueListModel?> _fetchDueData({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    String _token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
    };

    Uri _uri = Uri.parse(_apiConf.baseUrl + _apiConf.dueList).replace(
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
          "Authorization": "Bearer $_token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        DueListModel _dueListModel =
            DueListModel.fromJson(jsonDecode(response.body));
        return _dueListModel;
      }
      return null;
    } on http.ClientException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<Map<String, dynamic>?> collectDue({
    required List<DueData?> dueInvoice,
    int? partyId,
    bool isSaleDue = true,
    required int userID,
    required num paidAmount,
    required String collectDate,
    required int paymentTypeID,

    //Bank Payment
    int? bankID,
    String? transactionID,
    String? note,
    File? image,
  }) async {
    String _token = await _getJWT();
    dio.FormData _dueData = dio.FormData.fromMap({
      "party_id": partyId,
      "user_id": userID,
      "amount": paidAmount,
      "collect_date": collectDate,
      "payment_type_id": paymentTypeID,
      "bank_id": bankID,
      "transactionid": transactionID,
      "note": note,
      if (image != null) "image": await dio.MultipartFile.fromFile(image.path),
    });
    if (dueInvoice.isNotEmpty) {
      for (int i = 0; i < dueInvoice.length; i++) {
        final _invoice = dueInvoice[i];
        final _keyName = (isSaleDue ? "sale_id[$i]" : 'purchase_id[$i]');
        _dueData.fields.add(
          MapEntry(
            _keyName,
            _invoice?.invoiceID == null ? '' : _invoice!.invoiceID.toString(),
          ),
        );
      }
    }

    Map<String, String> reqRes = {};
    for (var field in _dueData.fields) {
      reqRes[field.key] = field.value;
    }
    log(jsonEncode(reqRes));

    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl +
            (isSaleDue ? _apiConf.dueCollect : _apiConf.duePayment),
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        data: _dueData,
      );
      print('Due status${response.statusCode}');
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": -1,
        "message": e.response?.data,
      };
    }
  }

  Future<bool> getDueCollectionList() async {
    bool loadingComplete = true;
    if (dueListModel == null) {
      loadingComplete = false;
      dueListModel = await _fetchDueData();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<Map<String, dynamic>?> searchDueCollectionList({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    bool _loading = true;
    var _data = await _fetchDueCollectionData(
      fromDate: fromDate,
      toDate: toDate,
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<DueCollectionReportModel?> _fetchDueCollectionData({
    String? fromDate,
    String? toDate,
    String? filter,
    String? searchQuery,
    String? nextPage,
  }) async {
    String _token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
    };

    final _cancelToken = dio.CancelToken();
    try {
      dio.Response response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.dueCollectionList,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        queryParameters: queryParam,
        cancelToken: _cancelToken,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );

          _cancelToken.cancel(_reason);
          throw _reason;
        },
      );

      if (response.statusCode == 200) {
        final _data = DueCollectionReportModel.fromJson(response.data);
        return _data;
      }
      return null;
    } on http.ClientException catch (e) {
      print(e.message);
      return null;
    }
  }
}

class DueListRepoSingleton {
  static _DueListRepository? _instance;
  static _DueListRepository get instance => _instance ??= _DueListRepository();
  static void clearInstance() => _instance = null;
}
