import 'package:electronics_pos/app/data/products/colors/colors_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductColorListController extends GetxController {
  final productColorRepo = ProductColorRepoSingleton.instance;
  RxBool isLoading = false.obs;

  Future<void> getColors() async {
    isLoading(true);
    bool complete = await productColorRepo.getColorList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteColor(int colorID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await productColorRepo.deleteColor(colorID);
          productColorRepo.productColor
              .removeWhere((brand) => brand.id == colorID);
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

  @override
  void onInit() async {
    await getColors();
    super.onInit();
  }
}
