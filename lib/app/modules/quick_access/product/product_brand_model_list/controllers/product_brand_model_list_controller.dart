import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/product_brand_model/product_brand_model_repo.dart';

class ProductBrandModelListController extends GetxController {
  final brandModelRepo = ProductBrandModelRepositorySingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getModels() async {
    isLoading(true);
    bool complete = await brandModelRepo.getProductBrandModelList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteBrandModel(int modelID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await brandModelRepo.deleteProductBrandModel(modelID);
          brandModelRepo.productBrandModels
              .removeWhere((brandModel) => brandModel.id == modelID);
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

  RxBool foundModel = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getModels().then((value) => update());
    super.onInit();
  }
}
