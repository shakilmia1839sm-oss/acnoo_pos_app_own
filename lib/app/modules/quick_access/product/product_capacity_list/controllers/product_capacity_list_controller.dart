import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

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

  Future<void> deleteCapacity(int? capacityID) async {
    if (capacityID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async =>
          await productCapacityRepo.deleteCapacity(capacityID),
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
      await productCapacityRepo.getCapacityList();
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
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
