import 'dart:convert';
import 'dart:io';

import 'add_parties_model.dart';
import 'parties_model.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../services/api_services/api_const.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart' as dio;

class _PartiesRepository {
  final GetStorage _box = GetStorage();
  final _apiConf = AcnooAppApi();

  List<Party> partiesList = <Party>[];

  Future<String> _getJWT() async => await _box.read('jwt');

  Future<bool> getPartiesList() async {
    bool loadingComplete = true;
    if (partiesList.isEmpty) {
      loadingComplete = false;
      partiesList = await fetchParties();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updatePartiesList() async {
    partiesList = await fetchParties();
  }

  Future<List<Party>> fetchParties() async {
    String token = await _getJWT();

    try {
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.partiesList),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print(response.statusCode);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        PartiesModel partiesModel = PartiesModel.fromJson(responseData);

        return partiesModel.data?.parties?.data ?? [];
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return [];
  }

  Future<String> imageToBase64(File image) async {
    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    return base64Image;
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
    dio.Dio dioClient = dio.Dio();

    //Party nid image base64
    String? partyNidBase64;

    if (nidPassportImage != null) {
      partyNidBase64 = await imageToBase64(nidPassportImage);
    }

    try {
      PartiesPostModel newParty = PartiesPostModel(
        name: partyName,
        partyType: partyType,
        phone: partyPhone,
        email: partyEmail ?? '',
        address: partyAddress ?? '',
        openingBalance: openingBalance,
        openingBalanceType: openingBalanceType,
        creditLimit: creditLimit ?? '',
        date: asOfDate ?? DateTime.now(),
        nidPassportImage: partyNidBase64 ?? '',
        reference: reference ?? [],
      );
    } on dio.DioException catch (e) {
      print(e);
    }
  }
}

class PartiesRepoSingleton {
  static _PartiesRepository? _instance;

  static _PartiesRepository get instance => _instance ??= _PartiesRepository();

  static void clearInstance() => _instance = null;
}
