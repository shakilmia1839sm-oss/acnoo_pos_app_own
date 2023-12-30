import 'dart:convert';
import 'dart:io';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;

import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'due_list_model.dart';

class _DueListRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  DueListModel? dueListModel;

  String _getJWT() => _box.read<String>(_storageKeys.bearerToken) ?? '';

  dio.Dio dioClient = dio.Dio();

  Future<void> updateDueList() async {
    dueListModel = await _fetchDueData();
  }

  Future<bool> getDueList() async {
    bool loadingComplete = true;
    if (dueListModel == null) {
      loadingComplete = false;
      dueListModel = await _fetchDueData();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<DueListModel?> _fetchDueData() async {
    String _token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.dueList),
        headers: {
          "Authorization": "Bearer $_token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        DueListModel _dueListModel = DueListModel.fromJson(
          jsonDecode(response.body),
        );
        print(_dueListModel.data?.length);
        return _dueListModel;
      }
      return null;
    } on http.ClientException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<Map<String, dynamic>?> collectDue({
    required int saleID,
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
      "sale_id": saleID,
      "user_id": userID,
      "amount": paidAmount,
      "collect_date": collectDate,
      "payment_type_id": paymentTypeID,
      "bank_id": bankID,
      "transactionid": transactionID,
      "note": note,
      if (image != null) "image": await dio.MultipartFile.fromFile(image.path),
    });

    try {
      dio.Response response = await dioClient.post(
        _apiConf.baseUrl + _apiConf.dueCollect,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
        data: _dueData,
      );
      print('Due status${response.statusCode}');
      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
      };
    }
  }
}

class DueListRepoSingleton {
  static _DueListRepository? _instance;
  static _DueListRepository get instance => _instance ??= _DueListRepository();
  static void clearInstance() => _instance = null;
}
