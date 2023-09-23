import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../../../../services/api_services/api_const.dart';
import 'brands_model.dart';

class _BrandRepository {
  final GetStorage box = GetStorage();
  final apiConf = AcnooAppApi();

  List<Brand> brands = <Brand>[];

  Future<String> getJWT() async => await box.read('jwt');

  Future<bool> getBrandList() async {
    bool loadingComplete = true;
    if (brands.isEmpty) {
      loadingComplete = false;
      brands = await fetchBrands();
      loadingComplete = true;
    }
    return loadingComplete;
  }

  Future<void> updateBrandList() async {
    brands = await fetchBrands();
  }

  Future<List<Brand>> fetchBrands() async {
    try {
      String token = await getJWT();
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.brandList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);

        BrandsModel brandsModel = BrandsModel.fromJson(responseData);
        return brandsModel.data.brand;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Error fetching brands: $e");
    }
  }

  Future<void> deleteBrand(int brandID) async {
    String token = await getJWT();
    try {
      http.Response response = await http.delete(
        Uri.parse(apiConf.baseUrl + apiConf.brandList + '/$brandID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      updateBrandList();

      print(response.body);
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createBrand({required String brandName}) async {
    String token = await getJWT();
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.brandList),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": brandName,
        },
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on http.ClientException catch (e) {
      print(e.message);
      return false;
    }
  }

  Future<bool> editBrand(
      {required int brandID, required String newValue}) async {
    String token = await getJWT();
    try {
      http.Response response = await http.patch(
        Uri.parse(apiConf.baseUrl + apiConf.brandList + '/$brandID'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: {
          "name": newValue,
        },
      );
      print(response.body);
      if (response.statusCode == 426) {
        return true;
      } else {
        return false;
      }
    } catch (e) {}
    return false;
  }
}

class BrandRepositorySingleton {
  static _BrandRepository? _instance;

  static _BrandRepository get instance => _instance ??= _BrandRepository();

  static void clearInstance() => _instance = null;
}
