import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import 'add_parties_model.dart';
import 'parties_model.dart';

class _PartiesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();
  final _storageKeys = AcnooLocalStorageKeys();

  final dio.Dio _dioClient = dio.Dio(dio.BaseOptions(
    sendTimeout: Duration(seconds: 20),
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
  ))
    ..interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      compact: false,
    ));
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
  List<Party> partiesList = <Party>[];

  Future<bool> getPartiesList() async {
    bool loadingComplete = true;
    if (partiesList.isEmpty) {
      loadingComplete = false;
      var _partiesModel = await fetchParties();
      partiesList = _partiesModel.data?.parties?.data ?? <Party>[];
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePartiesList() async {
    // partiesList = await _fetchParties();
  }

  Future<Map<String, dynamic>?> searchPartiesList({
    String? filter,
    String? searchQuery,
    String? nextPage,
    String? extend,
  }) async {
    bool _loading = true;

    var _data = await fetchParties(
      filter: filter,
      searchQuery: searchQuery,
      nextPage: nextPage,
      extend: extend,
    );
    _loading = false;

    return {"loading": _loading, "data": _data};
  }

  Future<PartiesModel> fetchParties({
    String? filter,
    String? searchQuery,
    String? nextPage,
    String? extend,
  }) async {
    String _token = await _getJWT();
    Map<String, dynamic> queryParam = {
      "filter": filter,
      "search": searchQuery,
      "page": nextPage,
      "extend": extend,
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
    File? nidPassportImage,
    List<AddPartyReferenceModel>? reference,
  }) async {
    String token = await _getJWT();
    List<Reference> _convertedRef = [];

    if (reference != null) {
      for (var ref in reference) {
        String? _refNID = ref.imageFile != null
            ? await AcnooUtils().imageToBase64(ref.imageFile!)
            : null;
        Reference _newRef = Reference(
          name: ref.name,
          phone: ref.phone,
          email: ref.email,
          address: ref.address,
          nidPassImage: _refNID,
        );
        if (!_convertedRef.contains(_newRef)) _convertedRef.add(_newRef);
      }
    }

    PartiesPostModel newParty = PartiesPostModel(
      name: partyName,
      partyType: partyType,
      phone: partyPhone,
      openingBalance: openingBalance,
      openingBalanceType: openingBalanceType,
      creditLimit: creditLimit ?? '',
      date: asOfDate ?? DateTime.now(),
      address: partyAddress ?? '',
      email: partyEmail ?? '',
      nidPassportImage: nidPassportImage != null
          ? (await AcnooUtils().imageToBase64(nidPassportImage))
          : null,
      reference: _convertedRef,
    );
    log(jsonEncode(newParty.toJson()));
    try {
      dio.Response response = await _dioClient.post(
        _apiConf.baseUrl + _apiConf.partiesList,
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: jsonEncode(newParty),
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
    required int partyID,
    required String partyName,
    required String partyType,
    required String partyPhone,
    required String openingBalance,
    required String openingBalanceType,
    String? partyEmail,
    String? partyAddress,
    String? creditLimit,
    DateTime? asOfDate,
    File? nidPassportImage,
    List<AddPartyReferenceModel>? reference,
  }) async {
    print('called');
    String token = await _getJWT();
    List<Reference> _convertedRef = [];

    if (reference != null) {
      for (var ref in reference) {
        String? _refNID = ref.imageFile != null
            ? await AcnooUtils().imageToBase64(ref.imageFile!)
            : null;
        Reference _newRef = Reference(
          name: ref.name,
          phone: ref.phone,
          email: ref.email,
          address: ref.address,
          nidPassImage: _refNID,
        );
        if (!_convertedRef.contains(_newRef)) _convertedRef.add(_newRef);
      }
    }

    try {
      PartiesPostModel newParty = PartiesPostModel(
        name: partyName,
        partyType: partyType,
        phone: partyPhone,
        openingBalance: openingBalance,
        openingBalanceType: openingBalanceType,
        creditLimit: creditLimit ?? '',
        date: asOfDate ?? DateTime.now(),
        address: partyAddress ?? '',
        email: partyEmail ?? '',
        nidPassportImage: nidPassportImage != null
            ? (await AcnooUtils().imageToBase64(nidPassportImage))
            : null,
        reference: _convertedRef,
      );
      log(jsonEncode(newParty.toJson()));

      dio.Response response = await _dioClient.put(
        _apiConf.baseUrl + _apiConf.partiesList + "/$partyID",
        options: dio.Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
        data: newParty.toJson(),
      );
      print(response.data);
      return {
        "statusCode": response.statusCode,
        "message": response.data,
      };
    } on dio.DioException catch (e) {
      return {
        "statusCode": e.response?.statusCode,
        "message": e.message,
      };
    }
  }

  Future<void> deleteParty(int partyID) async {
    String token = await _getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(_apiConf.baseUrl + _apiConf.partiesList + '/$partyID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updatePartiesList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }
}

class PartiesRepoSingleton {
  static _PartiesRepository? _instance;

  static _PartiesRepository get instance => _instance ??= _PartiesRepository();

  static void clearInstance() => _instance = null;
}
