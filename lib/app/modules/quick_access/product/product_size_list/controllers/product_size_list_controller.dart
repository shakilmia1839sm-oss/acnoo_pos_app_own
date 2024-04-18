import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';

class ProductSizeListController extends GetxController {
  final productSizeRepo = ProductSizeRepoSingleton.getInstance();

  RxBool isLoading = false.obs;

  Future<void> getSizes() async {
    isLoading(true);
    await productSizeRepo.getSizeList().then(
          (value) => isLoading(false),
        );

    print(productSizeRepo.productSize.length);
  }

  Future<void> deleteSize(int? sizeID) async {
    if (sizeID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productSizeRepo.deleteSize(sizeID),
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
      await productSizeRepo.getSizeList(reload: true);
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
  RxBool foundSize = RxBool(false);

  @override
  void onInit() async {
    await getSizes().then((_) => update());
    super.onInit();
  }
}
