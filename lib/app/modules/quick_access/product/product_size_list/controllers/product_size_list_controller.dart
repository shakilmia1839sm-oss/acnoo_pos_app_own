import 'package:electronics_pos/app/data/products/sizes/sizes_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductSizeListController extends GetxController {
  final productSizeRepo = ProductSizesRepoSingleton.instance;
  RxBool isLoading = false.obs;

  Future<void> getSizes() async {
    isLoading(true);
    bool complete = await productSizeRepo.getSizeList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteBrand(int sizeID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await productSizeRepo.deleteSize(sizeID);
          productSizeRepo.productSizes.removeWhere((size) => size.id == sizeID);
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
}
