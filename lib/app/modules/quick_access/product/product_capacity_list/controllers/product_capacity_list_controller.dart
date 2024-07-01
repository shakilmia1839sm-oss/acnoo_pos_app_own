import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class ProductCapacityListController extends GetxController {
  //----------API Data Providers---------//
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  //----------API Data Providers---------//

  RxBool isLoading = false.obs;

  Future<void> getCapacity() async {
    isLoading(true);
    await productCapacityRepo.getCapacityList().then(
          (value) => isLoading(false),
        );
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
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await productCapacityRepo.getCapacityList(reload: true);
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  late final searchController = TextEditingController();
  RxBool foundCapacity = RxBool(false);

  @override
  void onInit() async {
    await getCapacity().then((_) => update());
    super.onInit();
  }
}
