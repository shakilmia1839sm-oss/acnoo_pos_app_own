import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_model.dart';

class BrandListController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final brandsRepo = BrandRepositorySingleton.instance;

  RxBool isLoading = false.obs;
  RxList<Brand> brandList = <Brand>[].obs;

  Future<void> getBrands() async {
    isLoading(true);
    brandList.value = await brandsRepo.getBrandList();
    isLoading(false);
    update();
  }

  Future<void> deleteBrand(int brandID) async {
    Get.showOverlay(
      asyncFunction: () async {
        try {
          await BrandRepositorySingleton.instance.deleteBrand(brandID);
          brandList.removeWhere((brand) => brand.id == brandID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  @override
  void onInit() async {
    await getBrands().then((value) => update());
    super.onInit();
  }
}
