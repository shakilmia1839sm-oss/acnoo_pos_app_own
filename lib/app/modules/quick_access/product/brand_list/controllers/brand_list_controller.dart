import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class BrandListController extends GetxController {
  final brandsRepo = BrandRepositorySingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getBrands() async {
    isLoading(true);
    bool complete = await brandsRepo.getBrandList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteBrand(int? brandID) async {
    if (brandID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await brandsRepo.deleteBrand(brandID),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await brandsRepo.updateBrandList();
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  RxBool foundBrand = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getBrands().then((value) => update());
    super.onInit();
  }
}
