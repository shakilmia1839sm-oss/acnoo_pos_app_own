import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/types/types_repo.dart';

class ProductTypeListController extends GetxController {
  //----------API Data Providers---------//
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getType() async {
    isLoading(true);
    bool complete = await productTypeRepo.getTypeList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteType(int typeID) async {
    try {
      await Get.showOverlay(
        asyncFunction: () async {
          await productTypeRepo.deleteType(typeID).then(
                (value) => value
                    ? productTypeRepo.productTypes.removeWhere(
                        (element) => element.id == typeID,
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
      print("Error deleting Type: $e");
    }
  }
  //----------API Request Functions---------//

  RxBool foundType = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getType().then((value) => update());
    super.onInit();
  }
}
