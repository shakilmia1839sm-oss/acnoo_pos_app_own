import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../data/products/units/units_repo.dart';

class UnitListController extends GetxController {
  final unitsRepo = UnitRepositorySingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getUnits() async {
    isLoading(true);
    bool complete = await unitsRepo.getUnitList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteUnit(int? unitID) async {
    if (unitID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await unitsRepo.deleteUnit(unitID),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await unitsRepo.updateUnitList();
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  RxBool foundUnit = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getUnits().then((value) => update());
    super.onInit();
  }
}
