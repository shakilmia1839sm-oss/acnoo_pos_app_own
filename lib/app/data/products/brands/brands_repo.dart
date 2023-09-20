import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../../../../services/api_services/api_const.dart';
import 'brands_model.dart';

class _BrandRepository {
  final GetStorage box = GetStorage();
  final apiConf = AcnooAppApi();

  List<Brand> brands = [];

  Future<String> getJWT() async => await box.read('jwt');

  Future<List<Brand>> getBrandList() async {
    if (brands.isNotEmpty) {
      return brands;
    } else {
      brands = await fetchBrands();
      return brands;
    }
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
    int index = brands.indexWhere((element) => element.id == brandID);
    try {
      brands.removeAt(index);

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
}

class BrandRepositorySingleton {
  static final _BrandRepository _instance = _BrandRepository();

  static _BrandRepository get instance => _instance;
}
