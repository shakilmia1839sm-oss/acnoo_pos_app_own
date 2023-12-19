import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/weight/weight_repo.dart';

class ProductWeightListController extends GetxController {
  //----------API Data Providers---------//
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getWeight() async {
    isLoading(true);
    bool complete = await productWeightRepo.getWeightList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteWeight(int weightID) async {
    try {
      await Get.showOverlay(
        asyncFunction: () async {
          await productWeightRepo.deleteWeight(weightID).then(
                (value) => value
                    ? productWeightRepo.productWeights.removeWhere(
                        (element) => element.id == weightID,
                      )
                    : null,
              );
        },
        loadingWidget: Center(
          child: CircularProgressIndicator(),
        ),
      );
      update();
    } catch (e) {
      print("Error deleting Weight: $e");
    }
  }
  //----------API Request Functions---------//

  RxBool foundWeight = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWeight().then((value) => update());
    super.onInit();
  }
}
