import 'package:electronics_pos/app/data/products/units/units_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UnitListController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final unitsRepo = UnitRepositorySingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getUnits() async {
    isLoading(true);
    bool complete = await unitsRepo.getUnitList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteUnit(int unitID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await UnitRepositorySingleton.instance.deleteUnit(unitID);
          unitsRepo.units.removeWhere((brand) => brand.id == unitID);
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
    await getUnits();
    super.onInit();
  }
}
