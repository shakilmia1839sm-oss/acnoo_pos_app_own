import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class WarehouseListController extends GetxController {
  final warehouseRepo = WarehouseRepository.getInstance();

  RxBool isLoading = false.obs;
  Future<void> getWarehouse() async {
    isLoading(true);
    await warehouseRepo.getWarehouseList();
  }

  Future<void> deleteWarehouse(int? warehouseId) async {
    if (warehouseId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async =>
          await warehouseRepo.deleteWarehouse(warehouseId),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ??
            'Something went wrong, please try again',
      );
    }
    update();
  }

  RxBool foundWarehouse = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWarehouse().then((_) => isLoading(false)).then((_) => update());
    super.onInit();
  }
}
