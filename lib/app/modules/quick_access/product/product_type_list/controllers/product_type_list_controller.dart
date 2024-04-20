import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/types/types_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class ProductTypeListController extends GetxController {
  //----------API Data Providers---------//
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getProductType() async {
    isLoading(true);
    await productTypeRepo.getTypeList().then(
          (value) => isLoading(false),
        );
  }

  Future<void> deleteType(int? sizeID) async {
    if (sizeID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productTypeRepo.deleteType(sizeID),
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
      await productTypeRepo.getTypeList(reload: true);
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
  RxBool foundType = RxBool(false);

  @override
  void onInit() async {
    await getProductType().then((_) => update());
    super.onInit();
  }
}
