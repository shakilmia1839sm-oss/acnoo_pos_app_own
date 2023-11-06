import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandListController extends GetxController {
  final brandsRepo = BrandRepositorySingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getBrands() async {
    isLoading(true);
    bool complete = await brandsRepo.getBrandList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteBrand(int brandID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await BrandRepositorySingleton.instance.deleteBrand(brandID);
          brandsRepo.brands.removeWhere((brand) => brand.id == brandID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  RxBool foundBrand = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getBrands().then((value) => update());
    super.onInit();
  }
}
