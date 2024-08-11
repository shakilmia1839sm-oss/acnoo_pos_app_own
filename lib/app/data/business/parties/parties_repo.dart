import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../../../widgets/constants.dart' show AcnooUtils;
import 'add_parties_model.dart';
import 'parties_model.dart';
import 'party_ledger_details_model.dart' as pldm;
import 'party_ledger_list_model.dart' as pllm;
import 'party_statement_details_model.dart' as psdm;

class _PartiesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  final dio.Dio _dioClient = dio.Dio(
    dio.BaseOptions(
      sendTimeout: Duration(seconds: 20),
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    ),
  )..interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: false,
      ),
    );
  final Duration _defaultTimeOut = Duration(seconds: 20);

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

  List<Party?> partiesList = <Party?>[];

  Future<bool> getPartiesList() async {
    bool loadingComplete = true;
    if (partiesList.isEmpty) {
      loadingComplete = false;
      var _partiesModel = await _fetchParties(perPage: 2500);
      partiesList = _partiesModel.data?.parties?.data ?? <Party>[];
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePartiesList() async {
    await _fetchParties().then(
      (value) => partiesList = value.data?.parties?.data ?? [],
    );
  }

  Future<Map<String, dynamic>?> searchPartiesList({
    String? filter,
    String? searchQuery,
    String? nextPage,
    String? extend,
  }) async {
    bool _loading = true;

    var _data = await _fetchParties(
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
      extend: extend,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<PartiesModel> _fetchParties({
    String? filter,
    String? searchQuery,
    String? nextPage,
    String? extend,
    int? perPage,
  }) async {
    String _token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
      "extend": extend,
      "per_page": perPage?.toString(),
    };
    try {
      dio.Response _response = await _dioClient
          .get(
            _apiConf.baseUrl + _apiConf.partiesList,
            options: dio.Options(
              headers: _getHeaders(
                token: _token,
              ),
            ),
            queryParameters: queryParam,
          )
          .timeout(
            _defaultTimeOut,
            onTimeout: () => throw CustomTimeoutException(
              requestOptions: dio.RequestOptions(),
            ),
          );

      if (_response.statusCode == 200) {
        PartiesModel partiesModel = PartiesModel.fromJson(_response.data);
        return partiesModel;
      } else {
        throw Exception("Error fetching parties: ${_response.statusCode}");
      }
    } on dio.DioException catch (e) {
      print(e);
      throw Exception(e.message);
    }
  }

  Future<Map<String, dynamic>?> addParty({
    required String partyName,
    required String partyType,
    required String partyPhone,
    required String openingBalance,
    required String openingBalanceType,
    String? partyEmail,
    String? partyAddress,
    String? creditLimit,
    DateTime? asOfDate,
    String? nidPassportImage,
    List<AddPartyReferenceModel?>? reference,
  }) async {
    String token = await _getJWT();
    List<Map<String, dynamic>> _convertedRef = [];

    if (reference != null) {
      for (var ref in reference) {
        String? _refNID = ref?.imageFile != null
            ? await AcnooUtils.imageToBase64(ref?.imageFile)
            : null;
        final _newRef = {
          "name": ref?.name,
          "phone": ref?.phone,
          "email": ref?.email,
          "address": ref?.address,
          if (_refNID != null) "nid_pass_image": _refNID,
        };
        if (!_convertedRef.contains(_newRef)) _convertedRef.add(_newRef);
      }
    }

    final _newParty = {
      "name": partyName,
      "party_type": partyType,
      "phone": partyPhone,
      "email": partyEmail,
      "address": partyAddress,
      "opening_balance": openingBalance.isEmpty ? '0' : openingBalance,
      "opening_balance_type": openingBalanceType,
      "credit_limit": creditLimit?.isEmpty == true ? '0' : creditLimit,
      "date": DateFormat('dd/MM/yyyy').format(asOfDate ?? DateTime.now()),
      if (nidPassportImage != null) "nid_passport_image": nidPassportImage,
      "reference": _convertedRef,
    };
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.partiesList,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: _newParty,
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

  Future<Map<String, dynamic>?> updateParty({
    required int partyId,
    required String partyName,
    required String partyType,
    required String partyPhone,
    required String openingBalance,
    required String openingBalanceType,
    String? partyEmail,
    String? partyAddress,
    String? creditLimit,
    DateTime? asOfDate,
    String? nidPassportImage,
    List<AddPartyReferenceModel?>? reference,
  }) async {
    String token = await _getJWT();

    List<Map<String, dynamic>> _convertedRef = [];

    if (reference != null) {
      for (var ref in reference) {
        String? _refNID = ref?.imageFile != null
            ? await AcnooUtils.imageToBase64(ref?.imageFile)
            : null;
        final _newRef = {
          "name": ref?.name,
          "phone": ref?.phone,
          "email": ref?.email,
          "address": ref?.address,
          if (_refNID != null) "nid_pass_image": _refNID,
        };
        if (!_convertedRef.contains(_newRef)) _convertedRef.add(_newRef);
      }
    }

    final _newParty = {
      "name": partyName,
      "party_type": partyType,
      "phone": partyPhone,
      "email": partyEmail,
      "address": partyAddress,
      "opening_balance": openingBalance.isEmpty ? '0' : openingBalance,
      "opening_balance_type": openingBalanceType,
      "credit_limit": creditLimit?.isEmpty == true ? '0' : creditLimit,
      "date": DateFormat('dd/MM/yyyy').format(asOfDate ?? DateTime.now()),
      if (nidPassportImage != null) "nid_passport_image": nidPassportImage,
      "reference": _convertedRef,
    };

    try {
      dio.Response response = await _dioClient.put(
        _apiConf.baseUrl + _apiConf.partiesList + "/$partyId",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: _newParty,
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

  Future<Map<String, dynamic>?> deleteParty(int partyID) async {
    String _token = await _getJWT();
    try {
      dio.Response _response = await _dioClient.delete(
        _apiConf.baseUrl + _apiConf.partiesList + '/$partyID',
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $_token",
            "Accept": "application/json",
          },
        ),
      );

      await updatePartiesList();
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

  Future<pllm.PartyLedgerListModel?> getPartyLedgerList({
    int? nextPage,
    int? perPage,
    String? search,
    int? filter,
    bool isReport = false,
  }) async {
    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.baseUrl + _apiConf.partyLedgerList,
        options: dio.Options(
          headers: _getHeaders(token: _getJWT()),
        ),
        queryParameters: {
          "page": nextPage,
          "per_page": perPage,
          "search": search,
          "filter": filter,
          if (isReport) "filter_report": "Report",
        },
      );
      final _model = pllm.PartyLedgerListModel.fromJson(_response.data);

      return _model;
    } on dio.DioException catch (e) {
      print(e.error.toString());
      return null;
    }
  }

  Future<pldm.PartyLedgerDetailsModel?> getPartyLedgerDetails({
    required int partyId,
    String? fromDate,
    String? toDate,
    String? searchQuery,
    String? nextPage,
    int? perPage = 20,
    bool isReport = false,
  }) async {
    Map<String, dynamic> _queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "search": searchQuery,
      "page": nextPage,
      "per_page": perPage,
      if (isReport) "filter_report": "Report"
    };

    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.baseUrl + _apiConf.partyLedgerDetails + "/$partyId",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        queryParameters: _queryParam,
      );

      if (_response.statusCode == 200) {
        final _data = pldm.PartyLedgerDetailsModel.fromJson(_response.data);
        return _data;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }

  Future<psdm.PartyStatementDetailsModel?> getPartyStatementDetails({
    required int partyId,
    String? fromDate,
    String? toDate,
    String? searchQuery,
    String? nextPage,
    int? perPage = 20,
    bool isReport = false,
  }) async {
    Map<String, dynamic> _queryParam = {
      "from_date": fromDate,
      "to_date": toDate,
      "search": searchQuery,
      "page": nextPage,
      "per_page": perPage,
      if (isReport) "filter_report": "Report"
    };

    try {
      dio.Response _response = await _dioClient.get(
        _apiConf.baseUrl + _apiConf.partyStatementDetails + "/$partyId",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer ${_getJWT()}",
            "Accept": "application/json",
          },
        ),
        queryParameters: _queryParam,
      );

      if (_response.statusCode == 200) {
        final _data = psdm.PartyStatementDetailsModel.fromJson(_response.data);
        return _data;
      }

      return null;
    } on dio.DioException catch (e) {
      print(e.message);
      return null;
    }
  }
}

class PartiesRepoSingleton {
  static _PartiesRepository? _instance;

  static _PartiesRepository get instance => _instance ??= _PartiesRepository();

  static void clearInstance() => _instance = null;
}
