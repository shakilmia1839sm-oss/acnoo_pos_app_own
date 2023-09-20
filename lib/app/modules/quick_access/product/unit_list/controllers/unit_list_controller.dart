import 'package:electronics_pos/app/data/products/units/units_model.dart';
import 'package:electronics_pos/app/data/products/units/units_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UnitListController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final unitsRepo = UnitRepositorySingleton.instance;

  RxBool isLoading = false.obs;
  RxList<Unit> unitList = <Unit>[].obs;

  Future<void> getUnits() async {
    isLoading(true);
    unitList.value = await unitsRepo.getUnitList();
    isLoading(false);
    update();
  }

  Future<void> deleteUnit(int unitID) async {
    Get.showOverlay(
      asyncFunction: () async {
        try {
          await UnitRepositorySingleton.instance.deleteUnit(unitID);
          unitList.removeWhere((brand) => brand.id == unitID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  @override
  void onInit() async {
    await getUnits().then((value) => update());
    super.onInit();
  }
}
