import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/capacity/capacity_repo.dart';

class ProductCapacityListController extends GetxController {
  //----------API Data Providers---------//
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getCapacity() async {
    isLoading(true);
    bool complete = await productCapacityRepo.getCapacityList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteCapacity(int capacityID) async {
    try {
      await Get.showOverlay(
        asyncFunction: () async {
          await productCapacityRepo.deleteCapacity(capacityID).then(
                (value) => value
                    ? productCapacityRepo.productCapacitys.removeWhere(
                        (element) => element.id == capacityID,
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
      print("Error deleting capacity: $e");
    }
  }
  //----------API Request Functions---------//

  RxBool foundCapacity = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getCapacity().then((value) => update());
    super.onInit();
  }
}
