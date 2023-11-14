import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../services/api_services/api_const.dart';
import 'due_list_model.dart';

class _DueListRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  DueListModel? dueListModel;

  Future<String> _getJWT() async => await _box.read('jwt');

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
    String? note,
  }) async {
    String _token = await _getJWT();
    print('wyetuywegyhwghdgb');
    final Map<String, dynamic> _dueData = {
      "sale_id": "$saleID",
      "user_id": "$userID",
      "amount": "$paidAmount",
      "collect_date": "$collectDate",
      "payment_type_id": "$paymentTypeID",
      "note": "$note",
    };

    try {
      http.Response response = await http.post(
        Uri.parse(_apiConf.baseUrl + _apiConf.dueCollect),
        headers: {
          "Authorization": "Bearer $_token",
          "Accept": "application/json",
        },
        body: _dueData,
      );
      print('Due status${response.statusCode}');
      print(response.body);
      return {
        "statusCode": response.statusCode,
        "message": response.body,
      };
    } on http.ClientException catch (e) {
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
