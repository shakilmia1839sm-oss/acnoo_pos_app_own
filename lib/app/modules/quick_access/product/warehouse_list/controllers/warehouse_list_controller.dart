import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WarehouseListController extends GetxController {
  final warehouseRepo = WarehouseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getWarehouse() async {
    isLoading(true);
    bool complete = await warehouseRepo.getWarehouseList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteWarehouse(int warehouseID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await WarehouseRepoSingleton.instance.deleteWarehouse(warehouseID);
          warehouseRepo.warehouseList
              .removeWhere((category) => category.id == warehouseID);
        } catch (e) {
          print("Error deleting category: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  RxBool foundWarehouse = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWarehouse().then((value) => update());
    super.onInit();
  }
}
