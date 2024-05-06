import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class WarehouseListController extends GetxController {
  final warehouseRepo = WarehouseRepository.getInstance();

  RxBool isLoading = false.obs;
  Future<void> getWarehouse() async {
    isLoading(true);
    await warehouseRepo.getWarehouseList();
  }

  Future<void> deleteWarehouse(int? warehouseId, {int close = 1}) async {
    if (warehouseId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.deleteWarehouse(
        warehouseId,
      ),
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
      await warehouseRepo.getWarehouseList(reload: true);
      return Get.close(close);
    } else {
      Get.close(close);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  RxBool foundWarehouse = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWarehouse().then((_) => isLoading(false)).then((_) => update());
    super.onInit();
  }

  Future<void> getPdfWarehouseReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateWarehouseListPdf(
        warehouseList: warehouseRepo.warehouseList,
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    await Share.shareXFiles([XFile(_data)], text: 'Warehouse Report');
  }
}
