import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/warranty/warranty_repo.dart';

class ProductWarrantyListController extends GetxController {
  //----------API Data Providers---------//
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getWarranty() async {
    isLoading(true);
    bool complete = await productWarrantyRepo.getWarrantyList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteWarranty(int WarrantyID) async {
    try {
      await Get.showOverlay(
        asyncFunction: () async {
          await productWarrantyRepo.deleteWarranty(WarrantyID).then(
                (value) => value
                    ? productWarrantyRepo.productWarrantys.removeWhere(
                        (element) => element.id == WarrantyID,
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
      print("Error deleting Warranty: $e");
    }
  }
  //----------API Request Functions---------//

  RxBool foundWarranty = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWarranty().then((value) => update());
    super.onInit();
  }
}
