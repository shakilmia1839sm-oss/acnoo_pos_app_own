import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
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

  void deleteBrand(int brandID) => Get.showOverlay(
        asyncFunction: () async {
          var _result = await brandsRepo.deleteBrand(brandID);

          if (_result == null) return;

          int _statusCode = _result['statusCode']!;

          if (_statusCode != 204) {
            showScaffoldToast(
              context: Get.context!,
              message: _result['message']?['message']?['message']?.toString() ??
                  'Unknown error occured!',
            );
            return;
          }

          brandsRepo.brands.removeWhere((brand) => brand.id == brandID);
          update();
          return;
        },
        loadingWidget: Center(
          child: CircularProgressIndicator(),
        ),
      );

  RxBool foundBrand = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getBrands().then((value) => update());
    super.onInit();
  }
}
