import 'dart:convert';
import 'dart:io';

import 'parties_model.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../services/api_services/api_const.dart';
import 'package:http/http.dart' as http;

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
    try {
      String token = await _getJWT();
      http.Response response = await http.get(
        Uri.parse(_apiConf.baseUrl + _apiConf.partiesList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(
        Duration(seconds: 15),
        onTimeout: () => http.Response("Request Timeout", 408),
      );

      print(response.body);

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        PartiesModel partiesModel = PartiesModel.fromJson(responseData);
        return partiesModel.data?.parties?.data ?? [];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching parties: $e");
    }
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
    String? partyEmail,
    String? address,
    String? openingBalanceType,
    String? creditLimit,
    String? asOfDate,
    File? nidPassportImage,
    // List<Reference>? reference,
  }) async {
    String token = await _getJWT();

    http.MultipartRequest request = http.MultipartRequest(
      "POST",
      Uri.parse(_apiConf.baseUrl + _apiConf.partiesList),
    );

    request.fields["name"] = partyName;
    request.fields["party_type"] = partyType;
    request.fields["phone"] = partyPhone;
    request.fields["opening_balance"] = openingBalance;

    //Optional Fields
    Map<String, String?> optionalFields = {
      "email": partyEmail,
      "address": address,
      "opening_balance_type": openingBalanceType,
      "credit_limit": creditLimit,
      "date": asOfDate,
    };

    optionalFields.forEach((key, value) {
      if (value != null) {
        request.fields[key] = value;
        print('$key : $value');
      }
    });

    if (nidPassportImage != null) {
      request.fields["nid_passport_image"] =
          await imageToBase64(nidPassportImage);
    }

    // For reference
    // if (reference != null) {
    //   List<Map<String, dynamic>> referenceList = reference.map((ref) {
    //     Map<String, dynamic> referenceMap = {
    //       "name": ref.name,
    //       "phone": ref.phone,
    //       "email": ref.email,
    //       "address": ref.address,
    //     };

    //     if (ref.nidPassImage != null) {
    //       referenceMap["nid_pass_image"] = ref.nidPassImage;
    //     }

    //     return referenceMap;
    //   }).toList();

    //   request.fields["reference"] = jsonEncode(referenceList);
    // }

    request.headers.addAll(
      {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    try {
      var response =
          await http.Response.fromStream(await request.send()).timeout(
        Duration(seconds: 30),
        onTimeout: () => http.Response(
            jsonEncode(
              {
                "message": {"message": "Request Timeout"}
              },
            ),
            408),
      );
      print(response.body);

      return {
        "statusCode": response.statusCode,
        "message": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
      };
    }
  }
}

class PartiesRepoSingleton {
  static _PartiesRepository? _instance;

  static _PartiesRepository get instance => _instance ??= _PartiesRepository();

  static void clearInstance() => _instance = null;
}
