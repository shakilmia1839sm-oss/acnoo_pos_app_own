import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/weight/weight_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class ProductWeightListController extends GetxController {
  //----------API Data Providers---------//
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getWeight() async {
    isLoading(true);
    bool complete = await productWeightRepo.getWeightList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteWeight(int? weightID) async {
    if (weightID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productWeightRepo.deleteWeight(weightID),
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
      await productWeightRepo.getWeightList();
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

  RxBool foundWeight = RxBool(false);
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    await getWeight().then((value) => update());
    super.onInit();
  }
}
